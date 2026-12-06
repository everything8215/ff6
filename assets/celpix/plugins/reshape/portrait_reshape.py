from celpix.core.context import PipelineContext
from celpix.core.errors import Stage
from celpix.plugins import PluginInfo

class PortraitReshapeEngine:
    info = PluginInfo(
        id="reshape.portrait-reshape",  # stable; stored in project files
        name="Portrait reshape",
        # Optional in a plugin folder, which sets the stage itself.
        stage=Stage.RESHAPE,
    )

    portrait_map = [
        0, 1, 2, 3, 8,
        16, 17, 18, 19, 9,
        4, 5, 6, 7, 10,
        20, 21, 22, 23, 11,
        13, 14, 15, 24, 12,
    ]

    def reshape(self, data: bytes, ctx: PipelineContext) -> bytes:
        output = bytearray(25 * 32)
        for i in range(25):
            offset1 = i * 32
            offset2 = self.portrait_map[i] * 32
            output[offset1:offset1 + 32] = data[offset2:offset2 + 32]
        return bytes(output)

    def unshape(self, data: bytes, ctx: PipelineContext) -> bytes:
        output = bytearray(25 * 32)
        for i in range(25):
            offset2 = i * 32
            offset1 = self.portrait_map[i] * 32
            output[offset1:offset1 + 32] = data[offset2:offset2 + 32]
        return bytes(output)


def register(registry):
    registry.register(PortraitReshapeEngine())
