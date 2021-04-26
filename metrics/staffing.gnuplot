set terminal pngcairo size 17cm, 14cm

set yrange[0:20]

set xtics rotate by 90 right
set xtics scale 0
set tics nomirror
set tics font "Liberation Sans, 12"

set border 3 back lc rgb '#505050' lt 1
set grid back lc rgb '#303030' lt 0
set grid noxtics

set style data histogram
set style histogram cluster gap 2
set style fill solid border -1
set boxwidth 1 relative

set ylabel 'Time, h'

plot 'staffing.data' u 2:xtic(1) lc rgb '#fc8d59' title 'Development', \
                  '' u 3         lc rgb '#91bfdb' title 'Manual testing',\
                  '' u 4         lc rgb '#2c7bb6' title 'Autotest development'
