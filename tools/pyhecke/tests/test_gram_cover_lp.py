"""solve_gram_cover_lp: exact primal and dual of min c.x s.t. Gx >= b, x >= 0 (bean qou-4wlw)."""
import json

import numpy as np
import pytest

from pyhecke.lp_dual_solver import solve_gram_cover_lp, verify_dual_present


def _certified(r, tol=1e-40):
    return all(float(r[k]) <= tol for k in (
        "duality_gap", "primal_infeasibility", "dual_infeasibility",
        "complementary_slackness"))


def test_small_exact_instance():
    # min x1 + x2 s.t. x1 + x2 >= 1, x1 >= 0.25: optimum 1, dual y = (1, 0).
    r = solve_gram_cover_lp(["1", "1"], [["1", "1"], ["1", "0"]], ["1", "0.25"])
    assert r["input_precision"] == "exact-or-mpf"
    assert r["backend"] == "mpmath-simplex"
    assert r["primal_obj"].startswith("1.0") and _certified(r)
    assert r["active_set"] == [0]


@pytest.mark.parametrize("seed", range(10))
def test_degenerate_gram_is_certified(seed):
    rng = np.random.default_rng(seed)
    a = rng.normal(size=(6, 6))
    g = a @ a.T
    g[:, 5], g[5, :] = g[:, 4], g[4, :]          # rank-deficient, as in the probes
    c, v = rng.uniform(0.5, 2, 6), rng.uniform(0, 1, 6)
    r = solve_gram_cover_lp(c, g, g @ v)
    assert r["input_precision"] == "float64"
    assert _certified(r)
    assert float(r["primal_obj"]) <= float(c @ v) + 1e-12   # v itself is feasible


def test_infeasible_raises():
    with pytest.raises(ValueError):
        solve_gram_cover_lp(["1"], [["-1"]], ["1"])     # -x >= 1, x >= 0


def test_validator_excuses_y0_only_for_gram_cover(tmp_path):
    r = solve_gram_cover_lp(["1", "1"], [["1", "1"], ["1", "0"]], ["1", "0.25"])
    good = tmp_path / "good.witness.json"
    good.write_text(json.dumps({"data": {"lp_duals": r}}))
    assert verify_dual_present(good)["ok"]
    bad = dict(r)
    bad.pop("lp_form")
    p = tmp_path / "bad.witness.json"
    p.write_text(json.dumps({"data": {"lp_duals": bad}}))
    assert "y0_star" in verify_dual_present(p)["missing"]
