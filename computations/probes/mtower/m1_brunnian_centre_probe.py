"""M1: F9c's Brunnian three-nucleon coupler in the centre chart, on a common strand space. SHADOW ONLY.

F9c (PR #10576) tested Brunnian couplers (pairwise trivial, so u2 = 0 and the whole binding is the connected u3) in the
herm/def chart at k = 1: kappa < 1, i.e. they unbind, ²H-free. Here the same words (split nucleus = p/n words side by side
on 3A strands; coupler = the Borromean braid on the three nucleon cables, F9c's B3-Bor) are scored in the centre chart:
sign convention: production's scored form S (B = M(free) - M(bound), binds iff the bound word's x is smaller; F9c reported
kappa in the earlier stretch convention, so compare signs through the herm column printed here). Binding at colour k iff x_k(split + coupler) < x_k(split), both on the same 3A strands (so the fusion-loss dilution
cancels). B3 = Sum_k tau_k [f(x_k(split)) - f(x_k(coupled))] = u3, since the Brunnian coupler has no pair part.
Run from computations/: python3 -I probes/mtower/m1_brunnian_centre_probe.py [K]
"""
import os, sys, time
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE); sys.path.insert(0, os.path.normpath(os.path.join(HERE, "..", "..")))
K = int(sys.argv[1]) if len(sys.argv) > 1 else 2
sys.argv = sys.argv[:1]
import f9c_brunnian_probe as B9  # noqa: E402
import mtower_colour_fidelity as MC  # noqa: E402
mp, E, arb = MC.mp, MC.E, MC.arb
mp.mp.dps = MC.WORK_DPS
q = MC.load_q_50dps()[0]; E.set_q(mp.nstr(q, MC.WORK_DPS)); H = E.Q() - 1 / E.Q()
qi = 1 / q; h = q - qi
br = lambda m: (q ** m - q ** -m) / h
f = lambda x: MC.slot_f_commring_mpf(x, q, qi, eps=mp.mpf(10) ** -(MC.WORK_DPS + 5))
HERM_K = int(os.environ.get("M1_HERM_K", "1"))
tau = MC.colour_weight_ladder_mpf(q, max(K, 2))


def xH(word, k, n):
    cw = [(1, arb(mp.nstr(mp.mpf(d), MC.WORK_DPS)), g) for c, d, g in word]
    dw = [(1, arb(mp.nstr(mp.mpf(d), MC.WORK_DPS)), g) for c, d, g in list(reversed(word)) + word]
    j, jj = MC.to_mp(E.J_hecke(cw, k, n, H)), MC.to_mp(E.J_hecke(dw, k, n, H))
    return j ** 2 / (br(k + 1) ** n * jj)


def xZ(word, k, n):
    cw = [(1, arb(mp.nstr(mp.mpf(d), MC.WORK_DPS)), g) for c, d, g in word]
    j, num = E.centre_fidelity(cw, k, n, H)
    j, num = MC.to_mp(j), MC.to_mp(num)
    return j ** 2 / (br(k + 1) ** n * num)


t0 = time.time()
for nm, order in (("3H", "pnn"), ("3He", "ppn")):
    n = 3 * len(order)
    split = B9.base(order)
    coup = split + B9.cable(B9.COUPLERS["B3-Bor"][1])
    u3 = u3h = mp.mpf(0)
    for k in range(1, K + 1):
        xs, xc = xZ(split, k, n), xZ(coup, k, n)
        u3 += tau[k] * (f(xs) - f(xc))
        line = (f"{nm} k={k}: centre x(split)={mp.nstr(xs, 10)} x(+Bor)={mp.nstr(xc, 10)} u3 cum={mp.nstr(u3, 8)}")
        if k <= HERM_K:
            hs, hc = xH(split, k, n), xH(coup, k, n)
            u3h += tau[k] * (f(hs) - f(hc))
            line += f" | herm x(split)={mp.nstr(hs, 10)} x(+Bor)={mp.nstr(hc, 10)} u3 cum={mp.nstr(u3h, 8)}"
        print(line + f"  [{time.time()-t0:.0f}s]", flush=True)
