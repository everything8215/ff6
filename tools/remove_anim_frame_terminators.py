#!/usr/bin/env python3

import os
import sys


def process_anim_frame(path):

    try:
        # Skip files smaller than 2 bytes
        file_size = os.path.getsize(path)
        if file_size < 2:
            return

        # Check the final two bytes
        with open(path, 'rb') as f:
            f.seek(-2, os.SEEK_END)
            last_two = f.read(2)

        if last_two == b'\xff\xff':
            # print(f'Removing animation frame terminator: {path}')

            # Truncate the file by 2 bytes
            with open(path, 'r+b') as f:
                f.truncate(file_size - 2)

    except (OSError, PermissionError) as e:
        print(f'Error processing {path}: {e}', file=sys.stderr)


if __name__ == '__main__':

    for root, _, files in os.walk('assets/data/btlgfx/attack_anim_frames'):
        for filename in files:
            path = os.path.join(root, filename)
            process_anim_frame(path)
