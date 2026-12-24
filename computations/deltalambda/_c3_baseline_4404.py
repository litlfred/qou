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

with mp.workdps(max(50, mp.mp.dps)):
    EXPECT_C = {"T": mp.mpf("-1.769"), "3He": mp.mpf("-1.405")}   # convention C, history
    TOL = mp.mpf("1e-9")                                           # MeV
SOURCE = "computations/deltalambda/convention-systematic-audit.witness.json"


def expect_d():
    """{"T": c₃, "3He": c₃} in MeV, convention D, |χ| trace, from the audit witness.

    LEGACY since the owner ruling of 2026-12-22 ("Signed cyclic, rerun under D",
    bean qou-8jq2): kept for the |χ| comparison column only. The gate is
    ``expect_d_signed``."""
    path = Path(__file__).resolve().parent / "convention-systematic-audit.witness.json"
    res = json.loads(path.read_text())["data"]["results"]
    return {k: mp.mpf(str(res[k]["canonical_cl3_MeV"])) for k in ("T", "3He")}


def expect_d_signed():
    """{"T": c₃, "3He": c₃} in MeV: convention D, SIGNED cyclic tr_M = Σ y_λ χ_λ.

    Read from the same independent producer, cell
    ``proton|signed|bring_color_weighted``. The canonical baseline for the μ₃
    probes since the owner ruling of 2026-12-22 (bean qou-8jq2).
    """
    path = Path(__file__).resolve().parent / "convention-systematic-audit.witness.json"
    res = json.loads(path.read_text())["data"]["results"]
    return {k: mp.mpf(str(res[k]["cells"]["proton|signed|bring_color_weighted"]["cl3_MeV"]))
            for k in ("T", "3He")}
