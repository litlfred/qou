#!/usr/bin/env python3
"""Lamb high-energy constant from on-shell intermediate states (hole theory, Coulomb gauge).

Preregistered in PREREGISTRATION.md (this directory). Exact throughout: sympy rationals,
the field Q(s) with s = k + sqrt(m^2 + k^2) (Euler's substitution), exact sphere moments.
No float, no numerical integration. Units m = 1; every integrand is per dk in units of alpha/pi.

Objects (all on shell):
  eps(P) = sqrt(1 + P^2), Lam_pm(P) = (eps +- H0(P)) / (2 eps), H0(P) = alpha.P + beta.
  Transverse modes: energy k, polarisation sum delta_ij - n_i n_j.
  Hole-theory resolvent R = Lam_+ / (E - k - H) + Lam_- / (E + k - H).
  Instantaneous Coulomb: sgn(H) = Lam_+ - Lam_-.
  First order in V: divided differences f[l2, l1] over the four sign pairs.
"""
import json
import sys
from pathlib import Path


def prod(xs):
    r = 1
    for x in xs:
        r *= x
    return r

import sympy as sp
from sympy import QQ, Rational as Q
from sympy.polys.rings import ring

OUT = Path(__file__).resolve().parent

s = sp.Symbol("s", positive=True)
KF = QQ.frac_field(s)
R, nx, ny, nz, jj = ring("nx,ny,nz,j", KF)   # j is the imaginary unit, reduced by j^2 = -1
NV = (nx, ny, nz)
ONE, ZERO = R(1), R(0)
kk = KF.convert((s**2 - 1) / (2 * s))        # photon energy k
ww = KF.convert((s**2 + 1) / (2 * s))        # electron energy at momentum k: sqrt(1 + k^2)
assert ww * ww - kk * kk == KF.one


def red(p):
    """Reduce j^2 = -1."""
    out = R(0)
    for mon, c in p.terms():
        e = mon[3]
        sgn = -1 if (e // 2) % 2 else 1
        out += R({(mon[0], mon[1], mon[2], e % 2): c * sgn})
    return out


# ---- truncated series in t (order 2), coefficients ring elements or 4x4 lists ----
ORD = 3


def _sum(xs):
    out = xs[0]
    for x in xs[1:]:
        out = add(out, x)
    return out


def add(a, b):
    if isinstance(a, list):
        return [[add(a[i][j], b[i][j]) for j in range(len(a[0]))] for i in range(len(a))]
    return a + b


def scal(c, a):
    if isinstance(a, list):
        return [[scal(c, a[i][j]) for j in range(len(a[0]))] for i in range(len(a))]
    return red(c * a)


def mm(a, b):
    """Matrix/vector product of nested lists of ring elements."""
    if not isinstance(a, list) and not isinstance(b, list):
        return red(a * b)
    if not isinstance(a, list):
        return scal(a, b)
    if not isinstance(b, list):
        return scal(b, a)
    n, m_, p_ = len(a), len(b), len(b[0])
    return [[red(_sum([a[i][l] * b[l][c] for l in range(m_)])) for c in range(p_)] for i in range(n)]


def ser_add(a, b):
    return [add(a[i], b[i]) for i in range(ORD)]


def ser_mul(a, b):
    return [_sum([mm(a[i], b[n - i]) for i in range(n + 1)]) for n in range(ORD)]


def ser_inv(x):
    """1/x for a scalar series whose t^0 term is a nonzero constant (no n, no j)."""
    x0 = x[0]
    assert x0.is_ground, x0
    i0 = R(KF.one / x0.LC)
    return [i0, red(-x[1] * i0 * i0), red((x[1] * x[1] - x[0] * x[2]) * i0 * i0 * i0)]


def sconst(c):
    return [R(c), ZERO, ZERO]


# ---- Dirac matrices (Dirac representation) ----
I2 = [[ONE, ZERO], [ZERO, ONE]]
SX = [[ZERO, ONE], [ONE, ZERO]]
SY = [[ZERO, -jj], [jj, ZERO]]
SZ = [[ONE, ZERO], [ZERO, -ONE]]


def blk(a, b, c, d):
    return [a[0] + b[0], a[1] + b[1], c[0] + d[0], c[1] + d[1]]


Z2 = [[ZERO, ZERO], [ZERO, ZERO]]
BETA = blk(I2, Z2, Z2, [[-ONE, ZERO], [ZERO, -ONE]])
ALPHA = [blk(Z2, S, S, Z2) for S in (SX, SY, SZ)]
ID4 = [[ONE if i == j else ZERO for j in range(4)] for i in range(4)]
Z4 = [[ZERO] * 4 for _ in range(4)]


def lin(coeffs, mats):
    out = [[ZERO] * len(mats[0][0]) for _ in mats[0]]
    for c, M in zip(coeffs, mats):
        out = add(out, scal(c, M))
    return out


ALPHA_N = lin(NV, ALPHA)


def momentum(a):
    """P = t a - k n; returns (eps series, H0 series)."""
    a = [KF.convert(x) for x in a]
    an = R(0) + sum((R(a[i]) * NV[i] for i in range(3)), start=R(0))
    a2 = sum((x * x for x in a), start=KF.zero)
    d1 = R(-2 * kk) * an
    d2 = R(a2)
    w = R(ww)
    eps = [w, red(d1 * R(1 / (2 * ww))), red(d2 * R(1 / (2 * ww)) - d1 * d1 * R(1 / (8 * ww ** 3)))]
    H0 = [add(BETA, scal(R(-kk), ALPHA_N)), lin([R(x) for x in a], ALPHA), Z4]
    return eps, H0


def projectors(eps, H0):
    inv2e = [scal(R(Q(1, 2)), x) for x in ser_inv(eps)]
    epsI = [scal(e, ID4) for e in eps]
    lp = ser_mul(inv2e, ser_add(epsI, H0))
    lm = ser_mul(inv2e, ser_add(epsI, [scal(R(-1), h) for h in H0]))
    return lp, lm


def spinor(a, spin):
    """u_p, u^dagger u = 1, p = t a (a real, in the xz-plane so u is real)."""
    a = [KF.convert(x) for x in a]
    a2 = sum((x * x for x in a), start=KF.zero)
    # N = sqrt((e+1)/(2e)), e = sqrt(1 + t^2 a2): N = 1 - t^2 a2/16 + ...
    N = [ONE, ZERO, R(-a2 / 8)]
    # 1/(e+1) = 1/2 - t^2 a2/8 + ...  ; small comp = (sigma.p chi)/(e+1), first order in t
    chi = [ONE, ZERO] if spin == 0 else [ZERO, ONE]
    sp_ = lin([R(x) for x in a], [SX, SY, SZ])
    lower1 = [red(sum((sp_[i][l] * chi[l] for l in range(2)), start=R(0)) * R(Q(1, 2))) for i in range(2)]
    up = [[chi[0]], [chi[1]], [ZERO], [ZERO]]
    l1 = [[ZERO], [ZERO], [lower1[0]], [lower1[1]]]
    # lower component at t^2 is zero (sigma.p is first order, 1/(e+1) correction is t^2 -> t^3)
    col = [up, l1, [[ZERO]] * 4]
    return [_sum([scal(N[i], col[n - i]) for i in range(n + 1)]) for n in range(ORD)]


def dagger(col):
    # u is real except possibly j terms; conj: j -> -j
    def conj(x):
        out = R(0)
        for mon, c in x.terms():
            out += R({mon: c * (-1) ** mon[3]})
        return out
    return [[[conj(col[n][i][0]) for i in range(4)]] for n in range(ORD)]


def sandwich(ud, M, u):
    return ser_mul(ser_mul(ud, M), u)


def scalar_of(x):
    return [xx[0][0] if isinstance(xx, list) else xx for xx in x]


def polsum(ud, X, u):
    """sum_ij (delta_ij - n_i n_j) ud alpha_i X alpha_j u, as a scalar series."""
    tot = None
    for i in range(3):
        left = ser_mul(ud, sconst_m(ALPHA[i]))
        right = ser_mul(sconst_m(ALPHA[i]), u)
        term = ser_mul(ser_mul(left, X), right)
        tot = term if tot is None else ser_add(tot, term)
    left = ser_mul(ud, sconst_m(ALPHA_N))
    right = ser_mul(sconst_m(ALPHA_N), u)
    term = ser_mul(ser_mul(left, X), right)
    return [red(tot[n][0][0] - term[n][0][0]) for n in range(ORD)]


def sconst_m(M):
    return [M, Z4, Z4]


# ---- sphere average ----
def dfact(n):
    return prod(range(n, 0, -2)) if n > 0 else 1


def sphere_avg(p):
    out = KF.zero
    for mon, c in p.terms():
        a, b, cc, e = mon
        if a % 2 or b % 2 or cc % 2:
            continue
        assert e == 0, "imaginary part survived the average"
        out += c * KF.convert(Q(dfact(a - 1) * dfact(b - 1) * dfact(cc - 1), dfact(a + b + cc + 1)))
    return out


def has_j(p):
    return any(mon[3] for mon, c in p.terms())


# ---- the amplitude for given p = t a, p' = t b, spins ----
def amplitude(a, b, sa, sb, gam=None, legs=True):
    gam = ID4 if gam is None else gam
    eps1, H1 = momentum(a)          # p - k n
    eps2, H2 = momentum(b)          # p' - k n
    lp1, lm1 = projectors(eps1, H1)
    lp2, lm2 = projectors(eps2, H2)
    a2 = sum((KF.convert(x) ** 2 for x in a), start=KF.zero)
    b2 = sum((KF.convert(x) ** 2 for x in b), start=KF.zero)
    assert a2 == b2, "on-shell energy E is common only for |p| = |p'|"
    E = [ONE, ZERO, R(a2 / 2)]
    k = R(kk)
    mk = sconst(-kk)
    pk = sconst(kk)
    # scalar denominators
    def neg(x):
        return [red(-y) for y in x]
    Am1 = ser_add(ser_add(E, mk), neg(eps1))   # E - k - eps1
    Am2 = ser_add(ser_add(E, mk), neg(eps2))
    Ap1 = ser_add(ser_add(E, pk), eps1)        # E + k + eps1
    Ap2 = ser_add(ser_add(E, pk), eps2)
    iAm1, iAm2, iAp1, iAp2 = map(ser_inv, (Am1, Am2, Ap1, Ap2))
    iS = ser_inv(ser_add(eps1, eps2))
    f_pp = ser_mul(iAm2, iAm1)
    f_mm = ser_mul(iAp2, iAp1)
    f_pm = ser_mul(ser_add(iAm2, neg(iAp1)), iS)          # [1/(E-k-e2) - 1/(E+k+e1)]/(e2+e1)
    f_mp = ser_mul(ser_add(iAm1, neg(iAp2)), iS)          # [1/(E+k+e2) - 1/(E-k-e1)]/(-e2-e1)

    def M(Lx, Ly, f):
        return ser_mul(ser_mul(ser_mul(Lx, sconst_m(gam)), Ly), [scal(c, ID4) for c in f])
    D = {"T++": M(lp2, lp1, f_pp), "T--": M(lm2, lm1, f_mm),
         "T+-": M(lp2, lm1, f_pm), "T-+": M(lm2, lp1, f_mp)}
    u = spinor(a, sa)
    ud = dagger(spinor(b, sb))
    parts = {}
    for key, X in D.items():
        sc = polsum(ud, X, u)
        parts[key] = [red(k * x) for x in sc]               # per dk: k * <...>
    # Coulomb one-potential: (Lam+ Lam- + Lam- Lam+) * 2/(e1+e2)
    two_iS = [scal(R(2), c) for c in iS]
    G = sconst_m(gam)
    Cmat = ser_mul(ser_add(ser_mul(ser_mul(lp2, G), lm1), ser_mul(ser_mul(lm2, G), lp1)), [scal(c, ID4) for c in two_iS])
    parts["C"] = scalar_of(sandwich(ud, Cmat, u))
    # legs: (1/2)(dZ_p + dZ_p') u'^dagger u, dZ = u^dagger dR/dE u (polarisation-summed), times k
    def dZ(lp, lm, iAm, iAp, a_, sa_):
        uu = spinor(a_, sa_)
        uud = dagger(uu)
        dR = ser_add(ser_mul(lp, [scal(red(-c), ID4) for c in ser_mul(iAm, iAm)]),
                     ser_mul(lm, [scal(red(-c), ID4) for c in ser_mul(iAp, iAp)]))
        return [red(k * x) for x in polsum(uud, dR, uu)]
    # dZ is spin-diagonal; use the same spin index as the respective leg
    zp = dZ(lp1, lm1, iAm1, iAp1, a, sa)
    zq = dZ(lp2, lm2, iAm2, iAp2, b, sb)
    tree = scalar_of(sandwich(ud, sconst_m(gam), u))
    half = [scal(R(Q(1, 2)), x) for x in ser_add(zp, zq)]
    parts["Z"] = scalar_of(ser_mul(half, tree))
    if legs:
        parts["L"] = offdiag_legs(a, b, ud, u, E, gam)
    return parts, tree


def polsum_mat(X):
    tot = None
    for i in range(3):
        term = ser_mul(ser_mul(sconst_m(ALPHA[i]), X), sconst_m(ALPHA[i]))
        tot = term if tot is None else ser_add(tot, term)
    term = ser_mul(ser_mul(sconst_m(ALPHA_N), X), sconst_m(ALPHA_N))
    return ser_add(tot, [scal(R(-1), x) for x in term])


def free_sigma(a, E):
    """Free self-energy at p = t a, per dk in alpha/pi units, transverse (times k) and Coulomb."""
    eps, H = momentum(a)
    lp, lm = projectors(eps, H)
    neg = [red(-y) for y in eps]
    iAm = ser_inv(ser_add(ser_add(E, sconst(-kk)), neg))
    iAp = ser_inv(ser_add(ser_add(E, sconst(kk)), eps))
    Rm = ser_add(ser_mul(lp, [scal(c, ID4) for c in iAm]), ser_mul(lm, [scal(c, ID4) for c in iAp]))
    T = [scal(R(kk), x) for x in polsum_mat(Rm)]
    C = ser_add(lp, [scal(R(-1), x) for x in lm])
    return ser_add(T, C)


_DM = None


def delta_m():
    """dm per dk: the rest-frame self-energy u0^dagger Sigma(E=1, p=0) u0 (transverse + Coulomb)."""
    global _DM
    if _DM is None:
        S0 = free_sigma([0, 0, 0], [ONE, ZERO, ZERO])
        u0 = spinor([0, 0, 0], 0)
        _DM = sphere_avg(scalar_of(ser_mul(ser_mul(dagger(u0), S0), u0))[0])
    return _DM


def offdiag_legs(a, b, ud, u, E, gam):
    """Pair admixture of the external legs: the potential makes a negative-energy component
    Lam_-(p) gam u /(E + eps_p) that the free self-energy (minus dm beta) connects back to u."""
    a2 = sum((KF.convert(x) ** 2 for x in a), start=KF.zero)
    G = sconst_m(gam)
    inv2E = ser_inv([R(2), ZERO, R(a2)])
    out = None
    for pm, side in ((b, "final"), (a, "initial")):
        Sp = ser_add(free_sigma(pm, E), sconst_m(scal(R(-delta_m()), BETA)))
        Hp = [BETA, lin([R(KF.convert(x)) for x in pm], ALPHA), Z4]
        epsp = [ONE, ZERO, R(a2 / 2)]
        ie = [scal(R(Q(1, 2)), x) for x in ser_inv(epsp)]
        Lm = ser_mul(ie, ser_add([scal(e, ID4) for e in epsp], [scal(R(-1), h) for h in Hp]))
        Lm = ser_mul(Lm, [scal(c, ID4) for c in inv2E])
        if side == "final":
            val = ser_mul(ser_mul(ser_mul(ser_mul(ud, Sp), Lm), G), u)
        else:
            val = ser_mul(ser_mul(ser_mul(ser_mul(ud, G), Lm), Sp), u)
        val = scalar_of(val)
        out = val if out is None else [red(x + y) for x, y in zip(out, val)]
    return out


def averaged(parts, order):
    return {key: sphere_avg(v[order]) for key, v in parts.items()}


# ---- exact radial integrals ----
K = sp.Symbol("K", positive=True)


def radial(f_KF, lower_from_K=True):
    """int dk f(k) from K (or 0) to infinity, f given in Q(s); dk = (s^2+1)/(2 s^2) ds.
    Returns the expansion c_log * ln K + c0 + (positive powers dropped, negative powers kept)."""
    f = sp.together(KF.to_sympy(f_KF) * (s**2 + 1) / (2 * s**2))
    F = sp.integrate(sp.apart(f, s), s)
    top = sp.limit(F, s, sp.oo)
    if lower_from_K:
        sK = K + sp.sqrt(1 + K**2)
        val = top - F.subs(s, sK)
        ser = sp.series(val, K, 0, 1).removeO()
    else:
        val = top - sp.limit(F, s, 1, "+")
        ser = val
    return sp.expand(sp.simplify(ser))


GROUPS = {
    "transverse same-sign + legs dZ (T++, T--, Z)": ("T++", "T--", "Z"),
    "transverse pair made by the potential (T+-, T-+)": ("T+-", "T-+"),
    "instantaneous Coulomb (C)": ("C",),
    "pair admixture of the legs with dm*beta (L)": ("L",),
}
VARIANTS = {
    "A: mass operator (whole free self-energy) subtracted, no L": ("T++", "T--", "Z", "T+-", "T-+", "C"),
    "B: dm*beta counterterm, L kept": ("T++", "T--", "Z", "T+-", "T-+", "C", "L"),
}


def total_of(av, keys):
    return sum((av[k_] for k_ in keys), start=KF.zero)


def S(x):
    return str(sp.nsimplify(x)) if not isinstance(x, str) else x


def main():
    W = {"probe": "lamb_onshell", "date": "2026-12-22",
         "preregistration": "computations/probes/lamb_onshell/PREREGISTRATION.md",
         "units": "m = 1; amplitudes per unit V(q); integrals in units alpha/pi unless stated; "
                  "'bracket' means the constant c in (alpha/3pi)[ln(m/2K) + c] <nabla^2 V>/m^2",
         "exact": "sympy rationals over Q(s), s = k + sqrt(1+k^2); no float anywhere"}
    kS = sp.Symbol("k", positive=True)

    # C5 self-mass tails
    S0 = free_sigma([0, 0, 0], [ONE, ZERO, ZERO])
    u0 = spinor([0, 0, 0], 0)
    eps0, H00 = momentum([0, 0, 0])
    lp0, lm0 = projectors(eps0, H00)
    selfC = sphere_avg(scalar_of(ser_mul(ser_mul(dagger(u0), ser_add(lp0, [scal(R(-1), x) for x in lm0])), u0))[0])
    selfT = delta_m() - selfC

    def tail(fKF):
        f = KF.to_sympy(fKF).subs(s, kS + sp.sqrt(1 + kS**2))
        return sp.limit(sp.simplify(f * kS), kS, sp.oo)
    W["C5_self_mass_log_coefficient"] = {"coulomb": S(tail(selfC)), "transverse": S(tail(selfT)),
                                         "expected": "1 and 1/2 (alpha/pi, alpha/2pi; Weisskopf 1939)",
                                         "pass": tail(selfC) == 1 and tail(selfT) == Q(1, 2)}
    print("C5", W["C5_self_mass_log_coefficient"], flush=True)

    # C3 Ward, forward p = p', with and without L
    ward = {}
    for cfg in ([0, 0, 1], [1, 0, 0]):
        parts, _ = amplitude(cfg, cfg, 0, 0)
        for o in range(ORD):
            av = averaged(parts, o)
            for vn, keys in VARIANTS.items():
                ward[f"p=p'={cfg} t^{o} {vn[:1]}"] = S(KF.to_sympy(total_of(av, keys)))
    W["C3_ward_forward_integrands"] = ward
    W["C3_pass"] = all(v == "0" for v in ward.values())
    print("C3", W["C3_pass"], flush=True)

    # Breit frame, static potential
    partsB, treeB = amplitude([0, 0, Q(-1, 2)], [0, 0, Q(1, 2)], 0, 0)
    W["breit_tree"] = [S(KF.to_sympy(sphere_avg(x))) for x in treeB]
    avB = averaged(partsB, 2)
    W["breit_t2_integrands_in_s"] = {k_: str(sp.factor(KF.to_sympy(v))) for k_, v in avB.items()}
    for o in (0, 1):
        avo = averaged(partsB, o)
        W[f"breit_t{o}_total_integrand"] = {vn[:1]: S(KF.to_sympy(total_of(avo, keys))) for vn, keys in VARIANTS.items()}

    # spin-orbit configuration p = t x, p' = t z
    so_parts = {}
    for sa, sb in ((1, 0), (0, 1), (0, 0), (1, 1)):
        parts, tree = amplitude([1, 0, 0], [0, 0, 1], sa, sb)
        so_parts[(sa, sb)] = (averaged(parts, 2), KF.to_sympy(sphere_avg(tree[2])))
    tree_so = (so_parts[(1, 0)][1] - so_parts[(0, 1)][1]) / 2
    W["spin_orbit_tree_coefficient"] = S(tree_so)
    # magnetic vertex alpha_x, Breit along z, spin flip
    partsM, treeM = amplitude([0, 0, Q(-1, 2)], [0, 0, Q(1, 2)], 1, 0, gam=ALPHA[0])
    avM = averaged(partsM, 1)
    tree_m = KF.to_sympy(sphere_avg(treeM[1]))
    W["magnetic_tree_coefficient"] = S(tree_m)

    def rad(fKF):
        return radial(fKF, True)

    # per group: contact (bracket units), spin-orbit F2, magnetic F2
    groups = {}
    for gname, keys in GROUPS.items():
        contact = rad(total_of(avB, keys))
        so = (rad(total_of(so_parts[(1, 0)][0], keys)) - rad(total_of(so_parts[(0, 1)][0], keys))) / 2
        mag = rad(total_of(avM, keys))
        F2so = sp.simplify(so / (2 * tree_so))
        F2m = sp.simplify(mag / tree_m)
        c_br = sp.expand(-3 * contact)
        groups[gname] = {"dG_E/q^2 (alpha/pi)": str(contact),
                         "bracket share": str(c_br),
                         "F2 from Coulomb-field spin-orbit (alpha/pi)": S(F2so),
                         "F2 from magnetic vertex (alpha/pi)": S(F2m),
                         "F1 share of bracket = bracket share - (3/4) F2_so": str(sp.expand(c_br - Q(3, 4) * F2so))}
        print(gname, groups[gname], flush=True)
    W["groups"] = groups

    L2 = sp.log(2 * K)
    variants = {}
    for vn, keys in VARIANTS.items():
        contact = sp.expand(rad(total_of(avB, keys)))
        so = (rad(total_of(so_parts[(1, 0)][0], keys)) - rad(total_of(so_parts[(0, 1)][0], keys))) / 2
        avg = (rad(total_of(so_parts[(0, 0)][0], keys)) + rad(total_of(so_parts[(1, 1)][0], keys))) / 2
        mag = rad(total_of(avM, keys))
        F2so = sp.simplify(so / (2 * tree_so))
        F2m = sp.simplify(mag / tree_m)
        bracket = sp.expand(sp.expand_log(-3 * contact + L2, force=True))   # = -ln(2K) ... + c  ->  c
        c_E = sp.nsimplify(sp.expand(bracket))
        lnK = sp.expand(contact).coeff(sp.log(K))
        a_, b_ = sp.symbols("a b")
        sol = sp.solve([a_ + b_ / 2 - contact, 2 * a_ + 2 * b_ - avg], [a_, b_], dict=True)[0]
        variants[vn] = {
            "dG_E/q^2 (alpha/pi)": str(contact),
            "lnK coefficient x3 (C1 expects 1)": S(3 * lnK),
            "bracket constant c (P1 expects 5/6)": S(c_E),
            "F2 Coulomb-field spin-orbit (alpha/pi; P2 expects 1/2)": S(F2so),
            "F2 magnetic vertex (alpha/pi; covariance expects equal to the above)": S(F2m),
            "F1 part of bracket = c - (3/4) F2_so (P3 expects 11/24)": S(sp.nsimplify(c_E - Q(3, 4) * F2so)),
            "C6 general form b (expects 0)": S(sp.simplify(sol[b_])),
        }
        print(vn, variants[vn], flush=True)
    W["variants"] = variants

    # Low part (Bethe), exact from the same phase space
    k_, D_, Kp = sp.symbols("k Delta K", positive=True)
    pol = Q(2, 3)                                   # <delta_ij - n_i n_j> p_i p_j / p^2
    integrand = k_ * pol * (1 / (-D_ - k_) + 1 / k_)   # (alpha/pi) per dk, per |p_na|^2, mass-subtracted
    low = sp.simplify(sp.integrate(integrand, (k_, 0, Kp)))
    x_ = sp.Symbol("x", positive=True)
    low_x = sp.expand_log(sp.expand_log(low, force=True).subs(Kp, 1 / x_), force=True)
    low_exp = sp.expand(sp.series(low_x, x_, 0, 1).removeO().subs(x_, 1 / Kp))
    low_exp = sp.expand(sp.expand_log(low_exp, force=True))
    lnK_low = low_exp.coeff(sp.log(Kp))
    # with sum rule sum_n |p_na|^2 Delta_n = <nabla^2 V>/2, the bracket coefficient (x 3pi/alpha) of ln K is
    lnK_low_x3 = sp.simplify(3 * lnK_low / D_ / 2)
    W["low_part"] = {
        "per |p_na|^2 (alpha/pi)": str(low),
        "large-K form (powers 1/K dropped)": str(low_exp),
        "lnK coefficient x3 after the dipole sum rule (expects 1)": S(lnK_low_x3),
        "bracket": "(alpha/3pi) <nabla^2 V> [ln K - ln Delta_bar], Delta_bar = k0 (Z alpha)^2 m / 2 "
                   "(Bethe log k0, ../lamb_bethe_log_exact/)"}
    W["C1_K_cancels"] = (lnK_low_x3 == 1) and all(
        v["lnK coefficient x3 (C1 expects 1)"] == "1" for v in variants.values())
    W["C2_lambda"] = "no photon mass enters any expression in this route; nothing to cancel"
    vA, vB = (variants[v] for v in VARIANTS)
    kc = "bracket constant c (P1 expects 5/6)"
    kf = "F2 Coulomb-field spin-orbit (alpha/pi; P2 expects 1/2)"
    k1 = "F1 part of bracket = c - (3/4) F2_so (P3 expects 11/24)"
    W["predictions"] = {
        "P1 high constant 5/6": {"A": vA[kc], "B": vB[kc], "pass": vA[kc] == "5/6" or vB[kc] == "5/6"},
        "P2 F2 = alpha/2pi, K-independent": {"A": vA[kf], "B": vB[kf], "pass": vA[kf] == "1/2" or vB[kf] == "1/2"},
        "P3 F1 part 11/24 (= 5/6 - 3/8)": {"A": vA[k1], "B": vB[k1], "pass": vA[k1] == vB[k1] == "11/24"},
        "P4 C without Uehling = 5/6": {"pass": False,
            "note": "only if F2 = alpha/2pi is put in by hand: 11/24 + (3/4)(1/2) = 5/6"},
    }
    W.update({"q0Anchor": "independent", "q0AnchorReason": 'QED bound-state constant in exact sympy rationals (units m = 1, per alpha/pi); no q_0 is read'})
    W.setdefault("scriptFile", Path(__file__).name)
    for _anc in Path(__file__).resolve().parents:
        if (_anc / "tools" / "qou-substrate" / "python").is_dir():
            if str(_anc / "tools" / "qou-substrate" / "python") not in sys.path:
                sys.path.insert(0, str(_anc / "tools" / "qou-substrate" / "python"))
            break
    from qou_substrate.witness import WitnessBuilder as _WB
    _WB.stamp_staleness_metadata(W, script_path=__file__, engine="sympy", q0_anchor=False)
    (OUT / "lamb-onshell.witness.json").write_text(json.dumps(W, indent=1, default=str) + "\n")
    print("written", flush=True)


if __name__ == "__main__":
    main()
