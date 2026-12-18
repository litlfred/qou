"""T13 table: D18 deformed-well Kruppa-Strutinsky shell energy dE_n(beta) at each needed (A, n), beta grid 0..0.55.

Usage: t13_de_table.py <chunk> <nchunks>  -> t13-dE-<chunk>.json.  D18 code unchanged; float64 levels (diagnostic).
"""
import json, sys
from collections import defaultdict
from pathlib import Path
HERE = Path(__file__).resolve().parent
SCA = HERE.parent / "shell_coulomb_attribution"
sys.path.insert(0, str(SCA))
sys.argv, args = ["x"], sys.argv[1:]
import deformed_well_probe as D
k, nk = int(args[0]), int(args[1])
GRID = [round(0.05 * i, 2) for i in range(12)]
f1 = D.S.rows_at(D.S.F1_SHA)
acc = defaultdict(list)
for r in f1:
    acc[r["A"]].append(float(r["Bp"]) / r["A"])
D.K.SBAR.update({A: sum(v) / len(v) for A, v in acc.items()})
need = defaultdict(set)
for key in json.loads((HERE / "t13-betas.json").read_text()):
    z, n = map(int, key.split(","))
    need[z + n].update((z, n))
C, rng = float(-(D.P.Q0 - 1)), D.F.LAM / 2
out = {}
As = sorted(a for a in need if a in D.K.SBAR)
for A in As[k::nk]:
    W = D.Well(A, C, rng)
    out[A] = {}
    for b in GRID:
        lv = W.levels(b)
        out[A][str(b)] = {n: D.K.kruppa_dE(lv, W.free, n, W.gamma)[0] for n in sorted(need[A]) if n >= 2}
    print(A, flush=True)
    (HERE / f"t13-dE-{k}.json").write_text(json.dumps(out))
(HERE / f"t13-dE-{k}.json").write_text(json.dumps(out))
