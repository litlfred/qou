"""fmt_datum writes an input datum at its known digits (bean qou-rj7d)."""
import sys
from pathlib import Path

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "python"))

import pytest  # noqa: E402
from mpmath import mp, mpf  # noqa: E402

from qou_substrate.precision import fmt, fmt_datum  # noqa: E402


def _built_at_50(s):
    with mp.workdps(50):
        return mpf(s)


def test_padded_constant_prints_as_its_datum():
    x = _built_at_50("2.2245662")
    assert fmt(x).startswith("2.224566199999")  # the defect fmt shows
    assert fmt_datum(x, 8) == "2.2245662"
    assert fmt_datum(_built_at_50("0.51099895069"), 11) == "0.51099895069"


def test_decimal_string_and_stated_zeros():
    assert fmt_datum("28.29566", 7) == "28.29566"
    assert fmt_datum("1.50", 3) == "1.50"


# A float digit count is built by division, not typed as a literal.
@pytest.mark.parametrize("bad", [0, -1, True, 4 / 2])
def test_bad_digit_count(bad):
    with pytest.raises(ValueError):
        fmt_datum("1.5", bad)


def test_float_rejected():
    with pytest.raises(TypeError):
        fmt_datum(22245662 / 10**7, 8)  # a float64 built from ints
