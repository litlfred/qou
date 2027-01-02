#!/usr/bin/env python3
"""Light-nuclei twist test (issue 12117). Preregistration: PREREGISTRATION.md (committed first). Exact in Q(q),
convention D, proton pin for numerals, no measured value in the rule (AME only in the comparison column)."""
import json, sys
from pathlib import Path
import sympy as sp
import mpmath as mm
HERE = Path(__file__).resolve().parent
sys.path.insert(0, str(HERE.parent / "a3_connected_channel"))
import a3_connected_channel_probe as P  # noqa: E402
from qou_substrate.precision import set_compute_dps  # noqa: E402
from qou_substrate.witness import _mpf_strict_json_default as J  # noqa: E402
set_compute_dps(50)
from q_parameter import Q_MP  # noqa: E402
from experimental_constants import M_E_MEV  # noqa: E402
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION as BD, AME_B_TRITIUM_MEV_VALIDATION as BT  # noqa: E402

q = P.q
q0 = mm.mpf(Q_MP); me = mm.mpf(str(M_E_MEV))
ev = lambda e: mm.mpf(str(sp.N(sp.sympify(e).subs(q, sp.Float(str(q0), 60)), 55)))  # noqa: E731
prod = {2: (mm.mpf("2.278280"), mm.mpf("1.139140")), 3: (mm.mpf("9.132416"), mm.mpf("5.956382"))}
ame = {2: mm.mpf(str(BD)), 3: mm.mpf(str(BT))}
out = {}
for A in (2, 3):
    c = list(range(A - 1))
    (wc,) = P.word_elem(A, c).keys()
    trc = P.tr_T(wc)
    Ep = me * ev(P.qint(sp.Rational(3 * A, 2)) * P.qint(sp.Rational(3 * A, 2) + 1)) / 3
    restore = prod[A][0] / prod[A][1]
    rows = {}
    C1 = None
    for k in range(1, 2 * A + 2):
        W = P.word_elem(A, c * k)
        conn = {w: v for w, v in W.items() if P.full_support(w)}
        Ck = sp.cancel(P.tr_elem(conn) / trc)
        v = ev(Ck)
        if k == 1: C1 = v
        rows[k] = {"C_exact": str(sp.factor(Ck)), "C": mm.nstr(v, 12), "M": mm.nstr(v / C1, 10),
                   "M_vs_restore_pct": mm.nstr((v / C1 / restore - 1) * 100, 5),
                   "B_MeV": mm.nstr(Ep * v, 10), "B_vs_AME_pct": mm.nstr((Ep * v / ame[A] - 1) * 100, 5)}
    F = q0 ** (A * (A - 1))
    out[A] = {"E_plus": mm.nstr(Ep, 10), "restore_target": mm.nstr(restore, 8), "needed_vs_AME": mm.nstr(ame[A] / prod[A][1], 8),
              "F_framing": mm.nstr(F, 8), "F_vs_restore_pct": mm.nstr((F / restore - 1) * 100, 5), "words": rows}
    print(A, json.dumps(out[A], indent=1, default=J))
from qou_substrate.witness import WitnessBuilder as _WB
_payload = {"schema": "witness/v1", "scriptFile": "computations/probes/light_nuclei_twist/light_nuclei_twist_probe.py", "audit_only": True,
            "free_parameters": 0, "q0Anchor": "proton", "convention": "D", "reads_measured_values": "comparison column only", "result": out}
_WB.stamp_staleness_metadata(_payload, script_path=__file__, engine="sympy+mpmath", q0_anchor="proton")
Path(HERE / "light-nuclei-twist.witness.json").write_text(json.dumps(_payload, indent=1, default=J) + "\n")
