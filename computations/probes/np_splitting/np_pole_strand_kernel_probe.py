"""Pole strand as the type-B boundary (mixed braids): JM pair kernel on the nucleon (issue #10910).

Pre-registered in np_pole_strand_kernel_preregistration.md (committed before this file).
Exact over Q(q) with sympy. Strand 0 = pole, strands 1-3 = nucleon. No float except display.
"""
import itertools
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
N = 4
D = 2 ** N


def bits(s):
    return [(s >> (N - 1 - k)) & 1 for k in range(N)]


def frombits(b):
    v = 0
    for x in b:
        v = 2 * v + x
    return v


def site(k, m):
    M = sp.zeros(D, D)
    for s in range(D):
        b = bits(s)
        for r in range(2):
            if m[r, b[k]] != 0:
                nb = list(b)
                nb[k] = r
                M[frombits(nb), s] += m[r, b[k]]
    return M


def two_site(i, R):
    M = sp.zeros(D, D)
    for s in range(D):
        b = bits(s)
        col = 2 * b[i] + b[i + 1]
        for row in range(4):
            if R[row, col] != 0:
                nb = list(b)
                nb[i], nb[i + 1] = row >> 1, row & 1
                M[frombits(nb), s] += R[row, col]
    return M


def simp(M):
    return M.applyfunc(lambda x: sp.factor(sp.cancel(x)))


Rt = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
Ri = simp(Rt.inv())
S = [two_site(i, Rt) for i in range(N - 1)]
Si = [two_site(i, Ri) for i in range(N - 1)]
ZERO = sp.zeros(D, D)
Kq = sp.eye(D)
for k in range(N):
    Kq = Kq * site(k, sp.diag(q, 1 / q))
Qch = {k: site(k, sp.diag(sp.Rational(2, 3), sp.Rational(-1, 3))) for k in (1, 2, 3)}


def proj(pole, nucleon_u):
    P = sp.zeros(D, D)
    for s in range(D):
        b = bits(s)
        if (pole is None or b[0] == pole) and b[1:].count(0) == nucleon_u:
            P[s, s] = 1
    return P


out = []


def say(*a):
    line = " ".join(str(x) for x in a)
    print(line, flush=True)
    out.append(line)


T0 = simp(S[0] * S[0])
say("== 1. T0 = s0^2 (pole twist) ==")
say("  (T0 - q^2)(T0 - q^-2) = 0:", simp((T0 - q**2 * sp.eye(D)) * (T0 - sp.eye(D) / q**2)) == ZERO)
say("  type-B braid relation T0 s1 T0 s1 = s1 T0 s1 T0:",
    simp(T0 * S[1] * T0 * S[1] - S[1] * T0 * S[1] * T0) == ZERO)
say("  T0 commutes with s2:", simp(T0 * S[2] - S[2] * T0) == ZERO)

J = {1: T0}
J[2] = simp(S[1] * J[1] * S[1])
J[3] = simp(S[2] * J[2] * S[2])
Jinv = {k: simp(v.inv()) for k, v in J.items()}
Kern = ZERO
for a, b in itertools.combinations((1, 2, 3), 2):
    Kern += Qch[a] * Qch[b] * (J[a] * Jinv[b] + J[b] * Jinv[a])
Kern = simp(Kern)

PI = {}
for pole_lab, pole in (("u", 0), ("d", 1), ("sum", None)):
    for s, nu in (("p", 2), ("n", 1)):
        PI[(pole_lab, s)] = proj(pole, nu)
say("== 2. kernel commutes with K_q:", simp(Kern * Kq - Kq * Kern) == ZERO,
    "; with all projectors:", all(simp(Kern * P - P * Kern) == ZERO for P in PI.values()))
say("   kernel commutes with nucleon s1, s2:", [simp(Kern * S[i] - S[i] * Kern) == ZERO for i in (1, 2)])


def word(letters):
    M = sp.eye(D)
    for i, inv in letters:
        M = M * (Si[i] if inv else S[i])
    return simp(M)


WORDS = {
    "1": [], "s0": [(1, False)], "s1": [(2, False)],
    "s0s1": [(1, False), (2, False)], "s1s0": [(2, False), (1, False)],
    "s0s1s0": [(1, False), (2, False), (1, False)],
    "V3": [(1, False), (2, True)] * 3,
}
WM = {w: word(l) for w, l in WORDS.items()}

res = {}
for pole_lab in ("u", "d", "sum"):
    say("")
    say(f"== readout, pole = {pole_lab} ==")
    vals = set()
    for w, X in WM.items():
        E = {}
        for s in ("p", "n"):
            P = PI[(pole_lab, s)]
            num = (Kq * P * Kern * X).trace()
            den = (Kq * P * X).trace()
            E[s] = sp.factor(sp.cancel(num / den))
        dnp = sp.factor(sp.cancel(E["n"] - E["p"]))
        res[(pole_lab, w)] = (E["p"], E["n"], dnp)
        vals.add(str(dnp))
        say(f"  {w:7s} n-p = {dnp}")
        say(f"  {'':7s} limit q->1: (E_p, E_n) = ({sp.limit(E['p'], q, 1)}, {sp.limit(E['n'], q, 1)})")
    say("  distinct n-p over words:", len(vals))

say("")
say("== 5. pole state as input: V3 n-p ==")
QQ = sp.Rational(111, 100)
for pole_lab in ("u", "d", "sum"):
    v = res[(pole_lab, "V3")]
    say(f"  pole {pole_lab:3s}: E_p = {sp.N(v[0].subs(q, QQ), 12)}, E_n = {sp.N(v[1].subs(q, QQ), 12)},"
        f" n-p = {sp.N(v[2].subs(q, QQ), 12)}  (q = 111/100)")
say("  u == d on V3 n-p identically:", sp.simplify(res[("u", "V3")][2] - res[("d", "V3")][2]) == 0)
say("  static value at q = 1: -2/3 = -0.666666666667")

with open(__file__.replace(".py", ".out.txt"), "w") as f:
    f.write("\n".join(out) + "\n")
