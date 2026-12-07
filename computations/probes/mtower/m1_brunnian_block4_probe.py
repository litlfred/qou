"""M1: Brunnian u_n on n nucleon cables (any n) by the block route. SHADOW ONLY.

Generalises m1_brunnian_block_probe.py (3 cables) to a left-comb basis ((c0 c1)_e1 c2)_e2 ... c_{n-1})_J.
First use: 4He with F9c's B4-Com (12 strands), validated against the direct route at k = 1.
Run from computations/: python3 -I probes/mtower/m1_brunnian_block4_probe.py [K]

Original 3-cable notes:

The split nucleus is Y1 (x) Y2 (x) Y3 (each a 3-strand nucleon word) and the coupler beta is a pure braid of the three
3-strand cables (F9c's B3-Bor, writhe 0). At colour k, V_k^(x)3 = (+)_J V_J (x) M_J for each nucleon, and the braiding is
natural, so on the channel-J multiplicity space of the 9 strands
    t_J(split . beta) = Sum_{J1,J2,J3} t_{J1}(Y1) t_{J2}(Y2) t_{J3}(Y3) tr_{Hom(V_J, V_J1 (x) V_J2 (x) V_J3)}(beta),
where beta acts on the 3-strand coloured space by standard R-matrices (eigenvalue (-1)^((a+b-c)/2) q^((c(c+2)-a(a+2)-b(b+2))/4)
on channel c of V_a (x) V_b) and q-6j recoupling. The per-crossing framing scalars (engine normalisation, Hecke-letter B
factors) cancel because the coupler has writhe 0. Validated against the direct 9-strand route at k = 1, 2.
Run from computations/: python3 -I probes/mtower/m1_brunnian_block_probe.py [K]
"""
import os, sys, time
from functools import lru_cache
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE); sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..")))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 3
sys.argv = sys.argv[:1]
import f9c_brunnian_probe as B9  # noqa: E402
import mtower_colour_fidelity as MC  # noqa: E402
mp, E, arb, X = MC.mp, MC.E, MC.arb, MC.X
from qou_substrate.precision import set_compute_dps
set_compute_dps(MC.WORK_DPS)
q = MC.load_q_50dps()[0]; E.set_q(mp.nstr(q, MC.WORK_DPS)); H = E.Q() - 1 / E.Q()
qi = 1 / q; h = q - qi
br = lambda m: (q ** m - q ** -m) / h
f = lambda x: MC.slot_f_commring_mpf(x, q, qi, eps=mp.mpf(10) ** -(MC.WORK_DPS + 5))
tau = MC.colour_weight_ladder_mpf(q, max(K, 2))
Qa = E.Q()


def tri(a, b, c):
    return (a + b + c) % 2 == 0 and abs(a - b) <= c <= a + b


@lru_cache(maxsize=None)
def lam(a, b, c, s):
    v = Qa ** (arb(c * (c + 2) - a * (a + 2) - b * (b + 2)) / 4)
    if ((a + b - c) // 2) % 2:
        v = -v
    return v if s == 1 else 1 / v


@lru_cache(maxsize=None)
def U(a, b, c, J):
    """Recoupling ((a b)_e c)_J -> (a (b c)_f)_J: {e: {f: value}}."""
    es = [e for e in range(abs(a - b), a + b + 1, 2) if tri(e, c, J)]
    fs = [g for g in range(abs(b - c), b + c + 1, 2) if tri(a, g, J)]
    ph = -1 if ((a + b + c + J) // 2) % 2 else 1
    return {e: {g: ph * (E.qint(e + 1) * E.qint(g + 1)).sqrt() * E.sixj(a, b, e, c, J, g) for g in fs} for e in es}


def paths(cols, J):
    """All left-comb intermediate paths (e1..e_{n-1}=J)."""
    out = [()]
    cur = [(cols[0], ())]
    for i in range(1, len(cols)):
        nxt = []
        for e, p in cur:
            for e2 in range(abs(e - cols[i]), e + cols[i] + 1, 2):
                nxt.append((e2, p + (e2,)))
        cur = nxt
    return [p for e, p in cur if e == J]


@lru_cache(maxsize=None)
def UT(a, b, c, J):
    """Transpose of U: {f: [(e, value)]}."""
    out = {}
    for e, row in U(a, b, c, J).items():
        for g, v in row.items():
            out.setdefault(g, []).append((e, v))
    return out


def apply(vec, cols, gen, s):
    out = {}
    cols = list(cols)
    i = gen
    for p, v in vec.items():
        if i == 0:
            p2 = p
            out[p2] = out.get(p2, 0) + lam(cols[0], cols[1], p[0], s) * v
            continue
        a = cols[0] if i == 1 else p[i - 2]
        b, c, Jl = cols[i], cols[i + 1], p[i]
        Uo, UnT = U(a, b, c, Jl), UT(a, c, b, Jl)
        for g, u in Uo[p[i - 1]].items():
            w = u * lam(b, c, g, s) * v
            for e2, val in UnT.get(g, ()):
                q2 = p[:i - 1] + (e2,) + p[i:]
                out[q2] = out.get(q2, 0) + val * w
    cols[i], cols[i + 1] = cols[i + 1], cols[i]
    return out, tuple(cols)


@lru_cache(maxsize=None)
def T(cols, J, word):
    """Trace of the cable braid on the channel-J multiplicity space. Consecutive equal letters (g, s), (g, s) are a
    pure generator A_g^s: built once as an arb_mat on the path basis, then the word is a product of arb_mats."""
    from flint import arb_mat
    ps = paths(cols, J)
    m = len(ps)
    idx = {p: i for i, p in enumerate(ps)}
    i, M = 0, None
    while i < len(word):
        g, s = word[i]
        step = 2 if i + 1 < len(word) and word[i + 1] == (g, s) else 1
        A = arb_mat(m, m)
        for j, p0 in enumerate(ps):
            vec, c = {p0: arb(1)}, cols
            for _ in range(step):
                vec, c = apply(vec, c, g, s)
            if c != cols:
                raise ValueError("non-pure step; use the 3-cable vector route")
            for p, v in vec.items():
                A[idx[p], j] = v
        M = A if M is None else A * M
        i += step
    tot = arb(0)
    for j in range(m):
        tot += M[j, j]
    return tot, m


@lru_cache(maxsize=None)
def nucleon(Y, k):
    w = X.shift(B9.NUC[Y])[0]
    cw = [(1, arb(mp.nstr(mp.mpf(d), MC.WORK_DPS)), g) for c, d, g in w]
    return E.channel_traces_hecke(cw, k, 3, H)


def xs(order, k, word):
    import itertools
    chs = [list(nucleon(Y, k).items()) for Y in order]
    tJ, dJ = {}, {}
    for combo in itertools.product(*chs):
        cols = tuple(J for J, _ in combo)
        tp, dp = arb(1), arb(1)
        for _, (d, t) in combo:
            tp, dp = tp * t, dp * d
        for J in range(0, sum(cols) + 1):
            m = len(paths(cols, J))
            if not m:
                continue
            tr = T(cols, J, word)[0] if word else arb(m)
            tJ[J] = tJ.get(J, 0) + tp * tr
            dJ[J] = dJ.get(J, 0) + dp * m
    n = 3 * len(order)
    Jk = sum(br(J + 1) * MC.to_mp(tJ[J]) for J in tJ)
    num = sum(br(J + 1) * MC.to_mp(tJ[J]) ** 2 / dJ[J] for J in tJ)
    return Jk ** 2 / (br(k + 1) ** n * num)


NUCS = {"3H": ("pnn", "B3-Bor"), "3He": ("ppn", "B3-Bor"), "4He": ("pnpn", "B4-Com")}
SEL = os.environ.get("M1_NUCLEI", "4He").split(",")
t0 = time.time()
for nm in SEL:
    order, cp = NUCS[nm]
    word = tuple(B9.COUPLERS[cp][1])
    u = mp.mpf(0)
    for k in range(1, K + 1):
        a, b = xs(order, k, None), xs(order, k, word)
        u += tau[k] * (f(a) - f(b))
        print(f"{nm} {cp} k={k}: x(split)={mp.nstr(a, 10)} x(+cpl)={mp.nstr(b, 10)} u cum={mp.nstr(u, 10)}  [{time.time()-t0:.0f}s]",
              flush=True)
