from celpix.core.context import PipelineContext
from celpix.core.errors import Stage
from celpix.plugins import PluginInfo

_VRAM_SIZE = 0x0200

class AttackTilesCompressionEngine:
    info = PluginInfo(
        id="compression.attack-tiles",  # stable; stored in project files
        name="Attack tiles",
        # Optional in a plugin folder, which sets the stage itself.
        stage=Stage.COMPRESSION,
    )


    def decompress(self, data: bytes, ctx: PipelineContext) -> bytes:
        """Pad data with the 16-bit value 0x3FFF to the specified byte length."""
        if len(data) > _VRAM_SIZE:
            raise ValueError("data is already longer than the specified length")
        if len(data) % 2 != 0:
            raise ValueError("data and length must have even lengths")

        padding = (_VRAM_SIZE - len(data)) // 2
        return data + b"\xff\x3f" * padding

    def compress(self, data: bytes, ctx: PipelineContext) -> bytes:
        """Trim trailing 16-bit 0x3FFF values from data."""
        if len(data) % 2 != 0:
            raise ValueError("data must have an even length")

        while len(data) >= 2 and data[-2:] == b"\xff\x3f":
            data = data[:-2]

        return data


def register(registry):
    registry.register(AttackTilesCompressionEngine())
