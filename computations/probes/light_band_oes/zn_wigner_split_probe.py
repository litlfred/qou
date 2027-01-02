#!/usr/bin/env python3
"""D19: Z-N odd-even signature residual, |N-Z|<=2 versus rest. Preregistration: PREREGISTRATION_ZN.md.
Same arms and nuclide set as D18; AME2020 is the comparison boundary only. Nothing fitted/wired."""
import sys
from pathlib import Path
sys.path.insert(0, str(Path(__file__).resolve().parent))
import smooth_curvature_oes_probe as D
from mpmath import mp, mpf
from qou_substrate.precision import fmt
from qou_substrate.witness import WitnessBuilder

def main():
    both = {k for k in D.ame if k in D.strong}
    pred = {k: D.strong[k] + D.coul[k] for k in both}
    ame = {k: D.ame[k] for k in both}
    out, chk = {}, {}
    for lo, hi in ((17, 56), (57, 150)):
        row = {}
        for g, sel in (("near", lambda k: abs(k[1]-k[0]) <= 2), ("far", lambda k: abs(k[1]-k[0]) > 2)):
            cs = {k for k in both if sel(k)}
            for name, B in (("ame", ame), ("model", pred)):
                s = {}
                for al in ("N", "Z"):
                    s[al], n = D.signature(B, lo, hi, al, cs)
                    row[f"n_{g}_{al}"] = n
                    row[f"{name}_{g}_{al}"] = s[al]
                row[f"{name}_{g}_ZminusN"] = s["Z"] - s["N"]
        nn, nf = row["n_near_Z"], row["n_far_Z"]
        for name in ("ame", "model"):
            row[f"{name}_near_over_far_ZmN"] = row[f"{name}_near_ZminusN"] / row[f"{name}_far_ZminusN"]
        sh_n = row["ame_near_ZminusN"] - row["model_near_ZminusN"]
        sh_f = row["ame_far_ZminusN"] - row["model_far_ZminusN"]
        row["shortfall_near_share"] = (sh_n * nn) / (sh_n * nn + sh_f * nf)
        out[f"A{lo}-{hi}"] = row
        print(lo, hi, {k: mp.nstr(v, 5) for k, v in row.items()}, flush=True)
    a = out["A17-56"]
    chk["P33"] = a["ame_near_over_far_ZmN"] >= mpf("1.5")
    chk["P34"] = a["model_near_over_far_ZmN"] <= mpf("1.2")
    chk["P35"] = a["shortfall_near_share"] >= mpf("0.7")
    print(chk)
    w = WitnessBuilder("light-band-oes-zn-wigner-split", engine="mpmath")
    w.set_description("D19: Z-N odd-even signature residual, |N-Z|<=2 versus rest; nothing wired.")
    for b, r in out.items():
        w.add_data(b, {k: (v if isinstance(v, int) else fmt(v, 12)) for k, v in r.items()})
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, chk, Path(__file__).resolve().parent / "PREREGISTRATION_ZN.md", source="PREREGISTRATION_ZN.md")
    w.save({"q0Anchor": "independent", "q0AnchorReason": "exact/symbolic computation; reads no q0 anchor"})

if __name__ == "__main__":
    main()
