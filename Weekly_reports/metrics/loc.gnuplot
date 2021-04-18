set terminal pngcairo size 17cm, 14cm

set xtics rotate by 90 right
set xtics scale 0
set tics nomirror
set tics font "Liberation Sans, 12"

set border 3 back lc rgb '#505050' lt 1
set grid back lc rgb '#303030' lt 0
set grid noxtics

set style line 11 lw 2 pt 7

set ylabel 'Lines of Code'

plot 'loc.data' u 2:xtic(1) w l ls 11 lc rgb '#d7191c' title 'In product', \
             '' u 3         w l ls 11 lc rgb '#fdae61' title 'In tests',\
             '' u ($2+$3)   w l ls 11 lc rgb '#2c7bb6' title 'Total',\
             '' u 0:xtic(1) pt -1 notitle
