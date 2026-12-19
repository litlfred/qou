"""T7: exact 1D dispersion and isotropy order of nearest-neighbour lattices.
Exact symbolic arithmetic (sympy); no floats. Preregistered in PREREGISTRATION.md."""
import itertools, sympy as sp

k = sp.symbols('k', real=True)
# T7a
sym = 2 - sp.exp(sp.I*k) - sp.exp(-sp.I*k)
closed = 4*sp.sin(k/2)**2
ser = sum((-1)**(n+1)*2*k**(2*n)/sp.factorial(2*n) for n in range(1, 6))
print("T7a closed form:", sp.simplify(sp.expand_complex(sym - closed)) == 0)
print("T7a series to k^10:", sp.expand(sp.series(closed, k, 0, 12).removeO() - ser) == 0)

def vecs(name):
    if name == "Z3": return [v for v in itertools.product([-1,0,1], repeat=3) if sum(map(abs, v)) == 1]
    if name == "Z4": return [v for v in itertools.product([-1,0,1], repeat=4) if sum(map(abs, v)) == 1]
    if name == "A3": return [v for v in itertools.product([-1,0,1], repeat=3) if sum(map(abs, v)) == 2]
    if name == "D4": return [v for v in itertools.product([-1,0,1], repeat=4) if sum(map(abs, v)) == 2]

for name in ["Z3", "Z4", "A3", "D4"]:
    V = vecs(name); d = len(V[0])
    ks = sp.symbols(f'k0:{d}', real=True)
    t = sp.symbols('t')
    S = sum(1 - sp.cos(t*sum(a*b for a, b in zip(ks, v))) for v in V)
    s = sp.expand(sp.series(S, t, 0, 8).removeO())
    k2 = sum(x**2 for x in ks)
    out = [name, f"{len(V)} vectors"]
    for order in (2, 4, 6):
        c = sp.expand(s.coeff(t, order))
        # isotropic iff c is a constant multiple of (k^2)^(order/2)
        ratio = sp.simplify(c / k2**(order//2))
        iso = ratio.free_symbols == set()
        out.append(f"k^{order}: {'isotropic' if iso else 'ANISOTROPIC'}")
    print("T7b", "; ".join(out))
