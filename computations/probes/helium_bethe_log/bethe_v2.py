#!/usr/bin/env python3
"""Helium 1^1S Bethe logarithm, v2 basis (PREREGISTRATION-v2.md).

v2 changes only the 1P basis of bethe.py (v1). Each basis function is

    f = z1 phi(r1, r2, r12) + z2 phi(r2, r1, r12),
    phi = r1^i r2^j r12^k e^{-alpha_m r1 - beta r2},  alpha_m = 4^(m-1) zeta,  beta = zeta,

with (i, j, k) taken from the per-set rule RULES[name][m] (PREREGISTRATION-v2.md (b)). The
active electron (the one carrying z) gets the exponent ladder; the spectator keeps the
ground-state exponent. Because the two halves of f have different exponentials, every function
is a list of terms zhat . (W1 r1vec + W2 r2vec) e^{-a1 r1 - a2 r2}, and the integrals are the
unequal-exponent Hylleraas integrals of `hint`, exact rationals in (a1, a2) (all integrand
exponents are >= 0 after the measure r1 r2 r12, asserted).

Everything else is bethe.py: the ground state (omega = 8, zeta = 39/16), the dipole operator, the
units (ln k0 in Rydberg units, ln(2 dE / E_h)), the mpmath proposal of the pseudostates. The
energies are certified by certify_v2.py (exact congruence + diagonal dominance, Sylvester
inertia over Q). No float64 anywhere.

Modes: --select (one-electron check 1 at the v2 rule, certified; written before any helium
run), --indep (code validation: the helium code path with the electron-electron term and all
correlation switched off, whose exact answer is the one-electron one), --helium (the blind run).
"""
import json
import os
import sys
import time
from fractions import Fraction
from math import comb, factorial  # float64-ok: integer combinatorics only

import mpmath as mp

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
import bethe as b1  # noqa: E402  (v1 helpers: polynomials, ground state, proposal)
from qou_substrate.witness import atomic_write_json  # noqa: E402  (fills engine/scriptFile/commitSha, I14)
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)

Q = b1.Q
DPS = 80
DPS_CHECK = 120      # safeguard (c): the same sums recomputed at this precision
Z = 2
K_SETS = 10
RATIO = 4

# ---------------- v2 polynomial rule (PREREGISTRATION-v2.md (b)) -------------------------
# per set m = 1..10: (I_m, J_m, kappa_m): i <= I_m, j + k <= J_m, k <= kappa_m
RULES = {
    "main": [(6, 3, 2), (5, 2, 1), (4, 2, 1)] + [(3, 1, 1)] * 7,
    "comparison": [(5, 2, 1), (4, 1, 1), (3, 1, 1)] + [(3, 1, 0)] * 7,
}


def triples(I, J, kap):
    return [(i, j, k) for i in range(I + 1) for k in range(kap + 1) for j in range(J + 1 - k)]


def rule_sizes(name):
    return [len(triples(*r)) for r in RULES[name]]


# ---------------- unequal-exponent Hylleraas integrals -----------------------------------
_T = {}


def tri_lower(P, Qe, a, b):
    """int_0^inf dr2 r2^Q e^{-b r2} int_0^r2 dr1 r1^P e^{-a r1}, exact (P, Q >= 0)."""
    key = (P, Qe, a, b)
    if key not in _T:
        s = Q(factorial(Qe)) / b ** (Qe + 1)
        ab = a + b
        for l in range(P + 1):
            s -= a ** l * Q(factorial(Qe + l), factorial(l)) / ab ** (Qe + l + 1)
        _T[key] = Q(factorial(P)) / a ** (P + 1) * s
    return _T[key]


_I = {}


def hint(p, q, n, a, b):
    """int r1^p r2^q r12^n e^{-a r1 - b r2} dr1 dr2 dr12 over |r1-r2| <= r12 <= r1+r2."""
    assert p >= 0 and q >= 0 and n >= 0, (p, q, n)
    key = (p, q, n, a, b)
    if key not in _I:
        tot = Q(0)
        for l in range(1, n + 2, 2):
            c = Q(2 * comb(n + 1, l), n + 1)
            tot += c * tri_lower(p + l, q + n + 1 - l, a, b)       # r1 < r2
            tot += c * tri_lower(q + l, p + n + 1 - l, b, a)       # r2 < r1
        _I[key] = tot
    return _I[key]


def integ_ab(P, a, b):
    """int P e^{-a r1 - b r2} r1 r2 r12 dr1 dr2 dr12."""
    tot = Q(0)
    for (i, j, k), v in P.items():
        tot += v * hint(i + 1, j + 1, k + 1, a, b)
    return tot


def integ1(P, a):
    return b1.integ1(P, a)


# ---------------- basis functions as lists of terms ----------------------------------------
def dpart(P, var, a):
    """derivative of P e^{-a r_var} w.r.t. r_var (var 0, 1) or r12 (var 2), prefactor only."""
    r = {}
    for (x, y, z), v in P.items():
        e = (x, y, z)[var]
        if e:
            k = [x, y, z]
            k[var] -= 1
            k = tuple(k)
            r[k] = r.get(k, 0) + v * e
    r = {k: v for k, v in r.items() if v}
    if var in (0, 1) and a:
        r = b1.padd(r, P, -a)
    return r


def grad(F, k, a1, a2):
    F3 = b1.pmul(dpart(F, 2, 0), b1.INV12)
    if k == 1:
        return {1: b1.padd(b1.pmul(dpart(F, 0, a1), b1.INV1), F3), 2: b1.pscale(F3, -1)}
    return {1: b1.pscale(F3, -1), 2: b1.padd(b1.pmul(dpart(F, 1, a2), b1.INV2), F3)}


class Term:
    def __init__(self, W, a1, a2, one_e):
        self.W, self.a1, self.a2 = W, Q(a1), Q(a2)
        ks = (1,) if one_e else (1, 2)
        self.G = {k: {m: grad(W[m], k, self.a1, self.a2) for m in W} for k in ks}


class Fn:
    """f = direct + exchange. Only the direct term is stored; by the r1 <-> r2 symmetry of
    the basis, <f|O|g> = 2 (<d_f|O|d_g> + <d_f|O|e_g>) for every symmetric O."""

    def __init__(self, i, j, k, alpha, beta, label, one_e):
        self.label, self.one_e = label, one_e
        A = b1.mono(i, j, k)
        if one_e:
            self.d = Term({1: A}, alpha, 0, True)
            self.e = None
        else:
            self.d = Term({1: A}, alpha, beta, False)             # z1 phi(r1, r2)
            self.e = Term({2: b1.swap(A)}, beta, alpha, False)    # z2 phi(r2, r1)


def p_basis(zeta, rule, one_e=False):
    out = []
    for m in range(1, len(rule) + 1):
        alpha = Q(RATIO) ** (m - 1) * Q(zeta)
        I, J, kap = rule[m - 1]
        if one_e:
            for i in range(I + 1):
                out.append(Fn(i, 0, 0, alpha, 0, (m, i, 0, 0), True))
        else:
            for (i, j, k) in triples(I, J, kap):
                out.append(Fn(i, j, k, alpha, zeta, (m, i, j, k), False))
    return out


def kin_k(f, g, k):
    a, bb = f.W.get(k, {}), g.W.get(k, {})
    out = b1.pmul(a, bb) if a and bb else {}
    acc = {}
    for n, Hn in g.G[k].items():
        if a:
            acc = b1.padd(acc, b1.pmul(a, b1.rdot(n, Hn)))
    for m, Gm in f.G[k].items():
        if bb:
            acc = b1.padd(acc, b1.pmul(bb, b1.rdot(m, Gm)))
    for m, Gm in f.G[k].items():
        for n, Hn in g.G[k].items():
            acc = b1.padd(acc, b1.pmul(b1.rr(m, n), b1.dot(Gm, Hn)))
    return b1.padd(out, b1.pscale(acc, b1.THIRD))


def potential(one_e, ee=True):
    if one_e:
        return b1.mono(-1, 0, 0, -Z)
    V = b1.padd(b1.mono(-1, 0, 0, -Z), b1.mono(0, -1, 0, -Z))
    return b1.padd(V, b1.mono(0, 0, -1, 1)) if ee else V


def term_pair(s, t, V, one_e):
    ks = (1,) if one_e else (1, 2)
    ww = b1.pscale(b1.dot(s.W, t.W), b1.THIRD)
    kin = {}
    for k in ks:
        kin = b1.padd(kin, kin_k(s, t, k))
    h = b1.padd(b1.pscale(kin, Q(1, 2)), b1.pmul(V, ww))
    if one_e:
        return integ1(ww, s.a1 + t.a1), integ1(h, s.a1 + t.a1)
    a, bb = s.a1 + t.a1, s.a2 + t.a2
    return integ_ab(ww, a, bb), integ_ab(h, a, bb)


def p_matrices(B, one_e, ee=True):
    n = len(B)
    S = [[None] * n for _ in range(n)]
    H = [[None] * n for _ in range(n)]
    V = potential(one_e, ee)
    for i in range(n):
        for j in range(i, n):
            f, g = B[i], B[j]
            s, h = term_pair(f.d, g.d, V, one_e)
            if not one_e:
                s2, h2 = term_pair(f.d, g.e, V, one_e)
                s, h = 2 * (s + s2), 2 * (h + h2)
            S[i][j] = S[j][i] = s
            H[i][j] = H[j][i] = h
    return S, H


def dipole_vector(B, polys, zeta, one_e):
    """D[f][j] = <f | (P_z / -i) g_j>, ground function g_j = poly_j e^{-zeta (r1 + r2)}."""
    zeta = Q(zeta)
    Wg = []
    for g in polys:
        w = {1: b1.pmul(dpart(g, 0, zeta), b1.INV1)}
        if not one_e:
            w[2] = b1.pmul(dpart(g, 1, zeta), b1.INV2)
        Wg.append(w)
    out = []
    for f in B:
        s = f.d
        row = []
        for w in Wg:
            P = b1.pscale(b1.dot(s.W, w), b1.THIRD)
            if one_e:
                row.append(integ1(P, s.a1 + zeta))
            else:
                row.append(2 * integ_ab(P, s.a1 + zeta, s.a2 + zeta))
        out.append(row)
    return out


def ground_indep():
    """independent electrons (no 1/r12): psi0 = e^{-Z(r1 + r2)}, E0 = -Z^2 exactly."""
    zeta = Q(Z)
    nrm = integ_ab(b1.mono(0, 0, 0), 2 * zeta, 2 * zeta)
    return [b1.mono(0, 0, 0)], [1 / mp.sqrt(b1.to_mp(nrm))], mp.mpf(-Z * Z), zeta, \
        {"E0_exact": str(-Z * Z), "note": "independent-electron analogue, psi0 = e^{-2(r1+r2)}"}


def sums(E, amps, E0):
    num = den = trk = mp.mpf(0)
    for En, an in zip(E, amps):
        dE = En - E0
        w = an * an
        num += w * dE * mp.log(2 * dE)
        den += w * dE
        trk += w / dE
    return num, den, trk


def proposal(S, H, d_exact, c):
    d = [mp.fsum(b1.to_mp(d_exact[f][j]) * c[j] for j in range(len(c))) for f in range(len(S))]
    E, Qm, order, Li, s_eigs = b1.pseudostates(S, H)
    y = Li * mp.matrix(d)
    n = len(S)
    amps = [mp.fsum(Qm[r, k] * y[r] for r in range(n)) for k in order]
    X = Li.T * Qm          # generalised eigenvectors (columns), in the unscaled basis
    Xs = [[X[i, k] for k in order] for i in range(n)]
    return E, amps, Xs, s_eigs


def bethe(mode, rule_name, certify=True, check_dps=True):
    """mode: 'one' (check 1), 'indep' (code validation), 'helium'."""
    t0 = time.time()
    one_e = mode == "one"
    if mode == "one":
        polys, c, E0, zeta, ginfo = b1.ground(True)
    elif mode == "indep":
        polys, c, E0, zeta, ginfo = ground_indep()
    else:
        polys, c, E0, zeta, ginfo = b1.ground(False)
    rule = RULES[rule_name]
    B = p_basis(zeta, rule, one_e)
    S, H = p_matrices(B, one_e, ee=(mode == "helium"))
    D = dipole_vector(B, polys, zeta, one_e)
    t1 = time.time()
    E, amps, X, s_eigs = proposal(S, H, D, c)
    num, den, trk = sums(E, amps, E0)
    t2 = time.time()
    rec = {
        "mode": {"one": "one-electron Z=2", "indep": "independent electrons Z=2 (code check)",
                 "helium": "helium 1^1S"}[mode],
        "rule": rule_name, "rule_I_J_kappa_per_set": [list(r) for r in rule],
        "K_sets": len(rule), "n_basis": len(B),
        "exponents_alpha": [str(Q(RATIO) ** (m - 1) * zeta) for m in range(1, len(rule) + 1)],
        "beta": str(zeta) if not one_e else None,
        "ground": ginfo, "E0": mp.nstr(E0, 40),
        "numerator_z": mp.nstr(num, 40), "denominator_z": mp.nstr(den, 40),
        "denominator_vector": mp.nstr(3 * den, 40),
        "oscillator_strength_sum": mp.nstr(2 * trk, 40),
        "ln_k0_Ry": mp.nstr(num / den, 30),
        "overlap_condition_unit_diagonal": mp.nstr(max(s_eigs) / min(s_eigs), 10),
        "lowest_pseudostates": [mp.nstr(x, 25) for x in E[:5]],
        "highest_pseudostate_E": mp.nstr(E[-1], 20),
        "seconds_matrices": round(t1 - t0), "seconds_eigen": round(t2 - t1),
    }
    print(json.dumps({k: rec[k] for k in ("mode", "rule", "n_basis", "ln_k0_Ry",
                                          "denominator_vector", "oscillator_strength_sum",
                                          "overlap_condition_unit_diagonal",
                                          "seconds_matrices", "seconds_eigen")}, default=_mpf_strict_json_default), flush=True)
    if check_dps:
        # safeguard (c): the whole proposal again at DPS_CHECK digits
        with mp.workdps(DPS_CHECK):
            if mode == "helium":
                polys2, c2, E02, _, _ = b1.ground(False)
            elif mode == "indep":
                polys2, c2, E02, _, _ = ground_indep()
            else:
                polys2, c2, E02, _, _ = b1.ground(True)
            E2, amps2, _, _ = proposal(S, H, D, c2)
            n2, d2, _ = sums(E2, amps2, E02)
            diff = abs(n2 / d2 - num / den)
            rec["precision_check"] = {"dps": DPS_CHECK, "ln_k0_Ry": mp.nstr(n2 / d2, 30),
                                      "abs_diff": mp.nstr(diff, 5),
                                      "pass": bool(diff < mp.mpf(10) ** -15)}
        print(json.dumps({"precision_check": rec["precision_check"]}, default=_mpf_strict_json_default), flush=True)
    if certify:
        import certify_v2
        t3 = time.time()
        rec["exact_certificates"] = certify_v2.certify(S, H, E, X)
        rec["seconds_certify"] = round(time.time() - t3)
        print(json.dumps({"all_certified": rec["exact_certificates"]["all_certified"],
                          "seconds_certify": rec["seconds_certify"]}, default=_mpf_strict_json_default), flush=True)
    return rec


def main():
    with mp.workdps(DPS):
        args = sys.argv[1:]
        out = os.path.join(HERE, "helium-bethe-log-v2.witness.json")
        wit = json.load(open(out)) if os.path.exists(out) else {
            "probe": "helium_bethe_log", "preregistration": "PREREGISTRATION-v2.md",
            "units": "energies Hartree; ln k0 in Rydberg units, ln(2 dE / E_h)", "dps": DPS, "Z": Z}
        if "--select" in args:
            wit["check1_v2_one_electron"] = [bethe("one", r) for r in ("main", "comparison")]
            wit["code_check_independent_electrons"] = [bethe("indep", "main", certify=False)]
        if "--helium" in args:
            wit["helium"] = [bethe("helium", r) for r in ("comparison", "main")]
        wit.update({"q0Anchor": "independent", "q0AnchorReason": 'atomic problem at classical coupling (Hartree units, exact rationals); the producer never reads q0'})
        atomic_write_json(out, wit, indent=1, ensure_ascii=True)

if __name__ == "__main__":
    main()
