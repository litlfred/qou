import sys
from pathlib import Path
from fractions import Fraction
sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "python"))
from pyhecke.support_split import split_support, factored_trace

V = lambda g, k=1: [(g, 1), (g + 1, -1)] * k


def test_beta_word_splits_core_and_lepton():
    runs = split_support(V(0, 3) + V(3, 2) + V(4))
    assert [n for _, n in runs] == [3, 4]
    assert runs[0][0] == V(0, 3) and runs[1][0] == V(0, 2) + V(1)


def test_edges():
    assert split_support([]) == []
    assert split_support([(2, 1)]) == [([(0, 1)], 2)]
    assert len(split_support([(0, 1), (2, -1)])) == 2


def test_multiplicative_on_toy_trace():
    tr = lambda run, n: Fraction(len(run) + n)
    assert factored_trace(V(0) + V(3), tr, Fraction(1)) == tr(V(0), 3) * tr(V(0), 3)
