; Dremel 3D20 + Marlin 2 end G-code for PrusaSlicer
G1 E-1 F1500                          ; short retract (long ones can jam an all-metal hotend)
M104 S0                               ; nozzle heater off
M107                                  ; part fan off
G1 Z{min(max_layer_z + 10, 140)} F800 ; lower the bed away from the part
G28 X Y                               ; park at the back right
M84                                   ; motors off
