"""Handedness-split Dirac operator in the 2D (2,1) block of H_3(q). Preregistered candidates R1..R5. mpmath, proton q0."""
import mpmath as mp
from qou_substrate.precision import set_compute_dps
set_compute_dps()
from qou_substrate.constants import Q_MP  # noqa: E402  (proton pin, full precision)
q = Q_MP  # proton pin; used only as a scale here
h = q - 1/q; n2 = q + 1/q
s0 = mp.matrix([[q, 0], [0, -1/q]])
# sigma1 = -1/q + n2 * v v^T, v=(c,s), c^2+s^2=1; braid relation fixes c^2
def braid_err(c2):
    s = mp.sqrt(1 - c2); c = mp.sqrt(c2)
    v = mp.matrix([[c], [s]])
    s1 = -1/q * mp.eye(2) + n2 * (v * v.T)
    return s0*s1*s0 - s1*s0*s1, s1
# The braid relation fixes c^2 in closed form (sympy): c^2 = q^2/(q^2+1)^2 = 1/[2]_q^2.
c2 = 1 / n2**2
E, s1 = braid_err(c2)
assert mp.norm(E) < mp.mpf(10)**-50, mp.norm(E)
I = mp.eye(2)
assert mp.norm((s1 - q*I)*(s1 + I/q)) < mp.mpf(10)**-50
inv = lambda M: M**-1
Dp = s0 + s1
Dm = inv(s0) + inv(s1)
assert mp.norm((Dp - Dm) - 2*h*I) < mp.mpf(10)**-50
tr = lambda M: M[0,0] + M[1,1]
fro = lambda M: mp.sqrt(sum(abs(M[i,j])**2 for i in range(2) for j in range(2)))
rad = lambda M: max(abs(e) for e in mp.eig(M)[0])
C = Dp*Dm - Dm*Dp
res = {
 "c2": c2,
 "R1": abs(tr(Dm))/abs(tr(Dp)),
 "R2": fro(Dm)/fro(Dp),
 "R3": rad(Dm)/rad(Dp),
 "R4": fro(C)/(fro(Dp)*fro(Dm)),
 "R5": tr(Dp*Dm)/(tr(Dp*Dp)+tr(Dm*Dm)+tr(Dp*Dm)),
}
print("D+ eigs", [mp.nstr(e,12) for e in mp.eig(Dp)[0]], " D- eigs", [mp.nstr(e,12) for e in mp.eig(Dm)[0]])
print("[D+,D-] Frobenius", mp.nstr(fro(C), 12), "(exactly 0 would mean D+ and D- commute)")
print("D+ - D- = 2h*1 verified; h =", mp.nstr(h, 12))
for k, v in res.items():
    print(k, mp.nstr(v, 15), "in [0.25,0.45]" if k != "c2" and 0.25 <= v <= 0.45 else "")
