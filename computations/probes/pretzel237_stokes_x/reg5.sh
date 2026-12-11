cd "$(dirname "$0")"
export DPS=90 KMAX=5
run(){ python3 region.py 0.05 0.25 $1 70 $2 > r5_$2.log 2>&1; }
run 30 I30k5 & run 150 II150k5 & run -30 IV30k5 & wait
echo doner5
