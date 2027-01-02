#!/usr/bin/env python3
"""Helium 1^1S Bethe logarithm as a sum over 1P pseudostates (preregistered).

Preregistered in PREREGISTRATION.md (same directory) before the first run.

1P basis (spatially symmetric, so that the symmetric ground state reaches it under the
symmetric P = p1 + p2):

    f = z1 phi(r1, r2, r12) + z2 phi(r2, r1, r12),  phi = r1^i r2^j r12^k e^{-alpha (r1 + r2)},

i + j + k <= OMEGA, one exponent set per alpha = 4^(m-1) zeta_omega, m = 1 .. K.

Every function is written as zhat . W with W = a1 r1vec + a2 r2vec. Matrix elements are
reduced by the rotational average <(zhat.a)(zhat.b)> = (a.b)/3 to integrals over
(r1, r2, r12) of Laurent polynomials times e^{-beta (r1 + r2)}, which are evaluated exactly
by expvals.K (Q + Q ln2 + Q pi^2; the ln2 and pi^2 parts are asserted to vanish, so S, H and
the dipole vector are exact rationals). Measure r1 r2 r12 dr1 dr2 dr12 (8 pi^2 dropped
everywhere, it cancels).

Pseudostates: mpmath at DPS digits proposes the generalised eigenvalues; certify.py
certifies them by exact Sylvester inertia. No float64 anywhere.

One-electron mode (check 1): the same code path with r2-dependence switched off: W = a1 r1vec,
a1 = r1^i e^{-alpha r1}, V = -Z/r1, measure r1^2 dr1, ground state e^{-Z r1}.
"""
import json
import os
import sys
import time
from fractions import Fraction
from math import factorial  # float64-ok: integer factorial only

import mpmath as mp

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "helium_hylleraas"))
sys.path.insert(0, os.path.join(HERE, "..", "helium_breit_pauli"))
sys.path.insert(0, HERE)
import hylleraas as hy  # noqa: E402
import expvals as ev  # noqa: E402
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

try:
    from gmpy2 import mpq as Q
except ImportError:  # pragma: no cover
    Q = Fraction

DPS = 80
Z = 2
OMEGA_P = 4          # polynomial order i + j + k of each 1P exponent set (fixed before the run)
OMEGA_GROUND = 8     # ground state: the omega = 8 entry of helium-hylleraas.witness.json
THIRD = Q(1, 3)


# ---------------- Laurent polynomials in (r1, r2, r12) -----------------------------------
def padd(p, q, c=1):
    r = dict(p)
    for k, v in q.items():
        x = r.get(k, 0) + c * v
        if x:
            r[k] = x
        else:
            r.pop(k, None)
    return r


def pmul(p, q):
    r = {}
    for (a1, b1, c1), x in p.items():
        for (a2, b2, c2), y in q.items():
            k = (a1 + a2, b1 + b2, c1 + c2)
            r[k] = r.get(k, 0) + x * y
    return {k: v for k, v in r.items() if v}


def pscale(p, c):
    return {k: v * c for k, v in p.items() if v * c}


def mono(a, b, c, coef=1):
    return {(a, b, c): Q(coef)}


def swap(p):
    return {(b, a, c): v for (a, b, c), v in p.items()}


R1SQ, R2SQ = mono(2, 0, 0), mono(0, 2, 0)
CDOT = {(2, 0, 0): Q(1, 2), (0, 2, 0): Q(1, 2), (0, 0, 2): Q(-1, 2)}   # r1vec . r2vec
INV1, INV2, INV12 = mono(-1, 0, 0), mono(0, -1, 0), mono(0, 0, -1)


def dpart(P, var, alpha):
    """partial derivative of P e^{-alpha(r1+r2)} (var 0: r1, 1: r2, 2: r12), prefactor only."""
    r = {}
    for (a, b, c), v in P.items():
        e = (a, b, c)[var]
        if e:
            k = [a, b, c]
            k[var] -= 1
            k = tuple(k)
            r[k] = r.get(k, 0) + v * e
    r = {k: v for k, v in r.items() if v}
    if var in (0, 1) and alpha:
        r = padd(r, P, -alpha)
    return r


def grad(F, k, alpha):
    """nabla_k (F e^{..}) = c1 r1vec + c2 r2vec; returns {1: c1, 2: c2}."""
    F3 = pmul(dpart(F, 2, alpha), INV12)
    if k == 1:
        return {1: padd(pmul(dpart(F, 0, alpha), INV1), F3), 2: pscale(F3, -1)}
    return {1: pscale(F3, -1), 2: padd(pmul(dpart(F, 1, alpha), INV2), F3)}


def rr(m, n):
    if m == n:
        return R1SQ if m == 1 else R2SQ
    return CDOT


def dot(u, v):
    out = {}
    for m in (1, 2):
        for n in (1, 2):
            if u.get(m) and v.get(n):
                out = padd(out, pmul(pmul(u[m], v[n]), rr(m, n)))
    return out


def rdot(m, u):
    out = {}
    for n in (1, 2):
        if u.get(n):
            out = padd(out, pmul(u[n], rr(m, n)))
    return out


# ---------------- integrals ---------------------------------------------------------------
_KC = {}


def kbase(i, j, k):
    key = (i, j, k)
    if key not in _KC:
        n, d = ev.K(i, j, k, 1)
        _KC[key] = (Q(n.a), Q(n.b), Q(n.c), Q(d))
    return _KC[key]


class NonRational(ArithmeticError):
    pass


def integ2(P, beta):
    """int P(r1,r2,r12) e^{-beta(r1+r2)} r1 r2 r12 dr1 dr2 dr12, exact rational."""
    a = b = c = d = Q(0)
    beta = Q(beta)
    for (i, j, k), v in P.items():
        ka, kb, kc, kd = kbase(i + 1, j + 1, k + 1)
        s = v / beta ** (i + j + k + 6)
        a += ka * s
        b += kb * s
        c += kc * s
        d += kd * s
    if b or c or d:
        raise NonRational((b, c, d))
    return a


def integ1(P, beta):
    """one-electron: int P(r1) e^{-beta r1} r1^2 dr1."""
    tot = Q(0)
    beta = Q(beta)
    for (i, j, k), v in P.items():
        assert j == 0 and k == 0 and i >= -2
        tot += v * factorial(i + 2) / beta ** (i + 3)
    return tot


# ---------------- basis ------------------------------------------------------------------
class PFn:
    """zhat . (a1 r1vec + a2 r2vec), common factor e^{-alpha (r1 + r2)} (or e^{-alpha r1})."""

    def __init__(self, W, alpha, label, one_e):
        self.W, self.alpha, self.label, self.one_e = W, Q(alpha), label, one_e
        ks = (1,) if one_e else (1, 2)
        self.G = {k: {m: grad(W[m], k, self.alpha) for m in W} for k in ks}


def p_basis(zeta, K, omega_p, one_e=False):
    out = []
    for m in range(1, K + 1):
        alpha = Q(4) ** (m - 1) * Q(zeta)
        if one_e:
            for i in range(omega_p + 1):
                out.append(PFn({1: mono(i, 0, 0)}, alpha, (m, i, 0, 0), True))
        else:
            for i in range(omega_p + 1):
                for j in range(omega_p + 1 - i):
                    for k in range(omega_p + 1 - i - j):
                        A = mono(i, j, k)
                        out.append(PFn({1: A, 2: swap(A)}, alpha, (m, i, j, k), False))
    return out


def kin_k(f, g, k):
    """grad_k f . grad_k g, rotationally averaged."""
    a, b = f.W.get(k, {}), g.W.get(k, {})
    out = pmul(a, b) if a and b else {}
    acc = {}
    for n, Hn in g.G[k].items():
        if a:
            acc = padd(acc, pmul(a, rdot(n, Hn)))
    for m, Gm in f.G[k].items():
        if b:
            acc = padd(acc, pmul(b, rdot(m, Gm)))
    for m, Gm in f.G[k].items():
        for n, Hn in g.G[k].items():
            acc = padd(acc, pmul(rr(m, n), dot(Gm, Hn)))
    return padd(out, pscale(acc, THIRD))


def p_matrices(B, one_e):
    n = len(B)
    S = [[None] * n for _ in range(n)]
    H = [[None] * n for _ in range(n)]
    V = mono(-1, 0, 0, -Z) if one_e else padd(padd(mono(-1, 0, 0, -Z), mono(0, -1, 0, -Z)),
                                               mono(0, 0, -1, 1))
    integ = integ1 if one_e else integ2
    ks = (1,) if one_e else (1, 2)
    for i in range(n):
        for j in range(i, n):
            f, g = B[i], B[j]
            beta = f.alpha + g.alpha
            ww = pscale(dot(f.W, g.W), THIRD)
            kin = {}
            for k in ks:
                kin = padd(kin, kin_k(f, g, k))
            h = padd(pscale(kin, Q(1, 2)), pmul(V, ww))
            S[i][j] = S[j][i] = integ(ww, beta)
            H[i][j] = H[j][i] = integ(h, beta)
    return S, H


# ---------------- ground state -----------------------------------------------------------
def ground(one_e):
    """returns (list of (poly, zeta)), coefficient vector c normalised, E0, zeta, info."""
    if one_e:
        nrm = integ1(mono(0, 0, 0), 2 * Z)
        return [mono(0, 0, 0)], [1 / mp.sqrt(to_mp(nrm))], mp.mpf(-Z * Z) / 2, Q(Z), \
            {"E0_exact": str(Fraction(-Z * Z, 2))}
    wit = json.load(open(os.path.join(HERE, "..", "helium_hylleraas", "helium-hylleraas.witness.json")))
    rec = [r for r in wit["results"] if r["omega"] == OMEGA_GROUND][0]
    zeta = Fraction(rec["zeta"])
    Bg, S0, H0 = hy.matrices(OMEGA_GROUND, zeta)
    n = len(Bg)
    Sm = mp.matrix([[mp.mpf(x.numerator) / x.denominator for x in r] for r in S0])
    Hm = mp.matrix([[mp.mpf(x.numerator) / x.denominator for x in r] for r in H0])
    L = mp.cholesky(Sm)
    Li = mp.inverse(L)
    A = Li * Hm * Li.T
    A = (A + A.T) / 2
    e, Qm = mp.eigsy(A)
    k0 = min(range(n), key=lambda k: e[k])
    c = Li.T * Qm[:, k0]
    polys = [{k: Q(v) for k, v in ev.basis_poly(f).items()} for f in Bg]
    # normalisation in the (r1,r2,r12) measure used here
    G = [[integ2(pmul(polys[i], polys[j]), 2 * Q(zeta)) for j in range(n)] for i in range(n)]
    nrm = mp.fsum(c[i] * c[j] * to_mp(G[i][j]) for i in range(n) for j in range(n))
    c = [c[i] / mp.sqrt(nrm) for i in range(n)]
    cert = [x for x in wit["exact_certificates"]["intervals"] if x["omega"] == OMEGA_GROUND][0]
    return polys, c, e[k0], Q(zeta), {"omega": OMEGA_GROUND, "zeta": str(zeta),
                                       "E0_certified_interval": [cert["lo"], cert["hi"]]}


def dipole_vector(B, polys, zeta, one_e):
    """D[f][j] = int f . (P_z / -i) g_j = (1/3) W_f . (r1vec g_,1/r1 + r2vec g_,2/r2)."""
    integ = integ1 if one_e else integ2
    Wg = []
    for g in polys:
        w = {1: pmul(dpart(g, 0, zeta), INV1)}
        if not one_e:
            w[2] = pmul(dpart(g, 1, zeta), INV2)
        Wg.append(w)
    return [[integ(pscale(dot(f.W, w), THIRD), f.alpha + zeta) for w in Wg] for f in B]


def to_mp(x):
    return mp.mpf(int(x.numerator)) / int(x.denominator)


def pseudostates(S, H):
    """generalised eigenproblem in the diagonally rescaled basis f_i / sqrt(S_ii) (exact S, H
    untouched; the rescaling only conditions the numeric proposal)."""
    n = len(S)
    sc = [1 / mp.sqrt(to_mp(S[i][i])) for i in range(n)]
    Sm = mp.matrix([[to_mp(S[i][j]) * sc[i] * sc[j] for j in range(n)] for i in range(n)])
    Hm = mp.matrix([[to_mp(H[i][j]) * sc[i] * sc[j] for j in range(n)] for i in range(n)])
    L = mp.cholesky(Sm)
    Li = mp.inverse(L)
    A = Li * Hm * Li.T
    A = (A + A.T) / 2
    e, Qm = mp.eigsy(A)
    order = sorted(range(n), key=lambda k: e[k])
    Li = Li * mp.diag(sc)  # back to the unscaled basis: coefficient = sc * (Li^T Q)
    s_eigs = mp.eigsy(Sm, eigvals_only=True)
    return [e[k] for k in order], Qm, order, Li, [s_eigs[k] for k in range(n)]


def bethe(one_e, K, omega_p=OMEGA_P):
    t0 = time.time()
    polys, c, E0, zeta, ginfo = ground(one_e)
    B = p_basis(zeta, K, omega_p, one_e)
    S, H = p_matrices(B, one_e)
    t1 = time.time()
    D = dipole_vector(B, polys, zeta, one_e)
    d = [mp.fsum(to_mp(D[f][j]) * c[j] for j in range(len(c))) for f in range(len(B))]
    E, Qm, order, Li, s_eigs = pseudostates(S, H)
    t2 = time.time()
    y = Li * mp.matrix(d)
    amps = [mp.fsum(Qm[r, k] * y[r] for r in range(len(B))) for k in order]
    # linear-dependence diagnostic: spectrum of the unit-diagonal overlap matrix
    s_min, s_max = min(s_eigs), max(s_eigs)
    num = den = trk = mp.mpf(0)
    rows = []
    for En, an in zip(E, amps):
        dE = En - E0
        w = an * an
        num += w * dE * mp.log(2 * dE)       # ln k0 in Rydberg units: ln(2 dE / E_h)
        den += w * dE
        trk += w / dE
        rows.append({"E": mp.nstr(En, 30), "amp2": mp.nstr(w, 30)})
    lnk0 = num / den
    return {
        "mode": "one-electron Z=2" if one_e else "helium 1^1S",
        "K_sets": K, "omega_p": omega_p, "n_basis": len(B),
        "exponents": [str(Q(4) ** (m - 1) * zeta) for m in range(1, K + 1)],
        "ground": ginfo, "E0": mp.nstr(E0, 40),
        "numerator_z": mp.nstr(num, 40), "denominator_z": mp.nstr(den, 40),
        "trk_z": mp.nstr(trk, 40),
        "denominator_vector": mp.nstr(3 * den, 40),
        "oscillator_strength_sum": mp.nstr(2 * trk, 40),
        "ln_k0_Ry": mp.nstr(lnk0, 30),
        "overlap_condition_unit_diagonal": {"min_eig_S": mp.nstr(s_min, 10), "max_eig_S": mp.nstr(s_max, 10),
                              "ratio": mp.nstr(s_max / s_min, 10)},
        "lowest_pseudostates": rows[:5], "highest_pseudostate_E": mp.nstr(E[-1], 20),
        "seconds_matrices": round(t1 - t0), "seconds_eigen": round(t2 - t1),
        "_S": S, "_H": H, "_E": E,
    }


PUBLIC = ("mode", "K_sets", "n_basis", "ln_k0_Ry", "numerator_z", "denominator_vector",
          "oscillator_strength_sum", "seconds_matrices", "seconds_eigen")


def run(one_e, K, omega_p, cert):
    r = bethe(one_e, K, omega_p)
    if cert:
        import certify_pseudostates as certify
        ivs = certify.certify(r["_S"], r["_H"], r["_E"])
        r["exact_certificates"] = {"method": "Sylvester inertia of H - E S by exact LDL^T",
                                   "relative_width": str(certify.REL_WIDTH),
                                   "all_certified": all(x["certified"] for x in ivs),
                                   "intervals": ivs}
    pub = {k: v for k, v in r.items() if not k.startswith("_")}
    print(json.dumps({k: pub[k] for k in PUBLIC}, default=_mpf_strict_json_default), flush=True)
    return pub


def main():
    """Default: check 1 (one electron, Z = 2) on the preregistered sets K = 3, 4, 5, certified,
    plus a labelled diagnostic beyond the preregistered exponent rule. The helium run is a
    separate step (--helium) and is made only after checks 1-3 pass (PREREGISTRATION.md)."""
    with mp.workdps(DPS):
        if "--helium" in sys.argv[1:]:
            res = [run(False, K, OMEGA_P, True) for K in (3, 4, 5)]
            atomic_write_json(
                os.path.join(HERE, "helium-bethe-log.helium.json"),
                {"probe": "helium_bethe_log", "helium": res},
                indent=1,
                ensure_ascii=True,
                default=_mpf_strict_json_default,
            )
            return
        check1 = [run(True, K, OMEGA_P, True) for K in (3, 4, 5)]
        diag = []
        for om in (OMEGA_P, 8):
            for K in (5, 6, 7, 8, 9, 10, 12):
                r = run(True, K, om, False)
                diag.append({k: r[k] for k in ("K_sets", "omega_p", "n_basis", "ln_k0_Ry",
                                               "denominator_vector", "oscillator_strength_sum",
                                               "overlap_condition_unit_diagonal")})
        wit = {"probe": "helium_bethe_log", "preregistration": "PREREGISTRATION.md",
               "units": "energies Hartree; ln k0 in Rydberg units, ln(2 dE / E_h)", "dps": DPS, "Z": Z,
               "omega_p": OMEGA_P,
               "check1_one_electron_preregistered_sets": check1,
               "diagnostic_beyond_preregistered_K": {
                   "note": "Not preregistered. More exponent sets 4^(m-1) Z, m = 1..K, to separate "
                           "basis truncation from code error. Not certified; no prediction uses it.",
                   "rows": diag},
               "helium": {"status": "not run",
                          "reason": "check 1 failed at the preregistered basis (see compare.py, "
                                    "FINDINGS.md); PREREGISTRATION.md says stop"}}
        out = os.path.join(HERE, "helium-bethe-log.witness.json")
        # The "v2" entry points at the v2 run's own witness and is written after it; keep it.
        if os.path.exists(out):
            prev = json.load(open(out))
            if "v2" in prev:
                wit["v2"] = prev["v2"]
        wit.update({"q0Anchor": "independent", "q0AnchorReason": 'atomic problem at classical coupling (Hartree units, exact rationals); the producer never reads q0'})
        atomic_write_json(out, wit, indent=1, ensure_ascii=True)

if __name__ == "__main__":
    main()
