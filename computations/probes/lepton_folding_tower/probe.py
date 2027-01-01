"""Diagnostic (PREREG.md): mu and tau words on the H_3(q) tower, and their layered tetrahedra.
Exact sympy; SnapPy high precision for shapes. No measured value is used anywhere."""
import sys as _sys_pb  # noqa: E402
from pathlib import Path as _Path_pb  # noqa: E402
# Put computations/ on sys.path, then let _path_bridge add its cluster
# directories (computations/substrate holds _precision).
_sys_pb.path.insert(0, str(next(_p for _p in _Path_pb(__file__).resolve().parents
                                if (_p / "_path_bridge.py").is_file())))
import _path_bridge  # noqa: E402,F401
import sys as _sys
from pathlib import Path as _Path
_sys.path.insert(0, str(_Path(__file__).resolve().parents[2] / "substrate"))
from _precision import set_compute_dps  # noqa: E402
import itertools, sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
z = q**3 / (q**2 + 1)


def compose(a, b):
    return tuple(a[b[i]] for i in range(3))


def length(p):
    return sum(1 for i in range(3) for j in range(i + 1, 3) if p[i] > p[j])


S = {1: (1, 0, 2), 2: (0, 2, 1)}
E = (0, 1, 2)
NAME = {E: "1", S[1]: "s0", S[2]: "s1", compose(S[1], S[2]): "s0s1", compose(S[2], S[1]): "s1s0",
        compose(S[1], compose(S[2], S[1])): "s0s1s0"}


def mul_gen_left(i, elt):
    out = {}
    s = S[i]
    for w, c in elt.items():
        sw = compose(s, w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[w] = out.get(w, 0) + h * c
            out[sw] = out.get(sw, 0) + c
    return out


def mul_gen_inv_left(i, elt):
    a = mul_gen_left(i, elt)
    for w, c in elt.items():
        a[w] = a.get(w, 0) - h * c
    return a


def word_elt(word):
    elt = {E: sp.Integer(1)}
    for g in reversed(word):
        elt = mul_gen_left(g, elt) if g > 0 else mul_gen_inv_left(-g, elt)
    return elt


def mul(a, b):  # product of two elements via words of basis elements
    WORD = {E: [], S[1]: [1], S[2]: [2], compose(S[1], S[2]): [1, 2], compose(S[2], S[1]): [2, 1],
            compose(S[1], compose(S[2], S[1])): [1, 2, 1]}
    out = {}
    for w, c in a.items():
        x = dict(b)
        for g in reversed(WORD[w]):
            x = mul_gen_left(g, x)
        for v, d in x.items():
            out[v] = out.get(v, 0) + c * d
    return out


def show(elt):
    return ", ".join(f"{NAME[w]}: {sp.factor(sp.simplify(c))}" for w, c in sorted(elt.items(), key=lambda t: length(t[0])) if sp.simplify(c) != 0)


TR = {E: sp.Integer(1), S[1]: z, S[2]: z, compose(S[1], S[2]): z**2, compose(S[2], S[1]): z**2,
      compose(S[1], compose(S[2], S[1])): z * (h * z + 1)}

# block representations
t = q**-2
B = {1: q * sp.Matrix([[-t, 1], [0, 1]]), 2: q * sp.Matrix([[1, 0], [t, -t]])}
assert sp.simplify(B[1] * B[2] * B[1] - B[2] * B[1] * B[2]) == sp.zeros(2)
assert sp.simplify(B[1] ** 2 - h * B[1] - sp.eye(2)) == sp.zeros(2)


def rep21(word):
    M = sp.eye(2)
    for g in word:
        M = M * (B[abs(g)] if g > 0 else B[abs(g)].inv())
    return sp.simplify(M)


def chars(word):
    n = sum(1 if g > 0 else -1 for g in word)
    return sp.factor(q**n), sp.factor((-1 / q) ** n), sp.factor(rep21(word).trace())


def trM(word):
    return sp.factor(sp.simplify(sum(c * TR[w] for w, c in word_elt(word).items())))


def tower_word(k):
    return [1] * k + [-2] if k >= 0 else [-1] * (-k) + [-2]


EINV = [-1, -2, -1]
q0 = sp.Rational("1.109978582751380")
out = []
P = out.append

# 1. two-photon product
f0, f1, f01, g0, g1, g01 = sp.symbols("phi0 phi1 phi01 psi0 psi1 psi01")
V = word_elt([1, -2])
P("V = s0 s1^-1 = " + show(V))
gam = {E: 1}
for w, c in word_elt([1]).items(): gam[w] = gam.get(w, 0) + f0 * c
for w, c in word_elt([2]).items(): gam[w] = gam.get(w, 0) + f1 * c
for w, c in V.items(): gam[w] = gam.get(w, 0) + f01 * c
gam2 = {k: v.subs({f0: g0, f1: g1, f01: g01}) if hasattr(v, "subs") else v for k, v in gam.items()}
GG = mul(gam, gam2)
P("photon gamma = " + show(gam))
P("gamma gamma' (production vertex), coefficient of each T_w:")
for w in sorted(GG, key=length):
    P(f"  {NAME[w]}: {sp.expand(sp.simplify(GG[w]))}")

# 2. tower x_k = s0^k s1^-1
P("\nTower x_k = s0^k s1^-1 (k=4 mu word, k=6 tau word). chi_(3), chi_(1,1,1), chi_(2,1), Markov tr_D:")
for k in range(0, 7):
    w = tower_word(k)
    c3, c111, c21 = chars(w)
    P(f"  k={k}: {show(word_elt(w))}")
    P(f"        chi3={c3}  chi111={c111}  chi21={c21}  trM={trM(w)}  chi21(q0)={sp.N(c21.subs(q, q0), 12)}")
P("\nStep x_k -> x_{k+2} = s0^2 x_k, s0^2 = 1 + h s0:  chi3 * q^2, chi111 * q^-2, (2,1): rho(s0)^2 =")
P("  " + str(sp.simplify(B[1] ** 2)) + "  eigenvalues " + str(list(sp.simplify(B[1] ** 2).eigenvals())))

# 3. connectors x e^-1
P("\nConnectors c = x e^-1, e = s0 s1 s0:")
for name, k in [("e", 3), ("mu", 4), ("tau", 6)]:
    w = tower_word(k) if name != "e" else [1, 2, 1]
    w = w + EINV
    c3, c111, c21 = chars(w)
    P(f"  {name}: {show(word_elt(w))}")
    P(f"        chi3={c3} chi111={c111} chi21={c21} trM={trM(w)} chi21(q0)={sp.N(c21.subs(q, q0), 12)}")
P("\nConjugate forms (proved: connector ~ s0^(n-3) s1^-1):")
for name, k in [("mu", 1), ("tau", 3)]:
    w = tower_word(k)
    c3, c111, c21 = chars(w)
    P(f"  {name}: s0^{k} s1^-1 = {show(word_elt(w))};  chi21={c21}, at q0 {sp.N(c21.subs(q, q0), 12)};  trM={trM(w)}")
tauc = word_elt(tower_word(3))
diff = {w: sp.simplify(tauc.get(w, 0) - V.get(w, 0)) for w in set(tauc) | set(V)}
P("  tau connector - V = h * s0^2 s1^-1 ?  " + show(diff) + "   vs h*s0^2s1^-1: " + show({w: h * c for w, c in word_elt([1, 1, -2]).items()}))

# 4. tetrahedra
try:
    import snappy
    from snappy.snap import polished_tetrahedra_shapes  # noqa
    P("\nLayered tetrahedra (punctured-torus bundles b++<word>), shapes and Bloch-Wigner D(z):")
    import mpmath as mp
    set_compute_dps()

    def D(zz):
        zz = mp.mpc(zz)
        return mp.im(mp.polylog(2, zz)) + mp.arg(1 - zz) * mp.log(abs(zz))
    for name, word in [("mu RL", "LR"), ("tau R^3L", "LLLR")]:
        M = snappy.ManifoldHP("b++" + word)
        shapes = M.tetrahedra_shapes("rect")
        Ds = [D(complex(s)) for s in shapes]
        P(f"  {name}: tetrahedra={M.num_tetrahedra()}  volume={M.volume()}")
        for i, (s, d) in enumerate(zip(shapes, Ds)):
            P(f"     tet {i}: z={complex(s):.15f}  D(z)={mp.nstr(d, 18)}")
        P(f"     sum D = {mp.nstr(sum(Ds), 20)}")
except Exception as ex:  # pragma: no cover
    P("snappy step failed: " + repr(ex))

open("probe.out.txt", "w").write("\n".join(out) + "\n")
print("\n".join(out))
