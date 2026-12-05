"""M5 for M1: Cauchy-Schwarz share of the Brunnian coupler B3-Bor in the Markov GNS space. SHADOW ONLY, not wired.

s_k = tau(S beta)^2 / (tau(S S^T) tau(beta^T beta)) in [0, 1] (Lean QOU/MassTheory/CouplerShareCauchySchwarz.lean),
S = split nucleon product, ^T = reversed word (letters are symmetric in the path and trivalent bases at real q,
checked numerically to 1e-108). neg_blocks counts blocks with a negative tau(SS^T) or tau(b^Tb) entry (expect 0).
Needs m1_brunnian_block_probe.py and f9c_brunnian_probe.py from PR #11613 beside it.
Run from computations/: python3 -I probes/mtower/m5_coupler_cs_share_probe.py [K]
"""
import os, sys
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path[:0] = [HERE, os.path.join(HERE, "..", ".."), os.path.join(HERE, "..")]
src = open(os.path.join(HERE, "m1_brunnian_block_probe.py")).read()
src = src[:src.index("BOR = tuple(")]
K = int(sys.argv[1]) if len(sys.argv) > 1 else 2
sys.argv = [os.path.join(HERE, "m1_brunnian_block_probe.py"), str(K)]
g = {"__file__": os.path.join(HERE, "m1_brunnian_block_probe.py"), "__name__": "m1_block"}
exec(compile(src, "m1_brunnian_block_probe.py", "exec"), g)
mp, MC, B9, E, arb, X = g["mp"], g["MC"], g["B9"], g["E"], g["arb"], g["X"]
br, T, tri, H = g["br"], g["T"], g["tri"], g["H"]
BOR = tuple(B9.COUPLERS["B3-Bor"][1])
BT = tuple((gg, s) for gg, s in reversed(BOR))  # transpose: reversed word (letters symmetric)

def nuc(Y, k, sym):
    w = X.shift(B9.NUC[Y])[0]
    cw = [(1, arb(mp.nstr(mp.mpf(d), MC.WORK_DPS)), gg) for c, d, gg in w]
    if sym: cw = cw + cw[::-1]
    return E.channel_traces_hecke(cw, k, 3, H)

for nm, order in (("3H", "pnn"), ("3He", "ppn")):
    for k in range(1, K + 1):
        A = [nuc(Y, k, False) for Y in order]; S2 = [nuc(Y, k, True) for Y in order]
        num = den1 = den2 = mp.mpf(0); neg = 0
        for J1 in A[0]:
            for J2 in A[1]:
                for J3 in A[2]:
                    for J in range(0, J1 + J2 + J3 + 1):
                        es = [e for e in range(abs(J1 - J2), J1 + J2 + 1, 2) if tri(e, J3, J)]
                        if not es: continue
                        w = br(J + 1)
                        a = MC.to_mp(A[0][J1][1] * A[1][J2][1] * A[2][J3][1])
                        ss = MC.to_mp(S2[0][J1][1] * S2[1][J2][1] * S2[2][J3][1])
                        dd = mp.mpf(A[0][J1][0] * A[1][J2][0] * A[2][J3][0])
                        tb = MC.to_mp(T(J1, J2, J3, J, BOR)[0]); tbb = MC.to_mp(T(J1, J2, J3, J, BT + BOR)[0])
                        if ss < 0 or tbb < 0: neg += 1
                        num += w * a * tb; den1 += w * ss * len(es); den2 += w * dd * tbb
        s = num ** 2 / (den1 * den2)
        print(f"{nm} k={k}: s_k = {mp.nstr(s, 12)}  tau(SS^T)={mp.nstr(den1,6)} tau(b^Tb)={mp.nstr(den2,6)} neg_blocks={neg}", flush=True)
