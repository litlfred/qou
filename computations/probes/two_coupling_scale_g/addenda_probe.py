"""Reproduces Addenda 1, 2, 4(1) and 5 of PREREGISTRATION.md (previously run inline). mpmath at the project compute precision, no float64; the Addendum 4 integral is done in closed form (incomplete gamma), no quadrature.
Addendum 3 (q-deformed Casimir over AME chains) and Addendum 4(2) (SU(4) q-dimension of the AME band median T) need the AME chain data
and are NOT reproduced here; their outcomes in the audit stand as recorded. Comparison only; scope (a); nothing wired."""
import json, pathlib
from mpmath import mp, mpf, exp, sqrt, pi, cbrt, factorial
from qou_substrate.precision import set_compute_dps; set_compute_dps()
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import sys as _sq, pathlib as _pq; _sq.path.insert(0, str(next(p for p in _pq.Path(__file__).resolve().parents if p.name == "computations") / "qbeta")); import qbeta_e0  # noqa: E401,E402,E702 (bean qou-q5pf)
HERE = pathlib.Path(__file__).resolve().parent
res0 = json.loads((HERE / "result.json").read_text(), parse_float=str)
A = res0["bands_A"]
gE0 = [mpf(x) for x in res0["T1_g_needed_over_E0_at_band"]]     # g_needed/E0 at A = 28, 65, 120, 200 (T1)
G2 = [mpf(x) for x in res0["T2_G_req_MeV"]]; E0 = qbeta_e0.tower_summed()
gE0_T2 = [abs(G) / a / E0 for G, a in zip(G2, A)]               # T2 g_needed/E0
spread = lambda v: max(v) / min(v)
out = {"label": "comparison only; scope (a); nothing wired"}
laws = {"1": lambda a: mpf(1), "A^-1/3": lambda a: mpf(a) ** (-mpf(1) / 3), "A^-2/3": lambda a: mpf(a) ** (-mpf(2) / 3),
        "A^-1": lambda a: mpf(1) / a, "A^-1/2": lambda a: mpf(a) ** (-mpf(1) / 2),
        "1/Omega": lambda a: mpf(1) / {28: 20, 65: 30, 120: 56, 200: 72}[a],
        "1/(A+4)": lambda a: mpf(1) / (a + 4), "1/(A(A+4))": lambda a: mpf(1) / (a * (a + 4)),
        "1/sqrt(A(A+4))": lambda a: 1 / sqrt(mpf(a) * (a + 4)), "1/(A-1)": lambda a: mpf(1) / (a - 1)}
out["A1_A2_spreads_T1"] = {k: mp.nstr(spread([g / f(a) for g, a in zip(gE0, A)]), 6) for k, f in laws.items()}
# Addendum 4(1): finite-range all-pairs weight, d = 3/2 lambda, ball volume A d^3/sqrt2, p(r) = (3r^2/R^3)(1 - 3r/4R + r^3/16R^3)
mpi = mpf("139.57"); hbarc = mpf("197.3269804"); lam = hbarc / mpi; d = mpf(3) / 2 * lam
def f1(a):
    R = cbrt(3 * a * d ** 3 / (4 * pi * sqrt(2)))
    # p(r) = 3 r^2/R^3 - 9 r^3/(4 R^4) + 3 r^5/(16 R^6); integrate p(r) e^{-r/lam} over [0, 2R] exactly:
    # int_0^X r^n e^{-r/lam} dr = lam^(n+1) n! (1 - e^{-X/lam} sum_{j<=n} (X/lam)^j / j!)
    X = 2 * R
    def I(n):
        t = X / lam
        return lam ** (n + 1) * factorial(n) * (1 - exp(-t) * sum(t ** j / factorial(j) for j in range(n + 1)))
    val = 3 * I(2) / R ** 3 - 9 * I(3) / (4 * R ** 4) + 3 * I(5) / (16 * R ** 6)
    return val, R / lam
F = [f1(a) for a in A]
out["A4_f1"] = [mp.nstr(f[0], 5) for f in F]; out["A4_R_over_lambda"] = [mp.nstr(f[1], 4) for f in F]
r1 = [g / f[0] for g, f in zip(gE0, F)]
out["A4_g_over_f1_E0_T1"] = [mp.nstr(x, 5) for x in r1]; out["A4_spread_T1_all"] = mp.nstr(spread(r1), 5)
out["A4_spread_T1_bands2to4_POSTHOC"] = mp.nstr(spread(r1[1:]), 5)
r2 = [g / f[0] for g, f in zip(gE0_T2[1:], F[1:])]
out["A5_g_over_f1_E0_T2_bands2to4"] = [mp.nstr(x, 5) for x in r2]; out["A5_spread_T2_heldout"] = mp.nstr(spread(r2), 5)
(HERE / "addenda.result.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default)); print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
