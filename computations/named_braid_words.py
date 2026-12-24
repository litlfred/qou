"""Registry of NAMED braid words, with provenance: one producer for every word a
probe needs to build from first principles (to compare against a production
producer such as `atom_braid_word_3A`) rather than a hand-typed literal.

Why: `scripts/word-provenance-gate.py` flags a literal crossing sequence in a
file that makes word claims. Owner ruling 2026-12-06 ("add producers first"): the
literals are obtained from a producer, not annotated. The gate is unchanged.

A word is described by a SPEC STRING and rendered in the letter format the caller
needs. Spec grammar (whitespace separated):

    sN      positive crossing sigma_N          SN   negative crossing sigma_N^-1
    sN^k    k-th power of the letter           (g1 g2 ...)^k   repeated group

Formats (`fmt`):
    "gen_sign"  (gen, +1/-1)
    "gen_name"  (gen, "sigma" / "sigma_inv")
    "sign_gen"  (+1/-1, gen)
    "gen_exp"   run-length form [(gen, exponent), ...] (positive runs only)
    "triple"    exact-engine letters (c, d, gen); sigma -> `coeff`, sigma^-1 ->
                `inv_coeff` (default coeff (1, 0); inv_coeff (1, -h) when `h`
                is given, i.e. sigma^-1 = sigma - h in the Hecke algebra)

Provenance (`PROVENANCE`) says what each named word is and where it comes from.
"""
from __future__ import annotations

import re

_TOK = re.compile(r"\(|\)(?:\^(\d+))?|([sS])(\d+)(?:\^(\d+))?")


def _parse(spec: str) -> list[tuple[int, int]]:
    """Spec -> list of (gen, +1/-1)."""
    pos = 0
    stack: list[list[tuple[int, int]]] = [[]]
    s = spec.strip()
    while pos < len(s):
        if s[pos].isspace():
            pos += 1
            continue
        m = _TOK.match(s, pos)
        if not m:
            raise ValueError(f"bad braid spec at {pos}: {spec!r}")
        t = m.group(0)
        if t == "(":
            stack.append([])
        elif t.startswith(")"):
            grp = stack.pop()
            stack[-1].extend(grp * (int(m.group(1)) if m.group(1) else 1))
        else:
            sign = 1 if m.group(2) == "s" else -1
            stack[-1].extend([(int(m.group(3)), sign)] * (int(m.group(4)) if m.group(4) else 1))
        pos = m.end()
    if len(stack) != 1:
        raise ValueError(f"unbalanced parentheses: {spec!r}")
    return stack[0]


def braid_word(spec: str, fmt: str = "gen_sign", *, h=None, coeff=None, inv_coeff=None):
    """Render `spec` in letter format `fmt` (see module docstring)."""
    letters = _parse(spec)
    if fmt == "gen_sign":
        return [(g, e) for g, e in letters]
    if fmt == "gen_name":
        return [(g, "sigma" if e > 0 else "sigma_inv") for g, e in letters]
    if fmt == "sign_gen":
        return [(e, g) for g, e in letters]
    if fmt == "gen_exp":
        runs: list[list[int]] = []
        for g, e in letters:
            if e < 0:
                raise ValueError("gen_exp is positive-only")
            if runs and runs[-1][0] == g:
                runs[-1][1] += 1
            else:
                runs.append([g, 1])
        return [(g, k) for g, k in runs]
    if fmt == "triple":
        pc = tuple(coeff) if coeff is not None else (1, 0)
        if inv_coeff is not None:
            nc = tuple(inv_coeff)
        elif h is not None:
            nc = (1, -h)
        else:
            nc = pc
        return [(*(pc if e > 0 else nc), g) for g, e in letters]
    raise ValueError(f"unknown fmt {fmt!r}")


def borromean_core(fmt: str = "gen_sign", gens: tuple[int, int] = (0, 1), **kw):
    """The Borromean core V^3 = (sigma_a sigma_b^-1)^3 on strands `gens`."""
    a, b = gens
    return braid_word(f"(s{a} S{b})^3", fmt, **kw)


def full_twist(fmt: str = "gen_sign", gens: tuple[int, int] = (0, 1), **kw):
    """The full twist Delta^2 = (sigma_a sigma_b)^3, central in B_3."""
    a, b = gens
    return braid_word(f"(s{a} s{b})^3", fmt, **kw)


def borromean_grouped(fmt: str = "triple", **kw):
    """Grouped alternative sigma_0^3 sigma_1^-3 (same multiset as the core)."""
    return braid_word("s0^3 S1^3", fmt, **kw)


def legacy_proton_word(fmt: str = "sign_gen"):
    """LEGACY all-positive word sigma_1^7 sigma_2^4 (non-canonical). The canonical
    proton word is `canonical_word_for(1, 0)`; this is kept only to census the
    value the old word yields."""
    return braid_word("s1^7 s2^4", fmt)


def letter_alphabet(gens: tuple[int, ...] = (0, 1)):
    """All letters (gen, +-1) over `gens`, positive first: the enumeration alphabet."""
    return [(g, e) for g in gens for e in (1, -1)]


def hopf_word(fmt: str = "sign_gen"):
    """sigma_1 sigma_2 sigma_1 on B_3 (Hopf-link closure test braid)."""
    return braid_word("s1 s2 s1", fmt)


def mixed_sign_word(fmt: str = "sign_gen"):
    """sigma_1 sigma_2 sigma_3 sigma_2^-1 on B_4 (mixed-sign cross-validation braid)."""
    return braid_word("s1 s2 s3 S2", fmt)


def gp_kernel_repro_word(fmt: str = "sign_gen"):
    """Five-letter reproducer for the documented GP-kernel bug (he4 stage 2)."""
    return braid_word("s6 s7 S9 s8 S7", fmt)


def stagec_extra_index_words():
    """Generic H3 index words (not crossings) used to extend the stage-C Markov
    infrastructure test: the empty-ish 2-letter and 3-letter words."""
    return [tuple(w) for w in ((0, 0), (1, 1), (0, 0, 1))]


PROVENANCE = {
    "borromean_core": "(sigma_a sigma_b^-1)^3 = V^3; the Borromean core, built from first principles",
    "full_twist": "(sigma_0 sigma_1)^3 = Delta^2 in Z(B_3), built from first principles",
    "borromean_grouped": "sigma_0^3 sigma_1^-3, the grouped comparison word",
    "legacy_proton_word": "old all-positive proton word; canonical is canonical_word_for(1,0)",
    "letter_alphabet": "generator alphabet for enumeration",
    "hopf_word": "sigma_1 sigma_2 sigma_1, hand-chosen test braid",
    "mixed_sign_word": "sigma_1 sigma_2 sigma_3 sigma_2^-1, hand-chosen test braid",
    "gp_kernel_repro_word": "fixed reproducer for the GP-kernel bug",
    "stagec_extra_index_words": "generic H3 index words, not producer crossings",
}

if __name__ == "__main__":
    assert borromean_core("gen_sign") == [(0, 1), (1, -1)] * 3
    assert borromean_core("gen_name") == [(0, "sigma"), (1, "sigma_inv")] * 3
    assert full_twist("gen_name") == [(0, "sigma"), (1, "sigma")] * 3
    assert borromean_core("triple", h=7) == [(1, 0, 0), (1, -7, 1)] * 3
    assert borromean_grouped("triple", h=7) == [(1, 0, 0)] * 3 + [(1, -7, 1)] * 3
    assert legacy_proton_word("sign_gen") == [(1, 1)] * 7 + [(1, 2)] * 4
    assert legacy_proton_word("gen_exp") == [(1, 7), (2, 4)]
    assert hopf_word() == [(1, 1), (1, 2), (1, 1)]
    assert mixed_sign_word() == [(1, 1), (1, 2), (1, 3), (-1, 2)]
    assert gp_kernel_repro_word() == [(1, 6), (1, 7), (-1, 9), (1, 8), (-1, 7)]
    assert letter_alphabet() == [(0, 1), (0, -1), (1, 1), (1, -1)]
    assert borromean_core("gen_sign", gens=(2, 3)) == [(2, 1), (3, -1)] * 3
    print("named_braid_words: ok")
