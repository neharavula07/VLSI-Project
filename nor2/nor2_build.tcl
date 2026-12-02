load nor2
snap lambda
box -7 41 31 158
paint nwell
box -7 -3 31 41
paint pwell
box 0 10 20 35
paint ndiff
box 0 47 20 147
paint pdiff
box 5 7 7 38
paint poly
box 13 7 15 38
paint poly
box 5 44 7 150
paint poly
box 13 44 15 150
paint poly
box 5 35 7 47
paint poly
box 13 35 15 47
paint poly
box 1 39 7 43
paint poly
box 1 39 5 43
paint poly
box 13 40 27 42
paint poly
box 23 39 27 43
paint poly
box 0 10 4 35
paint m1
box 8 10 12 35
paint m1
box 16 10 20 35
paint m1
box 0 47 4 147
paint m1
box 16 47 20 147
paint m1
box -7 0 31 6
paint m1
box -7 150 31 156
paint m1
box 0 0 4 11
paint m1
box 16 0 20 11
paint m1
box 0 146 4 156
paint m1
box 8 10 12 43
paint m1
box 8 39 20 43
paint m1
box 16 39 20 147
paint m1
box 1 39 5 43
paint m1
box 23 39 27 43
paint m1
box 0 10 4 35
paint ndc
box 8 10 12 35
paint ndc
box 16 10 20 35
paint ndc
box 0 47 4 147
paint pdc
box 16 47 20 147
paint pdc
box 1 39 5 43
paint pc
box 23 39 27 43
paint pc
box 0 151 4 155
paint nsc
box 0 1 4 5
paint psc
box 16 1 20 5
paint psc
select clear
box -7 0 -3 6
label GND c m1
box -7 150 -3 156
label VDD c m1
box 1 39 5 43
label A c m1
box 23 39 27 43
label B c m1
box 8 39 12 43
label Y c m1
box 1 39 5 43
select area label
port make 1
box 23 39 27 43
select area label
port make 2
box 8 39 12 43
select area label
port make 3
box -7 150 -3 156
select area label
port make 4
box -7 0 -3 6
select area label
port make 5
select clear
save nor2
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
