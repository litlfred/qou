#!/usr/bin/env python3
"""C5.1 of the certified H2+ chain (issue 14736): how close the Ritz electronic state is to the exact one.

Exact rational arithmetic. For a rational trial psi = sum c_ij xi^i eta^(2j) e^{-a xi} at rational R:
  1. residual  ||(H_el - e) psi||^2 / ||psi||^2, an upper bound on the variance for any rational e.
     (H_el - e) psi = e^{-a xi} N(xi, eta) / (xi^2 - eta^2) with N a polynomial, so
     ||r||^2 = (pi R^3/4) int int N^2 e^{-2a xi} / (xi^2 - eta^2). The eta-integral is closed form:
     int eta^2k/(x^2 - eta^2) = x^(2k-1) L(x) - sum_{m<k} x^(2(k-1-m)) 2/(2m+1), L = ln((x+1)/(x-1)).
     The polynomial part is exact moments; the L part is enclosed by certified_logint.py.
  2. gap  no Sigma_g level other than the ground one lies below beta. Separation: a Sigma_g level at
     p (E = -2p^2/R^2) is a zero of f_ij(p) = mu_xi^(i)(p) + mu_eta^(j)(p) (i-th radial, j-th even
     angular eigenvalue, counted from the top). Each f_ij is non-increasing in p (min-max: the radial
     form drops by at least (q^2-p^2) since xi^2 >= 1, the angular one rises by at most (q^2-p^2)
     since eta^2 <= 1), and f_ij <= f_10 or f_01 for (i,j) != (0,0). So f_10(p_beta) < 0 and
     f_01(p_beta) < 0 prove it. Second eigenvalues are bounded above by the Schur-complement
     certificate of certified_separated.py with at most one positive pivot (min-max: the form is
     negative on a subspace of codimension one).
  3. closeness  with t = beta - eta > 0 (eta the Rayleigh quotient), the spectral weight of psi on
     everything but the ground state is at most var / t^2 (Lean: weight_far_le_variance).
"""
from __future__ import annotations

import json
def _gcd(a: int, b: int) -> int:
    a, b = abs(a), abs(b)
    while b:
        a, b = b, a % b
    return a

def _lcm(*vals: int) -> int:
    r = 1
    for v in vals:
        v = abs(v)
        if v == 0:
            return 0
        r = r // _gcd(r, v) * v
    return r
import sys
import time
from fractions import Fraction as F
from pathlib import Path

import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import q0_stamped

set_compute_dps()

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
from certified_ritz import matrices, xi_moment, eta_moment  # noqa: E402
import certified_separated as CS  # noqa: E402
import certified_logint as LI  # noqa: E402
import certified_exponent as AD  # noqa: E402  (exponent(R) only)
from qou_substrate.witness import _mpf_strict_json_default, atomic_write_json  # noqa: E402


def pmul(P, Q):
    if not P or not Q:
        return {}
    dP = _lcm(*(v.denominator for v in P.values()))
    dQ = _lcm(*(v.denominator for v in Q.values()))
    Pi = [(a, b, v.numerator * (dP // v.denominator)) for (a, b), v in P.items() if v]
    Qi = [(d, e, v.numerator * (dQ // v.denominator)) for (d, e), v in Q.items() if v]
    acc = {}
    for a, b, c in Pi:
        for d, e, g in Qi:
            k = (a + d, b + e)
            acc[k] = acc.get(k, 0) + c * g
    den = dP * dQ
    return {k: F(v, den) for k, v in acc.items() if v}


def padd(*Ps):
    out = {}
    for P in Ps:
        for k, v in P.items():
            out[k] = out.get(k, 0) + v
    return out


def sc(P, s):
    return {k: v * s for k, v in P.items()}


def dx(P):
    return {(p - 1, r): v * p for (p, r), v in P.items() if p}


def de(P):
    return {(p, r - 1): v * r for (p, r), v in P.items() if r}


W = {(2, 0): F(1), (0, 2): F(-1)}


def trial(R, a, I_, J_, shift):
    """Rational trial coefficients by inverse iteration at a rational shift below the ground energy
    (grid-rounded factorisation; it only chooses the trial function, every bound below is exact)."""
    import certify_c3_lower as C3L
    H, S = matrices(R, a, I_, J_)
    n = len(H)
    Hd = [{j: H[i][j] for j in range(i, n)} for i in range(n)]
    Sd = [{j: S[i][j] for j in range(i, n)} for i in range(n)]
    x = C3L.inverse_iteration(Hd, Sd, n, shift, iters=5)
    idx = [(i, j) for i in range(I_ + 1) for j in range(J_ + 1)]
    return {(i, 2 * j): x[k] for k, (i, j) in enumerate(idx)}


def inv_w(P, a):
    """Interval for int_1^inf int_-1^1 P(xi, eta) e^{-2a xi} / (xi^2 - eta^2) d eta d xi, divided by e^{-2a}."""
    A, B = {}, {}
    for (p, r), v in P.items():
        if not v:
            continue
        k = r // 2
        A[p + 2 * k] = A.get(p + 2 * k, 0) + v                       # x^p * x^(2k) * L/x
        for m in range(k):
            B[p + 2 * (k - 1 - m)] = B.get(p + 2 * (k - 1 - m), 0) - v * F(2, 2 * m + 1)
    Avec = [A.get(i, F(0)) for i in range(max(A) + 1)]
    return LI.logint(Avec, 2 * a) + sum(v * xi_moment(p, a) for p, v in B.items())


def residual(R, a, psi):
    """(rayleigh quotient, upper bound on ||(H-e)psi||^2/||psi||^2 at e = that quotient rounded)."""
    # norm and <psi, H psi> exactly (both / (pi R^3/4) e^{-2a})
    def ii(P):
        return sum(c * xi_moment(p, a) * eta_moment(r) for (p, r), c in P.items() if c)
    D1 = padd(dx(psi), sc(psi, -a))
    Xi = padd(sc(pmul({(1, 0): F(1)}, D1), 2), pmul({(2, 0): F(1), (0, 0): F(-1)}, dx(D1)),
              sc(pmul({(2, 0): F(1), (0, 0): F(-1)}, D1), -a))
    Eta = padd(sc(pmul({(0, 1): F(1)}, de(psi)), -2), pmul({(0, 0): F(1), (0, 2): F(-1)}, de(de(psi))))
    Hpoly = padd(sc(padd(Xi, Eta), -2 / R ** 2), sc(pmul({(1, 0): F(1)}, psi), -4 / R))   # H psi = e^{-a xi} Hpoly / w
    nrm = ii(pmul(pmul(psi, psi), W))
    rq = ii(pmul(psi, Hpoly)) / nrm
    e = F(round(rq * 2 ** 100), 2 ** 100)
    N = padd(Hpoly, sc(pmul(W, psi), -e))
    r2 = inv_w(pmul(N, N), a)
    var = LI.I(r2.lo / nrm, r2.hi / nrm)
    return rq, e, var, nrm


def second_below(M, G, K, c, mu):
    """Proof that the second eigenvalue from the top is below mu: at most one positive pivot."""
    if mu <= c:
        return False
    r = CS.inertia(CS.combo(M, G, mu, K, 1 / (mu - c)))
    return r is not None and r[1] <= 1


def gap_certificate(R, beta, N_rad=14, N_ang=12):
    """Prove no excited Sigma_g level below beta (beta < 0)."""
    p = F(str(mp.nstr(mp.sqrt(-2 * mp.mpf(beta.numerator) / beta.denominator) * mp.mpf(R.numerator) / R.denominator / 2, 20)))
    # E = -2p^2/R^2  <=>  p = R sqrt(-E/2); choose p rational with -2 p^2 / R^2 >= beta (p no larger)
    while -2 * p * p / (R * R) < beta:
        p -= F(1, 10 ** 12)
    beta_eff = -2 * p * p / (R * R)
    Ma, Ga, Ka, ca = CS.angular(p, N_ang)
    out = {}
    for bfac in (F(1), F(4, 3), F(2, 3), F(1, 2)):
        b = max(F(1, 8), F(round(bfac * p * 8), 8))
        Mr, Gr, Kr, cr = CS.radial(R, p, b, N_rad)
        # f_01 < 0: mu_xi^(0) < -m and mu_eta^(1) < m ;  f_10 < 0: mu_xi^(1) < -m' and mu_eta^(0) < m'
        def ok(first_rad, first_ang):
            lo, hi = F(-400), F(400)
            test_ang = (lambda x: CS.top_below(Ma, Ga, Ka, ca, x)) if first_ang else (lambda x: second_below(Ma, Ga, Ka, ca, x))
            test_rad = (lambda x: CS.top_below(Mr, Gr, Kr, cr, x)) if first_rad else (lambda x: second_below(Mr, Gr, Kr, cr, x))
            m = CS._halve_upper(test_ang, lo, hi, 60)
            return test_ang(m) and test_rad(-m)
        if ok(True, False) and ok(False, True):
            return beta_eff, {"p": str(p), "b": str(b)}
    return None, None


def certify(R, I_=13, J_=6, beta=None):
    R = F(R)
    a = AD.exponent(R)
    pts = {json.loads(l)["R"]: json.loads(l) for l in (HERE / "c2-points.jsonl").read_text().splitlines() if l.strip()}
    row = pts[f"{R.numerator}/{R.denominator}"]
    shift = F(row["U_lo"]) - 1 / R - F(1, 10 ** 6)          # just below the proved ground energy
    psi = trial(R, a, I_, J_, shift)
    rq, e, var, nrm = residual(R, a, psi)
    beta_eff, info = gap_certificate(R, F(beta))
    assert beta_eff is not None, ("gap", R)
    t = beta_eff - rq
    assert t > 0
    far = var.hi / (t * t)
    return {"R": str(R), "a": str(a), "basis": [I_, J_], "rayleigh": mp.nstr(mp.mpf(rq.numerator) / rq.denominator, 18),
            "var_upper": mp.nstr(mp.mpf(var.hi.numerator) / var.hi.denominator, 5),
            "beta": str(beta_eff), "gap_info": info,
            "excited_weight_upper": mp.nstr(mp.mpf(far.numerator) / far.denominator, 5)}


POINTS = (("3/2", "-3/5"), ("2", "-2/5"), ("3", "-1/2"))


def _write_witness(rows, duration_ms):
    out = {"computation": "h2plus-certified-c5-residual", "issue": 14736, "arithmetic": "exact rationals",
           "points": rows,
           "assertions": [{"name": "excited_weight_below_1e-10_at_every_point",
                           "passed": all(mp.mpf(r["excited_weight_upper"]) < mp.mpf("1e-10") for r in rows)}],
           "durationMs": int(duration_ms)}
    out["allPassed"] = all(a["passed"] for a in out["assertions"])
    atomic_write_json(
        HERE / "h2plus-certified-c5-residual.witness.json",
        q0_stamped(out, "independent",
            reason="reads no value of q0: exact rational H2+ C5.1 residual bound in atomic units"),
        indent=2, ensure_ascii=True)
    print(json.dumps(out, indent=1, default=_mpf_strict_json_default))


if __name__ == "__main__":
    t0 = time.time()
    if len(sys.argv) == 4 and sys.argv[1] == "--point":
        idx = int(sys.argv[2])
        cache_path = Path(sys.argv[3])
        R, b = POINTS[idx]
        row = certify(R, beta=b)
        dt_ms = int(1000 * (time.time() - t0))
        cache = json.loads(cache_path.read_text()) if cache_path.exists() else {}
        cache[str(idx)] = {"row": row, "durationMs": dt_ms}
        atomic_write_json(cache_path, cache, indent=2, ensure_ascii=True)
        print(json.dumps(row, indent=1, default=_mpf_strict_json_default), dt_ms / 1000.0)
    elif len(sys.argv) == 3 and sys.argv[1] == "--assemble":
        cache = json.loads(Path(sys.argv[2]).read_text())
        rows = [cache[str(i)]["row"] for i in range(len(POINTS))]
        total_ms = sum(cache[str(i)]["durationMs"] for i in range(len(POINTS)))
        _write_witness(rows, total_ms)
    elif len(sys.argv) > 1:
        print(json.dumps(certify(sys.argv[1], beta=sys.argv[2]), indent=1, default=_mpf_strict_json_default), time.time() - t0)
    else:
        rows = [certify(R, beta=b) for R, b in POINTS]
        _write_witness(rows, int(1000 * (time.time() - t0)))
