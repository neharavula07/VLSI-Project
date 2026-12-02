load and2
snap lambda
box -7 78 64 145
paint nwell
box -7 -3 64 78
paint pwell
box 0 10 20 60
paint ndiff
box 45 10 57 35
paint ndiff
box 0 84 20 134
paint pdiff
box 45 84 57 134
paint pdiff
box 5 7 7 63
paint poly
box 13 7 15 63
paint poly
box 5 81 7 137
paint poly
box 13 81 15 137
paint poly
box 50 7 52 38
paint poly
box 50 81 52 137
paint poly
box 5 60 7 84
paint poly
box 13 60 15 84
paint poly
box 1 64 7 68
paint poly
box 1 64 5 68
paint poly
box 13 65 27 67
paint poly
box 23 64 27 68
paint poly
box 50 35 52 84
paint poly
box 46 74 50 78
paint poly
box 0 10 4 60
paint m1
box 16 10 20 60
paint m1
box 0 84 4 134
paint m1
box 8 84 12 134
paint m1
box 16 84 20 134
paint m1
box 45 10 49 35
paint m1
box 53 10 57 35
paint m1
box 45 84 49 134
paint m1
box 53 84 57 134
paint m1
box -7 0 64 6
paint m1
box -7 137 64 143
paint m1
box 0 0 4 11
paint m1
box 45 0 49 11
paint m1
box 0 133 4 143
paint m1
box 16 133 20 143
paint m1
box 45 133 49 143
paint m1
box 16 10 20 68
paint m1
box 8 64 20 68
paint m1
box 8 64 12 134
paint m1
box 1 64 5 68
paint m1
box 23 64 27 68
paint m1
box 8 74 13 79
paint m1
box 46 74 50 78
paint m1
box 41 74 46 79
paint m1
box 41 74 50 78
paint m1
box 53 10 57 134
paint m1
box 8 74 13 79
paint m2
box 8 74 46 79
paint m2
box 41 74 46 79
paint m2
box 0 10 4 60
paint ndc
box 16 10 20 60
paint ndc
box 45 10 49 35
paint ndc
box 53 10 57 35
paint ndc
box 0 84 4 134
paint pdc
box 8 84 12 134
paint pdc
box 16 84 20 134
paint pdc
box 45 84 49 134
paint pdc
box 53 84 57 134
paint pdc
box 1 64 5 68
paint pc
box 23 64 27 68
paint pc
box 46 74 50 78
paint pc
box 0 138 4 142
paint nsc
box 16 138 20 142
paint nsc
box 45 138 49 142
paint nsc
box 0 1 4 5
paint psc
box 45 1 49 5
paint psc
box 8 74 13 79
paint m2c
box 41 74 46 79
paint m2c
select clear
box -7 0 -3 6
label GND c m1
box -7 137 -3 143
label VDD c m1
box 23 64 27 68
label A c m1
box 1 64 5 68
label B c m1
box 53 80 57 85
label Y c m1
box 23 64 27 68
select area label
port make 1
box 1 64 5 68
select area label
port make 2
box 53 80 57 85
select area label
port make 3
box -7 137 -3 143
select area label
port make 4
box -7 0 -3 6
select area label
port make 5
select clear
save and2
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
