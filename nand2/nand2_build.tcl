load nand2
snap lambda
box -7 66 31 133
paint nwell
box -7 -3 31 66
paint pwell
box 0 10 20 60
paint ndiff
box 0 72 20 122
paint pdiff
box 5 7 7 63
paint poly
box 13 7 15 63
paint poly
box 5 69 7 125
paint poly
box 13 69 15 125
paint poly
box 5 60 7 72
paint poly
box 13 60 15 72
paint poly
box 1 64 7 68
paint poly
box 1 64 5 68
paint poly
box 13 65 27 67
paint poly
box 23 64 27 68
paint poly
box 0 10 4 60
paint m1
box 16 10 20 60
paint m1
box 0 72 4 122
paint m1
box 8 72 12 122
paint m1
box 16 72 20 122
paint m1
box -7 0 31 6
paint m1
box -7 125 31 131
paint m1
box 0 0 4 11
paint m1
box 0 121 4 131
paint m1
box 16 121 20 131
paint m1
box 16 10 20 68
paint m1
box 8 64 20 68
paint m1
box 8 64 12 122
paint m1
box 1 64 5 68
paint m1
box 23 64 27 68
paint m1
box 0 10 4 60
paint ndc
box 16 10 20 60
paint ndc
box 0 72 4 122
paint pdc
box 8 72 12 122
paint pdc
box 16 72 20 122
paint pdc
box 1 64 5 68
paint pc
box 23 64 27 68
paint pc
box 0 126 4 130
paint nsc
box 16 126 20 130
paint nsc
box 0 1 4 5
paint psc
select clear
box -7 0 -3 6
label GND c m1
box -7 125 -3 131
label VDD c m1
box 23 64 27 68
label A c m1
box 1 64 5 68
label B c m1
box 8 64 12 68
label Y c m1
box 23 64 27 68
select area label
port make 1
box 1 64 5 68
select area label
port make 2
box 8 64 12 68
select area label
port make 3
box -7 125 -3 131
select area label
port make 4
box -7 0 -3 6
select area label
port make 5
select clear
save nand2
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
