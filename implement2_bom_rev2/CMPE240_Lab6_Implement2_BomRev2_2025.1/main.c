#include <stdint.h>
#include <stdio.h>
#include "xil_io.h"
#include "xparameters.h"
#include "xiltimer.h"
#include "dataset_bom_rev2.h"

#define MLP_BASE XPAR_MLP2_BOM_REV2_0_BASEADDR
#define REG_START 0x64U
#define REG_STATUS 0x68U
#define REG_RESULT 0x6CU
#define BUSY 1U
#define VALID 2U
#define IDLE 4U
#define POLL_LIMIT 10000000U

#if DATASET_BOM_MSB_FIRST != 1
#error Expected Bom Rev.2 MSB-first images
#endif

/* Deadline plus poll bound also handles a stopped timer. */
static int wait_status(uint32_t mask, uint32_t expected)
{
    XTime begin, now;
    uint32_t i;
    XTime_GetTime(&begin);
    for (i = 0; i < POLL_LIMIT; ++i) {
        if ((Xil_In32(MLP_BASE + REG_STATUS) & mask) == expected)
            return 0;
        XTime_GetTime(&now);
        if (now - begin > (XTime)COUNTS_PER_SECOND * 2U)
            break;
    }
    return -1;
}

static void print_time(const char *name, uint64_t ticks, uint32_t count)
{
    /* Evaluate the BSP macro before division/remainder: it may expand
     * to CPU_FREQ/2 without outer parentheses. */
    const uint64_t frequency = (uint64_t)(COUNTS_PER_SECOND);
    uint64_t ns = ((ticks / frequency) * 1000000000ULL +
                   (ticks % frequency) * 1000000000ULL / frequency) / count;
    printf("%s: %llu ticks total; mean %llu.%03llu us\r\n",
           name, (unsigned long long)ticks,
           (unsigned long long)(ns / 1000U),
           (unsigned long long)(ns % 1000U));
}

int main(void)
{
    uint32_t i, w, correct = 0U;
    uint64_t load_sum = 0, infer_sum = 0, total_sum = 0;
    uint64_t minimum = UINT64_MAX, maximum = 0;
    XTime previous, now;

    printf("Bom Rev.2: 5000 labeled binary images, threshold >= 0.5\r\n");
    printf("Pixel 0=word 0 bit 31; base=0x%08lX; timer=%llu Hz\r\n",
           (unsigned long)MLP_BASE, (unsigned long long)COUNTS_PER_SECOND);
    /* Enable the Zynq-7000 Cortex-A9 global timer, prescaler zero. */
    printf("Implement 2 timer fix v2: startup + corrected time conversion\r\n");
    Xil_Out32(0xF8F00208U, 1U);
    XTime_GetTime(&previous);
    for (w = 0; w < 1000U; ++w)
        XTime_GetTime(&now);
    if (now <= previous) {
        printf("FAIL: timer is not advancing\r\n");
        return 1;
    }

    printf("Timer check PASS: %llu ticks advanced\r\n",
           (unsigned long long)(now - previous));

    for (i = 0; i < DATASET_COUNT; ++i) {
        uint32_t digit;
        XTime t0, t1, t2, t3;
        if (wait_status(BUSY | IDLE, IDLE) != 0)
            goto fail;
        XTime_GetTime(&t0);
        for (w = 0; w < IMAGE_WORDS; ++w)
            Xil_Out32(MLP_BASE + 4U * w, dataset_images[i][w]);
        XTime_GetTime(&t1);
        Xil_Out32(MLP_BASE + REG_START, 1U);
        /* Accepted start clears previous valid. Do not require observing
         * busy: a fast completion can precede the first status read. */
        if (wait_status(VALID, VALID) != 0)
            goto fail;
        XTime_GetTime(&t2);
        digit = Xil_In32(MLP_BASE + REG_RESULT);
        XTime_GetTime(&t3);
        if (digit > 9U) {
            printf("FAIL: invalid prediction %lu\r\n", (unsigned long)digit);
            goto fail;
        }
        correct += digit == dataset_truth[i];
        load_sum += t1 - t0;
        infer_sum += t2 - t1;
        total_sum += t3 - t0;
        if (t2 - t1 < minimum) minimum = t2 - t1;
        if (t2 - t1 > maximum) maximum = t2 - t1;
        if ((i + 1U) % 500U == 0U)
            printf("%lu/5000 complete; %lu correct\r\n",
                   (unsigned long)(i + 1U), (unsigned long)correct);
    }
    printf("COMPLETE accuracy: %lu/5000 = %lu.%02lu%%\r\n",
           (unsigned long)correct, (unsigned long)(correct * 2U / 100U),
           (unsigned long)(correct * 2U % 100U));
    print_time("25 AXI writes", load_sum, DATASET_COUNT);
    print_time("Start to observed valid (includes polling)", infer_sum, DATASET_COUNT);
    print_time("Load through result read (excludes UART)", total_sum, DATASET_COUNT);
    printf("Start-to-valid min/max ticks: %llu/%llu\r\n",
           (unsigned long long)minimum, (unsigned long long)maximum);
    return 0;

fail:
    printf("ABORT image index=%lu (zero based), completed=%lu, status=0x%08lX\r\n",
           (unsigned long)i, (unsigned long)i,
           (unsigned long)Xil_In32(MLP_BASE + REG_STATUS));
    printf("Partial run; no full-dataset accuracy reported. Reset before retry.\r\n");
    return 1;
}
