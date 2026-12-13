"""Continuum limits and scale origins (qou-0qdl, qou-50aa; prereg PREREGISTRATION.md).

Exact rational checks at q = 9/4 and 7/3 (Fractions), then mpmath at the proton pin string.
Measured values appear only in lines marked COMPARISON. Scope (a): nothing is wired.
"""
from fractions import Fraction as F
from itertools import product
import mpmath as mp
import sys
sys.path.insert(0, "tools/qou-substrate/python")
from qou_substrate.constants import Q_50_DIGIT_STR

from qou_substrate.precision import set_compute_dps
set_compute_dps(50)
out = []
p = out.append

# T2a: lattice Laplacian symbol identity, exact at two rational q
for q in (F(9, 4), F(7, 3)):
    qi = 1 / q
    sym = 2 - q - qi
    assert sym == -((q - 1) ** 2) * qi
    assert -sym == (q - 1) ** 2 / q          # |Q|
p("T2a exact: 2 - q - 1/q = -(q-1)^2/q at q = 9/4, 7/3: holds")

# T1: corner count and chirality sum, d = 1..6 (exact integers)
for d in range(1, 7):
    corners = list(product((1, -1), repeat=d))
    chir = [1 if sum(1 for e in c if e < 0) % 2 == 0 else -1 for c in corners]
    assert len(corners) == 2 ** d and sum(chir) == 0
    if d == 4:
        p(f"T1 d=4: corners {len(corners)}, +1: {chir.count(1)}, -1: {chir.count(-1)}")
p("T1 exact: 2^d corners, net chirality 0 for d = 1..6: holds")

# T2b: correlation-length Reading R-xi, q = exp(a/xi)
q = mp.mpf(Q_50_DIGIT_STR)
lam = mp.log(q)
Qabs = (q - 1) ** 2 / q
p(f"q0 (proton pin string) = {Q_50_DIGIT_STR}")
p(f"ln q0 = a/xi = {mp.nstr(lam, 12)};  xi/a = 1/ln q0 = {mp.nstr(1/lam, 12)}")
p(f"(a/xi)^2 = {mp.nstr(lam**2, 12)};  |Q| = (q-1)^2/q = {mp.nstr(Qabs, 12)}")
p(f"|Q|/(a/xi)^2 = {mp.nstr(Qabs/lam**2, 15)};  1 + (ln q)^2/12 = {mp.nstr(1+lam**2/12, 15)}")
p(f"c_q = 1/(q-1) = {mp.nstr(1/(q-1), 12)};  c_q * ln q = {mp.nstr(lam/(q-1), 12)}")
# leading lattice artefact of the nearest-neighbour Laplacian at momentum k: k^2 a^2/12
p(f"relative O(a^2) artefact of the naive Laplacian at k = 1/xi: (a/xi)^2/12 = {mp.nstr(lam**2/12, 6)}")

# T4: row 31 Sweedler step
u = q ** 2 - 1
for k in (6, 7, 8, 14):
    p(f"T4 (q0^2-1)^-{k} = {mp.nstr(u**(-k), 10)}")
MZ = mp.mpf("91.1880")  # COMPARISON ONLY, PDG 2024 M_Z in GeV
p(f"COMPARISON M_4C = M_Z (q0^2-1)^-7 with PDG M_Z: {mp.nstr(MZ*u**(-7), 6)} GeV; M_R (k=14): {mp.nstr(MZ*u**(-14), 6)} GeV")
p(f"T4 check: (q0^2-1)^-7 squared equals (q0^2-1)^-14: {mp.almosteq((u**(-7))**2, u**(-14), 1e-40)}")

# T6: row 35 closed forms; KMS ratio per Reeb step (units survey U6: eps/T_q = ln q)
hb = 1 - 1 / q
eta = (2 * q - 1) / q ** 3
p(f"T6 hbar_q = {mp.nstr(hb, 9)}, eta_q = {mp.nstr(eta, 9)}, chi_q = {mp.nstr(1/(2*q-1), 9)}, c_q = {mp.nstr(1/(q-1), 9)}")
p(f"T6 KMS forward/backward ratio per step exp(eps/T_q) = q0 = {mp.nstr(q, 12)} (dimensionless; no measured consumer located)")

print("\n".join(out))
