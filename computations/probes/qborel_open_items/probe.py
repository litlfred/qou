"""PREREGISTRATION.md in this directory. Diagnostic only; nothing wired; no measured value used.

Item A: the exact-growth divisor t_n = q0^{deg Z_n} for the deuteron-wall series (bean qou-hok7).
Item B: the q-involution series G(X) = sum f_m X^m (bean qou-ix0x): Habiro convergence, its
q-Borel transform and the theta q-Laplace sum continued by the q-difference equation.

Exact only: integers, fmpz_poly, Arb balls (q0 = qou_substrate.exact.q0_ball).
Usage: python3 probe.py
"""
import importlib.util
from qou_substrate.witness import atomic_write_json as _awj, _mpf_strict_json_default as _mpfj, q0_stamped  # noqa: E402,F401
import json
import os
import sys

HERE = os.path.dirname(os.path.abspath(__file__))
R0 = os.path.join(HERE, "..", "..", "..")
sys.path[:0] = [os.path.join(R0, "tools", "qou-substrate", "python")]
from flint import arb, arb_mat, ctx, fmpz_poly  # noqa: E402

PREC = 600
ctx.prec = PREC
from qou_substrate.exact import q0_ball  # noqa: E402

_spec = importlib.util.spec_from_file_location(
    "entire", os.path.join(HERE, "..", "qborel_deuteron_wall_entire", "probe.py"))
E = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(E)


def lo(b):
    return b.mid() - b.rad()


def hi(b):
    return b.mid() + b.rad()


def pos(b):
    return lo(b) > 0


# ------------------------------------------------------------------ item A
def item_a(q):
    res, ok = {}, {}
    rev = {}
    for n in range(20, 46):
        zn = E.zn_ball(n, q)
        rev[n] = (zn / q ** (n * n - E.hmin_closed(n))).log()
    dec = all(pos(rev[n] / n - rev[n + 1] / (n + 1)) for n in range(20, 45))
    ok["A2_REV_over_n_decreasing_20_45"] = dec
    res["A2"] = {"REV_n": {n: rev[n].str(10) for n in rev},
                 "REV_over_n": {n: (rev[n] / n).str(8) for n in rev},
                 "REV_over_sqrt_n": {n: (rev[n] / arb(n).sqrt()).str(8) for n in rev}}
    print("A2 REV_n/n:", ", ".join(f"{n}:{(rev[n] / n).str(4)}" for n in range(20, 46, 5)),
          "| decreasing:", dec)
    print("   REV_n/sqrt n:", ", ".join(f"{n}:{(rev[n] / arb(n).sqrt()).str(4)}"
                                       for n in range(20, 46, 5)))

    t = [q ** (n * n - E.hmin_closed(n)) if n > 0 else arb(1) for n in range(0, 22)]
    dets = {}
    allpos = True
    old = ctx.prec
    ctx.prec = 4000
    tq = [q0_ball(4000) ** (n * n - E.hmin_closed(n)) if n > 0 else arb(1) for n in range(22)]
    for k in range(1, 11):
        for shift in (0, 1):
            M = arb_mat(k, k, [tq[i + j + shift] for i in range(k) for j in range(k)])
            d = M.det()
            dets[f"k={k},shift={shift}"] = d.str(6)
            if not pos(d):
                allpos = False
    ctx.prec = old
    ok["A3_hankel_all_positive"] = allpos
    res["A3"] = dets
    print("A3 Hankel determinants of t_n all positive (k<=10, both shifts):", allpos)
    if not allpos:
        print("   ", {k: v for k, v in dets.items()})
    return res, ok


# ------------------------------------------------------------------ item B
def f_mod(N, mmax, modpoly):
    """f_m mod modpoly in Z[q] for m <= mmax."""
    def qint(k):
        return fmpz_poly([1] * k) if k > 0 else fmpz_poly([0])
    f = [fmpz_poly([1]), fmpz_poly([1])]
    for m in range(0, mmax - 1):
        nxt = f[m + 1] + qint(m + 1) * f[m]
        if modpoly is not None:
            nxt = nxt % modpoly
        f.append(nxt)
    return f


def cyclotomic(N):
    # Phi_N = prod_{d|N} (q^d - 1)^{mu(N/d)}, computed by exact division.
    num = fmpz_poly([-1] + [0] * (N - 1) + [1])
    for d in range(1, N):
        if N % d == 0:
            num = num // cyclotomic(d)
    return num


def item_b(q):
    res, ok = {}, {}
    # B1
    fm1 = [1, 1]
    for m in range(0, 399):
        fm1.append(fm1[m + 1] + (1 if (m + 1) % 2 == 1 else 0) * fm1[m])
    b1 = all(fm1[m] == 2 ** (m // 2) for m in range(401))
    ok["B1_f_m(-1)=2^floor(m/2)"] = b1
    print("B1 f_m(-1) = 2^floor(m/2) for m <= 400:", b1)

    # B2
    zeros = {}
    for N in range(3, 13):
        ph = cyclotomic(N)
        f = f_mod(N, 400, ph)
        zeros[N] = [m for m, p in enumerate(f) if p == 0]
    b2 = all(not z for z in zeros.values())
    ok["B2_no_zero_at_roots_of_unity_3_12"] = b2
    res["B2_zero_indices"] = zeros
    print("B2 f_m(zeta_N) != 0 for N=3..12, m<=400:", b2,
          "" if b2 else zeros)

    # B3
    Q = q.sqrt()
    Rr = ((Q * Q - 1) / Q).sqrt()
    MM = 400
    f = [arb(1), arb(1)]
    for m in range(0, MM):
        f.append(f[m + 1] + (q ** (m + 1) - 1) / (q - 1) * f[m])
    c = [f[m] / Q ** (m * (m - 1) // 2) for m in range(MM + 2)]
    worst = arb(0)
    for m in range(0, 200):
        lhs = Q * c[m + 2]
        rhs = Q ** (-m) * c[m + 1] + (Q * Q - Q ** (-2 * m)) / (Q * Q - 1) * c[m]
        worst = max(worst, abs(lhs - rhs) / abs(lhs), key=lambda z: hi(z))
    b3_ident = hi(worst) < 1e-100
    scaled = [c[m] * Rr ** m for m in (100, 200, 300, 398, 399)]
    print("B3 recurrence identity (m<200): max residual <", worst.str(3),
          "| c_m R^m at m=100,200,300,398,399:", [s.str(6) for s in scaled])

    # Certified tail constants for Taylor at |xi| <= R/2
    r = arb(11) / 10 / Rr
    m0 = 40
    cond = Q ** (-m0 - 1) / r + Q / (Q * Q - 1) / (r * r)
    assert hi(cond) < 1
    K = max(c[m0] / r ** m0, c[m0 + 1] / r ** (m0 + 1), key=lambda z: hi(z))
    NT = 380

    def taylor(xi):
        s = arb(0)
        p = arb(1)
        for m in range(NT + 1):
            s += c[m] * p
            p *= xi
        ratio = r * abs(xi)
        assert hi(ratio) < 1
        tail = K * ratio ** (NT + 1) / (1 - ratio)
        return s + arb(0, hi(tail))

    def D(xi):
        return Q - Q * Q * xi * xi / (Q * Q - 1)

    def phi(xi):
        J = 0
        while hi(abs(xi) / Q ** J) > lo(Rr / 2):
            J += 1
        v = {J: taylor(xi / Q ** J), J + 1: taylor(xi / Q ** (J + 1))}
        for j in range(J - 1, -1, -1):
            z = xi / Q ** j
            v[j] = (Q + Q * z * v[j + 1] - z * z * v[j + 2] / (Q * Q - 1)) / D(z)
        return v[0]

    # residue numerator at xi = R
    NR = Q + Q * Rr * phi(Rr / Q) - Rr * Rr * phi(Rr / Q ** 2) / (Q * Q - 1)
    ok["B3_identity"] = b3_ident
    ok["B3_residue_at_R_nonzero"] = pos(abs(NR))
    res["B3"] = {"Q": Q.str(25), "R": Rr.str(25), "residue_numerator_at_R": NR.str(15),
                 "c_m_R^m": [s.str(10) for s in scaled]}
    print("B3 radius R =", Rr.str(15), "| residue numerator N(R) =", NR.str(10))

    # B4
    def theta(z, kmax=280):
        return sum(Q ** (-(k * (k - 1) // 2)) * z ** k for k in range(-kmax, kmax + 1))

    def laplace(X, lam, kmax=220):
        th = theta(1 / (lam * Q))
        s = arb(0)
        for k in range(-kmax, kmax + 1):
            w = Q ** (-(k * (k - 1) // 2)) * (lam * Q) ** (-k) / th
            s += w * phi(lam * X * Q ** k)
        return s

    hb = 1 - 1 / q
    vals = {}
    for i in range(1, 8):
        u = Rr * Q ** (arb(i) / 8)          # u = lambda*X in (R, RQ)
        lam = u / hb
        vals[i] = laplace(hb, lam)
    vs = list(vals.values())
    spread = max(vs, key=hi) - min(vs, key=lo)
    rel = spread / abs(vs[0])
    finite = all(v.is_finite() for v in vs)
    ok["B4_finite"] = finite
    ok["B4_depends_on_lambda_rel_spread_gt_1e-6"] = lo(rel) > 1e-6
    # q-difference equation of G at X = hbar and X = hbar/2 for one lambda
    lam = (Rr * Q ** (arb(3) / 8)) / hb
    eqres = []
    for X in (hb, hb / 2):
        lhs = q / (q - 1) * X * X * laplace(q * X, lam)
        rhs = laplace(X, lam) * (1 - X + X * X / (q - 1)) - 1
        eqres.append(abs(lhs - rhs) / abs(rhs + 1))
    eq_ok = all(hi(e) < 1e-40 for e in eqres)
    ok["B4_satisfies_G_equation"] = eq_ok
    eqres = [e.str(5) for e in eqres]
    res["B4"] = {"X": hb.str(20), "S_lambda": {i: vals[i].str(30, radius=True) for i in vals},
                 "relative_spread": rel.str(6), "q_difference_residuals": eqres}
    print("B4 S^[lambda](hbar_q) over one period of lambda:",
          [vals[i].str(14) for i in vals], 'max radius', max(v.rad() for v in vs))
    print("   relative spread:", rel.str(5), "| G-equation residuals:", eqres)
    return res, ok, eq_ok


def main():
    q = q0_ball(PREC)
    resA, okA = item_a(q)
    resB, okB, _ = item_b(q)
    ok = {**okA, **okB}
    w = {"probe": "computations/probes/qborel_open_items/probe.py",
         "preregistration": "PREREGISTRATION.md", "q0": q.str(30), "arb_prec_bits": PREC,
         "results": {**resA, **resB}, "checks": ok}
    _awj(os.path.join(HERE, "qborel-open-items.witness.json"),
         dict(sorted(q0_stamped(w, "proton").items())), indent=1, default=str)
    print("checks:", ok)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())
