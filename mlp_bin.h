/*
 * One-bit image interface shared by the HLS testbench (C++) and the ARM
 * application (C), so both binarize and pack images identically.
 *
 *   - pixel (0..255) -> 1 if pixel >= PIXEL_THRESHOLD, else 0
 *   - pixel j goes to word j / 32, bit j % 32 (bit 0 = LSB)
 *   - 784 pixels -> 25 x 32-bit AXI-Lite words (last word uses 16 bits)
 *
 * Keep PIXEL_THRESHOLD fixed across all design points (precision study).
 */
#ifndef MLP_BIN_H
#define MLP_BIN_H

#include <stdint.h>

#define IMG_PIXELS      784
#define IMG_WORDS       25      /* ceil(784 / 32) */
#define PIXEL_THRESHOLD 128     /* on the 0..255 scale, i.e. grayscale >= ~0.5 */

static inline void pack_image(const uint8_t pix[IMG_PIXELS], uint32_t words[IMG_WORDS])
{
	for (int w = 0; w < IMG_WORDS; w++)
		words[w] = 0;
	for (int j = 0; j < IMG_PIXELS; j++)
		if (pix[j] >= PIXEL_THRESHOLD)
			words[j / 32] |= (uint32_t)1 << (j % 32);
}

#endif /* MLP_BIN_H */
