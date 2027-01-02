extends Spatial

const SPILL_SHADER = preload("res://Ego/Terzo/GroundSpill.shader")
const WHITE = Color(0.76, 0.90, 1.0)
const RED = Color(1.0, 0.085, 0.10)
const AMBER = Color(1.0, 0.55, 0.055)

var headlights = []
var tail = []
var reverse = []
var signals = {}

func _ready():
    # In the model's coordinates +X is forward and negative Z is the left side.
    headlights = [
        build_patch("HeadlightLeft", Vector3(3.84, 0.017, -0.64), Vector2(3.46, 1.35), WHITE, 1.0, Vector3(0.37, 0.91, -0.16), 1),
        build_patch("HeadlightRight", Vector3(3.84, 0.017, 0.64), Vector2(3.46, 1.35), WHITE, 1.0, Vector3(0.37, 0.91, 0.16), 1),
    ]
    tail = [
        build_patch("TailLeft", Vector3(-2.93, 0.016, -0.61), Vector2(1.55, 1.04), RED, -1.0, Vector3(0.46, 0.78, -0.12), 0),
        build_patch("TailRight", Vector3(-2.93, 0.016, 0.61), Vector2(1.55, 1.04), RED, -1.0, Vector3(0.46, 0.78, 0.12), 0),
    ]
    reverse = [
        build_patch("ReverseLeft", Vector3(-2.90, 0.019, -0.25), Vector2(1.57, 0.58), WHITE, -1.0, Vector3(0.40, 0.90, -0.05), 2),
        build_patch("ReverseRight", Vector3(-2.90, 0.019, 0.25), Vector2(1.57, 0.58), WHITE, -1.0, Vector3(0.40, 0.90, 0.05), 2),
    ]
    signals = {
        "LF": build_patch("SignalLeftFront", Vector3(2.31, 0.020, -0.92), Vector2(0.91, 0.70), AMBER, 1.0, Vector3(0.47, 0.78, -0.16), 3),
        "RF": build_patch("SignalRightFront", Vector3(2.31, 0.020, 0.92), Vector2(0.91, 0.70), AMBER, 1.0, Vector3(0.47, 0.78, 0.16), 3),
        "LR": build_patch("SignalLeftRear", Vector3(-2.59, 0.020, -0.96), Vector2(0.81, 0.70), AMBER, -1.0, Vector3(0.46, 0.74, -0.14), 3),
        "RR": build_patch("SignalRightRear", Vector3(-2.59, 0.020, 0.96), Vector2(0.81, 0.70), AMBER, -1.0, Vector3(0.46, 0.74, 0.14), 3),
    }

func set_states(headlights_on, tail_on, brake_on, reversing, turn):
    set_patches(headlights, 0.61 if headlights_on else 0.0)
    set_patches(tail, 0.46 if brake_on else (0.20 if tail_on else 0.0))
    set_patches(reverse, 0.57 if reversing else 0.0)
    for corner in signals:
        set_patch(signals[corner], 0.54 if turn[corner] else 0.0)

func set_patches(group, strength):
    for patch in group:
        set_patch(patch, strength)

func set_patch(patch, strength):
    patch.visible = strength > 0.0
    if patch.visible:
        patch.material_override.set_shader_param("strength", strength)

func build_patch(name, position, size, color, travel, shape, priority):
    var plane = PlaneMesh.new()
    plane.size = size
    var material = ShaderMaterial.new()
    material.shader = SPILL_SHADER
    material.render_priority = priority
    material.set_shader_param("tint", color)
    material.set_shader_param("travel", travel)
    material.set_shader_param("opening", shape.x)
    material.set_shader_param("spread", shape.y)
    material.set_shader_param("divergence", shape.z)
    var patch = MeshInstance.new()
    patch.name = name
    patch.mesh = plane
    patch.material_override = material
    patch.cast_shadow = GeometryInstance.SHADOW_CASTING_SETTING_OFF
    patch.translation = position
    patch.visible = false
    add_child(patch)
    return patch
