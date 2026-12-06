from celpix.plugins import InputKind, InputSpec, FormatInfo
from celpix.core.context import KEY_INPUTS
from celpix.core.tilemap import Cell

_INDEX_BITS = 8
_PALETTE_BITS = 4


class WorldPaletteAssignCell:

    # `id` is stable and stored in project files; `name` is shown in the picker.
    # No `declares`: a plain grid of tile references is the default.
    info = FormatInfo(
        id="format.tilemap.world-pal-assign",
        name="World map palette rows",
    )

    def decode(self, data, ctx):
        """bytes -> list[Cell]. A trailing partial cell is dropped."""
        size = self.bytes_per_cell()
        cells = []
        for at in range(0, len(data) - size + 1, size):
            cells.append(
                Cell(
                    index=at,
                    palette_row=data[at],
                )
            )
        return cells

    def encode(self, cells, ctx):
        return bytes([(cell.palette_row) for cell in cells])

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

    def settle_cells(self, cells: list[Cell]) -> list[Cell]:
        out = list(cells)
        for at, cell in enumerate(cells):
            out[at] = Cell(index=at, palette_row=cell.palette_row)
        return out

    def cell_fields(self):
        # Keys are Cell attribute names; values are each field's highest value.
        return {
            "index": (1 << _INDEX_BITS) - 1,
            "palette_row": (1 << _PALETTE_BITS) - 1,
        }


def register(registry):
    registry.register_format(WorldPaletteAssignCell())
