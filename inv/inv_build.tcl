load inv
snap lambda
box -7 41 19 108
paint nwell
box -7 -3 19 41
paint pwell
box 0 10 12 35
paint ndiff
box 0 47 12 97
paint pdiff
box 5 7 7 38
paint poly
box 5 44 7 100
paint poly
box 5 35 7 47
paint poly
box 1 39 7 43
paint poly
box 1 39 5 43
paint poly
box 0 10 4 35
paint m1
box 8 10 12 35
paint m1
box 0 47 4 97
paint m1
box 8 47 12 97
paint m1
box -7 0 19 6
paint m1
box -7 100 19 106
paint m1
box 0 0 4 11
paint m1
box 0 96 4 106
paint m1
box 8 10 12 97
paint m1
box 1 39 5 43
paint m1
box 0 10 4 35
paint ndc
box 8 10 12 35
paint ndc
box 0 47 4 97
paint pdc
box 8 47 12 97
paint pdc
box 1 39 5 43
paint pc
box 0 101 4 105
paint nsc
box 0 1 4 5
paint psc
select clear
box -7 0 -3 6
label GND c m1
box -7 100 -3 106
label VDD c m1
box 1 39 5 43
label A c m1
box 8 37 12 45
label Y c m1
box 1 39 5 43
select area label
port make 1
box 8 37 12 45
select area label
port make 2
box -7 100 -3 106
select area label
port make 3
box -7 0 -3 6
select area label
port make 4
select clear
save inv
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
