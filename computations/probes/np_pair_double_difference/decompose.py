"""Post-hoc diagnostic (not preregistered): which production term carries D_PROD(Z)."""
import json, os, sys
HERE = os.path.dirname(os.path.abspath(__file__)); ROOT = os.path.abspath(os.path.join(HERE, "..", "..", ".."))
sys.path[:0] = [os.path.join(ROOT, "tools/qou-substrate/python")]
import mpmath as mp
from qou_substrate.precision import set_compute_dps
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
set_compute_dps(30)
rows = {(r["Z"], r["N"]): r for r in json.load(open(os.path.join(ROOT, "computations/probes/binding_error_budget/rows_cache.json")))["rows"]}
part = {"edge/2": lambda r: mp.mpf(r["edge_unc"]) / 2, "face": lambda r: mp.mpf(r["face"]), "tet": lambda r: mp.mpf(r["tet"]),
        "hinge": lambda r: mp.mpf(r["hinge"]), "-Coulomb": lambda r: -mp.mpf(r["Cc"]), "shell": lambda r: mp.mpf(r["shell"])}
out = []
print(" Z  " + " ".join(k.rjust(8) for k in part))
for Z in range(5, 30, 2):
    ks = [(Z, Z), (Z - 1, Z), (Z, Z - 1), (Z - 1, Z - 1)]; sg = [1, -1, -1, 1]
    d = {k: mp.fsum(s * f(rows[n]) for s, n in zip(sg, ks)) for k, f in part.items()}
    out.append({"Z": Z, **{k: mp.nstr(v, 6) for k, v in d.items()}})
    print(f"{Z:2d}  " + " ".join(mp.nstr(v, 4).rjust(8) for v in d.values()))
json.dump(out, open(os.path.join(HERE, "decompose.out.json"), "w"), indent=1, default=_mpf_strict_json_default)
