"""two_term_qtrace_weighting on an Arb-ball q₀ (bean qou-sdx10).

E1: the mpf path is unchanged. E2: every closed-form trace at the certified proton-pin
ball contains the 60-digit mpf value, and the all-pairs connected traces are the
identity's exact 0 (`deltaT_allPairs_connected_eq_zero`), not a ball around 0.
"""

from __future__ import annotations

import sys
from pathlib import Path

import pytest

ROOT = Path(__file__).resolve().parent.parent
sys.path.insert(0, str(ROOT / "computations"))

flint = pytest.importorskip("flint")
import _path_bridge  # noqa: E402,F401
import mpmath as mp  # noqa: E402
import two_term_qtrace_weighting as tt  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402


def test_ball_traces_match_mpf_and_all_pairs_connected_is_exact_zero():
    with flint.ctx.workprec(400):
        qb = +q0_ball(400)
        with mp.workdps(60):
            qm = q_at(60)
            for ins in tt.INSERTIONS:
                for conn in (False, True):
                    for nuc in ("p", "n"):
                        b = tt.t_weight(qb, nuc, ins, conn)
                        m = tt.t_weight(qm, nuc, ins, conn)
                        assert abs(mp.mpf(b.mid().str(70, radius=False)) - m) <= mp.mpf(10) ** -55 * (1 + abs(m))
                        assert b.rad() <= flint.arb(10) ** -100 * (1 + abs(b))
        assert tt.t_weight(qb, "p", "all_pairs", True).is_zero()
        assert tt.t_weight(qb, "n", "all_pairs", True).is_zero()
        assert tt.delta_m_qed_conn_mev(qb, flint.arb(1)) == 0
