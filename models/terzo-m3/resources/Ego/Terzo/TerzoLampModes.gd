extends Spatial

const TRUNK = "Trunk_Bracket_Main_Spatial/Trunk_Spatial/"
const TURN_INPUTS = {
    "LF": ["Left_Turn_Signal", "Left_Turn_Signal_GLOBAL"],
    "RF": ["Right_Turn_Signal", "Right_Turn_Signal_GLOBAL"],
    "LR": ["Left_Turn_Signal", "Left_Turn_Signal_Rear_GLOBAL", "Left_Turn_Signal_Rear_ECE"],
    "RR": ["Right_Turn_Signal", "Right_Turn_Signal_Rear_GLOBAL", "Right_Turn_Signal_Rear_ECE"],
}
const HEAD_INPUTS = ["Headlights", "Headlights_GLOBAL"]
const DRL_INPUTS = ["DRL", "DRL_GLOBAL"]
const REAR_INPUTS = ["Headlights_Rear", "Headlights_Rear_GLOBAL", TRUNK + "Headlights_Trunk", TRUNK + "Headlights_Trunk_GLOBAL"]
const REVERSE_INPUTS = [TRUNK + "Reverse_Lights_Left", TRUNK + "Reverse_Lights_Right", TRUNK + "F1_Reverse_GLOBAL"]
const BRAKE_INPUTS = [
    "Brake_Lights_Left", "Brake_Lights_Right", "Brake_Lights_GLOBAL",
    "Brake_Lights_Left_ECE", "Brake_Lights_Right_ECE", "Brake_Lights_Center_GLOBAL",
]
const MAIN_LAMP = preload("res://Ego/Terzo/reverse_on_Lumire_blanche.material")
const UNLIT_LAMP = preload("res://Ego/Terzo/reverse_off_Lumire_blanche.material")
const GROUND_SPILL = preload("res://Ego/Terzo/GroundSpill.gd")

onready var car = get_parent()
onready var headlamps = car.get_node("TerzoHeadlamps")
onready var reverse_lamps = car.get_node("TerzoReverseLights")
onready var rear_lamps = car.get_node("TerzoRearLamps")
onready var ground_spill = GROUND_SPILL.new()
var daytime_lamp = SpatialMaterial.new()
var amber_lamp = SpatialMaterial.new()

func _ready():
    daytime_lamp.flags_unshaded = true
    daytime_lamp.albedo_color = Color(0.56, 0.75, 0.81)
    amber_lamp.flags_unshaded = true
    amber_lamp.albedo_color = Color(1.0, 0.49, 0.013)
    ground_spill.name = "GroundSpill"
    add_child(ground_spill)
    var inputs = HEAD_INPUTS + DRL_INPUTS + REAR_INPUTS + REVERSE_INPUTS + BRAKE_INPUTS + ["Brake_Lights_Center"]
    for corner in TURN_INPUTS:
        for path in TURN_INPUTS[corner]:
            if not path in inputs:
                inputs.append(path)
    for path in inputs:
        car.get_node(path).connect("visibility_changed", self, "_update_lamps")
    _update_lamps()

func _any_active(paths):
    for path in paths:
        if car.get_node(path).visible:
            return true
    return false

func _update_lamps():
    var headlights = _any_active(HEAD_INPUTS)
    var main_lens = UNLIT_LAMP
    if headlights:
        main_lens = MAIN_LAMP
    elif _any_active(DRL_INPUTS):
        main_lens = daytime_lamp
    var turn = {}
    for corner in TURN_INPUTS:
        turn[corner] = _any_active(TURN_INPUTS[corner])
    headlamps.get_node("Left").material_override = amber_lamp if turn["LF"] else main_lens
    headlamps.get_node("Right").material_override = amber_lamp if turn["RF"] else main_lens

    var reversing = _any_active(REVERSE_INPUTS)
    var tail_on = headlights or _any_active(REAR_INPUTS)
    var central_brake = car.get_node("Brake_Lights_Center").visible
    var alternate_brake = _any_active(BRAKE_INPUTS)
    reverse_lamps.get_node("OnLights").visible = reversing
    reverse_lamps.get_node("OffLights").visible = not reversing
    rear_lamps.get_node("Running").visible = tail_on
    rear_lamps.get_node("LeftTurn").visible = turn["LR"]
    rear_lamps.get_node("RightTurn").visible = turn["RR"]
    $BrakeFallback.visible = not central_brake and alternate_brake
    ground_spill.set_states(headlights, tail_on, central_brake or alternate_brake, reversing, turn)
