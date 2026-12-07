"""Is the JM pair-kernel shape forced? Six q-deformations of 2*sum Q_aQ_b (issue #10910).

Pre-registered in np_kernel_shape_preregistration.md (committed before this file).
Exact over Q(q) with sympy. No float except display.
Cases: A = type A on 3 strands (J_1 = 1); L = left pole summed (4 strands); R = right pole summed.
"""
import itertools
import sympy as sp

q = sp.symbols("q", positive=True)
h = q - 1 / q
QM = sp.diag(sp.Rational(2, 3), sp.Rational(-1, 3))
QQ = sp.Rational(111, 100)
out = []


def say(*a):
    line = " ".join(str(x) for x in a)
    print(line, flush=True)
    out.append(line)


def simp(M):
    return M.applyfunc(lambda x: sp.factor(sp.cancel(x)))


class Space:
    def __init__(self, N):
        self.N, self.D = N, 2 ** N
        Rt = sp.Matrix([[q, 0, 0, 0], [0, 0, 1, 0], [0, 1, h, 0], [0, 0, 0, q]])
        Ri = simp(Rt.inv())
        self.S = [self.two_site(i, Rt) for i in range(N - 1)]
        self.Si = [self.two_site(i, Ri) for i in range(N - 1)]
        self.Kq = sp.eye(self.D)
        for k in range(N):
            self.Kq = self.Kq * self.site(k, sp.diag(q, 1 / q))

    def bits(self, s):
        return [(s >> (self.N - 1 - k)) & 1 for k in range(self.N)]

    def frombits(self, b):
        v = 0
        for x in b:
            v = 2 * v + x
        return v

    def site(self, k, m):
        M = sp.zeros(self.D, self.D)
        for s in range(self.D):
            b = self.bits(s)
            for r in range(2):
                if m[r, b[k]] != 0:
                    nb = list(b)
                    nb[k] = r
                    M[self.frombits(nb), s] += m[r, b[k]]
        return M

    def two_site(self, i, R):
        M = sp.zeros(self.D, self.D)
        for s in range(self.D):
            b = self.bits(s)
            col = 2 * b[i] + b[i + 1]
            for row in range(4):
                if R[row, col] != 0:
                    nb = list(b)
                    nb[i], nb[i + 1] = row >> 1, row & 1
                    M[self.frombits(nb), s] += R[row, col]
        return M


def build(case):
    if case == "A":
        sp_ = Space(3)
        S = sp_.S
        nuc, pole_pos, wl = (0, 1, 2), None, {0: 0, 1: 1}
        J = {0: sp.eye(sp_.D)}
        J[1] = simp(S[0] * J[0] * S[0])
        J[2] = simp(S[1] * J[1] * S[1])
    elif case == "L":
        sp_ = Space(4)
        S = sp_.S
        nuc, pole_pos, wl = (1, 2, 3), 0, {0: 1, 1: 2}
        J = {1: simp(S[0] * S[0])}
        J[2] = simp(S[1] * J[1] * S[1])
        J[3] = simp(S[2] * J[2] * S[2])
    else:
        sp_ = Space(4)
        S = sp_.S
        nuc, pole_pos, wl = (0, 1, 2), 3, {0: 0, 1: 1}
        J = {2: simp(S[2] * S[2])}
        J[1] = simp(S[1] * J[2] * S[1])
        J[0] = simp(S[0] * J[1] * S[0])
    return sp_, nuc, pole_pos, wl, J


def pure_braid(sp_, a, b):
    """A_ab = s_{b-1}...s_{a+1} s_a^2 s_{a+1}^-1 ... s_{b-1}^-1 on absolute strands a < b."""
    M = sp.eye(sp_.D)
    for i in range(b - 1, a, -1):
        M = M * sp_.S[i]
    M = M * sp_.S[a] * sp_.S[a]
    for i in range(a + 1, b):
        M = M * sp_.Si[i]
    return simp(M)


def kernels(sp_, nuc, J):
    Ji = {k: simp(v.inv()) for k, v in J.items()}
    K = {k: sp.zeros(sp_.D, sp_.D) for k in ("K1", "K2", "K3", "K4", "K5", "K6")}
    for a, b in itertools.combinations(nuc, 2):
        QQab = sp_.site(a, QM) * sp_.site(b, QM)
        A = pure_braid(sp_, a, b)
        K["K1"] += QQab * (J[a] * Ji[b] + J[b] * Ji[a])
        K["K2"] += QQab * (J[a] * J[b] + Ji[a] * Ji[b])
        K["K3"] += QQab * (J[a] + Ji[a]) * (J[b] + Ji[b]) / 2
        K["K4"] += QQab * (J[a] + J[b])
        K["K5"] += QQab * (Ji[a] + Ji[b])
        K["K6"] += QQab * (A + simp(A.inv()))
    return {k: simp(v) for k, v in K.items()}


WORDS = {
    "1": [], "s0": [(0, False)], "s1": [(1, False)],
    "s0s1": [(0, False), (1, False)], "s1s0": [(1, False), (0, False)],
    "s0s1s0": [(0, False), (1, False), (0, False)],
    "V3": [(0, False), (1, True)] * 3,
}

summary = {}
for case in ("A", "L", "R"):
    sp_, nuc, pole_pos, wl, J = build(case)
    say(f"== case {case}: nucleon strands {nuc}, pole {pole_pos} ==")
    WM = {}
    for w, l in WORDS.items():
        M = sp.eye(sp_.D)
        for i, inv in l:
            M = M * (sp_.Si[wl[i]] if inv else sp_.S[wl[i]])
        WM[w] = simp(M)
    P = {}
    for s, nu in (("p", 2), ("n", 1)):
        M = sp.zeros(sp_.D, sp_.D)
        for st in range(sp_.D):
            b = sp_.bits(st)
            if [b[k] for k in nuc].count(0) == nu:
                M[st, st] = 1
        P[s] = M
    Ks = kernels(sp_, nuc, J)
    for kid, K in Ks.items():
        cK = simp(K * sp_.Kq - sp_.Kq * K) == sp.zeros(sp_.D, sp_.D)
        cP = all(simp(K * Pm - Pm * K) == sp.zeros(sp_.D, sp_.D) for Pm in P.values())
        cW = all(simp(K * sp_.S[wl[i]] - sp_.S[wl[i]] * K) == sp.zeros(sp_.D, sp_.D) for i in (0, 1))
        vals, limok, bad = set(), True, []
        for w, X in WM.items():
            Ep = sp.cancel((sp_.Kq * P["p"] * K * X).trace() / (sp_.Kq * P["p"] * X).trace())
            En = sp.cancel((sp_.Kq * P["n"] * K * X).trace() / (sp_.Kq * P["n"] * X).trace())
            dnp = sp.factor(sp.cancel(En - Ep))
            vals.add(str(dnp))
            if (sp.limit(Ep, q, 1), sp.limit(En, q, 1)) != (0, sp.Rational(-2, 3)):
                limok = False
                bad.append(w)
            if w == "V3":
                v3 = dnp
        summary[(case, kid)] = v3
        say(f"  {kid}: [K_q]={cK} [sectors]={cP} [nucleon s0,s1]={cW} q->1 static={limok}"
            f"{'' if limok else ' (fails on ' + ','.join(bad) + ': Tr(K_q Pi_s X) -> 0 at q=1)'}"
            f" distinct n-p/7={len(vals)}  V3 n-p @111/100 = {sp.N(v3.subs(q, QQ), 12)}")
    say("  K6 V3 n-p exact:", summary[(case, "K6")])
    vs = [sp.N(summary[(case, k)].subs(q, QQ), 15) for k in Ks]
    bar = [sp.N(summary[(case, k)].subs(q, QQ), 15) for k in ("K1", "K2", "K3", "K6")]
    say(f"  spread all six: [{min(vs):.6f}, {max(vs):.6f}] width {max(vs) - min(vs):.6f}")
    say(f"  spread bar-symmetric K1,K2,K3,K6: [{min(bar):.6f}, {max(bar):.6f}] width {max(bar) - min(bar):.6f}")
    for k1, k2 in itertools.combinations(("K1", "K2", "K3", "K6"), 2):
        if sp.simplify(summary[(case, k1)] - summary[(case, k2)]) == 0:
            say(f"  {k1} == {k2} on V3 identically in q")
    say("")

with open(__file__.replace(".py", ".out.txt"), "w") as f:
    f.write("\n".join(out) + "\n")
