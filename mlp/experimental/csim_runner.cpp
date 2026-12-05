#include "mlp.h"

#include <cstdio>
#include <fstream>

int main(int argc, char **argv)
{
    constexpr unsigned int image_count = 5000;

    if (argc != 1 && argc != 3) {
        std::fprintf(stderr, "Usage: %s [input_int.csv truth.csv]\n", argv[0]);
        return 1;
    }

    const char *pixels_path = argc == 3 ? argv[1] : "input_int.csv";
    const char *labels_path = argc == 3 ? argv[2] : "truth.csv";
    std::ifstream pixels(pixels_path);
    std::ifstream labels(labels_path);
    if (!pixels || !labels) {
        std::fprintf(stderr, "Could not open inputs: %s, %s\n", pixels_path, labels_path);
        return 1;
    }

    unsigned int correct = 0;
    unsigned int invalid = 0;
    for (unsigned int i = 0; i < image_count; ++i) {
        inp_arg image[IN_DIM];
        for (inp_arg &value : image) {
            int pixel;
            if (!(pixels >> pixel) || pixel < 0 || pixel > 255) {
                std::fprintf(stderr, "Missing or invalid pixel in image %u\n", i + 1);
                return 1;
            }
            value = pixel >> 7;
        }

        int expected;
        if (!(labels >> expected) || expected < 0 || expected >= OUT_DIM) {
            std::fprintf(stderr, "Missing or invalid label for image %u\n", i + 1);
            return 1;
        }

        int predicted;
        MLP(image, &predicted);
        correct += predicted == expected;
        invalid += predicted < 0 || predicted >= OUT_DIM;
    }

    pixels >> std::ws;
    labels >> std::ws;
    if (!pixels.eof() || !labels.eof()) {
        std::fprintf(stderr, "Expected exactly %u images and labels\n", image_count);
        return 1;
    }

    std::printf("Accuracy: %u/%u = %.2f%%\n",
                correct, image_count, 100.0 * correct / image_count);
    std::printf("Invalid predictions: %u\n", invalid);
    return invalid == 0 ? 0 : 1;
}
