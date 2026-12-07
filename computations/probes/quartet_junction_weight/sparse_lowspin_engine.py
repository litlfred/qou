"""Sparse lowest-spin M evaluator for the engine's M1 functional (memory O(d), no dense operator table).
Same arithmetic as singlet_column_engine.py / eval_word_m1 with weight delta_{j,j_min}; the generator
columns are built directly from the path basis (<= 2 nonzeros per column) instead of a dense d x d table.
Validated against the dense engine for m <= 4 and against the committed singlet M0 values. Arb-exact, no AME."""
from qou_substrate.precision import set_compute_dps  # noqa: E402
import sys, os, inspect, json, time
from multiprocessing import Pool
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
import tetrahedral_3d_simplicial_binding as T
from q_parameter import q_at
from qou_substrate.exact import to_fraction, ball_to_mpf, _bits
from flint import ctx, arb
DPS = int(os.environ.get("JDPS", "85"))
set_compute_dps(50)
src = inspect.getsource(T._k2_slot1_balls)
marker = '    return {\n        "b1_k2_markov": b1_k2_markov,'
assert marker in src
src = src.replace(marker, '    return {"_paths1": paths1, "_a": a_fr, "_b": b_fr, "_ftower": f_tower, "_f1": f1, "_eval": eval_word_m1,\n'
                  '        "_tri": _tri, "_qint": qint, "_sixj": sixj, "_lam1": lam1, "_one": one, "_zero": zero,\n'
                  '        "b1_k2_markov": b1_k2_markov,')
ns = dict(T.__dict__); exec(src, ns)
qf = to_fraction(q_at(DPS)); PREC = _bits(DPS) + 64
def chain(m):
    w = []
    for i in range(m): w += [(3*i, 1), (3*i+1, -1)] * 3
    for i in range(m-1): w += [(3*i+2, 1), (3*i+3, -1)] * 3
    return w
def _pk(x):
    m, e = x.mid().man_exp(); r, re = x.rad().man_exp()
    return (int(m), int(e), int(r), int(re))
def _up(t):
    m, e, r, re = t
    return arb(arb(m) * arb(2) ** e, arb(r) * arb(2) ** re)
def sparse_gen(S, n, g, sign, plist, idx):
    """columns[k] = [(row, value)] for generator g (sign +-1) on the path basis plist (same formulas as op_mat)."""
    _tri, qint, sixj, lam1, one, zero = S["_tri"], S["_qint"], S["_sixj"], S["_lam1"], S["_one"], S["_zero"]
    cols = []
    cache = {}
    for i, p in enumerate(plist):
        if g == 0:
            cols.append([(i, lam1(p[1], sign))]); continue
        a, e, jr = p[g - 1], p[g], p[g + 1]
        out = []
        for e2 in range(abs(a - 1), a + 2, 2):
            if not _tri(e2, 1, jr): continue
            p2 = p[:g] + (e2,) + p[g + 1:]
            if p2 not in idx: continue
            key = (a, e, jr, e2)
            if key not in cache:
                val = zero
                for c in (0, 2):
                    if not _tri(a, c, jr): continue
                    ph = -one if ((a + 2 + jr) // 2) % 2 else one
                    u1 = ph * (qint(e2 + 1) * qint(c + 1)).sqrt() * sixj(a, 1, e2, 1, jr, c)
                    u0 = ph * (qint(e + 1) * qint(c + 1)).sqrt() * sixj(a, 1, e, 1, jr, c)
                    val += u1 * lam1(c, sign) * u0
                cache[key] = val
            v = cache[key]
            if not v.is_zero(): out.append((idx[p2], v))
        cols.append(out)
    return cols
G = {}
def _cols(rng):
    lo, hi = rng
    ctx.prec = PREC
    zero = arb(0); diag = zero; sq = zero
    word = G["word"]; sp = G["sparse"]
    for c in range(lo, hi):
        vec = {c: arb(1)}
        for key in word:
            cols = sp[key]; nv = {}
            for k, v in vec.items():
                for r, m in cols[k]:
                    x = m * v
                    nv[r] = nv[r] + x if r in nv else x
            vec = nv
        diag += vec.get(c, zero)
        for v in vec.values(): sq += v * v
    return _pk(diag), _pk(sq)
def M(S, m, procs=4):
    n = 3*m; word = chain(m); ctx.prec = PREC
    jmin = n % 2   # doubled spin index of the lowest-spin sector
    plist = S["_paths1"](n)[jmin]; d = len(plist); idx = {p: i for i, p in enumerate(plist)}
    bfr, afr = S["_b"], S["_a"]
    sparse = {}
    for g, sgn in set(word):
        cols = sparse_gen(S, n, g, 1 if sgn == 1 else -1, plist, idx)
        scale = bfr if sgn == 1 else (1 / bfr)
        sparse[(g, sgn)] = [[(r, scale * v) for r, v in col] for col in cols]
    G["word"], G["sparse"] = word, sparse
    nch = procs * 16
    chunks = [(i*d//nch, (i+1)*d//nch) for i in range(nch)]
    t0 = time.time(); parts = []
    with Pool(procs) as P:
        for k, r in enumerate(P.imap_unordered(_cols, chunks), 1):
            parts.append(r)
            el = time.time() - t0
            print(f"  m={m} chunks {k}/{nch} elapsed {el:.0f}s ETA {el/k*(nch-k):.0f}s", flush=True)
    diag = sum((_up(p[0]) for p in parts), arb(0)); sq = sum((_up(p[1]) for p in parts), arb(0))
    one_sum = arb(d); tr_w = afr**n * diag; tr_dw = afr**(2*n) * sq
    r_val = one_sum * tr_dw / (tr_w * tr_w)
    return S["_ftower"](1 / r_val) - S["_f1"], d
if __name__ == "__main__":
    ms = [int(x) for x in sys.argv[1:]] or [1, 2, 3, 4]
    with ctx.workprec(PREC):
        S = ns["_k2_slot1_balls"](qf)
        res = {}
        for m in ms:
            t = time.time(); val, d = M(S, m)
            res[m] = val
            print(f"M(chain{m}) n={3*m} d={d} {time.time()-t:.1f}s  {ball_to_mpf(val, 25)}", flush=True)
            if m <= 4:
                jm = (3*m) % 2
                ref = S["_eval"](3*m, chain(m), lambda j: arb(1) if j == jm else arb(0))
                print("  dense-engine diff:", ball_to_mpf(val - ref, 20), flush=True)
            json.dump({str(k): mp.nstr(ball_to_mpf(v, 40), 25) for k, v in res.items()},
                      open(os.path.join(HERE, "lowspin_M_values_%s_dps%d.json" % ("_".join(map(str, ms)), DPS)), "w"), default=_mpf_json_default)
