"""Length from epsilon, pressure, vertex operators and q-roots (preregistered, scope a).
Preregistration: docs/audits/length-dimensional/2026-12-12-length-from-epsilon-pressure-vertex-preregistration.md
Targets are measured values used only for scoring at the comparison boundary (mpmath, no float arithmetic on q)."""
import json, random, itertools, math
from fractions import Fraction
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.codata import value_str as _codata_value  # CODATA 2022 table
set_compute_dps()
from qou_substrate import constants as C

q = mp.mpf(str(C.q_at()))
qi = 1 / q
P = q + qi - 2
h = q - qi
hb = 1 - qi
o = (q**2 - 1) / (q**2 + 1)

# ---- Part 1: exact exponent solve for a length from hbar, c, m_e (M, L, T exponents)
# hbar = M L^2 T^-1, c = L T^-1, m = M.  Solve a*(1,2,-1)+b*(0,1,-1)+d*(1,0,0) = (0,1,0).
import sympy as sp
a, b, d = sp.symbols('a b d')
sol = sp.solve([a + d, 2*a + b - 1, -a - b], [a, b, d], dict=True)
dim = {"solution": {str(k): str(v) for k, v in sol[0].items()}, "unique": len(sol) == 1}

atoms = {
 "q": q, "q-1": q - 1, "P": P, "h": h, "hbar_q": hb, "o": o, "1+o": 1 + o, "1-o": 1 - o,
 "(1+o)^-2": (1 + o)**-2, "(1-o)^2": (1 - o)**2, "1/(1+2o)": 1 / (1 + 2*o), "hq": h*q, "h/q": h/q,
 "q^(1/2)": mp.sqrt(q), "q^(1/3)": mp.cbrt(q), "q^(1/4)": q**mp.mpf('0.25'),
}
def qint(n): return (q**n - q**-n) / (q - qi)
for m in range(1, 5):
    atoms[f"[{m+1}]_q"] = qint(m + 1)
    atoms[f"q^({m}^2/4)"] = q**(mp.mpf(m*m) / 4)
    atoms[f"Cas_{m}"] = (q**(m+1) + q**-(m+1) - q - qi) / h**2
atoms = {k: v for k, v in atoms.items() if v != 1}
R = [Fraction(x) for x in ("1/6", "1/4", "1/3", "1/2", "2/3", "3/4", "1", "3/2", "2", "3", "4", "6")]

# formula list: (label, value)
F = []
names = list(atoms)
base = [("", mp.mpf(1))]
one = [(f"{n}^{s}", atoms[n]**s) for n in names for s in (1, -1)]
two = []
for (i, (l1, v1)), (j, (l2, v2)) in itertools.combinations(list(enumerate(one)), 2):
    if names.index(l1.rsplit('^', 1)[0]) == names.index(l2.rsplit('^', 1)[0]): continue
    two.append((l1 + "*" + l2, v1 * v2))
for r in R:
    for l, v in base + one + two:
        F.append((f"{r}*{l}" if l else f"{r}", mp.mpf(r.numerator) / r.denominator * v))
vals = [(l, mp.mpf(v)) for l, v in F]
logs = [math.log10(abs(v)) for _, v in vals]

alpha = mp.mpf('7.2973525693e-3')  # unit conversion at the comparison boundary only
a0_A, lam_C_fm = (mp.mpf(_codata_value("Bohr radius")) * 10**10), mp.mpf("386.15926796")
lpi_fm = mp.mpf("197.3269804") / mp.mpf("139.57039")
E0_over_me = 1 / (q * (q - 1))
lam_eps_over_lamC = mp.mpf(q * (q - 1))   # hbar c / epsilon in lambda_C
d_nuc = 1.5 * lpi_fm

def targets():
    # (target label, unit label, ratio target/unit)
    T = []
    r_h2_fm = mp.mpf("0.74144e5")  # 1 A = 1e5 fm
    lamC_to_fm = lam_C_fm
    ratios = {"lambda_C": r_h2_fm / lamC_to_fm, "a0": mp.mpf("0.74144") / a0_A, "hbar c/E_h": mp.mpf("0.74144") / a0_A * mp.mpf(alpha), "hbar c/eps": r_h2_fm / (lamC_to_fm * lam_eps_over_lamC)}
    for u, v in ratios.items(): T.append(("T1 H2 r_e", u, v))
    T.append(("T2 nuclear d", "lambda-bar_pi", 1.5))
    T.append(("T2 nuclear d", "hbar c/eps", d_nuc / (lam_C_fm * lam_eps_over_lamC)))
    T.append(("T2 nuclear d", "lambda_C", d_nuc / lam_C_fm))
    T.append(("C1 classical radius", "lambda_C", mp.mpf(alpha)))
    return T

def hits(t, tol):
    lt = math.log10(t)
    return [i for i, L in enumerate(logs) if abs(10**(L - lt) - 1) < tol]

rng = random.Random(20261212)
out = {"dimensional": dim, "n_formulas": len(F), "n_atoms": len(atoms), "results": []}
for lab, unit, t in targets():
    row = {"target": lab, "unit": unit, "ratio": t}
    for tol in (0.01, 0.001):
        obs = len(hits(t, tol))
        null = []
        for _ in range(2000):
            tt = 10 ** (math.log10(t) + rng.uniform(-1.5, 1.5))
            null.append(len(hits(tt, tol)))
        mu = sum(null) / len(null)
        row[f"tol{tol}"] = {"obs": obs, "null_mean": mu, "null_3sigma_upper": mu + 3 * math.sqrt(max(mu, 1e-9)) , "null_max": max(null)}
    row["hits_0.001"] = [vals[i][0] + f" = {mp.nstr(vals[i][1], 6)}" for i in hits(t, 0.001)][:12]
    out["results"].append(row)

# P5: formulas hitting T1 (a0 unit) at 1 %: score on N2
t_h2 = mp.mpf("0.74144") / a0_A; t_n2 = mp.mpf("1.0977") / a0_A
hh = hits(t_h2, 0.01)
bad = [i for i in hh if abs(vals[i][1] / t_n2 - 1) > 0.15]
out["P5"] = {"h2_hits_1pct": len(hh), "fail_N2_over_15pct": len(bad), "pass_N2": [vals[i][0] for i in hh if i not in bad][:10]}
# P4: near-hits of P and hbar_q^2 at H2 (lambda_C)
tl = mp.mpf("0.74144") / a0_A * mp.mpf(alpha)  # unit hbar c / E_h = lambda_C / alpha^2
out["P4"] = {"target_ratio": tl, "P_err_pct": mp.mpf(P / tl - 1) * 100, "hbar_q^2_err_pct": mp.mpf(hb**2 / tl - 1) * 100}
print(json.dumps(out, indent=1, default=str))
json.dump(out, open("docs/audits/length-dimensional/2026-12-12-length-from-epsilon-pressure-vertex-output.json", "w"), indent=1, default=str)
