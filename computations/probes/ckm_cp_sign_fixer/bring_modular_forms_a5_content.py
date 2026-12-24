"""A5-content of modular forms of H4(5) (Bring's surface), by the holomorphic Lefschetz formula.

Preregistered in PREREGISTRATION.md, addendum 4. Exact arithmetic (sympy, cyclotomic numbers).
D = the 24 cusps. S_2 = H^0(K), M_2 = H^0(K(D)), S_4 = H^0(K^2(D)). For deg L > 2g - 2 = 6, H^1 = 0. Lefschetz: tr(g | H^0) - tr(g | H^1) =
sum over fixed points p of lam_p / (1 - a_p^(-1)), a_p the tangent eigenvalue, lam_p the fibre
eigenvalue (a^-1 on K, a on O(p) at a cusp p).
"""
import sympy as sp

z = sp.exp(2 * sp.pi * sp.I / 5)
phi = (1 + sp.sqrt(5)) / 2
G = 4                      # genus
CUSPS = 24

def trace(cls, k, m):
    """Trace on H^0(L), L = K^k (D)^m; H^1 vanishes except for L = K, where H^1(K) = 1."""
    if cls == 'e':
        deg = k * (2 * G - 2) + m * CUSPS
        return deg - G + 1 + (1 if (k == 1 and m == 0) else 0)  # h^0 = chi + h^1
    pts = {'5': [(z ** j, True) for j in range(1, 5)],
           '2': [(-1, False)] * 6,
           '4': [(sp.I, False), (-sp.I, False)],
           '22': [(-1, False)] * 2}.get(cls, [])
    s = 0
    for a, cusp in pts:
        lam = a ** (-k) * (a ** m if cusp else 1)
        s += lam / (1 - 1 / a)
    s = sp.nsimplify(sp.simplify(s))
    if k == 1 and m == 0:
        s += 1                                   # add back tr(g | H^1(K)) = 1
    return s

# A5 classes: e, (12)(34), (123), 5A, 5B with sizes 1, 15, 20, 12, 12. Restriction to A5 of the
# S5 classes: (12)(34) -> '22', 5-cycles -> '5' (both 5A and 5B have the same fixed-point data).
SIZES = [1, 15, 20, 12, 12]
CHI = {'1': [1, 1, 1, 1, 1], '3': [3, -1, 0, phi, 1 - phi], "3'": [3, -1, 0, 1 - phi, phi],
       '4': [4, 0, 1, -1, -1], '5': [5, 1, -1, 0, 0]}

def content(k, m):
    t = [trace(c, k, m) for c in ['e', '22', '3', '5', '5']]
    return {r: sp.simplify(sum(n * x * y for n, x, y in zip(SIZES, t, CHI[r])) / 60)
            for r in CHI}, t

if __name__ == '__main__':
    for name, k, m in [('S_2 = H^{1,0} = H^0(K)', 1, 0), ('M_2 = H^0(K(D))', 1, 1),
                       ('S_4 = H^0(K^2(D))', 2, 1)]:
        c, t = content(k, m)
        print(name, 'traces', t, 'content', c)
