from celpix.core.context import PipelineContext, KEY_INPUTS
from celpix.core.errors import Stage
from celpix.plugins import PluginInfo

class SplitNibblesCompressionEngine:
    info = PluginInfo(
        id="compression.split-nibbles",  # stable; stored in project files
        name="Split nibbles",
        # Optional in a plugin folder, which sets the stage itself.
        stage=Stage.COMPRESSION,
    )


    def decompress(self, data: bytes, ctx: PipelineContext) -> bytes:
        result = bytearray()
        for b in data:
            high = b >> 4
            low = b & 0x0F
            # if big_endian:
            # result.extend((high, low))
            # else:
            result.extend((low, high))
        return bytes(result)

    def compress(self, data: bytes, ctx: PipelineContext) -> bytes:
        result = bytearray()
        for i in range(0, len(data), 2):
            n1 = data[i] & 0x0F      # Trims high bits automatically
            n2 = data[i+1] & 0x0F    # Trims high bits automatically

            # if big_endian:
            # result.append((n1 << 4) | n2)
            # else:
            result.append((n2 << 4) | n1)
        return bytes(result)

def register(registry):
    registry.register(SplitNibblesCompressionEngine())
