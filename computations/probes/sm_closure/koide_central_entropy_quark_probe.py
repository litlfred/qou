"""P3 of docs/preregistrations/2026-12-13-koide-equipartition-central-entropy.md.

If the maximum-central-entropy principle (equivalent to Koide Q = 2/3 by
QOU.Transcendental.MassTheory.KoideCentralEntropy) were universal, it would also give Q = 2/3 for the
up-type and down-type quark triples. Quark masses below are COMPARISON values only (literature), never
inputs to a model quantity. Two common-scheme sets plus the traditional mixed set are evaluated.
"""
import hashlib, json, os, sys
from mpmath import mp, mpf, sqrt

mp.dps = 50
HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.witness import q0_stamped  # noqa: E402
from qou_substrate.precision import fmt  # noqa: E402

# comparison_boundary_inputs: masses in MeV, strings, with sources
SETS = {
    "pdg2024_mixed": {
        "source": "PDG 2024 quark summary: u,d,s MSbar(2 GeV); c MSbar(m_c); b MSbar(m_b); t pole (direct)",
        "up": ["2.16", "1273.0", "172570"],
        "down": ["4.70", "93.5", "4183"],
    },
    "huang_zhou_2021_mz": {
        "source": "Huang & Zhou, running masses at mu = M_Z, PRD 103 (2021) 035011, arXiv:2009.04851, Table",
        "up": ["1.23", "620", "168260"],
        "down": ["2.67", "53.16", "2839"],
    },
}
LEPTON_CHECK = {"source": "CODATA 2022 lepton masses (comparison)", "lep": ["0.51099895069", "105.6583755", "1776.93"]}


def koide_q(ms):
    m = [mpf(x) for x in ms]
    return sum(m) / sum(sqrt(x) for x in m) ** 2


rows = {}
for k, s in SETS.items():
    rows[k] = {"source": s["source"], "Q_up": fmt(koide_q(s["up"])), "Q_down": fmt(koide_q(s["down"]))}
ql = koide_q(LEPTON_CHECK["lep"])
two3 = mpf(2) / 3
p3 = all(koide_q(s[t]) > mpf("0.7") for s in SETS.values() for t in ("up", "down"))
within2 = [k for k, s in SETS.items() if all(abs(koide_q(s[t]) / two3 - 1) < mpf("0.02") for t in ("up", "down"))]
out = {
    "computation": "koide-central-entropy-quark-probe",
    "description": "Koide quotient Q for quark triples (comparison) vs the 2/3 that maximum central entropy would force",
    "scriptFile": "computations/probes/sm_closure/koide_central_entropy_quark_probe.py",
    "scriptHash": hashlib.sha256(open(__file__, "rb").read()).hexdigest()[:12],
    "comparison_boundary_inputs": {"quark_sets": SETS, "leptons": LEPTON_CHECK},
    "data": {"rows": rows, "Q_leptons": fmt(ql), "two_thirds": fmt(two3),
             "P3_both_quark_Q_above_0p7_in_every_set": p3,
             "sets_with_both_within_2pct_of_two_thirds": within2},
}
path = os.path.join(HERE, "koide-central-entropy-quark.witness.json")
with open(path, "w") as f:
    json.dump(q0_stamped(out, "proton"), f, indent=2, default=str)
print(json.dumps(out["data"], indent=2))
