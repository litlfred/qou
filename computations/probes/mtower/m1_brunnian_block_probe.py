"""M1: Brunnian u3 at any colour by the block route. SHADOW ONLY.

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


def apply(vec, cols, gen, s, J):
    """vec: {e: amp} in basis ((c0 c1)_e c2)_J with colours cols; returns (new vec, new cols)."""
    a, b, c = cols
    out = {}
    if gen == 0:
        for e, v in vec.items():
            out[e] = out.get(e, 0) + lam(a, b, e, s) * v
        return out, (b, a, c)
    Uo, Un = U(a, b, c, J), U(a, c, b, J)
    for e, v in vec.items():
        for g, u in Uo[e].items():
            w = u * lam(b, c, g, s) * v
            for e2, row in Un.items():
                if g in row:
                    out[e2] = out.get(e2, 0) + row[g] * w
    return out, (a, c, b)


@lru_cache(maxsize=None)
def T(J1, J2, J3, J, word):
    es = [e for e in range(abs(J1 - J2), J1 + J2 + 1, 2) if tri(e, J3, J)]
    tot = arb(0)
    for e0 in es:
        vec, cols = {e0: arb(1)}, (J1, J2, J3)
        for g, s in word:
            vec, cols = apply(vec, cols, g, s, J)
        assert cols == (J1, J2, J3)
        tot += vec.get(e0, arb(0))
    return tot, len(es)


def nucleon(Y, k):
    w = X.shift(B9.NUC[Y])[0]
    cw = [(1, arb(mp.nstr(mp.mpf(d), MC.WORK_DPS)), g) for c, d, g in w]
    return E.channel_traces_hecke(cw, k, 3, H)


def xs(order, k, word):
    chs = [nucleon(Y, k) for Y in order]
    tJ, dJ = {}, {}
    for J1, (d1, t1) in chs[0].items():
        for J2, (d2, t2) in chs[1].items():
            for J3, (d3, t3) in chs[2].items():
                for J in range(0, J1 + J2 + J3 + 1):
                    trb, mult = T(J1, J2, J3, J, word) if word else (None, None)
                    es = [e for e in range(abs(J1 - J2), J1 + J2 + 1, 2) if tri(e, J3, J)]
                    if not es:
                        continue
                    tr = trb if word else arb(len(es))
                    tJ[J] = tJ.get(J, 0) + t1 * t2 * t3 * tr
                    dJ[J] = dJ.get(J, 0) + d1 * d2 * d3 * len(es)
    Jk = sum(br(J + 1) * MC.to_mp(tJ[J]) for J in tJ)
    num = sum(br(J + 1) * MC.to_mp(tJ[J]) ** 2 / dJ[J] for J in tJ)
    return Jk ** 2 / (br(k + 1) ** 9 * num)


BOR = tuple(B9.COUPLERS["B3-Bor"][1])
t0 = time.time()
for nm, order in (("3H", "pnn"), ("3He", "ppn")):
    u3 = mp.mpf(0)
    for k in range(1, K + 1):
        a, b = xs(order, k, None), xs(order, k, BOR)
        u3 += tau[k] * (f(a) - f(b))
        print(f"{nm} k={k}: x(split)={mp.nstr(a, 10)} x(+Bor)={mp.nstr(b, 10)} u3 cum={mp.nstr(u3, 10)}  [{time.time()-t0:.0f}s]",
              flush=True)
