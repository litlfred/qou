"""M1: SHADOW PROBE at a unitary point q = exp(i*theta), theta = log q0 (the rotation t -> i t of q = e^t).
Nothing here changes q0 or production; it is an exploratory check only.

Implements the q-6j recoupling by the Racah formula for complex q (mpmath), validates it against the engine's
recoupling at real q0, then at the unitary point checks on three cables of colour k:
  (1) the braid relation s0 s1 s0 = s1 s0 s1 and B3-Bor = B3-Com (full matrices);
  (2) unitarity of the coupler on each multiplicity space (U^dagger U = 1);
  (3) the coupler's normalised expectation in the Plancherel state, |<beta>| <= 1.
Run from computations/: python3 -I probes/mtower/m1_unitary_q_probe.py [K]
"""
import os, sys
from functools import lru_cache
HERE = os.path.dirname(os.path.abspath(__file__))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 4
src = open(os.path.join(HERE, "m1_brunnian_block_probe.py")).read()
src = src[:src.index("BOR = tuple(")]
sys.argv = [os.path.join(HERE, "m1_brunnian_block_probe.py"), str(K)]
g = {"__file__": os.path.join(HERE, "m1_brunnian_block_probe.py"), "__name__": "b"}
exec(compile(src, "m1_brunnian_block_probe.py", "exec"), g)
mp, MC, B9, tri, q0 = g["mp"], g["MC"], g["B9"], g["tri"], g["q"]
from qou_substrate.precision import set_compute_dps
set_compute_dps(40)
Qc = [mp.mpf(q0)]


def qn(n):
    Q = Qc[0]
    return (Q ** n - Q ** (-n)) / (Q - 1 / Q)


@lru_cache(maxsize=None)
def qfact(n):
    out = mp.mpf(1)
    for i in range(1, n + 1):
        out *= qn(i)
    return out


def delta(a, b, c):  # doubled spins
    return mp.sqrt(qfact((a + b - c) // 2) * qfact((a - b + c) // 2) * qfact((-a + b + c) // 2) / qfact((a + b + c) // 2 + 1))


@lru_cache(maxsize=None)
def sixj(a, b, e, c, J, f):
    """{a/2 b/2 e/2; c/2 J/2 f/2}_q by the Racah formula (doubled spins)."""
    t1, t2, t3, t4 = (a + b + e) // 2, (e + c + J) // 2, (b + c + f) // 2, (a + f + J) // 2
    p1, p2, p3 = (a + b + c + J) // 2, (a + c + e + f) // 2, (b + J + e + f) // 2
    s = 0
    for z in range(max(t1, t2, t3, t4), min(p1, p2, p3) + 1):
        s += (-1) ** z * qfact(z + 1) / (qfact(z - t1) * qfact(z - t2) * qfact(z - t3) * qfact(z - t4)
                                         * qfact(p1 - z) * qfact(p2 - z) * qfact(p3 - z))
    return delta(a, b, e) * delta(e, c, J) * delta(b, c, f) * delta(a, f, J) * s


@lru_cache(maxsize=None)
def Uc(a, b, c, J):
    es = [e for e in range(abs(a - b), a + b + 1, 2) if tri(e, c, J)]
    fs = [f for f in range(abs(b - c), b + c + 1, 2) if tri(a, f, J)]
    ph = -1 if ((a + b + c + J) // 2) % 2 else 1
    return {e: {f: ph * mp.sqrt(qn(e + 1) * qn(f + 1)) * sixj(a, b, e, c, J, f) for f in fs} for e in es}


@lru_cache(maxsize=None)
def lamc(a, b, c, s):
    v = Qc[0] ** (mp.mpf(c * (c + 2) - a * (a + 2) - b * (b + 2)) / 4)
    if ((a + b - c) // 2) % 2:
        v = -v
    return v if s == 1 else 1 / v


def apply(vec, cols, gen, s, J):
    a, b, c = cols
    out = {}
    if gen == 0:
        for e, v in vec.items():
            out[e] = out.get(e, 0) + lamc(a, b, e, s) * v
        return out, (b, a, c)
    Uo, Un = Uc(a, b, c, J), Uc(a, c, b, J)
    for e, v in vec.items():
        for f, u in Uo[e].items():
            w = u * lamc(b, c, f, s) * v
            for e2, row in Un.items():
                if f in row:
                    out[e2] = out.get(e2, 0) + row[f] * w
    return out, (a, c, b)


def matrix(word, cols, J):
    es = [e for e in range(abs(cols[0] - cols[1]), cols[0] + cols[1] + 1, 2) if tri(e, cols[2], J)]
    M = {}
    for e0 in es:
        vec, c = {e0: mp.mpf(1)}, cols
        for gen, s in word:
            vec, c = apply(vec, c, gen, s, J)
        for e, v in vec.items():
            M[(e, e0)] = v
    return M, es


def reset(Q):
    Qc[0] = Q
    for fn in (qfact, sixj, Uc, lamc):
        fn.cache_clear()


# validation against the engine's recoupling at real q0
reset(mp.mpf(q0))
worst = mp.mpf(0)
for (a, b, c, J) in [(1, 1, 1, 1), (2, 2, 2, 2), (2, 2, 2, 4), (3, 3, 3, 3), (3, 3, 3, 5), (4, 4, 4, 6)]:
    Ue, Um = g["U"](a, b, c, J), Uc(a, b, c, J)
    for e in Ue:
        for f in Ue[e]:
            worst = max(worst, abs(MC.to_mp(Ue[e][f]) - Um[e][f]))
print(f"validation at real q0: max |U_engine - U_racah| = {mp.nstr(worst, 5)}", flush=True)

theta = mp.log(mp.mpf(q0))
reset(mp.expj(theta))
print(f"unitary point q = exp(i theta), theta = log q0 = {mp.nstr(theta, 12)}", flush=True)
BOR = tuple(B9.COUPLERS["B3-Bor"][1])
COM = tuple(B9.COUPLERS["B3-Com"][1])
for k in range(1, K + 1):
    cols = (k, k, k)
    db = dw = du = mp.mpf(0)
    num = den = mp.mpf(0)
    for J in range(0, 3 * k + 1):
        m1, es = matrix(((0, 1), (1, 1), (0, 1)), cols, J)
        if not es:
            continue
        m2, _ = matrix(((1, 1), (0, 1), (1, 1)), cols, J)
        db = max(db, max(abs(m1.get(x, 0) - m2.get(x, 0)) for x in set(m1) | set(m2)))
        b1, _ = matrix(BOR, cols, J)
        b2, _ = matrix(COM, cols, J)
        dw = max(dw, max(abs(b1.get(x, 0) - b2.get(x, 0)) for x in set(b1) | set(b2)))
        for i in es:
            for j in es:
                s = sum(mp.conj(b1.get((r, i), 0)) * b1.get((r, j), 0) for r in es)
                du = max(du, abs(s - (1 if i == j else 0)))
        w = mp.re(qn(J + 1)) * len(es)  # Plancherel weight on the cabled space (multiplicity of J in V_k^3 for cables)
        num += mp.re(qn(J + 1)) * sum(b1.get((e, e), 0) for e in es)
        den += w
    print(f"k={k}: braid rel {mp.nstr(db, 3)}  Bor-Com {mp.nstr(dw, 3)}  unitarity {mp.nstr(du, 3)}  <beta> = {mp.nstr(num / den, 8)}", flush=True)
