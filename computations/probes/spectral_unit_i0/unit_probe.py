"""Probe for PREREGISTRATION.md (spectral unit I0^2). Exact arithmetic only.

A rational-function identity a(q) == b(q) is checked at 40 rational points q > 1 (every function
here has numerator and denominator degree < 20, so agreement at 40 points is an identity).
No measured value is used; q0 is not used.
"""
from fractions import Fraction as F
from itertools import combinations_with_replacement

PTS = [F(n, d) for n, d in [(k + 11, 7) for k in range(40)]]  # 40 points, all > 1

# Dimensionless corpus scalars, as functions of q (unit = m_e * c).
def hbar(q): return 1 - 1 / q
def two(q): return q + 1 / q
def f_rw(q): return q**2 * (q**2 - 1) / (q**4 + 1)
def u_tr(q): return q * (q + 1) / (q**4 + 1)
def tau_e(q): return q**3 * (q**4 + 1) / (q**2 + 1) ** 2
def tower(q): return 1 / (1 - hbar(q) ** 2)
def cq2(q): return 1 / (q - 1) ** 2
def m_rw(q): return two(q) * (q - 1 / q) / q**2

TARGET = lambda q: q**2 / hbar(q)  # c with c(q-1) = q^3


def same(a, b):
    return all(a(q) == b(q) for q in PTS)


# U1: corpus energy units, as c in I0^2 = m_e * c
UNITS = {
    "m_e": lambda q: F(1),
    "E0 = m_e/(q(q-1)) (U-1 backup)": lambda q: 1 / (q * (q - 1)),
    "E0 tower = E0/(1-hbar^2)": lambda q: tower(q) / (q * (q - 1)),
    "U-1 class unit m_e/f": lambda q: 1 / f_rw(q),
    "canonical U-1/(1-hbar^2)": lambda q: tower(q) / f_rw(q),
    "covariant n-p m_e[2]^2/m_rw/(1-hbar^2)": lambda q: two(q) ** 2 / m_rw(q) * tower(q),
    "E_osc = m_e c_q^2": cq2,
    "m_e c_q^2 hbar_q (= E0)": lambda q: cq2(q) * hbar(q),
    "free electron m_e/tau_e": lambda q: 1 / tau_e(q),
}

print("U1 corpus units: does c(q-1) = q^3 hold identically?")
u1_hits = []
for name, c in UNITS.items():
    ok = same(lambda q: c(q) * (q - 1), lambda q: q**3)
    ratio = [TARGET(q) / c(q) for q in PTS[:1]][0]
    print(f"  {name:42s} {'HOLDS' if ok else 'fails'}   (q^2/hbar)/c at q=11/7: {ratio}")
    if ok:
        u1_hits.append(name)

# U2: products of two corpus scalars equal to q^2/hbar_q
SCAL = {
    "q": lambda q: q, "q^-1": lambda q: 1 / q, "hbar": hbar, "1/hbar=t_P": lambda q: 1 / hbar(q),
    "c_q^2": cq2, "t_P^2=q(q-1)^2": lambda q: q * (q - 1) ** 2, "G_q=c_q^2/hbar^2": lambda q: cq2(q) / hbar(q) ** 2,
    "[2]": two, "f": f_rw, "u": u_tr, "tau_e": tau_e, "tower": tower, "1": lambda q: F(1),
}
print("\nU2 two-factor products equal to q^2/hbar_q:")
u2_hits = []
for a, b in combinations_with_replacement(SCAL, 2):
    if same(lambda q: SCAL[a](q) * SCAL[b](q), TARGET):
        u2_hits.append((a, b))
        print(f"  {a} * {b}")
print(f"  ({len(u2_hits)} hits)")

# U3: mode normalisation under the Dirac law w_k = hbar * rho^k
def w(q, k): return hbar(q) * (1 / q) ** k
print("\nU3 mode normalisation: 1/w_k against c")
for k in range(0, 5):
    hit = same(lambda q: 1 / w(q, k), TARGET)
    print(f"  k={k}: 1/w_k == q^2/hbar ? {hit}")
u3 = same(lambda q: 1 / w(q, 2), TARGET)
# k=1 normalisation: production / (m_e * M1(rho)) = q
def M1(x): return (1 + x) / (1 - x) ** 3
k1 = same(lambda q: (1 / w(q, 1)) * hbar(q) * (1 / q) * M1(1 / q), lambda q: M1(1 / q))
print(f"  k=1 normalisation gives M1(q^-1) (production / q): {k1}")
# truncated-series check of the Dirac sum closed form at q = 11/7, N = 400 (tail < 1e-60)
q = F(11, 7); N = 400
S = sum(k * k * w(q, k) for k in range(1, N + 1))
closed = hbar(q) * (1 / q) * M1(1 / q)
print(f"  Dirac sum N=400 vs closed form, |diff| < 1e-50: {abs(S - closed) < F(1, 10**50)}")

# Classical-limit note: every unit with a simple pole at q = 1 of residue 1 agrees with the
# target at q -> 1. Closed forms of target/c for the three nearest units:
cov = same(lambda q: TARGET(q) / UNITS["covariant n-p m_e[2]^2/m_rw/(1-hbar^2)"](q),
           lambda q: (q + 1) * (2 * q - 1) / (q * (q**2 + 1)))
e0 = same(lambda q: TARGET(q) / UNITS["E0 = m_e/(q(q-1)) (U-1 backup)"](q), lambda q: q**4)
u1 = same(lambda q: TARGET(q) / UNITS["U-1 class unit m_e/f"](q), lambda q: q**5 * (q + 1) / (q**4 + 1))
print(f"\nratio closed forms: covariant (q+1)(2q-1)/(q(q^2+1)): {cov}; E0 q^4: {e0}; U-1 q^5(q+1)/(q^4+1): {u1}")

print("\nSUMMARY")
print(f"  U1 hits: {u1_hits or 'none'}")
print(f"  U2 hits: {len(u2_hits)}")
print(f"  U3 c = 1/w_2: {u3}")
