"""Tests for the formal-q (ℚ(s)) Markov trace `trace_formal`
(spec Steps 2–3, PR #1811). Requires sympy + pyhecke + qou-substrate.

Run directly: `python3 tools/pyhecke/tests/test_trace_formal.py`.
"""
from __future__ import annotations

import mpmath as mp
import sympy as sp

from pyhecke import gram
from pyhecke.trace_formal import (
    s,
    h_formal,
    z_formal,
    nf_of_word_formal,
    nf_tr_formal,
    markov_trace_combo_formal,
    specialize,
    eval_at_root_of_unity,
    quantum_int,
    habiro_profile,
    classical_limit,
)

# qou-substrate 50-dps substrate q₀ for specialization checks.
from qou_substrate.constants import Q_50_DIGIT_STR  # type: ignore

with mp.workdps(85):
    _Q0_MP = mp.mpf(Q_50_DIGIT_STR)
    _SQRT_Q0_SYM = sp.Float(mp.nstr(mp.sqrt(_Q0_MP), 80), 80)
    _H_MP = _Q0_MP - mp.mpf(1) / _Q0_MP
    _Z_MP = _Q0_MP ** 3 / (_Q0_MP ** 2 + 1)
    _TR_M_MP = [mp.mpf(1), _Z_MP, _Z_MP, _Z_MP ** 2, _Z_MP ** 2, _H_MP * (_Z_MP ** 2) + _Z_MP]


def _close(a, b, tol=1e-10):
    return abs(complex(a) - complex(b)) < tol


def _close_mp(a_sym, b_mp: mp.mpf, tol: mp.mpf) -> bool:
    with mp.workdps(85):
        return abs(mp.mpf(str(sp.N(a_sym, 75))) - b_mp) < tol


def test_z_and_h_specialize_to_substrate():
    """z, h symbolic specialized at s=√q₀ match both 50-dps mpmath and gram float values."""
    z_spec = specialize(z_formal, _SQRT_Q0_SYM)
    h_spec = specialize(h_formal, _SQRT_Q0_SYM)
    assert _close_mp(z_spec, _Z_MP, mp.mpf("1e-45")), (z_spec, _Z_MP)
    assert _close_mp(h_spec, _H_MP, mp.mpf("1e-45")), (h_spec, _H_MP)
    # Also verify cross-check against pyhecke.gram's float64 constants
    assert _close_mp(z_spec, mp.mpf(gram.z), mp.mpf("1e-14"))


def test_basis_word_traces_match_TR_M():
    """nf_tr_formal of each basis word, at s=√q₀, equals both 50-dps TR_M and gram.TR_M[i]."""
    words = [(), (0,), (1,), (0, 1), (1, 0), (0, 1, 0)]
    for i, w in enumerate(words):
        tr_sym = nf_tr_formal(nf_of_word_formal(w))
        val_spec = specialize(tr_sym, _SQRT_Q0_SYM)
        assert _close_mp(val_spec, _TR_M_MP[i], mp.mpf("1e-45")), (w, val_spec, _TR_M_MP[i])
        assert _close_mp(val_spec, mp.mpf(float(gram.TR_M[i])), mp.mpf("1e-14"))


def test_combo_matches_float_path_at_substrate():
    """markov_trace_combo_formal specialized at q₀ == float markov_trace_combo."""
    terms = [(2, (0, 1, 0)), (-1, (1,)), (5, ())]
    sym = markov_trace_combo_formal(terms)
    val_spec = specialize(sym, _SQRT_Q0_SYM)
    flt = gram.markov_trace_combo([(2.0, (0, 1, 0)), (-1.0, (1,)), (5.0, ())])
    assert _close_mp(val_spec, mp.mpf(flt), mp.mpf("1e-12")), (val_spec, flt)


def test_hecke_relation_symbolic():
    """σ₀² = h·σ₀ + 1 as symbolic NF vectors (exact in ℚ(s))."""
    sq = nf_of_word_formal((0, 0))
    expected = [sp.Integer(1), h_formal, sp.Integer(0),
                sp.Integer(0), sp.Integer(0), sp.Integer(0)]
    for i in range(6):
        assert sp.simplify(sq[i] - expected[i]) == 0, (i, sq[i])


def test_trace_is_rational_in_s():
    """tr_M(σ₀) = z = s/(s²+1) — a genuine rational function in s, not a
    Laurent polynomial (the Step-2 raison d'être).

    **Convention D**: z = q³/(q²+1) = s⁶/(s⁴+1). Still a genuine rational
    function in s, so the ℚ(s) coefficient ring is unchanged; only the
    weight itself moved. (Convention C was s/(s²+1).)"""
    tr = nf_tr_formal(nf_of_word_formal((0,)))
    assert sp.simplify(tr - s ** 6 / (s ** 4 + 1)) == 0, tr


def test_root_of_unity_eval_runs_and_is_finite():
    """eval_at_root_of_unity returns finite complex values; tr_M(σ₀) at
    q=exp(2πi/N) equals z evaluated there (sanity, Step-3 hook).

    N=4 is excluded: it is the **convention-D pole** (see
    `test_habiro_profile_skips_trace_pole`)."""
    tr_sigma0 = nf_tr_formal(nf_of_word_formal((0,)))
    for N in (3, 5, 7, 12):
        val = complex(eval_at_root_of_unity(tr_sigma0, N))
        # s = exp(iπ/N), q = s²; convention D: z = q³/(q²+1)
        sv = complex(sp.N(sp.exp(sp.I * sp.pi * sp.Rational(1, N))))
        qv = sv ** 2
        assert _close(val, qv ** 3 / (qv ** 2 + 1)), (N, val)


# ──────────────────────────────────────────────────────────────────
# Step 3 — roots-of-unity / Habiro evaluation (PR #1811)
# ──────────────────────────────────────────────────────────────────

def test_quantum_int_classical_limit_is_n():
    """[n]_q → n as q→1; in particular [5]₁² = 25 — the undeformed `/25`
    denominator of the Q_β c_3 rung (impl-spec Step 3, #1811 probe)."""
    assert _close(complex(classical_limit(quantum_int(5))), 5)
    assert _close(complex(classical_limit(quantum_int(5) ** 2)), 25)
    assert _close(complex(classical_limit(quantum_int(3))), 3)


def test_quantum_int_25_is_fibre_local_not_global():
    """`[5]_q² = 25` holds ONLY at the classical fibre point q→1, NOT at
    a finite root of unity — the #1811 lesson that a Habiro element is a
    *family* of values, not a single point."""
    fam = quantum_int(5) ** 2
    assert _close(complex(classical_limit(fam)), 25)
    at7 = complex(eval_at_root_of_unity(fam, 7))   # ζ_7
    assert not _close(at7, 25, tol=1.0)


def test_habiro_profile_skips_trace_pole():
    """habiro_profile of tr_M(σ₀)=z over N=1..6 skips the trace pole;
    every kept N carries z evaluated at ζ_N.

    **The pole MOVED under convention D — N=2 → N=4.** This is a real
    consequence of the convention change, not a re-pinning:

    * C: z = 1/(q^½+q^−½) = s/(s²+1) blows up at s² = −1, i.e. **q = −1**
      — the primitive *2nd* root of unity, so N=2.
    * D: z = q³/(q²+1) blows up at q² = −1, i.e. **q = ±i** — a primitive
      *4th* root of unity, so N=4.

    Consequence for the Habiro / Q_β c_3 residue work this module exists
    to serve: ζ_2 becomes an *accessible* evaluation point (z(−1) = −1/2,
    finite), while ζ_4 becomes inaccessible. Any downstream analysis that
    assumed N=2 was the excluded point must be re-checked."""
    z_expr = nf_tr_formal(nf_of_word_formal((0,)))
    prof = habiro_profile(z_expr, 6)
    kept_N = [N for N, _ in prof]
    assert kept_N == [1, 2, 3, 5, 6], kept_N
    for N, val in prof:
        sv = complex(sp.N(sp.exp(sp.I * sp.pi * sp.Rational(1, N))))
        qv = sv ** 2
        assert _close(val, qv ** 3 / (qv ** 2 + 1)), (N, val)
    # Pin the two endpoints of the relocation explicitly, computed by
    # hand rather than read off the implementation:
    #   z(q=−1) = (−1)³/((−1)²+1) = −1/2   (N=2, now FINITE)
    assert _close(dict(prof)[2], -0.5), prof


def test_habiro_profile_keep_degenerate_marks_none():
    """skip_degenerate=False records the pole as (N, None).

    Under convention D the pole sits at **N=4** (q = i ⇒ q²+1 = 0), not
    at N=2 as under convention C — see
    `test_habiro_profile_skips_trace_pole` for the derivation."""
    z_expr = nf_tr_formal(nf_of_word_formal((0,)))
    prof = dict(habiro_profile(z_expr, 4, skip_degenerate=False))
    assert prof[4] is None, prof
    assert prof[1] is not None and prof[2] is not None and prof[3] is not None


def test_habiro_profile_keeps_finite_zero():
    """A finite *zero* (a numerator quantum integer, [5] at ζ_5) is KEPT
    with value ≈ 0 — only denominator poles count as degenerate."""
    prof = dict(habiro_profile(quantum_int(5), 6))
    assert 5 in prof, prof
    assert _close(prof[5], 0, tol=1e-9), prof[5]


def test_classical_limit_of_trace_is_archimedean_shadow():
    """The q→1 limit of the bare trace tr_M(σ₀)=z is 1/2 (finite); this
    is the archimedean shadow recovered at N→∞ (impl-spec Step 3)."""
    z_expr = nf_tr_formal(nf_of_word_formal((0,)))
    assert _close(complex(classical_limit(z_expr)), 0.5)


if __name__ == "__main__":
    test_z_and_h_specialize_to_substrate()
    test_basis_word_traces_match_TR_M()
    test_combo_matches_float_path_at_substrate()
    test_hecke_relation_symbolic()
    test_trace_is_rational_in_s()
    test_root_of_unity_eval_runs_and_is_finite()
    # Step 3
    test_quantum_int_classical_limit_is_n()
    test_quantum_int_25_is_fibre_local_not_global()
    test_habiro_profile_skips_trace_pole()
    test_habiro_profile_keep_degenerate_marks_none()
    test_habiro_profile_keeps_finite_zero()
    test_classical_limit_of_trace_is_archimedean_shadow()
    print("all trace_formal tests passed (Steps 2–3)")
