#!/usr/bin/env python3
# SPDX-License-Identifier: Apache-2.0
"""Extract the appended-DTB kernel (zImage-dtb) from an SH-02J boot or recovery image."""

from __future__ import annotations

import argparse
import hashlib
import struct
import sys
from pathlib import Path

ANDROID_MAGIC = b"ANDROID!"


def extract_kernel(image_path: Path, output_path: Path) -> str:
    data = image_path.read_bytes()
    if len(data) < 40 or data[:8] != ANDROID_MAGIC:
        raise SystemExit(f"Not an Android boot/recovery image: {image_path}")

    kernel_size = struct.unpack_from("<I", data, 8)[0]
    page_size = struct.unpack_from("<I", data, 36)[0]
    if kernel_size == 0 or page_size == 0 or page_size + kernel_size > len(data):
        raise SystemExit(
            f"Invalid header in {image_path}: page_size={page_size}, kernel_size={kernel_size}"
        )

    kernel = data[page_size : page_size + kernel_size]
    output_path.parent.mkdir(parents=True, exist_ok=True)
    output_path.write_bytes(kernel)
    return hashlib.sha256(kernel).hexdigest()


def main() -> int:
    device_dir = Path(__file__).resolve().parent
    parser = argparse.ArgumentParser(
        description="Extract prebuilt/kernel from a stock SH-02J recovery.img or boot.img."
    )
    parser.add_argument("image", type=Path, help="Path to stock recovery.img or boot.img")
    parser.add_argument(
        "-o",
        "--output",
        type=Path,
        default=device_dir / "prebuilt" / "kernel",
        help="Destination kernel path (default: prebuilt/kernel)",
    )
    args = parser.parse_args()
    digest = extract_kernel(args.image, args.output)
    print(f"Wrote {args.output} ({args.output.stat().st_size} bytes, sha256={digest})")
    return 0


if __name__ == "__main__":
    sys.exit(main())
