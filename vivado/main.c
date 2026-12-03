#include <stdio.h>
#include "xil_io.h"
#include "xparameters.h"
#include "dataset.h"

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
#define STATUS_DONE   0x01U
#define STATUS_IDLE   0x02U
#define POLL_LIMIT    1000000U

static int predict(const u32 words[IMAGE_WORDS], u32 *digit)
{
    if ((Xil_In32(MLP_BASE + REG_STATUS) & STATUS_IDLE) == 0U)
        return 0;

    for (u32 i = 0; i < IMAGE_WORDS; ++i)
        Xil_Out32(MLP_BASE + 4U * i, words[i]);

    Xil_Out32(MLP_BASE + REG_START, START_BIT);

    for (u32 i = 0; i < POLL_LIMIT; ++i) {
        if ((Xil_In32(MLP_BASE + REG_STATUS) & STATUS_DONE) != 0U) {
            *digit = Xil_In32(MLP_BASE + REG_RESULT);
            return *digit <= 9U;
        }
    }

    return 0;
}

int main(void)
{
    unsigned int correct = 0;

    printf("Testing %u images...\r\n", DATASET_COUNT);

    for (unsigned int i = 0; i < DATASET_COUNT; ++i) {
        u32 digit;

        if (!predict(dataset_images[i], &digit)) {
            printf("Hardware test failed on image %u.\r\n", i + 1U);
            return 1;
        }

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

    return 0;
}