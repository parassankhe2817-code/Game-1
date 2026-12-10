import csv
import json
import numpy as np
from PIL import Image

def build_level_from_assets(csv_path, tileset_path, schema_json_path, output_png):
    with open(csv_path, "r") as f:
        grid = np.array([[int(v) for v in row] for row in csv.reader(f)], dtype=np.int32)
    with open(schema_json_path, "r") as f:
        schema = json.load(f)

    tileset = Image.open(tileset_path).convert("RGBA")
    tile_sz = schema["grid_dimensions"]["tile_size_px"]
    cols_in_sheet = tileset.width // tile_sz
    h, w = grid.shape

    canvas = Image.new("RGBA", (w * tile_sz, h * tile_sz), (14, 22, 34, 255))

    def get_tile(tid):
        tx = (tid % cols_in_sheet) * tile_sz
        ty = (tid // cols_in_sheet) * tile_sz
        return tileset.crop((tx, ty, tx + tile_sz, ty + tile_sz))

    for r in range(h):
        for c in range(w):
            tid = int(grid[r, c])
            if tid != 2 and tid > 0:
                canvas.paste(get_tile(2), (c * tile_sz, r * tile_sz))
            canvas.paste(get_tile(tid), (c * tile_sz, r * tile_sz), get_tile(tid))

    ents = schema["entities"]
    canvas.paste(get_tile(16), (ents["start"]["x"] * tile_sz, ents["start"]["y"] * tile_sz), get_tile(16))
    for k in ents["keys"]:
        canvas.paste(get_tile(17), (k["x"] * tile_sz, k["y"] * tile_sz), get_tile(17))
    for b in ents["bosses"]:
        tid = 20 if b["is_final"] else 19
        canvas.paste(get_tile(tid), (b["x"] * tile_sz, b["y"] * tile_sz), get_tile(tid))
    for cp in ents["checkpoints"]:
        canvas.paste(get_tile(21), (cp["x"] * tile_sz, cp["y"] * tile_sz), get_tile(21))
    for wp in ents["warps"]:
        canvas.paste(get_tile(22), (wp["x"] * tile_sz, wp["y"] * tile_sz), get_tile(22))

    canvas.save(output_png)
    print(f"Reconstructed 2D game map saved to {output_png} ({canvas.size})")

if __name__ == "__main__":
    build_level_from_assets(
        "data/map_grid.csv",
        "assets/tileset/frost_citadel_tileset_16x16.png",
        "data/map_schema.json",
        "preview/reconstructed_map_preview.png",
    )
