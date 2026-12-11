cd "$(dirname "$0")"
export DPS=90
run(){ python3 ./stokes.py 0.05 $1 $2 $3 $4 70 > k70_$1_$5.log 2>&1; }
run 0.25 51 48 54 b3 & run 0.28 51 48 54 b3 & run 0.22 51 48 54 b3 & run 0.25 51 46 50 b4 & wait
echo doneb3
