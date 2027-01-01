extends Spatial

const HEADLIGHT_MATERIAL = preload("res://Ego/SF90/Headlights_Emission_001.material")

onready var headlight_marker: Spatial = $"../Headlights"
var headlight_material: SpatialMaterial

func _ready():
    headlight_material = HEADLIGHT_MATERIAL.duplicate()
    # Both slots use the same factory headlight emitter. Keep the other surfaces on Part_33 intact.
    $Part_4.set_surface_material(0, headlight_material)
    $Part_33.set_surface_material(4, headlight_material)
    headlight_marker.connect("visibility_changed", self, "_sync_headlights")
    _sync_headlights()

func _sync_headlights():
    headlight_material.emission_enabled = headlight_marker.visible
