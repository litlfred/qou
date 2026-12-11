from qou_substrate.constants import q_muon_at  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default
import sys, itertools, time, json
from qou_substrate.precision import set_compute_dps  # noqa: E402
from pathlib import Path
H = Path(__file__).resolve().parent
C = H.parents[1] / "qbeta"
[sys.path.insert(0, str(p)) for p in (C, C.parent, C.parent / "substrate", C.parent.parent / "tools" / "qou-substrate" / "python")]
sys.path.insert(0, str(H.parent / "forward_only_reading3"))
import mpmath as mp
set_compute_dps(40)
q = q_muon_at(30); h = q - 1/q   # generic point; identification is q-independent for generic q
src = open(H.parent/'forward_only_reading3'/'forward_only_h4h5_probe.py').read()
ns = {'mp': mp, 'q': q, 'h': h}
exec(src[src.index('def syt'):src.index('def check_irreps')], ns)
class F: irrep = staticmethod(ns['irrep']); h = h
def parts(n, m=None):
    m = m or n
    if n == 0: yield (); return
    for k in range(min(n, m), 0, -1):
        for p in parts(n - k, k): yield (k,) + p
def fp(mats, shapes):
    key = []
    for s in shapes:
        M = mats[s]
        for i in range(M.rows):
            for j in range(M.cols):
                key.append(int(mp.nint(M[i, j] * mp.mpf(10) ** 20)))
    return tuple(key)
def measure(n, Lmax, shapes_sel):
    irs = {s: F.irrep(s) for s in shapes_sel}
    shapes = list(irs)
    L_ = {(g, d): {s: irs[s][g] + d * F.h * mp.eye(irs[s][g].rows) for s in shapes}
          for g in range(n - 1) for d in (0, -1)}
    alpha = list(L_)
    out = {}
    cur = {(): {s: mp.eye(irs[s][0].rows) for s in shapes}}
    seen = set(); tot = 0; t0 = time.time()
    seen.add(fp(cur[()], shapes)); tot = 1
    for L in range(1, Lmax + 1):
        nxt = {}
        for w, M in cur.items():
            for a in alpha:
                nxt[w + (a,)] = {s: M[s] * L_[a][s] for s in shapes}
        cur = nxt
        fps = set(); 
        for M in cur.values(): fps.add(fp(M, shapes))
        # distinct elements among words of length exactly L, and cumulative over <=L
        cum_new = fps - seen
        seen |= fps
        out[L] = {"words": len(cur), "distinct_exact_L": len(fps), "distinct_cum": len(seen),
                  "cum_words": sum(len(alpha) ** k for k in range(L + 1))}
    out["secs"] = round(time.time() - t0, 1)
    return out
res = {}
for n, Lmax in ((3, 5), (4, 4), (5, 4)):
    full = list(parts(n)); two = [s for s in full if len(s) <= 2]
    res[f"n{n}"] = {"full_Hn": measure(n, Lmax, full), "two_row_quotient": measure(n, Lmax, two)}
    print(n, json.dumps(res[f"n{n}"], default=_mpf_strict_json_default), flush=True)
json.dump(res, open(H / "dedup-measure.json", "w"), indent=1, default=_mpf_strict_json_default)
