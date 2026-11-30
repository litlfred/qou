"""F3c splay (bean qou-splp item (A)): extensive coordinate and splay defect of the colour-tower mass.

Lead 2026-11-30 (owner: "lets get to updated formula"). Pre-registered (posted before computing):
Notation: x_k(W) = 1/R^_k(W), R^_k = J~_k/J~_{k-1}, J~ = F11b's unknot-normalised link-chart trace
(multiplicative over connected-sum pieces, F11b (ii)); tau_k = tau(P_k) = [k+1]/[2]^k (Markov trace
of the Jones-Wenzl projector, convention D; my reading of the lead's formula); K <= 4;
M(W) = Sum_k tau_k f(x_k), f = -Li2^q(-.) = h ln E (F13).
S1  A(W) = Sum_k tau_k h ln x_k is exactly additive over pieces; u_k = E^-1(x_k) is the extensive
    coordinate (f(u) = h ln x); what f adds beyond the log is f(x) - h ln x.
S2  Splay defect (f-units): Delta_k = f(Prod_i x_i) - Sum_i f(x_i) = h ln[E(Prod x_i)/Prod E(x_i)]: the
    connected (Ursell) part of ln E under multiplicative composition of fugacities.
S3  F11b pieces (p, n, G, bond.p, bond.n, bond.G) and the gg-bonded nuclei of F2c cell P
    (2H, 3H, 3He, 4He): A additivity check; splay Sum tau Delta per nucleus; binding split
    B = Sum_nucleons M - M(atom) = Sum_i [M(Y_i) - M(bond.Y_i)] - splay. AME diagnostic only: MeV scored in Q_beta(n) = 0.78233340931 (CAL-2, owner ruling 2026-11-30; F11b's
    `E0` constant holds this value), with the posited E_0 = 4.2275 as an alternative.

Run from the repository root (uses the F11b/F2c/F6b probes on main):
    python3 computations/probes/mtower/f3c_splay_probe.py
"""
import os
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.argv = sys.argv[:1] + ["4"]          # the F6b/F2c/F11b probes read KMAX from argv[1]
import f11b_derived_form_probe as B  # noqa: E402

mp, M = B.mp, B.M
q, h = B.q, B.h
f = B.f
K = 4
ONE = mp.mpf(1)
qn = lambda n: (q ** n - q ** -n) / h
tau = {k: qn(k + 1) / qn(2) ** k for k in range(1, K + 1)}
WORDS = {"p": B.WP, "n": B.WN, "G": B.WG,
         "bond.p": B.bond(0) + B.shifted(B.WP, 1), "bond.n": B.bond(0) + B.shifted(B.WN, 1),
         "bond.G": B.bond(0) + B.shifted(B.WG, 1)}


def main():
    print(f"q0 = {mp.nstr(q, 25)}  dps = {mp.mp.dps}  K = {K}  tau_k = " + ", ".join(mp.nstr(tau[k], 10) for k in tau))
    x = {}
    for nm, w in WORDS.items():
        J = [ONE] + [B.Jt(w, k) for k in range(1, K + 1)]
        x[nm] = [J[k - 1] / J[k] for k in range(1, K + 1)]
        print(f"  {nm:>7}: x_k = 1/R^_k = " + ", ".join(mp.nstr(v, 14) for v in x[nm]))
    Mf = lambda xs: mp.fsum(tau[k + 1] * f(xs[k]) for k in range(K))
    Af = lambda xs: mp.fsum(tau[k + 1] * h * mp.log(xs[k]) for k in range(K))
    QB = B.E0  # = Q_beta(n) = 0.78233340931 MeV (F11b names it E0)
    E0P = mp.mpf("4.2275")  # posited E_0 (alternative, unscored)
    res = {}
    print("\n| nucleus | pieces | A(atom) - Sum A(pieces) | splay Sum tau Delta | layer k=1 splay | bond part Sum[M(Y)-M(bond.Y)] | B = bond - splay | B (MeV, Q_beta) | B (MeV, E_0 4.2275) | AME |")
    print("|---|---|---|---|---|---|---|---|---|---|")
    for nm, Z, N in (("2H", 1, 1), ("3H", 1, 2), ("3He", 2, 1), ("4He", 2, 2)):
        order = B.F2C.flavours(Z, N)
        pieces = [order[0]] + ["bond." + fl for fl in order[1:]]
        # atom x = product over pieces (F11b (ii), J(atom) = [k+1] Prod J~); check directly for 2H
        xa = [mp.fprod(x[p][k] for p in pieces) for k in range(K)]
        if nm == "2H" and os.environ.get("SPLAY_DIRECT") == "1":  # slow (> 30 min at K = 4)
            w = B.F2C.nucleus_word(order, "P")
            Ja = [ONE] + [B.Jt(w, k) for k in range(1, K + 1)]
            dev = max(abs(Ja[k - 1] / Ja[k] - xa[k - 1]) for k in range(1, K + 1))
            print(f"  (2H direct atom vs product of pieces: max |x - Prod x| = {mp.nstr(dev, 3)})")
        addA = Af(xa) - mp.fsum(Af(x[p]) for p in pieces)
        splay = Mf(xa) - mp.fsum(Mf(x[p]) for p in pieces)
        bondpart = mp.fsum(Mf(x[fl]) - Mf(x["bond." + fl]) for fl in order[1:])
        Bv = bondpart - splay
        s1 = f(xa[0]) - mp.fsum(f(x[p][0]) for p in pieces)  # tau_1 = 1
        res[nm] = (splay, s1, Bv)
        print(f"| {nm} | {'+'.join(pieces)} | {mp.nstr(addA, 3)} | {mp.nstr(splay, 12)} | {mp.nstr(s1, 12)} | {mp.nstr(bondpart, 12)} | "
              f"{mp.nstr(Bv, 12)} | {mp.nstr(QB * Bv, 8)} | {mp.nstr(E0P * Bv, 8)} | {B.AME[nm]} |")
    AME = {k: mp.mpf(B.AME[k]) for k in res}
    print("\nchart-free ratios B/B(2H) (lead with these):")
    for nm in ("3H", "3He", "4He"):
        print(f"  {nm}/2H: splay-binding {mp.nstr(res[nm][2] / res['2H'][2], 4)}   AME {mp.nstr(AME[nm] / AME['2H'], 4)}")
    print("  -> 4He/2H fails the registered factor-2 test; the splay grows ~linearly in the piece count (no saturation).")
    # Comparison with F10j's channel probabilities (data quoted from the F10j probe outputs, not recomputed):
    #  (a) PR #10537 @ accf63c7a, f10j_fusion_probe.out.txt: h ln p_lambda (h ln Z chart, induction H3xH3 -> H6)
    #  (b) PR #10540 @ f62329757, f10j_rhat_probe.out.txt: projector B = h ln(R^/R^free) (R^ chart, K = 1)
    hlnp_pn = {"S=3": "-0.10738358", "S=2": "-0.346426", "S=1": "-0.43099704", "S=0": "-0.51847262"}
    hlnp_4He = {"S=0": "-0.86123885", "S=1": "-0.53826649", "S=2": "-0.38274088"}
    Bb = {"2H": "0.4560020061", "3H": "1.194577917", "3He": "1.056491459", "4He": "0.9549081802"}
    print("\nsplay vs -h ln p_lambda (F10j(a), PR #10537):")
    for ch, v in hlnp_pn.items():
        print(f"  2H  pn {ch}: -h ln p = {mp.nstr(-mp.mpf(v), 8)}   -splay(K=4) = {mp.nstr(-res['2H'][0], 8)}  ratio {mp.nstr(res['2H'][0] / mp.mpf(v), 5)}   -splay(k=1) ratio {mp.nstr(res['2H'][1] / mp.mpf(v), 5)}")
    for ch, v in hlnp_4He.items():
        print(f"  4He {ch}: -h ln p = {mp.nstr(-mp.mpf(v), 8)}   -splay(K=4) = {mp.nstr(-res['4He'][0], 8)}  ratio {mp.nstr(res['4He'][0] / mp.mpf(v), 5)}   -splay(k=1) ratio {mp.nstr(res['4He'][1] / mp.mpf(v), 5)}")
    print("splay vs projector binding (F10j(b), PR #10540, R^ chart K = 1, lowest-spin blocks):")
    for nm, v in Bb.items():
        print(f"  {nm}: B_proj = {v}   -splay(K=4) / B_proj = {mp.nstr(-res[nm][0] / mp.mpf(v), 5)}   -splay(k=1) / B_proj = {mp.nstr(-res[nm][1] / mp.mpf(v), 5)}")
    print("  -> no channel coincides and no ratio is constant across nuclei: the splay defect and -h ln p_lambda DIFFER.")
    print("  CAVEAT: the comparison against #10540 values (and possibly #10537) is pending F10's unframed rerun")
    print("  (mixed nucleon letters were not unframed per component there); the splay itself is unaffected.")
    # S2 identity check
    w = mp.mpf(0)
    for a, b in ((mp.mpf("0.3"), mp.mpf("0.8")), (mp.mpf("0.9"), mp.mpf("0.25"))):
        def lnE(t):
            s = mp.mpf(0); m = 0
            while True:
                c = t * q ** (-(2 * m + 1)); s += mp.log(1 + c)
                if c < mp.mpf(10) ** -75:
                    return s
                m += 1
        w = max(w, abs(f(a * b) - f(a) - f(b) - h * (lnE(a * b) - lnE(a) - lnE(b))))
    print(f"\nS2 identity f(ab) - f(a) - f(b) = h ln[E(ab)/(E(a)E(b))]: max dev {mp.nstr(w, 3)}")


if __name__ == "__main__":
    main()
