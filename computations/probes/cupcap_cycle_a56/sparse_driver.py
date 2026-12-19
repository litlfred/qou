#!/usr/bin/env python3
"""Same words as the Rust example cupcap_cycle_a56, traced with TwoRowSparse (PR 13807).
usage: sparse_driver.py <g5|k33> <cells> <over|under> <S1|S2> [full] [procs]
Preregistration: PREREGISTRATION.md (unchanged)."""
import sys, os, time
sys.path.insert(0, os.path.join(os.path.dirname(__file__), "../bond_word_cupcap"))
from flint import arb, ctx
from two_row_sparse import TwoRowSparse
# Hold (nonexact-compute): ctx.prec is the working precision of the flint arb ball
# arithmetic in which TwoRowSparse traces the word (numeric trace of a 3n-strand word;
# no exact route at A = 5, 6). Balls carry their own error radius. mpmath is not used.
ctx.prec = 400
# proton-pinned q0
q0 = arb("1.10997858275138081")
try:
    from qou_substrate.constants import Q_50_DIGIT_STR as QS
    q0 = arb(QS)
except Exception:
    pass
def v3(s): return [("S", s), ("I", s+1)]*3
def cell(c, k):
    if c == '1': return []
    w = v3(k)
    if c == 'p': return w + [("S",k),("A",k),("A",k+1),("S",k),("S",k)]
    if c == 'n': return w + [("A",k),("A",k),("I",k+1),("S",k),("S",k)]
def tbond(a, b, over):
    gs = list(range(a, b-1)); w = [("S" if over else "I", g) for g in gs]
    w.append(("E", b-1)); w += [("I" if over else "S", g) for g in reversed(gs)]; return w
G = {"g5": (5, [(0,1),(0,2),(0,3),(1,2),(1,4),(2,4),(3,4)]),
     "k33": (6, [(0,3),(0,4),(0,5),(1,3),(1,4),(1,5),(2,3),(2,4),(2,5)])}
def pairs(edges, rev):
    out = []
    for i, j in edges:
        def slot(v, o):
            nb = sorted(y if x == v else x for x, y in edges if v in (x, y)); 
            if rev: nb.reverse()
            return nb.index(o)
        out.append((j, 3*i+slot(i, j), 3*j+slot(j, i)))
    return out
def word(n, cells, bonds, over):
    w = []
    for k in range(n):
        w += cell(cells[k], 3*k)
        for blk, a, b in bonds:
            if blk == k: w += tbond(a, b, over)
    return w
g, cells, var, asg = sys.argv[1:5]
full = "full" in sys.argv[5:]
procs = int(sys.argv[-1]) if sys.argv[-1].isdigit() else 4
n, edges = G[g]; over = var == "over"; bonds = pairs(edges, asg == "S2")
rep = TwoRowSparse(3*n, q0)
lnd = (q0 + 1/q0).log()
import json, pathlib
CACHE = pathlib.Path(os.environ.get("A56_CACHE", "/home/user/qou/computations/probes/cupcap_cycle_a56/cache")); CACHE.mkdir(exist_ok=True)
import multiprocessing as mpr, two_row_sparse as T
def cached_trace(key, wd, chunk=400):
    """TwoRowSparse.trace with every row-chunk partial sum saved, so a restart resumes mid-word."""
    P = T.PREC_BITS; letters = {k: rep._letter(k) for k in "SIAE"}; tot = arb(0)
    d = CACHE / "chunks"; d.mkdir(exist_ok=True)
    for bi, (dim, gens, weight) in enumerate(rep.blocks):
        todo = []; parts = {}
        for s0 in range(0, dim, chunk):
            cf = d / f"{key}_b{bi}_{s0}.txt"
            if cf.exists(): parts[s0] = int(cf.read_text())
            else: todo.append(s0)
        if todo:
            T._JOB = (dim, gens, wd, letters)
            with mpr.get_context("fork").Pool(procs) as pool:
                for s0, v in zip(todo, pool.imap(T._run_chunk, [list(range(a, min(a + chunk, dim))) for a in todo])):
                    parts[s0] = v; (d / f"{key}_b{bi}_{s0}.txt").write_text(str(v))
        tot += weight * (arb(sum(parts.values())) / arb(2) ** P)
    return tot
def tr(bs):
    key = f"{g}_{cells}_{var}_{asg}_" + ("free" if not bs else "-".join(f"{a}.{b}" for _, a, b in bs))
    f = CACHE / (key + ".json")
    if f.exists():  # resume after a container restart
        x = arb(json.loads(f.read_text())["value"]); print(f"  cached {key}", flush=True); return x
    t = time.time(); x = cached_trace(key, word(n, cells, bs, over))
    f.write_text(json.dumps({"value": x.str(100, radius=True), "seconds": round(time.time()-t)}))
    print(f"  trace {len(bs)} bonds {time.time()-t:.0f}s", flush=True); return x
free = tr([])
def L(bs):
    r = tr(bs) / free
    if r <= 0: return None, r
    return -(r.log() / lnd), r
Lf, rf = L(bonds)
print(f"graph={g} cells={cells} var={var} assign={asg} bonds={len(bonds)} L={Lf} ratio={rf}", flush=True)
if not full:
    for b in bonds:
        Lr, rr = L([x for x in bonds if x != b])
        print(f"  remove {b}: L={Lr} ratio={rr}", flush=True)
