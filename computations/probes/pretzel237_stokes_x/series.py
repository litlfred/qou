import os as _os
HERE = _os.path.dirname(_os.path.abspath(__file__))
OUT = _os.environ.get('PRETZEL_OUT', HERE)
import sys, pickle, time
sys.path.insert(0, HERE)
import mpmath as mp
from pz import pretzel_series
import os; mp.mp.dps = int(os.environ.get("DPS", "60"))
K = int(sys.argv[1]); v = mp.mpf(sys.argv[2]); ks = [int(t) for t in sys.argv[3].split(',')]
for k in ks:
    t = time.time()
    S = pretzel_series(v, K, k)
    pickle.dump(S, open(f'{OUT}/ser_v{sys.argv[2]}_K{K}_k{k}.pkl', 'wb'))
    print('k', k, time.time()-t, flush=True)
