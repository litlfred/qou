"""Which corpus object is the pole strand? Left vs right pole, state u / d / summed (issue #10910).

Pre-registered in np_pole_identity_preregistration.md (committed before this file).
Exact over Q(q) with sympy. No float except display.
Left pole: strand 0 pole, nucleon 1-3 (np_pole_strand_kernel_probe.py).
Right pole: nucleon 0-2, strand 3 pole, J'_3 = s2^2, J'_2 = s1 J'_3 s1, J'_1 = s0 J'_2 s0
(the hydrogen-element capture s2 s1 s0 s0 s1 s2 is the electron winding round the proton).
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
QM = sp.diag(sp.Rational(2, 3), sp.Rational(-1, 3))

out = []


def say(*a):
    line = " ".join(str(x) for x in a)
    print(line, flush=True)
    out.append(line)


def setup(side):
    if side == "L":
        pole, nuc = 0, (1, 2, 3)
        J = {1: simp(S[0] * S[0])}
        J[2] = simp(S[1] * J[1] * S[1])
        J[3] = simp(S[2] * J[2] * S[2])
        T0, sB = J[1], S[1]
        wl = {0: 1, 1: 2}
    else:
        pole, nuc = 3, (0, 1, 2)
        J = {2: simp(S[2] * S[2])}
        J[1] = simp(S[1] * J[2] * S[1])
        J[0] = simp(S[0] * J[1] * S[0])
        T0, sB = J[2], S[1]
        wl = {0: 0, 1: 1}
    return pole, nuc, J, T0, sB, wl


def proj(pole_pos, nuc, pole, nucleon_u):
    P = sp.zeros(D, D)
    for s in range(D):
        b = bits(s)
        if (pole is None or b[pole_pos] == pole) and [b[k] for k in nuc].count(0) == nucleon_u:
            P[s, s] = 1
    return P


def word(letters, wl):
    M = sp.eye(D)
    for i, inv in letters:
        M = M * (Si[wl[i]] if inv else S[wl[i]])
    return simp(M)


WORDS = {
    "1": [], "s0": [(0, False)], "s1": [(1, False)],
    "s0s1": [(0, False), (1, False)], "s1s0": [(1, False), (0, False)],
    "s0s1s0": [(0, False), (1, False), (0, False)],
    "V3": [(0, False), (1, True)] * 3,
}

QQ = sp.Rational(111, 100)
res = {}
for side in ("L", "R"):
    pole_pos, nuc, J, T0, sB, wl = setup(side)
    say(f"== side {side}: pole strand {pole_pos}, nucleon {nuc} ==")
    say("  (T0 - q^2)(T0 - q^-2) = 0:", simp((T0 - q**2 * sp.eye(D)) * (T0 - sp.eye(D) / q**2)) == ZERO)
    say("  type-B relation T0 sB T0 sB = sB T0 sB T0:", simp(T0 * sB * T0 * sB - sB * T0 * sB * T0) == ZERO)
    Jinv = {k: simp(v.inv()) for k, v in J.items()}
    Kern = ZERO
    for a, b in itertools.combinations(nuc, 2):
        Kern += site(a, QM) * site(b, QM) * (J[a] * Jinv[b] + J[b] * Jinv[a])
    Kern = simp(Kern)
    say("  kernel commutes with K_q:", simp(Kern * Kq - Kq * Kern) == ZERO)
    WM = {w: word(l, wl) for w, l in WORDS.items()}
    for lab, pole in (("u", 0), ("d", 1), ("sum", None)):
        Pp, Pn = proj(pole_pos, nuc, pole, 2), proj(pole_pos, nuc, pole, 1)
        vals = set()
        for w, X in WM.items():
            Ep = sp.factor(sp.cancel((Kq * Pp * Kern * X).trace() / (Kq * Pp * X).trace()))
            En = sp.factor(sp.cancel((Kq * Pn * Kern * X).trace() / (Kq * Pn * X).trace()))
            dnp = sp.factor(sp.cancel(En - Ep))
            res[(side, lab, w)] = (Ep, En, dnp)
            vals.add(str(dnp))
            lim = (sp.limit(Ep, q, 1), sp.limit(En, q, 1))
            if lim != (0, sp.Rational(-2, 3)):
                say(f"  !! {lab} {w}: q->1 limit {lim}")
        v = res[(side, lab, "V3")]
        say(f"  pole {lab:3s}: V3 n-p = {v[2]}")
        say(f"           at q=111/100: E_p = {sp.N(v[0].subs(q, QQ), 12)}, E_n = {sp.N(v[1].subs(q, QQ), 12)},"
            f" n-p = {sp.N(v[2].subs(q, QQ), 12)}; distinct n-p over 7 words: {len(vals)}")
    say("")

say("== comparisons on V3 n-p (identically in q) ==")
for lab in ("u", "d", "sum"):
    d = sp.simplify(res[("L", lab, "V3")][2] - res[("R", lab, "V3")][2])
    say(f"  L{lab} - R{lab} = 0:", d == 0, " " if d == 0 else f"; at q=111/100: {sp.N(d.subs(q, QQ), 12)}")
for a, b in (("u", "d"), ("d", "u")):
    d = sp.simplify(res[("L", a, "V3")][2] - res[("R", b, "V3")][2])
    say(f"  L{a} - R{b} = 0:", d == 0)
say("  q -> 1/q on R sum equals L sum:",
    sp.simplify(res[("R", "sum", "V3")][2].subs(q, 1 / q) - res[("L", "sum", "V3")][2]) == 0)

with open(__file__.replace(".py", ".out.txt"), "w") as f:
    f.write("\n".join(out) + "\n")
