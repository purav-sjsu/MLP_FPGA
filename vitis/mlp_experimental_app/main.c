#include <stdint.h>
#include <stdio.h>
#include "xil_io.h"
#include "xparameters.h"
#include "dataset.h"
#include "xiltimer.h"

#if defined(XPAR_MLP_IP_0_BASEADDR)
#define MLP_BASE XPAR_MLP_IP_0_BASEADDR
#elif defined(XPAR_MLP_IP_0_S00_AXI_BASEADDR)
#define MLP_BASE XPAR_MLP_IP_0_S00_AXI_BASEADDR
#else
#define MLP_BASE 0x43C00000U
#endif

#define REG_START     0x64U
#define REG_STATUS    0x68U
#define REG_RESULT    0x6CU

#define START_BIT     0x01U
#define STATUS_IDLE   0x04U
#define POLL_LIMIT    1000000U

#define GLOBAL_TIMER_CONTROL 0xF8F00208U

static void ticks_to_ns(uint64_t ticks, uint64_t *time)
{
    uint64_t frequency = (uint64_t)(COUNTS_PER_SECOND);
    *time = (ticks / frequency) * 1000000000ULL +
            (ticks % frequency) * 1000000000ULL / frequency;
}

static int predict(const u32 words[IMAGE_WORDS], u32 *digit,
                   XTime *t1, XTime *t2, XTime *t3)
{
    if ((Xil_In32(MLP_BASE + REG_STATUS) & STATUS_IDLE) == 0U)
        return 0;

    XTime_GetTime(t1);
    /* The current bitstream reads slot j + 1 for pixel j. */
    u32 carry = 0U;
    for (u32 i = 0; i < IMAGE_WORDS; ++i) {
        u32 word = words[i];
        Xil_Out32(MLP_BASE + 4U * i, (word << 1) | carry);
        carry = word >> 31;
    }

    XTime_GetTime(t2);
    Xil_Out32(MLP_BASE + REG_START, START_BIT);
    int saw_busy = 0;
    for (u32 i = 0; i < POLL_LIMIT; ++i) {
        u32 status = Xil_In32(MLP_BASE + REG_STATUS);
        if ((status & STATUS_IDLE) == 0U) {
            saw_busy = 1;
        } else if (saw_busy) {
            *digit = Xil_In32(MLP_BASE + REG_RESULT);
            XTime_GetTime(t3);
            return *digit <= 9U;
        }
    }

    return 0;
}

int main(void)
{
    unsigned int correct = 0;

    printf("Testing %u images with pixel-shift compensation...\r\n", DATASET_COUNT);

    uint64_t t_copy_max = 0, t_copy_min = UINT64_MAX, t_copy_total = 0;
    uint64_t t_compute_max = 0, t_compute_min = UINT64_MAX, t_compute_total = 0;
    Xil_Out32(GLOBAL_TIMER_CONTROL, 1U);

    for (unsigned int i = 0; i < DATASET_COUNT; ++i) {
        u32 digit;
        XTime t1, t2, t3;
        uint64_t t_copy, t_compute;

        if (!predict(dataset_images[i], &digit, &t1, &t2, &t3)) {
            printf("Hardware test failed on image %u.\r\n", i + 1U);
            return 1;
        }

        if (i == 0U) {
            printf("First image timer ticks: %llu, %llu, %llu\r\n",
                   (unsigned long long)t1, (unsigned long long)t2,
                   (unsigned long long)t3);
        }
        ticks_to_ns(t2 - t1, &t_copy);
        ticks_to_ns(t3 - t2, &t_compute);
        if (t_copy < t_copy_min)    t_copy_min = t_copy;
        if (t_copy > t_copy_max)    t_copy_max = t_copy;
        t_copy_total += t_copy;
        if (t_compute < t_compute_min)    t_compute_min = t_compute;
        if (t_compute > t_compute_max)    t_compute_max = t_compute;
        t_compute_total += t_compute;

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

    printf("Copy time: max %llu ns, min %llu ns, avg %llu ns\r\n",
           (unsigned long long)t_copy_max, (unsigned long long)t_copy_min,
           (unsigned long long)(t_copy_total / DATASET_COUNT));
    printf("Compute time: max %llu ns, min %llu ns, avg %llu ns\r\n",
           (unsigned long long)t_compute_max, (unsigned long long)t_compute_min,
           (unsigned long long)(t_compute_total / DATASET_COUNT));

    return 0;
}
