"""T13 pass 1 (input extraction, no scoring): arm_4's beta2_eff for every nuclide the producer evaluates.

Runs the production source with a read-only hook on beta2_beta4_eff (use_ln = True, as arm_4).
Writes t13-betas.json: {"Z,N": beta2_eff}. The producer's witness is never written.
"""
import json, sys
from pathlib import Path
HERE = Path(__file__).resolve().parent
NUC = HERE.parents[1] / "nuclear"
PROD = NUC / "lipkin_nogami_shared_core_qbeta_qalpha_probe.py"
src = PROD.read_text(encoding="utf-8")
a = "        th2_sq = (b2_eff / b2_0) ** 2\n        return b2_eff, th2_sq, b4_eff\n"
b = "        th2_sq = (b2_eff / b2_0) ** 2\n        if use_ln_polar:\n            _H[(zi, ni)] = float(b2_eff)\n        return b2_eff, th2_sq, b4_eff\n"
edits = [(a, b), ("    out_path = wb.save()", "    out_path = '(not saved)'"),
         ('if __name__ == "__main__":\n    raise SystemExit(main())', "")]
for x, y in edits:
    assert src.count(x) == 1, x
    src = src.replace(x, y, 1)
sys.path[:0] = [str(NUC), str(NUC.parent)]
g = {"__name__": "t13_pass1", "__file__": str(PROD), "_H": {}}
exec(compile(src, str(PROD), "exec"), g)
g["main"]()
H = g["_H"]
(HERE / "t13-betas.json").write_text(json.dumps({f"{z},{n}": v for (z, n), v in H.items()}))
vals = list(H.values())
print(len(vals), min(vals), max(vals))
