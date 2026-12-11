"""Kinetic-functional try: one-magnon dispersion of the Temperley-Lieb chain H = sum_i e_i.

Standard lattice reading of hbar^2/(2m): the k^2 coefficient (curvature) of a
single excitation's dispersion. Exact over Q(q) (sympy); no empirical input.
Checks the requirement L*W = 1/(2q^2) (ElectronInertiaBalance.lean).
"""
import sympy as sp

q, k = sp.symbols("q k", positive=True)
# TL generator on two sites, basis (up-down, down-up), e^2 = (q+1/q) e
e = sp.Matrix([[1 / q, -1], [-1, q]])
assert sp.simplify(e * e - (q + 1 / q) * e) == sp.zeros(2)
# one down-spin at site x on a 3-site open chain: basis |x=0>,|x=1>,|x=2>
# bond (0,1) acts on sites 0,1; bond (1,2) on 1,2. Down at x: bond (x-1,x) is up-down,
# bond (x,x+1) is down-up.
N = 3
H = sp.zeros(N)
for b in range(N - 1):  # bond (b, b+1)
    # states with the down spin on b (down-up) or b+1 (up-down)
    H[b + 1, b + 1] += e[0, 0]
    H[b, b] += e[1, 1]
    H[b, b + 1] += e[0, 1]
    H[b + 1, b] += e[1, 0]
print("H (3-site, one magnon):", H)
bulk_diag = H[1, 1]
assert sp.simplify(bulk_diag - (q + 1 / q)) == 0 and H[1, 0] == -1 and H[1, 2] == -1
E = bulk_diag - 2 * sp.cos(k)  # bulk dispersion
gap = sp.factor(E.subs(k, 0))
curv = sp.simplify(sp.diff(E, k, 2).subs(k, 0) / 2)  # coefficient of k^2
print("E(k) =", E, "| gap =", gap, "| k^2 coefficient L_lat =", curv)
W_req = sp.factor(1 / (2 * q**2 * curv))
print("W required by L*W = 1/(2q^2) with L = L_lat:", W_req)
for name, W in {"U-1": q * (q - 1), "U-2": q**3 * (q**4 + 1) / (q**2 + 1) ** 2,
                "T5": q**5 * (q - 1) * (q + 1) / (q**2 + 1) ** 2, "magnon gap": gap}.items():
    print(f"{name}: W = {W}; L_lat*W*2q^2 = {sp.factor(curv * W * 2 * q**2)}  (1 means satisfied)")
