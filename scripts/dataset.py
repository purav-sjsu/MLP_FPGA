"""Pack normalized CSV pixels into the 25 AXI words per MLP image."""

import argparse
import csv
from pathlib import Path

folder = Path(r"C:\Users\Daniel\Pictures\MLP_FPGA\mlp")
images = []

with (folder / "input.csv").open(newline="") as f:
    for n, row in enumerate(csv.reader(f), 1):
        pixels = list(map(float, row))
        if len(pixels) != 784 or not all(0 <= p <= 1 for p in pixels):
            raise ValueError(f"Invalid image on row {n}")
        words = [0] * 25
        for i, pixel in enumerate(pixels):
            if pixel >= 0.5:
                words[i // 32] |= 1 << (i % 32)
        images.append(words)

with (folder / "truth.csv").open(newline="") as f:
    labels = [int(label) for label, in csv.reader(f)]

if len(images) != 5000 or len(labels) != len(images):
    raise ValueError("Expected exactly 5000 images and 5000 labels")
if not all(0 <= label <= 9 for label in labels):
    raise ValueError("Labels must be digits 0 through 9")

def emit(out):
    out.write("#ifndef MLP_DATASET_H\n#define MLP_DATASET_H\n")
    out.write("#include \"xil_types.h\"\n")
    out.write("#define DATASET_COUNT 5000U\n#define IMAGE_WORDS 25U\n")
    out.write("static const u32 dataset_images[DATASET_COUNT][IMAGE_WORDS] = {\n")
    for words in images:
        out.write("    {" + ", ".join(f"0x{w:08X}U" for w in words) + "},\n")
    out.write("};\nstatic const u8 dataset_truth[DATASET_COUNT] = {\n")
    for i in range(0, len(labels), 25):
        out.write("    " + ", ".join(map(str, labels[i:i + 25])) + ",\n")
    out.write("};\n#endif\n")

parser = argparse.ArgumentParser(description=__doc__)
parser.add_argument(
    "--output",
    type=Path,
    default=folder.parent / "vivado" / "dataset.h",
    help="Path for dataset.h. Use the directory containing the batch main.c.",
)
args = parser.parse_args()

with args.output.open("w", encoding="ascii", newline="\n") as header:
    emit(header)

print(f"Wrote {len(images)} images and labels to {args.output}")
