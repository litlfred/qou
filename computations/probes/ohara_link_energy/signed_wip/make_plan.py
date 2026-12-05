#!/usr/bin/env python3
"""Write signed_plan.json — the pre-registered starts (preregistration.md §4)."""
import json
from pathlib import Path
HERE = Path(__file__).resolve().parent
W = json.load(open(HERE / "signed_words.json"))
BR = [[64, 6000, 1e-6], [128, 4000, 1e-6], [256, 3000, 1e-8]]
CU = [[128, 4000, 1e-6], [256, 3000, 1e-8]]
plan = []
def br(cls, i, rep, R, zamp=1.0, warp_seed=None, warp_amp=0.6, note=""):
    r = W["links"][cls]["reps"][rep]
    plan.append(dict(id=f"{cls}_s{i:02d}", cls=cls, stage=1, kind="braid", rep=rep, word_list=r["word"], strands=r["strands"],
                     R_over_a=R, zamp=zamp, warp_seed=warp_seed, warp_amp=warp_amp, schedule=BR, note=note))
for cls in W["links"]:
    br(cls, 1, "canon", 3.0, note="canonical corpus word, R/a=3 (route-1 default)")
    br(cls, 2, "canon", 2.0, zamp=1.5, warp_seed=101, note="R/a=2, tall crossings, warped slices")
    br(cls, 3, "canon", 5.0, zamp=0.6, warp_seed=102, note="R/a=5, flat crossings, warped slices")
    br(cls, 4, "canon", 3.5, warp_seed=103, warp_amp=0.85, note="R/a=3.5, strongly warped slices")
    br(cls, 5, "alt", 3.0, note="freely reduced word (same braid) or rotation by 3")
    br(cls, 6, "rot5", 2.5, zamp=1.2, note="cyclic rotation by 5")
    br(cls, 7, "dconj", 3.0, note="Delta-conjugate (s0<->s1)")
    br(cls, 8, "rot8r", 4.0, warp_seed=104, note="rotation by 8 of the reduced word, R/a=4, warped")
    br(cls, 9, "stabtop", 3.0, note="DIFFERENT braid rep: Markov stabilisation, 4 strands (top, +s2)")
    br(cls, 10, "stabbot", 3.0, note="DIFFERENT braid rep: Markov stabilisation, 4 strands (bottom, +s0^-1)")
    for i, s in ((11, 11), (12, 12)):
        plan.append(dict(id=f"{cls}_s{i:02d}", cls=cls, stage=2, kind="mobius", source="best_stage1", seed=s, schedule=CU,
                         note="random orientation-preserving Möbius image of the lowest stage-1 curve"))
    plan.append(dict(id=f"{cls}_s13", cls=cls, stage=2, kind="perturb", source="best_stage1", eps=0.05, seed=13, schedule=CU,
                     note="random smooth perturbation eps=0.05 of the lowest stage-1 curve"))
for k, c in W["cal"].items():
    plan.append(dict(id=k, cls=k.split("_")[0], cal_key=k, stage=1, kind="braid", word_list=c["word"], strands=c["strands"],
                     R_over_a=3.0, zamp=1.0, warp_seed=None, schedule=BR, note="calibration control"))
json.dump(plan, open(HERE / "signed_plan.json", "w"), indent=1)
print(len(plan), "starts")
