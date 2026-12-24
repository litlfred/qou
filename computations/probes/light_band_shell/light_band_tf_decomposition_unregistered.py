"""UNREGISTERED diagnostic, run after light_band_tf_probe.py: which A >= 4 nuclides carry the TF -> TFL rise, and the signed base error. Arithmetic, not a scored test."""
import runpy, io, contextlib
from pathlib import Path
buf = io.StringIO()
with contextlib.redirect_stdout(buf):
    g = runpy.run_path(str(Path(__file__).resolve().parent / "light_band_tf_probe.py"))
mp, tf, tfl, ame, kb, pct = g["mp"], g["tf"], g["tfl"], g["ame"], g["kb"], g["pct"]
n = len(kb)
print("signed mean (B_TF - B_AME)/B_AME % on 4<=A<=20:", mp.nstr(100 * mp.fsum((tf[k] - ame[k]) / ame[k] for k in kb) / n, 5))
print("fraction under-bound by TF:", sum(1 for k in kb if tf[k] < ame[k]), "/", n)
top = sorted(kb, key=lambda k: -(pct(tfl, k) - pct(tf, k)))[:10]
for k in top:
    print(k, "A", sum(k), "TF%", mp.nstr(pct(tf, k), 4), "TFL%", mp.nstr(pct(tfl, k), 4), "contrib", mp.nstr((pct(tfl, k) - pct(tf, k)) / n, 4))
# same population as PR 12236 / PR 12678 (rows_cache), A >= 4: drops 4H, 5H, 6H, 4He, 4Li
import json
rc = json.load(open(Path(__file__).resolve().parents[1] / "binding_error_budget" / "rows_cache.json"))["rows"]
S = {(x["Z"], x["N"]) for x in rc}
kc = [k for k in kb if k in S]
print("on the PR 12678 population, 4<=A<=20, n =", len(kc), ": TF", mp.nstr(mp.fsum(pct(tf, k) for k in kc) / len(kc), 5), "TFL", mp.nstr(mp.fsum(pct(tfl, k) for k in kc) / len(kc), 5))
