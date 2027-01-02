"""P3 of docs/preregistrations/2026-12-13-koide-equipartition-central-entropy.md.

If the maximum-central-entropy principle (equivalent to Koide Q = 2/3 by
QOU.Transcendental.MassTheory.KoideCentralEntropy) were universal, it would also give Q = 2/3 for the
up-type and down-type quark triples. Quark masses below are COMPARISON values only (literature), never
inputs to a model quantity. Two common-scheme sets plus the traditional mixed set are evaluated.
"""
import hashlib, os, sys
from fractions import Fraction

HERE = os.path.dirname(os.path.abspath(__file__))
sys.path.insert(0, HERE)
sys.path.insert(0, os.path.join(HERE, "..", "..", "..", "tools", "qou-substrate", "python"))
from qou_substrate.witness import atomic_write_json, q0_stamped, WitnessBuilder as _WB  # noqa: E402
from exact_cuts import decide, frac, nstr, sqrt_cut  # noqa: E402

# Exact (owner 2026-12-18, "exact where possible"): masses are the exact rationals their
# decimal strings print; Q = sum(m) / (sum sqrt m)^2 is kept as a certified rational cut
# [Q_lo, Q_hi] from certified cuts of each sqrt, and every comparison is decided on a cut
# that separates it. Printed values are 60 significant digits of a cut of width < 1e-60.
PRINT_DIGITS = 60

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


def koide_q_cut(ms, digits):
    """Certified cut Q_lo <= Q < Q_hi of the Koide quotient at sqrt-cut width 10**-digits."""
    m = [frac(x) for x in ms]
    cuts = [sqrt_cut(x, digits) for x in m]
    s_lo = sum(c[0] for c in cuts)
    s_hi = sum(c[1] for c in cuts)
    return sum(m) / s_hi ** 2, sum(m) / s_lo ** 2


def koide_q_str(ms):
    lo, hi = koide_q_cut(ms, PRINT_DIGITS + 20)
    assert hi - lo < Fraction(1, 10 ** (PRINT_DIGITS + 1))
    return nstr(lo, PRINT_DIGITS)


def q_gt(ms, c):
    """Decide Q > c exactly (c rational)."""
    def t(d):
        lo, hi = koide_q_cut(ms, d)
        return True if lo > c else (False if hi <= c else None)
    return decide(t)


def q_within(ms, target, tol):
    """Decide |Q/target - 1| < tol exactly."""
    a, b = target * (1 - tol), target * (1 + tol)
    def t(d):
        lo, hi = koide_q_cut(ms, d)
        if a < lo and hi < b:
            return True
        if hi <= a or lo >= b:
            return False
        return None
    return decide(t)


rows = {}
for k, s in SETS.items():
    rows[k] = {"source": s["source"], "Q_up": koide_q_str(s["up"]), "Q_down": koide_q_str(s["down"])}
two3 = Fraction(2, 3)
p3 = all(q_gt(s[t], Fraction(7, 10)) for s in SETS.values() for t in ("up", "down"))
within2 = [k for k, s in SETS.items()
           if all(q_within(s[t], two3, Fraction(2, 100)) for t in ("up", "down"))]
out = {
    "computation": "koide-central-entropy-quark-probe",
    "description": "Koide quotient Q for quark triples (comparison) vs the 2/3 that maximum central entropy would force",
    "scriptFile": "computations/probes/sm_closure/koide_central_entropy_quark_probe.py",
    "scriptHash": hashlib.sha256(open(__file__, "rb").read()).hexdigest()[:12],
    "comparison_boundary_inputs": {"quark_sets": SETS, "leptons": LEPTON_CHECK},
    "data": {"rows": rows, "Q_leptons": koide_q_str(LEPTON_CHECK["lep"]), "two_thirds": nstr(two3, PRINT_DIGITS),
             "P3_both_quark_Q_above_0p7_in_every_set": p3,
             "sets_with_both_within_2pct_of_two_thirds": within2},
}
path = os.path.join(HERE, "koide-central-entropy-quark.witness.json")
atomic_write_json(path, _WB.stamp_staleness_metadata(q0_stamped(out, "proton"), script_path=__file__, engine=None, q0_anchor="proton"), indent=2)
for k, v in out["data"].items():
    print(k, v)
