"""Closed-web step 2 (PREREGISTRATION.md, Step 2 addendum): bond graphs G = path + subset of K_A
loop edges, loop bonds as Birman-Ko-Lee band words on the strand triple (i, j, j+1); q-ILP cost =
crossings. Usage: closed_web_qilp_probe.py A mask K  -> writes state-A-mask.json.
mask bit e (over the non-path edges of K_A in lexicographic order) adds that edge."""
import os, sys, json, time, itertools
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..")))
import mtower_colour_fidelity as MC  # noqa: E402
mp, E, X, F2C, arb = MC.mp, MC.E, MC.X, MC.F2C, MC.arb
from flint import ctx as _ctx  # noqa: E402
_ctx.prec = int(os.environ.get("QOU_ARB_PREC", _ctx.prec))   # lower only for the K = 8, n = 6 memory budget; radii recorded
MAXRAD = [mp.mpf(0)]
from functools import lru_cache  # noqa: E402


@lru_cache(maxsize=None)
def _sparse_direct(k, n, g):
    """Same columns as engine _sparse_pair (rho(sigma_g), rho(sigma_g^-1) entries), built straight from the
    path labels instead of from dense d x d matrices (the dense build holds 5 x 2 x Sum_J d_J^2 arbs, about
    7e8 at n = 6, k = 8, which is the K = 8 out-of-memory). Checked equal to the engine at small k below."""
    out = {}
    for J, plist in E._paths(k, n).items():
        idx = {pp: i for i, pp in enumerate(plist)}
        cols = []
        for i, pp in enumerate(plist):
            if g == 0:
                cols.append([(i, E.lam(k, pp[1], 1), E.lam(k, pp[1], -1))])
                continue
            a, e, Jr = pp[g - 1], pp[g], pp[g + 1]
            lp, lm = E._local(k, a, Jr, 1)[e], E._local(k, a, Jr, -1)[e]
            col = []
            for (e2, vp), (e2m, vm) in zip(lp, lm):
                assert e2 == e2m
                p2 = pp[:g] + (e2,) + pp[g + 1:]
                if p2 in idx:
                    col.append((idx[p2], vp, vm))
            cols.append(sorted(col))
        out[J] = cols
    return out


def _check_sparse(k=3, n=5):
    for g in range(n - 1):
        A_, B_ = E._sparse_pair(k, n, g), _sparse_direct(k, n, g)
        for J in A_:
            for ca, cb in zip(A_[J], B_[J]):
                ra = [(r, mp.mpf(MC.to_mp(a)), mp.mpf(MC.to_mp(b))) for r, a, b in ca]
                rb = [(r, mp.mpf(MC.to_mp(a)), mp.mpf(MC.to_mp(b))) for r, a, b in cb if not (a == 0 and b == 0)]
                assert [x[0] for x in ra] == [x[0] for x in rb], (g, J)
                assert all(abs(x[1] - y[1]) + abs(x[2] - y[2]) < mp.mpf(10) ** -30 for x, y in zip(ra, rb))

A, MASK = int(sys.argv[1]), int(sys.argv[2]); K = int(sys.argv[3]) if len(sys.argv) > 3 else 6
q = MC.load_q_50dps()[0]
E.set_q(mp.nstr(q, MC.WORK_DPS)); H = E.Q() - 1 / E.Q()
qi = 1 / q; h = q - qi
br = lambda m: (q ** m - q ** -m) / h
f = lambda x: MC.slot_f_commring_mpf(x, q, qi, eps=mp.mpf(10) ** -(MC.WORK_DPS + 5))
f1 = f(mp.mpf(1)); tau = MC.colour_weight_ladder_mpf(q, K)
SIG, SINV = F2C.SIG, F2C.SINV


def band(t, s, inv=False):
    """a_{t,s} (t > s) or its inverse, as Hecke letters."""
    conj = list(range(t - 1, s, -1))
    mid = SINV(s) if inv else SIG(s)
    return [SIG(g) for g in conj] + [mid] + [SINV(g) for g in reversed(conj)]


def bond_triple(a, b, c):
    return (band(b, a) + band(c, b, inv=True)) * 3


def loop_edges(A):
    return [(i, j) for i, j in itertools.combinations(range(A), 2) if j > i + 1]


def word(A, mask):
    w = list(F2C.WG)
    for i in range(1, A):
        w += F2C.bond(i - 1) + F2C.shifted(F2C.WG, i)
    edges = [e for b, e in enumerate(loop_edges(A)) if mask >> b & 1]
    for i, j in edges:
        w += bond_triple(i, j, j + 1)
    return w, edges


def conv(w):
    return [(1, arb(mp.nstr(d, MC.WORK_DPS)), g) for c, d, g in X.shift(w)[0]]


CHART = os.environ.get("QOU_MTOWER_CHART", "herm")


def _channel_traces(word, k, n, h):
    """Per-channel traces {J: (d_J, A^n tr_{M_J} rho(W))}; copied from the engine of PR 11420
    (channel_traces_hecke, owner 2026-12-04 ~18:08Z, E_Z = conditional expectation onto the centre)."""
    from flint import arb as _arb, arb_mat
    A_, B_ = E.framing(k)
    letters = [(g, (1 + d / h) * B_, (-d / h) / B_) for c, d, g in word]
    out = {}
    for J, plist in E._paths(k, n).items():
        dJ = len(plist); cols = None
        for g, cp, cm in letters:
            Lsp = _sparse_direct(k, n, g)[J]
            if cols is None:
                cols = []
                for j in range(dJ):
                    v = arb_mat(dJ, 1)
                    for r, a, b in Lsp[j]:
                        v[r, 0] = a * cp + b * cm
                    cols.append(v)
                continue
            # in place: a letter mixes column j only with the columns r it lists (pairs or singletons for a
            # local generator), so update each closed group and drop the old columns at once (peak memory ~ one matrix)
            done = [False] * dJ
            for j in range(dJ):
                if done[j]:
                    continue
                grp = sorted({j} | {r for r, _, _ in Lsp[j]})
                for i in grp:
                    assert all(r in grp for r, _, _ in Lsp[i]), "letter column group not closed"
                upd = {}
                for i in grp:
                    v = None
                    for r, a, b in Lsp[i]:
                        t = cols[r] * (a * cp + b * cm)
                        v = t if v is None else v + t
                    upd[i] = v if v is not None else arb_mat(dJ, 1)
                for i in grp:
                    cols[i] = upd[i]; done[i] = True
        tr = _arb(dJ) if cols is None else sum((cols[i][i, 0] for i in range(dJ)), _arb(0))
        out[J] = (dJ, A_ ** n * tr)
    return out


def _centre_pair(cw, k, n):
    ch = _channel_traces(cw, k, n, H)
    j = sum((E.qint(J + 1) * t for J, (d, t) in ch.items()), arb(0))
    num = sum((E.qint(J + 1) * t * t / d for J, (d, t) in ch.items()), arb(0))
    for v in (j, num):
        MAXRAD[0] = max(MAXRAD[0], abs(MC.to_mp(v.rad())) / abs(MC.to_mp(v.mid())))
    return MC.to_mp(j), MC.to_mp(num)


def M(w, n):
    tot = mp.mpf(0); out = []
    cw = conv(w)
    cdw = conv(X.dag(w) + w) if CHART == "herm" else None
    for k in range(1, K + 1):
        if CHART == "herm":
            a = MC.to_mp(E.J_hecke(cw, k, n, H)); b = MC.to_mp(E.J_hecke(cdw, k, n, H))
        else:
            a, b = _centre_pair(cw, k, n)
        r = br(k + 1) ** n * b / a ** 2
        tot += tau[k] * (f(1 / r) - f1); out.append(tot)
    return out


_check_sparse()
# sanity: the band bond on a consecutive triple is bond(i) letter for letter
assert bond_triple(0, 1, 2) == F2C.bond(0)
t0 = time.time()
MG = M(F2C.WG, 3)
w, edges = word(A, MASK); n = A + 2
MA = M(w, n)
B = [A * MG[j] - MA[j] for j in range(K)]
res = {"chart": CHART, "A": A, "mask": MASK, "loop_edges": edges, "n": n, "cost": len(w), "K": K,
       "B_by_K": [mp.nstr(x, 15) for x in B], "seconds": round(time.time() - t0),
       "arb_prec_bits": _ctx.prec, "max_rel_radius": mp.nstr(MAXRAD[0], 3)}
print(json.dumps(res), flush=True)
json.dump(res, open(os.path.join(HERE, "states", (f"state-{A}-{MASK}.json" if CHART == "herm" else f"state-{CHART}-K{K}-{A}-{MASK}" + ("" if _ctx.prec == 360 else f"-p{_ctx.prec}") + ".json")), "w"), indent=1)
