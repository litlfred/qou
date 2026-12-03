"""Does the electron strand couple only through the Cartan (EM) part? (issue #10910)

Pre-registered in np_electron_cartan_only_preregistration.md (committed before this file).
Exact over Q (q = 111/100 and q = 3/2 as exact rationals; t-power s symbolic). No float except display.
Kernel K1 = sum_{a<b} Q_aQ_b (J_aJ_b^-1 + J_bJ_a^-1), halved so that q = 1 gives the static sum;
readout E_s(X) = Tr(K_q Pi_s K X)/Tr(K_q Pi_s X), X = V^3 on the nucleon strands, electron traced.
"""
import itertools
import sympy as sp

out = []


def say(*a):
    line = " ".join(str(x) for x in a)
    print(line)
    out.append(line)


def setup(N, q):
    D = 2 ** N
    h = q - 1 / q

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

    def two(i, R):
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
    S = [two(i, Rt) for i in range(N - 1)]
    Si = [two(i, Rt.inv()) for i in range(N - 1)]
    Kq = sp.eye(D)
    for k in range(N):
        Kq = Kq * site(k, sp.diag(q, 1 / q))
    return dict(D=D, bits=bits, site=site, two=two, S=S, Si=Si, Kq=Kq, Rt=Rt)


QCH = sp.diag(sp.Rational(2, 3), sp.Rational(-1, 3))


def readout(env, nuc, T0, side, word_offset):
    """nuc = nucleon strand indices (3, in order); T0 = pole operator; side = 'L' or 'R'."""
    S, Si, D, bits = env["S"], env["Si"], env["D"], env["bits"]
    a0 = nuc[0]
    # JM chain through the nucleon crossings S[a0], S[a0+1]
    if side == "L":
        J = [T0]
        for i in range(2):
            J.append(S[a0 + i] * J[i] * S[a0 + i])
    else:
        J = [None, None, T0]
        J[1] = S[a0 + 1] * J[2] * S[a0 + 1]
        J[0] = S[a0] * J[1] * S[a0]
    Ji = [x.inv() for x in J]
    Qc = [env["site"](k, QCH) for k in nuc]
    K = sp.zeros(D, D)
    for a, b in itertools.combinations(range(3), 2):
        K += Qc[a] * Qc[b] * (J[a] * Ji[b] + J[b] * Ji[a])
    X = (S[word_offset] * Si[word_offset + 1]) ** 3
    res = {}
    for name, nu in (("p", 2), ("n", 1)):
        P = sp.zeros(D, D)
        for s in range(D):
            if [bits(s)[k] for k in nuc].count(0) == nu:
                P[s, s] = 1
        res[name] = sp.cancel((env["Kq"] * P * K * X).trace() / (env["Kq"] * P * X).trace())
    return sp.cancel((res["n"] - res["p"]) / 2), K


def is_zero(M):
    return all(sp.cancel(x) == 0 for x in M)


# -------------------------------------------------------------- 1. the ruled pole is not Cartan-only
qs = sp.symbols("q", positive=True)
hs = qs - 1 / qs
R = sp.Matrix([[qs, 0, 0, 0], [0, 0, 1, 0], [0, 1, hs, 0], [0, 0, 0, qs]])
R2 = (R * R).applyfunc(sp.factor)
say("== 1. Monodromy R^2 on (electron, quark), basis uu, ud, du, dd ==")
say("  R^2 =", R2.tolist())
off = R2 - sp.diag(*[R2[i, i] for i in range(4)])
say("  off-diagonal part (electron <-> quark label swap):", off.applyfunc(sp.factor).tolist())
say("  off-diagonal nonzero for q != 1:", not is_zero(off))

# -------------------------------------------------------------- per-q evaluation
s = sp.symbols("s", positive=True)  # s = t^(2/3); E pole = diag(t^(-4/3), t^(2/3)) = diag(s^-2, s)
results = {}
for qv in (sp.Rational(111, 100), sp.Rational(3, 2)):
    say("")
    say(f"== q = {qv} ==")
    e4 = setup(4, qv)
    W = sp.diag(qv**2, 1, 1, qv**2)
    # W, left: electron strand 0, nucleons 1-3; T0 = W on (0,1)
    TWL = e4["two"](0, W)
    TWR = e4["two"](2, W)
    for lab, T0, nxt in (("W left", TWL, 1), ("W right", TWR, 1)):
        Sn = e4["S"][nxt]
        say(f"  {lab}: type-B relation T0 s T0 s = s T0 s T0 :",
            is_zero(T0 * Sn * T0 * Sn - Sn * T0 * Sn * T0))
        say(f"  {lab}: commutes with K_q:", is_zero(T0 * e4["Kq"] - e4["Kq"] * T0))
    # the ruled pole for comparison (sigma^2): left on (0,1), right on (2,3)
    say("  ruled pole s0^2 commutes with K_q:",
        is_zero(e4["S"][0] ** 2 * e4["Kq"] - e4["Kq"] * e4["S"][0] ** 2))
    vWL, _ = readout(e4, [1, 2, 3], TWL, "L", 1)
    vWR, _ = readout(e4, [0, 1, 2], TWR, "R", 0)
    say(f"  W V3 n-p: left = {sp.N(vWL, 9)}   right = {sp.N(vWR, 9)}   equal: {sp.cancel(vWL - vWR) == 0}")
    # E: 3 strands, electron spectator
    e3 = setup(3, qv)
    TE = sp.diag(s**-2, s)
    TEL = e3["site"](0, TE)
    TER = e3["site"](2, TE)
    say("  E (charge Cartan) left: type-B relation holds:",
        is_zero(TEL * e3["S"][0] * TEL * e3["S"][0] - e3["S"][0] * TEL * e3["S"][0] * TEL))
    say("  E left: commutes with K_q:", is_zero(TEL * e3["Kq"] - e3["Kq"] * TEL))
    vEL, _ = readout(e3, [0, 1, 2], TEL, "L", 0)
    vER, _ = readout(e3, [0, 1, 2], TER, "R", 0)
    vEL, vER = sp.factor(vEL), sp.factor(vER)
    say("  E V3 n-p, left  (s = t^(2/3)):", vEL)
    say("  E V3 n-p, right (s = t^(2/3)):", vER)
    say("  at t = 1: left =", sp.N(vEL.subs(s, 1), 9), " right =", sp.N(vER.subs(s, 1), 9))
    say("  left - right identically zero in t:", sp.cancel(vEL - vER) == 0)
    say("  d(n-p)/ds at s = 1: left =", sp.N(sp.diff(vEL, s).subs(s, 1), 9),
        " right =", sp.N(sp.diff(vER, s).subs(s, 1), 9))

with open(__file__.replace(".py", ".out.txt"), "w") as f:
    f.write("\n".join(out) + "\n")
