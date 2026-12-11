"""M1: weight of the Brunnian channel in the nucleus word. SHADOW ONLY.

Reuses the 3-cable block route (m1_brunnian_block_probe.py, definitions only). For each colour k it prints
  rho_k = Sum_J [J+1] t_J(split.beta) / Sum_J [J+1] t_J(split)
the Markov (Ocneanu) expectation of the coupler beta in the split nucleus's state. By the block decomposition
tr_q = Sum_J [J+1] tr_{M_J}, the Markov trace equals the Plancherel average Sum_J mu_J chi_J/d_J, so the Markov and the
Plancherel/Haar-KMS candidates are one number. It also gives u3(w) for the mixture split.((1-w)1 + w beta), which is
linear in t_J. Result: rho_k is unbounded and sign-changing, so the Markov state gives no weight.
Run from computations/: python3 -I probes/mtower/m1_brunnian_weight_probe.py [K]
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
src = open(os.path.join(HERE, "m1_brunnian_block_probe.py")).read()
src = src[:src.index("BOR = tuple(")]
K = int(sys.argv[1]) if len(sys.argv) > 1 else 4
sys.argv = [os.path.join(HERE, "m1_brunnian_block_probe.py"), str(K)]
g = {"__file__": os.path.join(HERE, "m1_brunnian_block_probe.py"), "__name__": "m1_block"}
exec(compile(src, "m1_brunnian_block_probe.py", "exec"), g)
mp, MC, B9, E, arb = g["mp"], g["MC"], g["B9"], g["E"], g["arb"]
br, f, tau, T, tri, nucleon = g["br"], g["f"], g["tau"], g["T"], g["tri"], g["nucleon"]
BOR = tuple(B9.COUPLERS["B3-Bor"][1])


def tj(order, k):
    chs = [nucleon(Y, k) for Y in order]
    t0, t1, dJ = {}, {}, {}
    for J1, (d1, a1) in chs[0].items():
        for J2, (d2, a2) in chs[1].items():
            for J3, (d3, a3) in chs[2].items():
                for J in range(0, J1 + J2 + J3 + 1):
                    es = [e for e in range(abs(J1 - J2), J1 + J2 + 1, 2) if tri(e, J3, J)]
                    if not es:
                        continue
                    p = a1 * a2 * a3
                    t0[J] = t0.get(J, arb(0)) + p * len(es)
                    t1[J] = t1.get(J, arb(0)) + p * T(J1, J2, J3, J, BOR)[0]
                    dJ[J] = dJ.get(J, arb(0)) + d1 * d2 * d3 * len(es)
    return ({J: MC.to_mp(v) for J, v in t0.items()}, {J: MC.to_mp(v) for J, v in t1.items()},
            {J: MC.to_mp(v) for J, v in dJ.items()})


def x_of(t, d, k):
    Jk = sum(br(J + 1) * t[J] for J in t)
    num = sum(br(J + 1) * t[J] ** 2 / d[J] for J in t)
    return Jk ** 2 / (br(k + 1) ** 9 * num)


for nm, order in (("3H", "pnn"), ("3He", "ppn")):
    rows = []
    for k in range(1, K + 1):
        t0, t1, d = tj(order, k)
        rho = sum(br(J + 1) * t1[J] for J in t1) / sum(br(J + 1) * t0[J] for J in t0)
        rows.append((k, t0, t1, d, rho))
        print(f"{nm} k={k}: rho_k (Markov = Plancherel expectation of beta) = {mp.nstr(rho, 12)}", flush=True)
    # rho_k is not in [0, 1] (it changes sign and grows like q^{O(k^2)}), so it is no mixture weight; only w = 1 is printed.
    for lab, wf in (("w=1 (full coupler)", lambda r: mp.mpf(1)),):
        u = mp.mpf(0)
        for k, t0, t1, d, rho in rows:
            w = wf(rho)
            tw = {J: (1 - w) * t0[J] + w * t1[J] for J in t0}
            u += tau[k] * (f(x_of(t0, d, k)) - f(x_of(tw, d, k)))
        print(f"{nm} {lab}: u3 cum to K={K} = {mp.nstr(u, 10)}", flush=True)
