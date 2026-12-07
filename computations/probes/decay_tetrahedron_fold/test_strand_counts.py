import os, sys
sys.path.insert(0, os.path.dirname(__file__))
from strand_counts import vertex_chain, word_counts
import pytest

def test_beta_final_fold():
    w = vertex_chain([0, 0, 0, 3, 3, 4])
    c = word_counts(w, declared_strands=9)
    assert c == {"strands": 9, "acting_strands": 7, "crossings": 12, "fold_count": 12}

def test_nucleon_core_and_lepton():
    assert word_counts(vertex_chain([0, 0, 0]), 3)["fold_count"] == 6
    assert word_counts(vertex_chain([0, 0, 1]), 6) == {"strands": 6, "acting_strands": 4, "crossings": 6, "fold_count": 6}

# Letters only (generators from nuc11_interleaved); the signs are illustrative, only counts are asserted.
def test_nuc11_counts():
    nuc11 = [0, 1, 0, 1, 0, 1, 0, 0, 1, 0, 0]
    w = [(g, True) if t in (0, 2, 4, 6, 7, 9, 10) else (g, False) for t, g in enumerate(nuc11)]
    c = word_counts(w, 3)
    assert c["crossings"] == 11 and c["strands"] == 3

def test_declared_too_small_fails():
    with pytest.raises(AssertionError):
        word_counts(vertex_chain([0, 0, 0, 3, 3, 4]), declared_strands=6)
