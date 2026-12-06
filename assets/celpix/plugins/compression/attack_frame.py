from celpix.core.errors import Stage
from celpix.plugins import PluginInfo
from celpix.core.context import (
    KEY_COMPRESSED_SIZE,
    KEY_DECOMPRESS_COMPLETE,
    PipelineContext,
)

class AttackFrameCompressionEngine:
    info = PluginInfo(
        id="compression.attack-frame",  # stable; stored in project files
        name="Attack frame",
        # Optional in a plugin folder, which sets the stage itself.
        stage=Stage.COMPRESSION,
    )


    def decompress(self, data: bytes, ctx: PipelineContext) -> bytes:
        # start with a 16x16 tileset filled with 0x3F
        output = bytearray(b'\x3F' * 256)
        for i in range(0, len(data), 2):
            # first byte defines (x,y) position for this tile
            x_pos = data[i] >> 4
            y_pos = data[i] & 0x0F
            # second byte defines tile index and v/h flip
            output[x_pos + y_pos * 16] = data[i + 1]
        ctx.set(KEY_COMPRESSED_SIZE, len(data))
        ctx.set(KEY_DECOMPRESS_COMPLETE, True)
        return bytes(output)

    def compress(self, data: bytes, ctx: PipelineContext) -> bytes:
        output = bytearray()
        for i in range(256):
            # skip tiles greater than 0x2F (consider these to blank)
            if (data[i] & 0x3F) > 0x2F:
                continue
            # for other tiles, encode the (x,y position)
            x_pos = i % 16
            y_pos = i // 16
            output.append(y_pos | (x_pos << 4))
            # then encode the tile index and v/h flip
            output.append(data[i])
        ctx.set(KEY_COMPRESSED_SIZE, len(output))
        return bytes([0])


def register(registry):
    registry.register(AttackFrameCompressionEngine())
