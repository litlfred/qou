"""F10j(a) re-run in the definition's per-letter unframing (correction; old vs new side by side).

F10j(a) (#10537) computed the channel probabilities p_S = tau(P_S x (x) y ...)/tau(x (x) y ...) from the H_3 characters of
the RAW nucleon words. The def's convention unframes each Hecke letter per component (s -> q^-2 s, s^-1 -> q^2 s^-1;
see f10j_unframed_rerun_probe.py). This file recomputes p_S and the selector ratios with the unframed words.

Run from the repository root:
    python3 computations/probes/mtower/f10j_a_unframed_probe.py
"""
import sys
from pathlib import Path

HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE))
import f10j_fusion_probe as J  # noqa: E402
import f10j_selector_probe as S  # noqa: E402

mp, F2C = J.mp, J.F2C
q, h, g = J.q, J.h, J.g
b = q ** -2
AME = S.AME
NUC = S.NUC


def unframe(word):
    out = []
    for c, d, gg in word:
        beta = -d / h
        alpha = c - beta
        out.append((alpha * b + beta / b, -h * beta / b, gg))
    return out


def e(v, d=8):
    return mp.nstr(v, d)


def probs(Wd):
    P = {}
    for nm, s in NUC.items():
        ch = J.channels([Wd[c] for c in s])
        tot = mp.fsum(ch.values())
        P[nm] = {S2: v / tot for S2, v in ch.items()}
    return P


def main():
    Wold = {"p": F2C.WP, "n": F2C.WN}
    Wnew = {Y: unframe(w) for Y, w in Wold.items()}
    Po, Pn = probs(Wold), probs(Wnew)
    print("== channel probabilities p_S: OLD (raw words, #10537) vs NEW (unframed, the def's convention) ==")
    for nm in NUC:
        print(f"  {nm}: " + "  ".join(f"S={S2}/2 {e(Po[nm][S2], 6)} -> {e(Pn[nm][S2], 6)}" for S2 in sorted(Po[nm]))
              + f"   (new all > 0: {all(v > 0 for v in Pn[nm].values())})")
    tgt = {nm: AME[nm] / AME["2H"] for nm in ("3H", "3He", "4He")}
    print("\n== selector (i) ratios, old -> new (AME 3H 3.81, 3He 3.47, 4He 12.72) ==")
    for mode in ("argmin", "argmax"):
        for chart, F in (("h ln Z", lambda p: -mp.log(p)), ("g(1/p)", lambda p: g(1 / p))):
            row = []
            for P in (Po, Pn):
                sel = {nm: (min if mode == "argmin" else max)(P[nm].values()) for nm in NUC}
                B = {nm: F(sel[nm]) for nm in NUC}
                row.append({nm: B[nm] / B["2H"] for nm in tgt})
            print(f"  {mode} {chart}: " + "  ".join(f"{nm} {e(row[0][nm], 5)} -> {e(row[1][nm], 5)}" for nm in tgt))
    print("\n== selector (ii) signed weights of each nucleon on [3], [2,1]: old -> new ==")
    for Y in ("p", "n"):
        for lab, w in (("old", Wold[Y]), ("new", Wnew[Y])):
            ch = J.chars(w)
            a = J.qi(4) * ch[0] / J.qi(2) ** 3
            bb = J.qi(2) * ch[1] / J.qi(2) ** 3
            print(f"  {Y} {lab}: a = {e(a)}  b = {e(bb)}  fraction on [2,1] = {e(bb / (a + bb))}")
    print("\n== anti-fit flag recheck: pn S = 1 g(1/p) x Q_beta, old 2.2128726 MeV ==")
    QB = J.QB
    print(f"  new: {e(g(1 / Pn['2H'][2]) * QB, 8)} MeV (AME 2.224566);  4He S=0 new: {e(g(1 / Pn['4He'][0]) * QB, 8)} MeV (AME 28.295673)")


if __name__ == "__main__":
    main()
