#include <stdint.h>
#include <stdio.h>
#include "xil_io.h"
#include "xparameters.h"
#include "dataset.h"
#include "xiltimer.h"

#define MLP_BASE XPAR_MLP3_AXI_0_BASEADDR

#define REG_START     0x64U
#define REG_STATUS    0x68U
#define REG_RESULT    0x6CU

#define START_BIT     0x01U
#define STATUS_DONE   0x01U
#define STATUS_IDLE   0x02U
#define POLL_LIMIT    1000000U

#define GLOBAL_TIMER_CONTROL 0xF8F00208U

struct timing {
    XTime load;
    XTime start_to_done;
    XTime through_result;
};

static void print_time(const char *label, uint64_t ticks, unsigned int count)
{
    const uint64_t frequency = (uint64_t)(COUNTS_PER_SECOND);
    const uint64_t ns = ((ticks / frequency) * 1000000000ULL +
                         (ticks % frequency) * 1000000000ULL / frequency) / count;

    printf("%s: %llu ticks total; mean %llu.%03llu us\r\n",
           label, (unsigned long long)ticks,
           (unsigned long long)(ns / 1000U),
           (unsigned long long)(ns % 1000U));
}

static int predict(const u32 words[IMAGE_WORDS], u32 *digit, struct timing *timing)
{
    if ((Xil_In32(MLP_BASE + REG_STATUS) & STATUS_IDLE) == 0U)
        return 0;

    XTime t0, t1, t2, t3;

    XTime_GetTime(&t0);
    for (u32 i = 0; i < IMAGE_WORDS; ++i)
        Xil_Out32(MLP_BASE + 4U * i, words[i]);

    XTime_GetTime(&t1);
    Xil_Out32(MLP_BASE + REG_START, START_BIT);

    for (u32 i = 0; i < POLL_LIMIT; ++i) {
        if ((Xil_In32(MLP_BASE + REG_STATUS) & STATUS_DONE) != 0U) {
            XTime_GetTime(&t2);
            *digit = Xil_In32(MLP_BASE + REG_RESULT);
            XTime_GetTime(&t3);
            timing->load = t1 - t0;
            timing->start_to_done = t2 - t1;
            timing->through_result = t3 - t0;
            return *digit <= 9U;
        }
    }

    return 0;
}

int main(void)
{
    unsigned int correct = 0;
    struct timing sum = {0};
    XTime minimum = UINT64_MAX;
    XTime maximum = 0;
    XTime previous, now;

    /* Enable the Cortex-A9 global timer with prescaler zero. */
    Xil_Out32(GLOBAL_TIMER_CONTROL, 1U);

    const u32 clock_ctrl = Xil_In32(0xF8000170U);
    const u32 source = (clock_ctrl >> 4) & 0x3U;
    const u32 div0 = (clock_ctrl >> 8) & 0x3FU;
    const u32 div1 = (clock_ctrl >> 20) & 0x3FU;

    printf("FCLK_CLK0: ctrl=0x%08lX, source=%lu, dividers=%lu x %lu\r\n",
        (unsigned long)clock_ctrl, (unsigned long)source,
        (unsigned long)div0, (unsigned long)div1);

    if (source < 2U && div0 != 0U && div1 != 0U) {
        /* The project_7 initialization Tcl configures the I/O PLL at 1000 MHz. */
        printf("FCLK_CLK0 configured rate: %lu MHz\r\n",
            1000UL / ((unsigned long)div0 * div1));
    }

    XTime_GetTime(&previous);
    for (unsigned int i = 0; i < 1000U; ++i)
        XTime_GetTime(&now);
    if (now <= previous) {
        printf("FAIL: timer is not advancing\r\n");
        return 1;
    }

    printf("MLP3 base=0x%08lX; timer=%llu Hz\r\n",
           (unsigned long)MLP_BASE, (unsigned long long)(COUNTS_PER_SECOND));
    printf("Timer check PASS: %llu ticks advanced\r\n",
           (unsigned long long)(now - previous));

    printf("Testing %u images...\r\n", DATASET_COUNT);

    for (unsigned int i = 0; i < DATASET_COUNT; ++i) {
        u32 digit;
        struct timing timing;

        if (!predict(dataset_images[i], &digit, &timing)) {
            printf("Hardware test failed on image %u.\r\n", i + 1U);
            return 1;
        }

        sum.load += timing.load;
        sum.start_to_done += timing.start_to_done;
        sum.through_result += timing.through_result;
        if (timing.start_to_done < minimum)
            minimum = timing.start_to_done;
        if (timing.start_to_done > maximum)
            maximum = timing.start_to_done;

        if (digit == dataset_truth[i])
            ++correct;

        if ((i + 1U) % 500U == 0U) {
            printf("%u/%u tested, %u correct\r\n",
                   i + 1U, DATASET_COUNT, correct);
        }
    }

    unsigned int percent_x100 = 10000U * correct / DATASET_COUNT;
    printf("Accuracy: %u/%u = %u.%02u%%\r\n",
           correct, DATASET_COUNT,
           percent_x100 / 100U, percent_x100 % 100U);


    print_time("25 AXI writes", sum.load, DATASET_COUNT);
    print_time("Start to observed done (includes polling)", sum.start_to_done, DATASET_COUNT);
    print_time("Load through result read (excludes UART)", sum.through_result, DATASET_COUNT);
    printf("Start-to-done min/max ticks: %llu/%llu\r\n",
           (unsigned long long)minimum, (unsigned long long)maximum);

    return 0;
}