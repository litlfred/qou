import itertools, sys, io, contextlib
LEN=int(sys.argv[1]); sys.argv=['x']; sys.path.insert(0,'..')
sys.path[:0]=['..','../../substrate','../../']
import two_bridge_layered_nz_probe as P
from mpmath import mp
words=[''.join(w) for w in itertools.product('RL',repeat=LEN)]
# reference volumes (SnapPy census values, quoted from memory-free tables: see FINDINGS.md): not used for selection
for w in words:
    buf=io.StringIO()
    with contextlib.redirect_stdout(buf):
        tets,found,stats=P.two_bridge_search(w,"c6",vol_ref=None,max_solutions=10**6)
    vols=sorted({mp.nstr(f['vol'],12) for f in found if f['nflat']==0})
    print(w,len(tets),"tets",stats,flush=True)
    print("   volumes (no flat tets):",vols,flush=True)
