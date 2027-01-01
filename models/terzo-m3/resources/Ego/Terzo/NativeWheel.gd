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

# Fit the original orange insert to the companion rim in each wheel socket.
const ORANGE_INSERT = {
    "LF": Transform(Vector3(0, 0, 0.28626233), Vector3(0, 0.28626233, 0), Vector3(-0.28626233, 0, 0), Vector3(0.06634784, -0.03016591, 0.44763356)),
    "RF": Transform(Vector3(0, 0, 0.28626233), Vector3(0, 0.28626233, 0), Vector3(-0.28626233, 0, 0), Vector3(0.06634772, -0.03016591, 0.45194121)),
    "LR": Transform(Vector3(0, 0, 0.42655616), Vector3(0, 0.30816717, 0), Vector3(-0.30816717, 0, 0), Vector3(0.07142497, -0.03247398, 0.66806886)),
    "RR": Transform(Vector3(0, 0, 0.40911460), Vector3(0, 0.30816717, 0), Vector3(-0.30816717, 0, 0), Vector3(0.07142472, -0.03247398, 0.64496408)),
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
        var hub = $HubRear if rear else $HubFront
        hub.mesh = RIM[corner]
        hub.get_node("Rim").mesh = RIM[corner]
        var accent = hub.get_node("OrangeAccent")
        accent.transform = ORANGE_INSERT[corner]
        accent.visible = true
        $HubFront.visible = not rear
        $HubRear.visible = rear
        return
