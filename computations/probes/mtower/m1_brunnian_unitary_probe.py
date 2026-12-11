"""M1: the unitary (polar) normalisation of the Brunnian coupler. SHADOW ONLY.

At real q0 > 1 the R-matrix eigenvalue on channel c of V_a (x) V_b is lam = +-q^{(c(c+2)-a(a+2)-b(b+2))/4}: real, not of unit
modulus. Its polar decomposition R = U|R| has unitary part U = sign(lam) on each channel. The q-6j recoupling with the
sqrt([e+1][g+1]) normalisation is orthogonal for q > 0 (all [n] > 0), so the coupler with letters replaced by their polar
parts acts by an orthogonal matrix on every multiplicity space Hom(V_J, V_J1 (x) V_J2 (x) V_J3). Its normalised trace then
lies in [-1, 1], and any positive state gives a bounded expectation.
Prints, per colour k, with the positive Plancherel state on the cabled space (cable colour J_i weighted by the 3-strand
Plancherel measure mu_J = [J+1] m_J / [k+1]^3, total channel J by [J+1] times multiplicity):
  rho_u(k) = < beta_u >  in [-1, 1]
and the orthogonality check < beta_u beta_u^{-1} > = 1. Run from computations/:
  python3 -I probes/mtower/m1_brunnian_unitary_probe.py [K]
"""
import os, sys
from functools import lru_cache
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "m1_brunnian_block_probe.py")).read()
src = src[:src.index("BOR = tuple(")]
K = int(sys.argv[1]) if len(sys.argv) > 1 else 6
sys.argv = [os.path.join(HERE, "m1_brunnian_block_probe.py"), str(K)]
g = {"__file__": os.path.join(HERE, "m1_brunnian_block_probe.py"), "__name__": "m1_block"}
exec(compile(src, "m1_brunnian_block_probe.py", "exec"), g)
mp, MC, B9, E, arb, br = g["mp"], g["MC"], g["B9"], g["E"], g["arb"], g["br"]


@lru_cache(maxsize=None)
def lam_u(a, b, c, s):
    return arb(-1) if ((a + b - c) // 2) % 2 else arb(1)


g["lam"] = lam_u  # apply() and T() look lam up in this namespace
T = g["T"]
BOR = tuple(B9.COUPLERS["B3-Bor"][1])
INV = tuple((x, -s) for x, s in reversed(BOR))


def plancherel3(k):
    m = {}
    for e in range(0, 2 * k + 1, 2):
        for J in range(abs(e - k), e + k + 1, 2):
            m[J] = m.get(J, 0) + 1
    return {J: br(J + 1) * n / br(k + 1) ** 3 for J, n in m.items()}


for k in range(1, K + 1):
    P = plancherel3(k)
    num = den = chk = mp.mpf(0)
    for J1, p1 in P.items():
        for J2, p2 in P.items():
            for J3, p3 in P.items():
                for J in range(0, J1 + J2 + J3 + 1):
                    tb, m = T(J1, J2, J3, J, BOR)
                    if not m:
                        continue
                    w = p1 * p2 * p3 * br(J + 1)
                    num += w * MC.to_mp(tb)
                    den += w * m
                    chk += w * MC.to_mp(T(J1, J2, J3, J, BOR + INV)[0])
    print(f"k={k}: rho_u = <beta_u> = {mp.nstr(num / den, 12)}   orthogonality <beta_u beta_u^-1> = {mp.nstr(chk / den, 12)}",
          flush=True)


# ---- weights from the polar coupler, put into the mixture split.((1-w) 1 + w beta) with the real coupler beta ----------
# Two candidates, both from the positive Plancherel state and the orthogonal beta_u (stated before any AME comparison):
#   w_disp(k) = (1 - rho_u)/2  = <|beta_u - 1|^2>/4   (mean squared displacement, in [0, 1])
#   w_born(k) = 1 - rho_u^2                            (Born: probability the coupler does not return the state)
# A third reading uses the polar coupler itself as the letter (split.beta_u, no weight).
if os.environ.get("M1_U3", "1") == "1":
    sys.argv = [g["__file__"], str(K)]
    g0 = {"__file__": g["__file__"], "__name__": "m1_block_real"}
    exec(compile(src, "m1_brunnian_block_probe.py", "exec"), g0)
    T0, tri, nucleon, f, tau = g0["T"], g0["tri"], g0["nucleon"], g0["f"], g0["tau"]
    gn = g  # polar namespace

    def pieces(order, k):
        chs = [nucleon(Y, k) for Y in order]
        t0, t1, tu, dJ = {}, {}, {}, {}
        for J1, (d1, a1) in chs[0].items():
            for J2, (d2, a2) in chs[1].items():
                for J3, (d3, a3) in chs[2].items():
                    for J in range(0, J1 + J2 + J3 + 1):
                        n = len([e for e in range(abs(J1 - J2), J1 + J2 + 1, 2) if tri(e, J3, J)])
                        if not n:
                            continue
                        p = a1 * a2 * a3
                        t0[J] = t0.get(J, arb(0)) + p * n
                        t1[J] = t1.get(J, arb(0)) + p * T0(J1, J2, J3, J, BOR)[0]
                        tu[J] = tu.get(J, arb(0)) + p * T(J1, J2, J3, J, BOR)[0]
                        dJ[J] = dJ.get(J, arb(0)) + d1 * d2 * d3 * n
        cv = lambda t: {J: MC.to_mp(v) for J, v in t.items()}
        return cv(t0), cv(t1), cv(tu), cv(dJ)

    def x_of(t, d, k):
        Jk = sum(br(J + 1) * t[J] for J in t)
        num = sum(br(J + 1) * t[J] ** 2 / d[J] for J in t)
        return Jk ** 2 / (br(k + 1) ** 9 * num)

    RHO = {}
    for k in range(1, K + 1):
        P = plancherel3(k)
        num = den = mp.mpf(0)
        for J1, p1 in P.items():
            for J2, p2 in P.items():
                for J3, p3 in P.items():
                    for J in range(0, J1 + J2 + J3 + 1):
                        tb, m = T(J1, J2, J3, J, BOR)
                        if m:
                            w = p1 * p2 * p3 * br(J + 1)
                            num, den = num + w * MC.to_mp(tb), den + w * m
        RHO[k] = num / den
    for nm, order in (("3H", "pnn"), ("3He", "ppn")):
        acc = {"w=1 (real beta)": 0, "w_disp": 0, "w_born": 0, "polar letter beta_u": 0}
        for k in range(1, K + 1):
            t0, t1, tu, d = pieces(order, k)
            x0 = x_of(t0, d, k)
            for lab, w in (("w=1 (real beta)", 1), ("w_disp", (1 - RHO[k]) / 2), ("w_born", 1 - RHO[k] ** 2)):
                tw = {J: (1 - w) * t0[J] + w * t1[J] for J in t0}
                acc[lab] += tau[k] * (f(x0) - f(x_of(tw, d, k)))
            acc["polar letter beta_u"] += tau[k] * (f(x0) - f(x_of(tu, d, k)))
            print(f"{nm} k={k}: " + "  ".join(f"{a}: {mp.nstr(v, 8)}" for a, v in acc.items()), flush=True)
