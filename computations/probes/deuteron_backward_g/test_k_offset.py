"""Regression test for the shared offset K of reading R2 (PR 12097, issue 12096).

Reading R2: B_L = g * w_L - K for the two spin channels, deuteron B_d in the w1
channel, singlet B_s at threshold. Solving gives
    g = (B_d - B_s) / (w1 - w0),   K = g * w0 - B_s.
K is NOT a corpus quantity: it is the second fitted parameter of R2. This test
pins the algebra, the recorded values and that provenance; it proves nothing
about the corpus. mpmath only, no float64.
"""
import json
import pathlib
import sys

import mpmath as mp

HERE = pathlib.Path(__file__).resolve().parent
COMP = HERE.parents[1]
for _p in (COMP, COMP / "substrate"):
    sys.path.insert(0, str(_p))
from codata_constants import AME_B_DEUTERON_MEV_VALIDATION  # noqa: E402

DPS = 60
TOL = mp.mpf(10) ** -50

RESULT = json.loads((HERE / "deuteron-backward-g.result.json").read_text())
SOURCE = json.loads((COMP / "probes/n14_isospin_gap_size/n14-isospin-gap-size.result.json").read_text())
BS = {"B_s=0": "0", "B_s=-0.074": "-0.074"}


def _inputs():
    return mp.mpf(SOURCE["w0"]), mp.mpf(SOURCE["w1"]), mp.mpf(AME_B_DEUTERON_MEV_VALIDATION)


def _solve(bs):
    w0, w1, bd = _inputs()
    g = (bd - bs) / (w1 - w0)
    return g, g * w0 - bs


def test_k_matches_recorded_values():
    with mp.workdps(DPS):
        for key, bs in BS.items():
            g, k = _solve(mp.mpf(bs))
            rec = RESULT["R2"][key]
            assert abs(g - mp.mpf(rec["g"])) < TOL * g, key
            assert abs(k - mp.mpf(rec["K"])) < TOL * abs(k), key


def test_k_reproduces_both_channels_exactly():
    """With K, the triplet gives B_d and the singlet gives B_s identically."""
    with mp.workdps(DPS):
        w0, w1, bd = _inputs()
        for bs in BS.values():
            bs = mp.mpf(bs)
            g, k = _solve(bs)
            assert abs((g * w1 - k) - bd) < TOL
            assert abs((g * w0 - k) - bs) < TOL
            # the channel gap is the data splitting, independent of the corpus weights
            assert abs(g * (w1 - w0) - (bd - bs)) < TOL


def test_k_band_and_sign():
    """K is positive and lies in the reported band (about 1.72 to 1.85 MeV), and
    K = B_d * w0 / (w1 - w0) - B_s * w1 / (w1 - w0) is monotone in B_s."""
    with mp.workdps(DPS):
        w0, w1, bd = _inputs()
        ks = []
        for bs in BS.values():
            bs = mp.mpf(bs)
            _, k = _solve(bs)
            closed = (bd * w0 - bs * w1) / (w1 - w0)
            assert abs(k - closed) < TOL
            ks.append(k)
        assert all(k > 0 for k in ks)
        assert mp.mpf("1.70") < min(ks) and max(ks) < mp.mpf("1.86")
        assert ks[1] > ks[0]  # a more unbound singlet needs a larger K


def test_k_is_zero_only_on_refuted_reading():
    """K = 0 iff B_s = B_d * w0 / w1, the bound singlet that reading R1 predicts."""
    with mp.workdps(DPS):
        w0, w1, bd = _inputs()
        bs_r1 = bd * w0 / w1
        _, k = _solve(bs_r1)
        assert abs(k) < TOL
        assert abs(bs_r1 - mp.mpf(RESULT["R1"]["singlet_B"])) < TOL
        assert bs_r1 > mp.mpf("0.5")  # bound, contradicting the virtual singlet


def test_r2_label_is_calibration_swap():
    assert "calibration-swap" in RESULT["label"]
    assert "nothing wired" in RESULT["label"]


def test_k_recorded_as_fitted():
    """K is the second fitted parameter of R2 (owner card 2026-12-07, provenance fix)."""
    assert RESULT["fitted"]["R2"] == ["g", "K"]
    assert RESULT["fitted"]["R1"] == ["g"]
