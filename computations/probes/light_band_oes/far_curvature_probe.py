#!/usr/bin/env python3
"""D20: why the model's smooth curvature vanishes far from N=Z. Preregistration: PREREGISTRATION_FAR.md.
Model strong part only; AME is comparison boundary. Nothing fitted/wired. mpmath arithmetic."""
from qou_substrate.witness import q0_stamped
import sys
from pathlib import Path
import os
sys.path.insert(0, str(Path(__file__).resolve().parent))
# Registered on this commit's inputs (owner ruling 2026-12-27); set before D reads them.
os.environ.setdefault("LIGHT_BAND_INPUT_SHA", "a6d45354f0f451a55f1b5fce96302d91b692b632")
import smooth_curvature_oes_probe as D  # noqa: E402
from mpmath import mp, mpf, sqrt
from qou_substrate.precision import fmt
from qou_substrate.witness import WitnessBuilder

def d2(B, Z, N, al):
    k = [(Z, N+d) if al == "N" else (Z+d, N) for d in (-1, 0, 1)]
    if not all(x in B for x in k): return None
    return B[k[0]] + B[k[2]] - 2*B[k[1]]

def std(v):
    m = sum(v)/len(v); return sqrt(sum((x-m)**2 for x in v)/len(v))

def main():
    both = {k for k in D.ame if k in D.strong}
    ame = {k: D.ame[k] for k in both}; mod = {k: D.strong[k] for k in both}
    cen = [k for k in both if 17 <= k[0]+k[1] <= 56]
    row = {}
    for g, sel in (("near", lambda k: abs(k[1]-k[0]) <= 2), ("far", lambda k: abs(k[1]-k[0]) > 2)):
        cs = [k for k in cen if sel(k)]
        for al in ("N", "Z"):
            dm = [d2(mod, *k, al) for k in cs]; da = [d2(ame, *k, al) for k in cs]
            ok = [i for i in range(len(cs)) if dm[i] is not None and da[i] is not None]
            dm = [dm[i] for i in ok]; da = [da[i] for i in ok]
            row[f"n_{g}_{al}"] = len(dm)
            row[f"model_mean_d2_{g}_{al}"] = sum(dm)/len(dm)
            row[f"ame_mean_d2_{g}_{al}"] = sum(da)/len(da)
            row[f"model_std_d2_{g}_{al}"] = std(dm)
            row[f"frac_flat_{g}_{al}"] = mpf(sum(1 for x in dm if abs(x) < mpf("0.1")))/len(dm)
        cz = [k for k in cs]
    far = [k for k in cen if abs(k[1]-k[0]) > 2]
    sem = sum(2*mpf("23.7")/(k[0]+k[1]) for k in far)/len(far)
    ame_far = -(row["ame_mean_d2_far_N"] + row["ame_mean_d2_far_Z"])/2
    row["semf_far_signature_comparison"] = sem
    row["ame_far_minus_d2_mean"] = ame_far
    row["ratio_ame_to_semf"] = ame_far/sem
    # model curvature profile vs N-Z (bins of 2)
    prof = {}
    for al in ("N", "Z"):
        for t in range(-12, 13, 2):
            v = [d2(mod, *k, al) for k in cen if (k[1]-k[0]) in (t, t+1)]
            v = [x for x in v if x is not None]
            a = [d2(ame, *k, al) for k in cen if (k[1]-k[0]) in (t, t+1)]
            a = [x for x in a if x is not None]
            if v: prof[f"{al}_NmZ_{t}"] = (len(v), sum(v)/len(v), sum(a)/len(a))
    chk = {"P36": min(row["frac_flat_far_N"], row["frac_flat_far_Z"]) >= mpf("0.6"),
           "P37": mpf("0.5") <= row["ratio_ame_to_semf"] <= mpf("1.5"),
           "P38": min(row["model_std_d2_near_N"]/row["model_std_d2_far_N"],
                      row["model_std_d2_near_Z"]/row["model_std_d2_far_Z"]) > 3}
    for k, v in row.items(): print(k, mp.nstr(v, 5))
    for k, v in prof.items(): print(k, v[0], mp.nstr(v[1], 4), mp.nstr(v[2], 4))
    print(chk)
    w = WitnessBuilder("light-band-oes-far-curvature", engine="mpmath")
    w.set_description("D20: model second differences near vs far from N=Z, A 17-56; nothing wired.")
    w.add_data("summary", {k: (v if isinstance(v, int) else fmt(v, 12)) for k, v in row.items()})
    w.add_data("profile", {k: [v[0], fmt(v[1], 8), fmt(v[2], 8)] for k, v in prof.items()})
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, chk, Path(__file__).resolve().parent / "PREREGISTRATION_FAR.md", source="PREREGISTRATION_FAR.md")
    w.save(q0_stamped({}, "proton"))

if __name__ == "__main__":
    main()
