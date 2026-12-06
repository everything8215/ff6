from celpix.core.errors import Stage
from celpix.plugins import PluginInfo
from celpix.core.context import (
    KEY_COMPRESSED_SIZE,
    KEY_DECOMPRESS_COMPLETE,
    PipelineContext,
)

class Expand2bppCompressionEngine:
    info = PluginInfo(
        id="compression.expand_2bpp",  # stable; stored in project files
        name="Expand 2bpp -> 4bpp",
        # Optional in a plugin folder, which sets the stage itself.
        stage=Stage.COMPRESSION,
    )


    def decompress(self, data: bytes, ctx: PipelineContext) -> bytes:
        output = bytearray()
        for i in range(0, len(data), 16):
            output += data[i:i+16]
            output += b'\x00' * 16
        ctx.set(KEY_COMPRESSED_SIZE, len(data))
        ctx.set(KEY_DECOMPRESS_COMPLETE, True)

        return bytes(output)

    def compress(self, data: bytes, ctx: PipelineContext) -> bytes:
        output = bytearray()
        for i in range(0, len(data), 32):
            output += data[i:i+16]
        ctx.set(KEY_COMPRESSED_SIZE, len(output))

        return bytes(output)

def register(registry):
    registry.register(Expand2bppCompressionEngine())
