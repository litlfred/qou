"""Front F10j(a) (epic qou-mfx2, bean qou-splp B): a derived channel selector for fused nucleons.

Pre-registered (sent to the lead before computing; ratios before any MeV; nothing selected by binding):
  (i)   variational: extremise M over channels; every derived chart is monotone in p, so argmax p or argmin p.
  (ii)  word content: signed weights a = [4] chi_3/[2]^3, b = [2] chi_21/[2]^3 of each nucleon on [3] vs [2,1].
  (iii) Markov-forced projection: conditional expectations onto the fused / tower subalgebras.
Ratios in the derived chart M = h ln Z (Z = p <= 1), B ~ -ln p_sel, and in g(1/p); AME targets
B3H/B2H = 3.813, B3He/B2H = 3.469, B4He/B2H = 12.72 (from AME 2.224566, 8.481798, 7.718043, 28.295673).

Run from the repository root:
    python3 computations/probes/mtower/f10j_selector_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
sys.path.insert(0, str(Path(__file__).resolve().parents[3] / "computations" / "substrate"))  # registry
from codata_constants import (AME_B_DEUTERON_MEV_VALIDATION, AME_B_TRITIUM_MEV_VALIDATION,  # noqa: E402
                              AME_B_HE3_MEV_VALIDATION, AME_B_HE4_MEV_VALIDATION)
import f10j_fusion_probe as J  # noqa: E402

mp, X, F2C = J.mp, J.X, J.F2C
h, g, chars, channels, qi, tau3 = J.h, J.g, J.chars, J.channels, J.qi, J.tau3
AME = {"2H": AME_B_DEUTERON_MEV_VALIDATION, "3H": AME_B_TRITIUM_MEV_VALIDATION, "3He": AME_B_HE3_MEV_VALIDATION, "4He": AME_B_HE4_MEV_VALIDATION}  # registry, AME2020
NUC = {"2H": "pn", "3H": "pnn", "3He": "ppn", "4He": "ppnn"}


def e(v, d=8):
    return mp.nstr(v, d)


def main():
    W = {"p": F2C.WP, "n": F2C.WN, "G": F2C.WG}
    P = {}
    print("== channel probabilities p_S (iterated q-Clebsch-Gordan; Sum = 1) ==")
    for nm, s in NUC.items():
        ch = channels([W[c] for c in s])
        tot = mp.fsum(ch.values())
        P[nm] = {S2: v / tot for S2, v in ch.items()}
        print(f"  {nm} ({s}): " + "  ".join(f"S={S2}/2: {e(v, 6)}" for S2, v in sorted(P[nm].items()))
              + f"   (all > 0: {all(v > 0 for v in P[nm].values())})")

    tgt = {nm: AME[nm] / AME["2H"] for nm in ("3H", "3He", "4He")}
    print("\n== (i) variational selector: argmax p / argmin p (chart-independent; min/max is the orientation choice) ==")
    for mode in ("argmin", "argmax"):
        sel = {}
        for nm in NUC:
            S2 = (min if mode == "argmin" else max)(P[nm], key=lambda k: P[nm][k])
            sel[nm] = (S2, P[nm][S2])
        print(f"  {mode}: " + "  ".join(f"{nm}: S={sel[nm][0]}/2 p={e(sel[nm][1], 6)}" for nm in NUC))
        lnB = {nm: -mp.log(sel[nm][1]) for nm in NUC}
        gB = {nm: g(1 / sel[nm][1]) for nm in NUC}
        for nm in ("3H", "3He", "4He"):
            print(f"    {nm}/2H: h ln Z chart {e(lnB[nm] / lnB['2H'], 6)}   g(1/p) chart {e(gB[nm] / gB['2H'], 6)}"
                  f"   AME {e(tgt[nm], 5)}")

    print("\n== (ii) word content: signed weights of each nucleon on [3] (spin 3/2) and [2,1] (spin 1/2) ==")
    for nm, w in W.items():
        ch = chars(w)
        a = qi(4) * ch[0] / qi(2) ** 3
        b = qi(2) * ch[1] / qi(2) ** 3
        print(f"  {nm}: a = {e(a)}  b = {e(b)}  a + b = tau_3 = {e(a + b)}   fraction on [2,1] = {e(b / (a + b))}")
    print("  p and n have b < 0: signed weights, not probabilities. A content-based selector is ill-posed for")
    print("  the nucleon words (refuted-(a)); it is well defined only for the gamma-gamma word G (b > 0).")

    print("\n== (iii) Markov-forced projections ==")
    x, y = W["p"], W["n"]
    t_xy = X.tr_word(x + F2C.shifted(y, 3), 6)
    print(f"  E onto H_3 (x) H_3 fixes x (x) y; tau(x (x) y) - tau(x) tau(y) = {e(t_xy - X.tr_word(x, 3) * X.tr_word(y, 3), 3)}")
    print("  tower expectation E_(n-1)(x (x) y) = x (x) E(y): acts on one factor; the cross term is identically zero")
    print("  (Markov factorisation, F2 Lean): zero binding for every Markov-forced projection (refuted-(b)).")

    print("\n== verdicts ==")
    print("  (i) derived up to min/max; ratios above vs AME: report as computed (no MeV needed for the verdict).")
    print("  (ii) refuted-(a): signed weights for p, n.")
    print("  (iii) refuted-(b): no cross term from any Markov-forced projection.")


if __name__ == "__main__":
    main()
