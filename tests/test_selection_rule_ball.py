"""Selection-rule anchors on an Arb-ball q₀ (bean qou-sdx10).

E1: `linking_weight_family_a` on an mpf q is unchanged. E2: on the certified proton-pin
ball it stays a ball that contains the 60-digit mpf value, and it equals lw(3) evaluated
from the exact sympy form on the same ball.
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
import sympy as sp  # noqa: E402
from _li_2_q_util import linking_weight_family_a  # noqa: E402
import binding_selection_rule_tau_closure as sr  # noqa: E402
from qou_substrate.constants import q_at  # noqa: E402
from qou_substrate.exact import q0_ball  # noqa: E402


def test_family_a_ball_matches_mpf_and_exact_lw3():
    with flint.ctx.workprec(400):
        qb = +q0_ball(400)
        fb = linking_weight_family_a(qb)
        assert type(fb).__name__ == "arb"
        assert fb.rad() <= flint.arb(10) ** -100
        with mp.workdps(60):
            fm = linking_weight_family_a(q_at(60))
            assert abs(mp.mpf(fb.mid().str(70, radius=False)) - fm) <= mp.mpf(10) ** -55
        q = sp.Symbol("q", positive=True)
        lw3 = sr._at(sr.lw(3, q), q, qb)
        assert abs(lw3 - fb) < flint.arb(10) ** -100
