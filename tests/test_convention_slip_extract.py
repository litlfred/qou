"""docs/coordination/convention_slip_extract.py: the algebra it checks with, and what it reads."""
import importlib.util
from pathlib import Path

import pytest

_spec = importlib.util.spec_from_file_location(
    "convention_slip_extract",
    Path(__file__).resolve().parents[1] / "docs" / "coordination" / "convention_slip_extract.py")
cse = importlib.util.module_from_spec(_spec)
_spec.loader.exec_module(cse)

S0, S1 = r"\sigma_0", r"\sigma_1"


def tags(equation):
    return [tag for tag, _, _ in cse.check(equation)[1]]


@pytest.mark.parametrize("identity", [
    rf"{S0}{S1}{S0} = {S1}{S0}{S1}",                       # braid relation
    rf"{S0}^2 = h{S0} + 1",                                 # Hecke relation
    rf"{S0} - {S0}^{{-1}} = q - q^{{-1}}",                  # skein relation
    r"[2]_q[3]_q = [4]_q + [2]_q",
    r"\frac{q^3}{q^2+1} = \frac{q^2}{[2]_q}",
    r"q^{1/2} \cdot q^{1/2} = q",
    r"\hbar_q = (q-1)/q",
])
def test_true_identities_agree(identity):
    assert cse.check(identity) == (1, [])


@pytest.mark.parametrize("equation, tag", [
    (r"\hbar_q = q - q^{-1}", "R1"),
    (rf"q{S0} - q^{{-1}}{S0}^{{-1}} = (q^{{1/2}} - q^{{-1/2}})", "R2"),  # the registry's skein form B
    (rf"{S0}{S1} = {S1}{S0}", "R2"),
    (r"[2]_q = 1 + q", "one-sided"),
    (r"1 + q^2 + q^4 = 0", "condition"),
])
def test_mismatches_are_tagged(equation, tag):
    assert tags(equation) == [tag]


@pytest.mark.parametrize("outside", [r"z = q^2", r"h(q^{-1}) = -h", r"q^12 = q", r"\sigma_c(q) = q"])
def test_a_side_outside_the_grammar_is_skipped(outside):
    assert cse.check(outside) == (0, [])


def test_a_thin_space_does_not_cut_a_factor_off():
    assert [e for _, e in cse.equations(r"$z\,[2]_q = q^2$")] == ["z [2]_q = q^2"]


def test_matrix_entries_are_not_a_product():
    (_, equation), = cse.equations(r"$\begin{pmatrix} 1 & q \end{pmatrix} = q$")
    assert cse.check(equation) == (0, [])
