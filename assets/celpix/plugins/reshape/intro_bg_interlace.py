from celpix.core.context import PipelineContext
from celpix.core.errors import Stage
from celpix.plugins import PluginInfo


class IntroReshapeEngine:
    info = PluginInfo(
        id="reshape.intro-reshape",  # stable; stored in project files
        name="Intro background reshape",
        # Optional in a plugin folder, which sets the stage itself.
        stage=Stage.RESHAPE,
    )

    def reshape(self, data: bytes, ctx: PipelineContext) -> bytes:
        screens = [data[i:i + 2048] for i in range(0, 2048 * 3, 2048)]
        return screens[0] + screens[2] + screens[1]

    def unshape(self, data: bytes, ctx: PipelineContext) -> bytes:
        screens = [data[i:i + 2048] for i in range[0, 2048 * 3, 2048]]
        return screens[0] + screens[2] + screens[1]


def register(registry):
    registry.register(IntroReshapeEngine())
