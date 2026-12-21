"""Habiro (6.2) level weights on the n–p tower. Preregistration: PREREGISTRATION-habiro-level-weights.md (dd18b2c45).
mpmath at set_compute_dps(); proton pin. F_need is a comparison value only."""
import json
from qou_substrate.witness import _mpf_strict_json_default  # noqa: E402  (mpf JSON encoder ratchet)
import pathlib
import sys

import mpmath as mp

HERE = pathlib.Path(__file__).resolve().parent
COMP = next(p for p in HERE.parents if p.name == "computations")
sys.path.insert(0, str(COMP))
import derived_masses as dm  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402

set_compute_dps()
q = dm._q_0()
x0 = (1 - 1 / q) ** 2
F_need = mp.mpf("1.013512316360028480706182511051948797779")
T_wired = 1 / (1 - x0)
T_need = T_wired * F_need


def qn(k):
    return (q**k - q**-k) / (q - 1 / q)


def qbin(a, b):
    r = mp.mpf(1)
    for j in range(b):
        r *= qn(a - j) / qn(j + 1)
    return r


def weights(n):
    return [qbin(n + i + 1, 2 * i + 1) / qn(n + 1) for i in range(n + 1)]


def cell(n, x):
    return mp.fsum(w * x**i for i, w in enumerate(weights(n)))


rows = []
for n, role in ((1, "H1 reading"), (3, "H2 reading"), (2, "control"), (4, "control"), (5, "control")):
    w = weights(n)
    rows.append({"n": n, "role": role, "weights": [mp.nstr(v, 8) for v in w],
                 "cell_vs_target_pct": mp.nstr((cell(n, x0) / T_need - 1) * 100, 6),
                 "decoys_pct": {c: mp.nstr((cell(n, x0 * mp.mpf(c)) / T_need - 1) * 100, 5)
                                for c in ("0.5", "0.7", "1.3", "1.5", "2")}})
hits = [r["n"] for r in rows if r["role"] != "control" and abs(mp.mpf(r["cell_vs_target_pct"])) < mp.mpf("0.1")]
out = {"source": "Habiro 2008 arXiv math/0605314 eq. (6.2)", "x": mp.nstr(x0, 12), "rows": rows, "hits": hits}
print(json.dumps(out, indent=1, default=_mpf_strict_json_default))
(HERE / "result_habiro_level_weights.json").write_text(json.dumps(out, indent=1, default=_mpf_strict_json_default) + "\n")
