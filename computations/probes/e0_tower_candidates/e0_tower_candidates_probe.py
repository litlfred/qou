"""e0_tower_candidates_probe — the tower factor each candidate definition of E0^(n) gives.

Bean qou-y3bm. Companion to QOU/Nuclear/E0TowerCandidateDefinitions.lean.
Exact: identities in sympy over Q(q); values in mpmath at 60 dps at the proton pin.
No candidate is selected; every row is reported. No measured value is used except
CAL-2 (q0) for the evaluation column.
"""
import sympy as sp
from mpmath import mp, mpf, nstr  # noqa: F401

mp.dps = 60
Q0 = mpf("1.1099785827513808075916690956107688798744991218736")  # proton pin (2026-11-28 audit)

q, t = sp.symbols("q t", positive=True)
hb = 1 - 1 / q
E0 = 1 / (q * (q - 1))
ruled = 1 / (1 - hb**2)
chi = 1 / (2 * q - 1)

checks = {
    "E0 = sum_{k>=2} t^k (t=1/q)": sp.simplify(E0 - (t**2 / (1 - t)).subs(t, 1 / q)),
    "ruled = q^2 chi_q": sp.simplify(ruled - q**2 * chi),
    "two-label total = E0*ruled": sp.simplify(sp.Rational(1, 2) / q / ((1 - 1 / (2 * q)) * (1 - 1 / q)) - E0 * ruled),
    "two-label ratio = chi_q": sp.simplify((1 / (2 * q)) / (1 - 1 / (2 * q)) - chi),
    "chi_q - hbar^2 numerator": sp.factor(sp.together(chi - hb**2)),
}
for k, v in checks.items():
    print(f"[identity] {k}: {v}")
for n in range(1, 6):
    poly = sp.expand(t**2 * (1 - t) ** (2 * n - 1))
    print(f"[level n={n}] t^3 coeff = {poly.coeff(t, 3)}")

h = Q0 - 1 / Q0
hbv = 1 - 1 / Q0
rows = [
    ("D1 constant amplitude / L_q=sqrt(hbar) / fibre (P) / Sym rank 1", 1 / (1 - hbv**2)),
    ("D2 archimedean L_q=1 (Kelvin)", 1 / (1 - hbv**2 * hbv)),
    ("D2 archimedean L_q=hbar", 1 / (1 - hbv**2 / hbv)),
    ("D2 archimedean L_q=h", 1 / (1 - hbv**2 * hbv / h**2)),
    ("D3 reported hbar^2 decay of Delta^(n): 1/(1-hbar^4)", 1 / (1 - hbv**4)),
    ("D4 Sym rank 3 (O(SU(2)))", 1 / (1 - hbv**2) ** 3),
    ("D4 Sym rank 0 (H2 etale) = order zero", mpf(1)),
    ("L1 Legendre E/(-L) at beta=hbar (per proper tick)", 1 / (1 - (Q0**-1 * (Q0 - 1))**2)),
    ("L2 Legendre E(v)/E(0) at beta=hbar (per coordinate tick)", 1 / mp.sqrt(1 - hbv**2)),
    ("D5 two-label grading total / E0", (1 / (2 * Q0)) / ((1 - 1 / (2 * Q0)) * (1 - 1 / Q0)) * Q0 * (Q0 - 1)),
]
print(f"\nq0 = {nstr(Q0, 30)}   hbar_q^2 = {nstr(hbv**2, 20)}   chi_q = {nstr(1/(2*Q0-1), 20)}")
print(f"two-label bottom level / E0^(0) = {nstr((2*Q0/(2*Q0-1)**2) * Q0 * (Q0-1), 20)}")
base = 1 / (1 - hbv**2)
for name, f in rows:
    print(f"{name:66s} factor = {nstr(f, 20)}   vs ruled {nstr((f/base - 1) * 100, 8)} %")
