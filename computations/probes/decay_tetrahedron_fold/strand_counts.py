"""Strand, fold and crossing counts computed from a braid word (issue 12480).

A word is a list of (generator, sign) with sign True for sigma_i and False for sigma_i^-1.
Three different integers describe it and they must not be interchanged:
  declared_strands  the n of B_n the caller says the word lives in (stated, asserted against the word);
  acting_strands    max generator + 2, a lower bound on the strand count (spare unknot strands do not show);
  crossings         len(word);
  fold_count        len(word) for an alternating word (a folding word), else None.
Integers only, no floats."""

def vertex(i):
    return [(i, True), (i + 1, False)]

def vertex_chain(indices):
    return [c for i in indices for c in vertex(i)]

def is_alternating(word):
    return all(word[t][1] != word[t + 1][1] for t in range(len(word) - 1))

def word_counts(word, declared_strands=None):
    acting = (max(g for g, _ in word) + 2) if word else 0
    if declared_strands is not None:
        assert declared_strands >= acting, (
            f"declared {declared_strands} strands but the word acts on {acting}")
    strands = declared_strands if declared_strands is not None else acting
    return {"strands": strands, "acting_strands": acting, "crossings": len(word),
            "fold_count": len(word) if is_alternating(word) else None}
