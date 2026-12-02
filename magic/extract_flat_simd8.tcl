load simd8
select top cell
extract all
ext2spice format ngspice
ext2spice scale off
ext2spice cthresh 0
ext2spice subcircuit off
ext2spice subcircuit top on
ext2spice -o simd8_flat.spice
quit -noprompt
