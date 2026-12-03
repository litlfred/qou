"""Type-B boundary generator and Jucys-Murphy pair kernel on the nucleon block (issue #10910).

Pre-registered in np_typeb_pair_kernel_preregistration.md (committed before this file).
Exact over Q(q, k-parameters) with sympy. No float anywhere.

Readout (audit 2026-11-21-neutron-heavier-sign.md, sections 25-31): three strands, V = C^2,
bit 0 = u, Jimbo R-check on (i, i+1), quantum trace weight K_q = diag(q, 1/q)^{x3},
E_s(X) = Tr(K_q Pi_s Kern X) / Tr(K_q Pi_s X), s = p (two u) or n (one u).
"""
import itertools
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
N = 3
D = 2 ** N


def bits(s):
    return [(s >> (N - 1 - k)) & 1 for k in range(N)]


def frombits(b):
    v = 0
    for x in b:
        v = 2 * v + x
    return v


def site(k, m):
    """2x2 matrix m on strand k."""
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


Rt = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
Ri = sp.simplify(Rt.inv())
S = [two_site(0, Rt), two_site(1, Rt)]
Si = [two_site(0, Ri), two_site(1, Ri)]
I8 = sp.eye(D)

Kq = site(0, sp.diag(q, 1 / q)) * site(1, sp.diag(q, 1 / q)) * site(2, sp.diag(q, 1 / q))
Qch = [site(k, sp.diag(sp.Rational(2, 3), sp.Rational(-1, 3))) for k in range(N)]
Pi = {}
for name, nu in (("p", 2), ("n", 1)):
    P = sp.zeros(D, D)
    for s in range(D):
        if bits(s).count(0) == nu:
            P[s, s] = 1
    Pi[name] = P


def simp(M):
    return M.applyfunc(lambda x: sp.factor(sp.cancel(x)))


out = []


def say(*a):
    line = " ".join(str(x) for x in a)
    print(line)
    out.append(line)


# ---------------------------------------------------------------- 1. reflection equation
say("== 1. Constant reflection equation  T0 s0 T0 s0 = s0 T0 s0 T0, T0 = k on strand 0 ==")
a, b, c, d = sp.symbols("a b c d")
k = sp.Matrix([[a, b], [c, d]])
R2 = Rt
k1 = sp.kronecker_product(k, sp.eye(2))
RE = sp.expand(k1 * R2 * k1 * R2 - R2 * k1 * R2 * k1)
eqs = [sp.factor(e) for e in RE if sp.simplify(e) != 0]
say("nonzero entries of the defect:", len(eqs))
for e in sorted(set(eqs), key=str):
    say("   ", e)
sols = sp.solve(list(set(eqs)), [a, b, c, d], dict=True)
say("full solution set (a, b, c, d):", sols)
say("  => a non-scalar solution needs d = 0, i.e. k = [[a, b], [c, 0]]: k sends d to u and is NOT")
say("     weight-preserving. Diagonal non-scalar k (a != d) is NOT a solution.")
kd = sp.diag(a, d)
k1d = sp.kronecker_product(kd, sp.eye(2))
say("diagonal k = diag(a, d) solves it identically:",
    sp.simplify(k1d * R2 * k1d * R2 - R2 * k1d * R2 * k1d) == sp.zeros(4, 4))
kr = sp.kronecker_product(sp.eye(2), k)
RER = sp.expand(kr * R2 * kr * R2 - R2 * kr * R2 * kr)
say("right boundary (k on the last strand) solution set:",
    sp.solve([e for e in RER if e != 0], [a, b, c, d], dict=True))
say("Hecke relation (k - Q)(k + 1/Q) = 0 with d = 0: trace a = Q - 1/Q, det -b c = -1.")
say("b is a gauge: diag(1, x)^{x3} commutes with R-check, K_q and the sector projectors.")

# ---------------------------------------------------------------- kernel
def kernel(kmat):
    T0 = site(0, kmat)
    J = [T0]
    for i in range(N - 1):
        J.append(simp(S[i] * J[i] * S[i]))
    Jinv = [simp(x.inv()) for x in J]
    Kern = sp.zeros(D, D)
    for x, y in itertools.combinations(range(N), 2):
        Kern += Qch[x] * Qch[y] * (J[x] * Jinv[y] + J[y] * Jinv[x])
    return simp(Kern), J


def word(letters):
    M = I8
    for i, inv in letters:
        M = M * (Si[i] if inv else S[i])
    return simp(M)


WORDS = {
    "1": [],
    "s0": [(0, False)],
    "s1": [(1, False)],
    "s0s1": [(0, False), (1, False)],
    "s1s0": [(1, False), (0, False)],
    "s0s1s0": [(0, False), (1, False), (0, False)],
    "V3": [(0, False), (1, True)] * 3,
}
WM = {w: word(l) for w, l in WORDS.items()}


def readout(Kern, sub=None):
    res = {}
    for w, X in WM.items():
        row = {}
        for s in ("p", "n"):
            num = (Kq * Pi[s] * Kern * X).trace()
            den = (Kq * Pi[s] * X).trace()
            if sub:
                num, den = num.subs(sub), den.subs(sub)
            row[s] = sp.factor(sp.cancel(num / den)) if den != 0 else None
        row["n-p"] = sp.factor(sp.cancel(row["n"] - row["p"])) if None not in row.values() else None
        res[w] = row
    return res


def report(title, res):
    say("")
    say("==", title, "==")
    for w, row in res.items():
        say(f"  {w:7s} E_p = {row['p']}")
        say(f"  {'':7s} E_n = {row['n']}")
        say(f"  {'':7s} n-p = {row['n-p']}")
    vals = {str(r["n-p"]) for r in res.values()}
    say("  distinct n-p over words:", len(vals))


# ---------------------------------------------------------------- 2/3. k = 1 (type-A JM)
KernA, JA = kernel(sp.eye(2))
say("")
say("== kernel commutes with H3 (k = 1)?",
    all(simp(KernA * S[i] - S[i] * KernA) == sp.zeros(D, D) for i in range(2)))
say("== kernel commutes with K_q and sector projectors (k = 1)?",
    simp(KernA * Kq - Kq * KernA) == sp.zeros(D, D)
    and all(simp(KernA * P - P * KernA) == sp.zeros(D, D) for P in Pi.values()))
resA = readout(KernA)
report("2/3. k = 1 (no boundary, type-A multiplicative JM), generic q", resA)
say("  classical check q = 1:",
    {w: (sp.limit(r["p"], q, 1), sp.limit(r["n"], q, 1)) for w, r in resA.items()})

# ---------------------------------------------------------------- 4. genuine type-B boundary
Qp = sp.symbols("Q", positive=True)
kB = sp.Matrix([[Qp - 1 / Qp, 1], [1, 0]])
say("")
say("== 4. genuine type-B T0 = [[Q - 1/Q, 1], [1, 0]] on strand 0 ==")
say("  type-B braid relation holds:",
    simp(site(0, kB) * S[0] * site(0, kB) * S[0] - S[0] * site(0, kB) * S[0] * site(0, kB)) == sp.zeros(D, D))
say("  Hecke relation (T0 - Q)(T0 + 1/Q) = 0:", simp((kB - Qp * sp.eye(2)) * (kB + sp.eye(2) / Qp)) == sp.zeros(2, 2))
say("  T0 commutes with the strand-0 charge Q_0:", simp(site(0, kB) * Qch[0] - Qch[0] * site(0, kB)) == sp.zeros(D, D))
KernB, JB = kernel(kB)
say("  kernel commutes with the sector projectors:",
    all(simp(KernB * P - P * KernB) == sp.zeros(D, D) for P in Pi.values()))
resB = readout(KernB)
report("4. genuine type-B, generic q and Q", resB)
v3 = resB["V3"]["n-p"]
say("  V3 n-p depends on Q:", sp.simplify(sp.diff(v3, Qp)) != 0)
say("  classical limit q = 1, Q = 1 (T0 = flavour swap on strand 0):",
    {w: (sp.limit(r["p"].subs(Qp, 1), q, 1), sp.limit(r["n"].subs(Qp, 1), q, 1)) for w, r in resB.items()})
say("  equal parameters Q = q, V3:  E_p =", sp.factor(resB["V3"]["p"].subs(Qp, q)))
say("                               E_n =", sp.factor(resB["V3"]["n"].subs(Qp, q)))
say("                               n-p =", sp.factor(v3.subs(Qp, q)))
QQ = sp.Rational(111, 100)
for Qv in (sp.Integer(1), QQ, QQ ** 2, 2):
    val = v3.subs({q: QQ, Qp: Qv})
    say(f"  V3 n-p at q = 111/100, Q = {Qv}: {sp.N(val, 12)}")

# control: diagonal k is NOT a type-B representation; reported only to show what it would do
for lab, km in (("k = diag(Q, -1/Q)", sp.diag(Qp, -1 / Qp)),):
    KernC, _ = kernel(km)
    resC = readout(KernC)
    say("")
    say("== 4c. CONTROL, not a type-B rep:", lab, "; V3 n-p depends on Q:",
        sp.simplify(sp.diff(resC["V3"]["n-p"], Qp)) != 0)

# ---------------------------------------------------------------- 5. scalar boundary
KernS, _ = kernel(sp.diag(Qp, Qp))
say("")
say("== 5. scalar k = Q*1: kernel equals the k = 1 kernel:", simp(KernS - KernA) == sp.zeros(D, D))

# ---------------------------------------------------------------- numeric display at q = 111/100 (exact rationals)
say("")
say("== display: V3 n-p at q = 111/100 (exact) ==")
qq = sp.Rational(111, 100)
say("  k = 1:", resA["V3"]["n-p"].subs(q, qq), "=", sp.N(resA["V3"]["n-p"].subs(q, qq), 12))

with open(__file__.replace(".py", ".out.txt"), "w") as f:
    f.write("\n".join(out) + "\n")
