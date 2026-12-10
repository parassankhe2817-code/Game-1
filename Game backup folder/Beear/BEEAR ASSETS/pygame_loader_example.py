import pygame

def load_sprite_strip(path, frame_count):
    sheet = pygame.image.load(path).convert_alpha()
    fw = sheet.get_width() // frame_count
    fh = sheet.get_height()
    return [sheet.subsurface((i * fw, 0, fw, fh)) for i in range(frame_count)]

# Example usage in Pygame:
# walk_right = load_sprite_strip("scaled_50pct/spritesheets/walk_right_sheet.png", 8)
# idle_right = load_sprite_strip("scaled_50pct/spritesheets/idle_right_sheet.png", 6)
