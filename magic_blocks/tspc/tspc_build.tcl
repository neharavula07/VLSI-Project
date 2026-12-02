load tspc
snap lambda
box -7 92 97 189
paint nwell
box -7 -3 97 92
paint pwell
box 0 24 12 44
paint ndiff
box 28 24 46 64
paint ndiff
box 54 24 72 64
paint ndiff
box 78 24 90 64
paint ndiff
box 0 98 18 138
paint pdiff
box 34 98 46 118
paint pdiff
box 54 98 66 138
paint pdiff
box 78 98 90 178
paint pdiff
box 5 95 7 141
paint poly
box 11 95 13 141
paint poly
box 5 21 7 47
paint poly
box 33 21 35 67
paint poly
box 39 21 41 67
paint poly
box 39 95 41 121
paint poly
box 59 95 61 141
paint poly
box 59 21 61 67
paint poly
box 65 21 67 67
paint poly
box 83 95 85 181
paint poly
box 83 21 85 67
paint poly
box 5 44 7 98
paint poly
box 1 68 5 72
paint poly
box 11 79 13 98
paint poly
box 13 79 21 81
paint poly
box 21 78 25 82
paint poly
box 33 16 35 24
paint poly
box 29 16 33 20
paint poly
box 39 64 41 98
paint poly
box 41 78 45 82
paint poly
box 59 64 61 98
paint poly
box 55 68 59 72
paint poly
box 65 16 67 24
paint poly
box 67 16 71 20
paint poly
box 83 64 85 98
paint poly
box 79 68 83 72
paint poly
box 0 98 4 138
paint m1
box 14 98 18 138
paint m1
box 0 24 4 44
paint m1
box 8 24 12 44
paint m1
box 28 24 32 64
paint m1
box 42 24 46 64
paint m1
box 34 98 38 118
paint m1
box 42 98 46 118
paint m1
box 54 98 58 138
paint m1
box 62 98 66 138
paint m1
box 54 24 58 64
paint m1
box 68 24 72 64
paint m1
box 78 98 82 178
paint m1
box 86 98 90 178
paint m1
box 78 24 82 64
paint m1
box 86 24 90 64
paint m1
box -7 0 97 6
paint m1
box -7 181 97 187
paint m1
box 0 0 4 25
paint m1
box 42 0 46 25
paint m1
box 54 0 58 25
paint m1
box 78 0 82 25
paint m1
box 0 137 4 187
paint m1
box 42 117 46 187
paint m1
box 54 137 58 187
paint m1
box 78 177 82 187
paint m1
box 1 68 5 72
paint m1
box 8 16 12 72
paint m1
box 8 68 18 72
paint m1
box 14 68 18 99
paint m1
box 21 78 25 82
paint m1
box 21 82 25 88
paint m1
box 21 88 26 93
paint m1
box 29 16 33 20
paint m1
box 8 16 33 20
paint m1
box 41 78 45 82
paint m1
box 41 82 45 88
paint m1
box 41 88 46 93
paint m1
box 28 24 32 72
paint m1
box 34 68 38 99
paint m1
box 28 68 59 72
paint m1
box 55 68 59 72
paint m1
box 62 68 66 99
paint m1
box 68 24 72 72
paint m1
box 62 68 83 72
paint m1
box 67 16 71 20
paint m1
box 67 14 71 16
paint m1
box 67 9 72 14
paint m1
box 79 68 83 72
paint m1
box 86 24 90 178
paint m1
box 21 88 26 93
paint m2
box 41 88 46 93
paint m2
box 67 9 72 14
paint m2
box 67 9 72 93
paint m2
box 21 88 72 93
paint m2
box 0 24 4 44
paint ndc
box 8 24 12 44
paint ndc
box 28 24 32 64
paint ndc
box 42 24 46 64
paint ndc
box 54 24 58 64
paint ndc
box 68 24 72 64
paint ndc
box 78 24 82 64
paint ndc
box 86 24 90 64
paint ndc
box 0 98 4 138
paint pdc
box 14 98 18 138
paint pdc
box 34 98 38 118
paint pdc
box 42 98 46 118
paint pdc
box 54 98 58 138
paint pdc
box 62 98 66 138
paint pdc
box 78 98 82 178
paint pdc
box 86 98 90 178
paint pdc
box 1 68 5 72
paint pc
box 21 78 25 82
paint pc
box 29 16 33 20
paint pc
box 41 78 45 82
paint pc
box 55 68 59 72
paint pc
box 67 16 71 20
paint pc
box 79 68 83 72
paint pc
box 0 182 4 186
paint nsc
box 42 182 46 186
paint nsc
box 54 182 58 186
paint nsc
box 78 182 82 186
paint nsc
box 0 1 4 5
paint psc
box 42 1 46 5
paint psc
box 54 1 58 5
paint psc
box 78 1 82 5
paint psc
box 21 88 26 93
paint m2c
box 41 88 46 93
paint m2c
box 67 9 72 14
paint m2c
select clear
box -7 0 -3 6
label GND c m1
box -7 181 -3 187
label VDD c m1
box 1 68 5 72
label D c m1
box 21 78 25 82
label CLK c m1
box 86 74 90 80
label Q c m1
box 8 16 12 20
label X c m1
box 28 68 32 72
label Y c m1
box 68 68 72 72
label QB c m1
box 1 68 5 72
select area label
port make 1
box 21 78 25 82
select area label
port make 2
box 86 74 90 80
select area label
port make 3
box -7 181 -3 187
select area label
port make 4
box -7 0 -3 6
select area label
port make 5
select clear
save tspc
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
