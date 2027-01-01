extends Spatial

const TIRE = {
    "LF": preload("res://Ego/Terzo/NativeTire_LF.mesh"),
    "LR": preload("res://Ego/Terzo/NativeTire_LR.mesh"),
    "RF": preload("res://Ego/Terzo/NativeTire_RF.mesh"),
    "RR": preload("res://Ego/Terzo/NativeTire_RR.mesh"),
}
const RIM = {
    "LF": preload("res://Ego/Terzo/NativeRim_LF.mesh"),
    "LR": preload("res://Ego/Terzo/NativeRim_LR.mesh"),
    "RF": preload("res://Ego/Terzo/NativeRim_RF.mesh"),
    "RR": preload("res://Ego/Terzo/NativeRim_RR.mesh"),
}

func _ready():
    var socket = get_parent()
    if socket == null:
        return
    for corner in TIRE:
        if not corner in socket.name:
            continue
        var rear = corner == "LR" or corner == "RR"
        $Wheel.mesh = TIRE[corner]
        if rear:
            $HubRear.mesh = RIM[corner]
        else:
            $HubFront.mesh = RIM[corner]
        $HubFront.visible = not rear
        $HubRear.visible = rear
        return
