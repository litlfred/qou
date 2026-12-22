"""The #4404 adjacent-pair c₃ baseline, shared by the μ₃ sign-door probes.

#4404 committed c₃ = −1.769 MeV (T) and −1.405 MeV (³He). Those values were
computed under trace convention C, which the owner excised on 2026-08-15;
they are kept here as history (``EXPECT_C``), not as a gate.

The gate is the convention-D canonical value recorded by an independent
producer, ``convention_systematic_audit_probe.py`` (proton pin, |χ| trace,
Bring colour-weighted p–n word), which evaluates χ through
``pyhecke_native.chi_q_atomic_all_partitions_mpfr`` rather than through the
probes' own kernels. A probe passes when its adjacent-pair c₃ matches that
record to ``TOL``.

Owner card 2026-12-20, "Migrate all 4" (docs/coordination/owner-rulings.md).
"""
import json
from pathlib import Path

import mpmath as mp

EXPECT_C = {"T": mp.mpf("-1.769"), "3He": mp.mpf("-1.405")}   # convention C, history
TOL = mp.mpf("1e-9")                                           # MeV
SOURCE = "computations/deltalambda/convention-systematic-audit.witness.json"


def expect_d():
    """{"T": c₃, "3He": c₃} in MeV, convention D, from the audit witness."""
    path = Path(__file__).resolve().parent / "convention-systematic-audit.witness.json"
    res = json.loads(path.read_text())["data"]["results"]
    return {k: mp.mpf(str(res[k]["canonical_cl3_MeV"])) for k in ("T", "3He")}
