"""F12h: which trace on the Hecke algebra gives the slot's cable weight 1/P_(S_j)(q^2)?
Pre-registered in f12h_preregistration.md. Exact sympy over Q(q), Hecke algebra H_j in the T_w
basis, balanced normalisation T_s^2 = 1 + h T_s (h = q - 1/q, eigenvalue q on the trivial rep).

Run from the repository root:
    python3 computations/probes/mtower/f12h_trace_probe.py
"""
import itertools
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
ok = fail = 0


def check(name, c):
    global ok, fail
    print(("  PASS " if c else "  FAIL ") + name)
    ok += bool(c); fail += (not c)


def length(w):
    return sum(1 for i in range(len(w)) for j in range(i + 1, len(w)) if w[i] > w[j])


def smul(i, w):  # left multiplication of the permutation w by s_i (swap values i, i+1)
    return tuple(i + 1 if x == i else i if x == i + 1 else x for x in w)


def Ts_times(i, vec, n):
    """T_{s_i} * (sum_w c_w T_w)."""
    out = {}
    for w, c in vec.items():
        sw = smul(i, w)
        if length(sw) > length(w):
            out[sw] = out.get(sw, 0) + c
        else:
            out[sw] = out.get(sw, 0) + c
            out[w] = out.get(w, 0) + h * c
    return out


def reduced_word(w):
    w = list(w); word = []
    while True:
        for i in range(len(w) - 1):
            if w[i] > w[i + 1]:
                w[i], w[i + 1] = w[i + 1], w[i]; word.append(i); break
        else:
            return word[::-1]


def mul(a, b, n):
    """(sum a_w T_w)(sum b_v T_v): expand T_w = T_{s_i1}...T_{s_ik} acting on b."""
    out = {}
    for w, c in a.items():
        vec = dict(b)
        for i in reversed(reduced_word(w)):
            vec = Ts_times(i, vec, n)
        for v, d in vec.items():
            out[v] = out.get(v, 0) + c * d
    return {k: sp.simplify(v) for k, v in out.items() if sp.simplify(v) != 0}


for n in (2, 3, 4):
    perms = list(itertools.permutations(range(n)))
    e = tuple(range(n))
    y = {w: q ** length(w) for w in perms}
    P = sp.expand(sum(q ** (2 * length(w)) for w in perms))
    yy = mul(y, y, n)
    check(f"n={n}: y^2 = P_(S_n)(q^2) y   (P = {sp.factor(P)})", all(sp.simplify(yy.get(w, 0) - P * y[w]) == 0 for w in perms))
    tau0_e = sp.simplify(y[e] / P)
    check(f"n={n}: canonical trace tau_0(y/P) = 1/P_(S_n)(q^2)", sp.simplify(tau0_e - 1 / P) == 0)

z = sp.symbols("z")
# H_2 explicitly: tr_z(a + b T) = a + b z (Markov property, tr(1) = 1)
P2 = 1 + q ** 2
trz_e2 = (1 + q * z) / P2
check("H_2: tr_z(e_2) = (1 + q z)/(1 + q^2); at z = 0 it is 1/P_(S_2)(q^2)", sp.simplify(trz_e2.subs(z, 0) - 1 / P2) == 0)
zD = q ** 3 / (q ** 2 + 1)
b = lambda n: (q ** n - q ** -n) / h
check("H_2: at convention D, z_D = q^3/(q^2+1), tr_z(e_2) = [3]/[2]^2 = tau(P_2) (F12c)", sp.simplify(trz_e2.subs(z, zD) - b(3) / b(2) ** 2) == 0)
check("H_2: tr_z(e_2) = 1/P_(S_2) only at z = 0 (q > 0)", sp.solve(sp.Eq(trz_e2, 1 / P2), z) == [0])
print("\n  Karoubi / categorical dimension of (V^(x)j, e_j) = [j+1]; normalised by [2]^j it is tau(P_j) (F12c), not 1/P.")
print(f"\n  PASS {ok}  FAIL {fail}")
