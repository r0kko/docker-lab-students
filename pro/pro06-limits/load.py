import argparse
from time import monotonic

parser = argparse.ArgumentParser()
parser.add_argument("mode", choices=("cpu", "memory"))
parser.add_argument("--seconds", type=int, default=20)
args = parser.parse_args()
deadline = monotonic() + args.seconds

if args.mode == "cpu":
    while monotonic() < deadline:
        pass
else:
    blocks = []
    while monotonic() < deadline:
        block = bytearray(8 * 1024 * 1024)
        for offset in range(0, len(block), 4096):
            block[offset] = 1
        blocks.append(block)
