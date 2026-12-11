cd "$(dirname "$0")"
export DPS=90
run(){ python3 ./stokes.py 0.05 $1 $2 $3 $4 70 > k70_$1_$5.log 2>&1; }
run 0.25 40 25 58 b & run 0.28 40 25 58 b & run 0.25 77 70 85 d & run 0.28 77 70 85 d & wait
run 0.31 40 25 58 b & run 0.31 77 70 85 d & run 0.22 77 70 85 d & run 0.265 77 70 85 d & wait
echo donek70
