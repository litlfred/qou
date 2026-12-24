"""Column-wise j=0 evaluator for the engine's M1 functional (memory O(d), parallel over columns).
Same arithmetic as eval_word_m1 with weight delta_{j,0}; validated against it at 12 strands.
Arb-exact. No AME."""
import sys, os, inspect, json, time
from multiprocessing import Pool
from qou_substrate.witness import _mpf_strict_json_default as _mpf_json_default
HERE = os.path.dirname(os.path.abspath(__file__)); COMPD = os.path.abspath(os.path.join(HERE, "..", ".."))
sys.path.insert(0, COMPD)
import mpmath as mp
from qou_substrate.precision import set_compute_dps  # noqa: E402
import tetrahedral_3d_simplicial_binding as T
from q_parameter import q_at
from qou_substrate.exact import to_fraction, ball_to_mpf, _bits
from flint import ctx, arb
set_compute_dps(50)
src = inspect.getsource(T._k2_slot1_balls)
marker = '    return {\n        "b1_k2_markov": b1_k2_markov,'
assert marker in src
src = src.replace(marker, '    return {"_op_mat": op_mat, "_paths1": paths1, "_a": a_fr, "_b": b_fr, "_ftower": f_tower, "_f1": f1,\n        "_eval": eval_word_m1, "_markov": markov_fn,\n        "b1_k2_markov": b1_k2_markov,')
ns = dict(T.__dict__); exec(src, ns)
qf = to_fraction(q_at(85)); PREC = _bits(85) + 64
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
G = {}   # per-process globals set before fork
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
def M0(S, m, procs=4):
    n = 3*m; word = chain(m); ctx.prec = PREC
    opm, bfr, afr = S["_op_mat"], S["_b"], S["_a"]
    d = len(S["_paths1"](n)[0])
    sparse = {}
    for g, sgn in set(word):
        mat = opm(n, g, 1 if sgn == 1 else -1, 0)
        scale = bfr if sgn == 1 else (1 / bfr)
        cols = [[] for _ in range(d)]
        for r in range(d):
            row = mat[r]
            for k in range(d):
                if not row[k].is_zero(): cols[k].append((r, scale * row[k]))
        sparse[(g, sgn)] = cols
        opm.__wrapped__ if False else None
    G["word"], G["sparse"] = word, sparse
    chunks = [(i*d//(procs*8), (i+1)*d//(procs*8)) for i in range(procs*8)]
    with Pool(procs) as P: parts = P.map(_cols, chunks)
    diag = sum((_up(p[0]) for p in parts), arb(0)); sq = sum((_up(p[1]) for p in parts), arb(0))
    one_sum = arb(d); tr_w = afr**n * diag; tr_dw = afr**(2*n) * sq
    r_val = one_sum * tr_dw / (tr_w * tr_w)
    return S["_ftower"](1 / r_val) - S["_f1"], d
if __name__ == "__main__":
    ms = [int(x) for x in sys.argv[1:]] or [2, 4]
    with ctx.workprec(PREC):
        S = ns["_k2_slot1_balls"](qf)
        d0 = lambda j: arb(1) if j == 0 else arb(0)
        res = {}
        for m in ms:
            t = time.time(); val, d = M0(S, m)
            res[m] = val
            line = f"M0(chain{m}) d={d} {time.time()-t:.1f}s"; print(line, flush=True)
            if m <= 4:
                ref = S["_eval"](3*m, chain(m), d0)
                print("  dense-engine diff:", ball_to_mpf(val - ref, 20), flush=True)
        json.dump({str(m): mp.nstr(ball_to_mpf(v, 40), 20) for m, v in res.items()},
                  open(os.path.join(HERE, "singlet_M0_values_%s.json" % "_".join(map(str, ms))), "w"), default=_mpf_json_default)
