#!/usr/bin/env python3
"""D14 (preregistered addendum 2026-12-04 19:35Z; owner: "fix"): remove the shell double count.

Radial FCC placement (layers=False) plus the D12a shell energy, against production's layer fold,
both evaluated here with the production pieces (TetrahedralSimplicialEvaluator strong part minus
corpus Coulomb), as in tetra_fold_magic/layer_vs_radial_compare.py. AME2020 is the comparison
boundary only. Nothing is wired (the layer fold is an owner ruling).
"""
from __future__ import annotations

from collections import defaultdict
from pathlib import Path
import json
import sys

sys.path.insert(0, str(Path(__file__).resolve().parent))
import shell_coulomb_attribution_probe as P  # noqa: E402
import folded_yukawa_probe as F  # noqa: E402
import kruppa_radius_probe as K  # noqa: E402
import redetrend_shell_probe as RD  # noqa: E402
from mpmath import mp  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
import tetrahedral_3d_simplicial_binding as T  # noqa: E402
from coulomb_energy import coulomb_energy_mev  # noqa: E402
from q_parameter import q_at  # noqa: E402
from codata_constants import M_E_MEV  # noqa: E402
from qou_substrate.witness import WitnessBuilder  # noqa: E402

set_compute_dps(30)


def placement_B(rows, layers, mp_pred):
    ev = T.TetrahedralSimplicialEvaluator(q_at(60), mp.mpf(str(M_E_MEV)), mp_pred, max_a=8)
    ev._fcc_pts = T.build_fcc_shell_ordering(430, layers=layers)
    ev._comp_cache.clear()
    ev._zn_cache.clear()
    out = []
    for i, r in enumerate(rows):
        if i % 500 == 0:
            print(f"  layers={layers} {i}/{len(rows)}", flush=True)
        b = ev.evaluate(r["Z"], r["N"])["b_strong_MeV"] - mp.mpf(coulomb_energy_mev(r["Z"], r["A"]))
        out.append(mp.mpf(b))
    return out


def shell_dB(rows):
    acc = defaultdict(list)
    for r in rows:
        acc[r["A"]].append(float(r["Bp"]) / r["A"])
    K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
    C, rng, cache, dB = float(-(P.Q0 - 1)), F.LAM / 2, {}, []
    for i, r in enumerate(rows):
        if i % 500 == 0:
            print(f"  shell {i}/{len(rows)}", flush=True)
        A = r["A"]
        if A not in cache:
            cache[A] = (K.box_levels(A, F.LAM, C, False, rng), K.box_levels(A, F.LAM, 0, True))
        g = 1.2 * float(P.hbar_omega(A))
        a = K.kruppa_dE(cache[A][0], cache[A][1], r["Z"], g)[0]
        b = K.kruppa_dE(cache[A][0], cache[A][1], r["N"], g)[0]
        dB.append(mp.mpf(repr(float(-(a + b)))))
    return dB


def summary(rows, B):
    res = [b - r["Ba"] for b, r in zip(B, rows)]
    rt, _ = RD.detrend(rows, res)
    hv = [i for i, r in enumerate(rows) if r["A"] > 40]
    errs = [abs(x) / r["Ba"] * 100 for x, r in zip(res, rows)]
    bz, bn = RD.binned(rows, rt, "Z"), RD.binned(rows, rt, "N")
    pb = [i for i, r in enumerate(rows) if r["Z"] == 82 and r["N"] == 126][0]
    return dict(rms_heavy_detrended=P.rms([rt[i] for i in hv]), mean_abs_err_pct=P.mean(errs),
                dip_Z=bz[0] - bz[4], dip_N=bn[0] - bn[4], residual_Pb208=res[pb])


REGISTERED_INPUTS = "dcc4beeb4d1a3ab4322fff5c4effe9e5e5990d0e"  # commit of the registered run (owner ruling 2026-12-27)


def main():
    P.pin_inputs(REGISTERED_INPUTS)
    global T, coulomb_energy_mev
    import pinned_inputs  # noqa: E402  (on sys.path after P.pin_inputs)
    T = pinned_inputs.module_at(REGISTERED_INPUTS, "computations/tetrahedral_3d_simplicial_binding.py",
                                "tetrahedral_3d_simplicial_binding_pinned")
    coulomb_energy_mev = P.ce.coulomb_energy_mev
    comp = Path(P.__file__).resolve().parents[2]
    mt = json.loads((comp / "mass-table-comprehensive.witness.json").read_text())
    mp_pred = mp.mpf(mt["data"]["summary"]["m_p_pred_MeV"])
    rows = [r for r in P.load_rows() if r["A"] >= 16]
    Blay = placement_B(rows, True, mp_pred)
    Brad = placement_B(rows, False, mp_pred)
    dB = shell_dB(rows)
    out = {"layers_production": summary(rows, Blay),
           "radial": summary(rows, Brad),
           "radial_plus_shell": summary(rows, [a + b for a, b in zip(Brad, dB)]),
           "layers_plus_shell": summary(rows, [a + b for a, b in zip(Blay, dB)])}
    for k, v in out.items():
        print(k, P._fmt(v))
    L, RS = out["layers_production"], out["radial_plus_shell"]
    preds = {"P22": RS["rms_heavy_detrended"] < L["rms_heavy_detrended"],
             "P23": RS["mean_abs_err_pct"] <= L["mean_abs_err_pct"],
             "P24": abs(RS["dip_Z"]) < abs(L["dip_Z"]) and abs(RS["dip_N"]) < abs(L["dip_N"])}
    print("predictions", preds)
    w = WitnessBuilder("shell-coulomb-attribution-radial-plus-shell", engine="mpmath")
    w.set_description("D14: radial placement plus the D12a shell energy against production's layer "
                      "fold (removing the shell double count); diagnostic, nothing wired.")
    for k, v in P._fmt(out).items():
        w.add_data(k, v)
    sys.path.insert(0, str(Path(__file__).resolve().parents[1]))
    from preregistered_outcome import record_predictions  # noqa: E402
    record_predictions(w, preds, Path(__file__).resolve().parent / "PREREGISTRATION.md", source="PREREGISTRATION.md addendum D14")
    w.save()


if __name__ == "__main__":
    main()
