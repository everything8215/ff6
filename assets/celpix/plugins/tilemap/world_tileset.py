from celpix.plugins import InputKind, InputSpec, FormatInfo
from celpix.core.context import KEY_INPUTS
from celpix.core.tilemap import Cell

_INDEX_BITS = 8
_PALETTE_BITS = 3


class WorldTilesetCell:

    # `id` is stable and stored in project files; `name` is shown in the picker.
    # No `declares`: a plain grid of tile references is the default.
    info = FormatInfo(
        id="format.tilemap.world-tileset",
        name="World map tileset",
        inputs=(
            InputSpec(
                "table",  # key
                "Tile palette table",  # label shown in the Inputs window
                InputKind.REGION,
                # Element size in bytes. A bound length must be a multiple of
                # it, and the UI counts the region in `unit`s.
                stride=1,
                unit="tile",
                # Qt does not wrap tooltips: break lines at about 60 characters.
                tooltip=(
                    "Palette row to use for each tile"
                ),
            ),
        ),
    )

    def decode(self, data, ctx):
        """bytes -> list[Cell]. A trailing partial cell is dropped."""
        inputs = ctx.get(KEY_INPUTS) or {}
        # color_offset = inputs["table"]
        color_offset = bytes(n for byte in inputs["table"] for n in (byte & 0x0F, byte >> 4))

        size = self.bytes_per_cell()
        cells = []
        for at in range(0, len(data) - size + 1, size):
            tile_index = data[at]
            cells.append(
                Cell(
                    index=tile_index,
                    palette_row=color_offset[tile_index],
                )
            )
        return cells

    def encode(self, cells, ctx):
        return bytes([cell.index for cell in cells])

    def bytes_per_cell(self):
        return 1

    def cell_tiles(self):
        return (1, 1)

    def index_limit(self):
        return (1 << _INDEX_BITS) - 1

    def palette_row_limit(self):
        return (1 << _PALETTE_BITS) - 1

    def has_palette_rows(self):
        return True

    def transform_cell(self, cell, op):
        return None

    def settle_cells(self, cells: list[Cell], params: dict[str, Any]) -> list[Cell]:
        # color_offset = inputs["table"]
        color_offset = bytes(n for byte in params["table"] for n in (byte & 0x0F, byte >> 4))
        out = list(cells)
        for at, cell in enumerate(cells):
            out[at] = Cell(index=cell.index, palette_row=color_offset[cell.index])
        return out

    def cell_fields(self):
        # Keys are Cell attribute names; values are each field's highest value.
        return {
            "index": (1 << _INDEX_BITS) - 1,
            "palette_row": (1 << _PALETTE_BITS) - 1,
        }


def register(registry):
    registry.register_format(WorldTilesetCell())
