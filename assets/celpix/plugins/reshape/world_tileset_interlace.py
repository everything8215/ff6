from celpix.core.context import PipelineContext
from celpix.core.errors import Stage
from celpix.plugins import PluginInfo

def interlace(data: bytes, word_size: int, layers: int, stride: int) -> bytes:
    block_size = word_size * layers * stride
    assert len(data) % block_size == 0

    result = bytearray()

    for block_start in range(0, len(data), block_size):
        # Split the block into `stride` layers.
        layer_data = [
            data[block_start + i : block_start + i + word_size * layers]
            for i in range(0, block_size, word_size * layers)
        ]

        # Split each layer into words.
        words = [
            [
                layer[i : i + word_size]
                for i in range(0, word_size * layers, word_size)
            ]
            for layer in layer_data
        ]

        # Interleave corresponding words from each layer.
        for word_group in zip(*words):
            result.extend(b"".join(word_group))

    return bytes(result[0:len(data)])


class WorldTilesetReshapeEngine:
    info = PluginInfo(
        id="reshape.world-tileset-reshape",  # stable; stored in project files
        name="World Map tileset interlace",
        # Optional in a plugin folder, which sets the stage itself.
        stage=Stage.RESHAPE,
    )

    def reshape(self, data: bytes, ctx: PipelineContext) -> bytes:
        return interlace(data, 2, 2, 16)

    def unshape(self, data: bytes, ctx: PipelineContext) -> bytes:
        return interlace(data, 2, 16, 2)


def register(registry):
    registry.register(WorldTilesetReshapeEngine())
