#include <stdint.h>
#include <stdio.h>

#include "xil_io.h"
#include "xparameters.h"

#define MLP_BASE        XPAR_MLP_WRAPPER_0_BASEADDR
#define IMAGE_WORDS     25U

#define REG_IMAGE(n)    (4U * (n))
#define REG_CONTROL     0x64U
#define REG_STATUS      0x68U
#define REG_RESULT      0x6CU

#define CONTROL_START   0x00000001U
#define STATUS_BUSY     0x00000001U
#define STATUS_VALID    0x00000002U

/*
 * Rev.2 wrapper format: pixel 0 is bit 31 of word 0 and pixel 783 is
 * bit 16 of word 24.  Replace this table with packed binary image data
 * when the supplied image/controller file is available.
 */
static const uint32_t test_image[IMAGE_WORDS] = {
    0x00000000U, 0x00000000U, 0x00000000U, 0x00000000U,
    0x00000000U, 0x00000000U, 0x00000000U, 0x00000000U,
    0x00000000U, 0x00000000U, 0x00000000U, 0x00000000U,
    0x00000000U, 0x00000000U, 0x00000000U, 0x00000000U,
    0x00000000U, 0x00000000U, 0x00000000U, 0x00000000U,
    0x00000000U, 0x00000000U, 0x00000000U, 0x00000000U,
    0x00000000U
};

static void write_image(const uint32_t *image)
{
    uint32_t i;

    for (i = 0U; i < IMAGE_WORDS; ++i) {
        Xil_Out32(MLP_BASE + REG_IMAGE(i), image[i]);
    }
}

static int run_image(const uint32_t *image, uint32_t *prediction)
{
    uint32_t status;
    uint32_t timeout = 10000000U;

    write_image(image);
    Xil_Out32(MLP_BASE + REG_CONTROL, CONTROL_START);

    do {
        status = Xil_In32(MLP_BASE + REG_STATUS);
        if (--timeout == 0U) {
            return -1;
        }
    } while ((status & STATUS_VALID) == 0U);

    /* The result register is latched until the next accepted start. */
    *prediction = Xil_In32(MLP_BASE + REG_RESULT);
    return 0;
}

int main(void)
{
    uint32_t prediction = 0U;
    int rc;

    printf("CMPE240 Lab 6 MLP controller\r\n");
    printf("AXI base: 0x%08lX\r\n", (unsigned long)MLP_BASE);
    printf("Testing one packed 784-pixel binary image...\r\n");

    rc = run_image(test_image, &prediction);
    if (rc != 0) {
        printf("MLP timeout; status=0x%08lX\r\n",
               (unsigned long)Xil_In32(MLP_BASE + REG_STATUS));
        return 1;
    }

    printf("Prediction: %lu\r\n", (unsigned long)prediction);
    printf("Single-image controller test complete.\r\n");
    return 0;
}
