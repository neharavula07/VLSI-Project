load dom_c1
snap lambda
box -24 161 160 238
paint nwell
box -24 -3 160 161
paint pwell
box 0 10 12 60
paint ndiff
box 30 86 80 104
paint ndiff
box 94 86 144 104
paint ndiff
box 30 120 42 145
paint ndiff
box 30 167 50 217
paint pdiff
box 56 167 70 170
paint pdiff
box 5 7 7 63
paint poly
box 5 60 7 68
paint poly
box 1 64 5 68
paint poly
box 23 97 83 99
paint poly
box 19 95 23 99
paint poly
box 91 97 148 99
paint poly
box 148 97 152 101
paint poly
box 87 91 147 93
paint poly
box 83 89 87 93
paint poly
box 35 117 37 148
paint poly
box 35 164 37 220
paint poly
box 43 164 45 220
paint poly
box 35 145 37 167
paint poly
box 37 149 41 153
paint poly
box 43 217 45 224
paint poly
box 45 220 49 224
paint poly
box 61 159 65 173
paint poly
box 61 159 65 163
paint poly
box -24 0 160 6
paint m1
box -24 229 160 235
paint m1
box 0 10 4 60
paint m1
box 8 10 12 60
paint m1
box 0 0 4 11
paint m1
box 1 64 5 68
paint m1
box 0 68 5 69
paint m1
box 0 69 5 74
paint m1
box 8 10 12 80
paint m1
box 8 80 13 85
paint m1
box -10 0 -6 116
paint m1
box 30 100 80 104
paint m1
box 30 86 80 90
paint m1
box 50 80 55 87
paint m1
box 50 80 55 85
paint m1
box 94 100 144 104
paint m1
box 94 86 144 90
paint m1
box 114 80 119 87
paint m1
box 114 80 119 85
paint m1
box 30 102 144 106
paint m1
box 19 95 23 99
paint m1
box 19 58 23 95
paint m1
box 148 97 152 101
paint m1
box 148 58 152 97
paint m1
box 83 89 87 93
paint m1
box 83 58 87 89
paint m1
box -10 110 42 116
paint m1
box 30 120 34 145
paint m1
box 38 120 42 145
paint m1
box 38 110 42 121
paint m1
box 30 167 34 217
paint m1
box 38 167 42 217
paint m1
box 46 167 50 217
paint m1
box 38 216 42 235
paint m1
box 37 149 41 153
paint m1
box 41 149 46 153
paint m1
box 46 102 50 217
paint m1
box 30 120 34 217
paint m1
box 45 220 49 224
paint m1
box 45 220 51 224
paint m1
box 50 220 55 225
paint m1
box 56 167 60 171
paint m1
box 66 167 70 235
paint m1
box 61 159 65 163
paint m1
box 50 167 56 171
paint m1
box 61 157 65 159
paint m1
box 61 152 66 157
paint m1
box 29 152 34 157
paint m1
box 0 69 5 74
paint m2
box -20 69 5 74
paint m2
box 8 80 13 85
paint m2
box -20 69 -15 225
paint m2
box 8 80 144 85
paint m2
box 50 80 55 85
paint m2
box 114 80 119 85
paint m2
box 50 220 55 225
paint m2
box -20 220 55 225
paint m2
box 61 152 66 157
paint m2
box 29 152 34 157
paint m2
box 29 152 66 157
paint m2
box 0 10 4 60
paint ndc
box 8 10 12 60
paint ndc
box 30 100 80 104
paint ndc
box 30 86 80 90
paint ndc
box 94 100 144 104
paint ndc
box 94 86 144 90
paint ndc
box 30 120 34 145
paint ndc
box 38 120 42 145
paint ndc
box 30 167 34 217
paint pdc
box 38 167 42 217
paint pdc
box 46 167 50 217
paint pdc
box 56 167 60 171
paint pdc
box 66 167 70 171
paint pdc
box 1 64 5 68
paint pc
box 19 95 23 99
paint pc
box 148 97 152 101
paint pc
box 83 89 87 93
paint pc
box 37 149 41 153
paint pc
box 45 220 49 224
paint pc
box 61 159 65 163
paint pc
box 38 230 42 234
paint nsc
box 66 230 70 234
paint nsc
box 0 1 4 5
paint psc
box -10 1 -6 5
paint psc
box 38 111 42 115
paint psc
box 0 69 5 74
paint m2c
box 8 80 13 85
paint m2c
box 50 80 55 85
paint m2c
box 114 80 119 85
paint m2c
box 50 220 55 225
paint m2c
box 61 152 66 157
paint m2c
box 29 152 34 157
paint m2c
select clear
box -24 0 -20 6
label GND c m1
box -24 229 -20 235
label VDD c m1
box 1 64 5 68
label CKD c m1
box 19 58 23 62
label G0 c m1
box 148 58 152 62
label P0 c m1
box 83 58 87 62
label C0 c m1
box 30 159 34 163
label C1 c m1
box 46 108 50 112
label D c m1
box 148 58 152 62
select area label
port make 1
box 19 58 23 62
select area label
port make 2
box 83 58 87 62
select area label
port make 3
box 1 64 5 68
select area label
port make 4
box 30 159 34 163
select area label
port make 5
box -24 229 -20 235
select area label
port make 6
box -24 0 -20 6
select area label
port make 7
select clear
save dom_c1
select top cell
drc check
drc catchup
puts "DRCWHY_BEGIN"
puts [drc listall why]
puts "DRCWHY_END"
extract all
ext2spice format ngspice
ext2spice scale off
ext2spice cthresh 0
ext2spice subcircuit top on
ext2spice
quit -noprompt
