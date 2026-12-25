import QOU.BraidsAndKnots.LengthSpectralSequenceH4SpecialQ2
import QOU.BraidsAndKnots.LengthSpectralSequenceH4SpecialQ3
import QOU.BraidsAndKnots.LengthSpectralSequenceH4SpecialQ4

/-!
# The length spectral sequence of `H₄(q)`: the last class survives iff `H₄(q)` is not semisimple

LaTeX label: `prop:gb-spectral-sequence` (Example; bean `qou-533j`; review lead B2, Dec 11 2026).
Companion of `LengthSpectralSequenceH4` (the class `ε` dies by `d₆` at generic `q`) and
`LengthSpectralSequenceH4Survival` (it lives to `E₆`).

**The conjecture at `n = 4`.** The degree-one row of the length spectral sequence of `H_n(q)`
has one class that lives longest: for `n = 4` it is `ε = E_{5,23} + E_{4,23} + E_{1,21}` of
weight `−4`, killed by `d₆` at generic `q`. The conjecture (front F, Dec 5) says this class
survives exactly when `H_n(q)` is not semisimple, i.e. when `[k]_q = 0` for some `2 ≤ k ≤ n`.
With `h = q − q⁻¹`: `[2]_q² = h² + 4`, `[3]_q = h² + 3`, `[4]_q = [2]_q (h² + 2)`.

**Proved here (over any integral domain with `2 ≠ 0` and `h ≠ 0`; no `sorry`).**

* `epsClass_cocycle_sq2`, `_sq3`, `_sq4`: if `h² = −2`, `−3` or `−4`, there is a Hochschild
  `1`-cochain whose weight-`(−4)` part is `2ε` (resp. `2ε`, `4ε`), whose other parts have weight
  `> −4`, and whose coboundary is **zero on every entry**. So `ε` lies in `Z_r` for every `r`:
  it survives to `E_∞`.
* `h4_eps_survives_iff`: over such a domain,
  `(∃ a ≠ 0, a ε survives to E₇) ↔ (h² + 2)(h² + 3)(h² + 4) = 0`,
  and in that case `ε` survives to every page (`h4_eps_survives_forever_iff`).
  With `epsClass_not_boundary` (`ε` is never a boundary) this is the `n = 4` case of the
  conjecture, for `q ≠ ±1`.

**Not covered.** `h = 0` (`q = ±1`): the `E₇` obstruction `a h¹⁸ (⋯)` vanishes there, so the
`E₇` statement says nothing. The preregistered probe
`computations/probes/gb_spectral_sequence_h4_special_q_cocycle_probe.py` finds no cocycle lift
at `h = 0` over `F_P` (consistent with the conjecture, since `H₄(±1)` is a group algebra), but
that is not proved here.

**Method.** As in `LengthSpectralSequenceH4Survival`: the witness cochains are integer
coefficient lists, now of degree `≤ 1` in `h`, and the check runs in the kernel. A polynomial
`p(h)` is reduced modulo `h² + k` to `r0 + r1 h` (`r0`, `r1`, `pEval_red`: a linear recursion
with no shared subterms), and the check asks that both parts of every entry of `d c` vanish.
The witnesses were solved exactly over `ℚ(√−k)` (one global linear system; every one of the
`24³` equations re-checked over `ℚ`) by `computations/probes/gb_spectral_sequence_h4_special_q_witnesses.py`.
No measured value, no numerics.

-- Ref: [weibel1994] §5.4–5.5 (spectral sequence of a filtered complex)
-- Ref: [geckpfeiffer2000] §4.4, §8.1 (Iwahori–Hecke algebras; semisimplicity via Poincaré polynomial)
-/

namespace QOU.BraidKnot.LengthSpectralSequence.H4

/-! ## The `n = 4` case of the conjecture -/

/-- **`n = 4`: the last class survives to every page iff `H₄(q)` is not semisimple.** Over an
integral domain with `2 ≠ 0` and `h ≠ 0`, the following are equivalent:
`(h² + 2)(h² + 3)(h² + 4) = 0` (i.e. `[2]_q [3]_q [4]_q = 0`); some nonzero multiple of `ε`
survives to `E₇`; some nonzero multiple of `ε` survives to every page. -/
theorem h4_eps_survives_forever_iff {K : Type*} [CommRing K] [IsDomain K] (h : K)
    (h2 : (2 : K) ≠ 0) (h0 : h ≠ 0) :
    ((∃ a : K, a ≠ 0 ∧ ∀ r : ℕ, SurvivesTo h (-4) epsDer a r) ↔
      (h ^ 2 + 2) * (h ^ 2 + 3) * (h ^ 2 + 4) = 0) ∧
    ((∃ a : K, a ≠ 0 ∧ SurvivesTo h (-4) epsDer a 7) ↔
      (h ^ 2 + 2) * (h ^ 2 + 3) * (h ^ 2 + 4) = 0) := by
  have h4 : (4 : K) ≠ 0 := by
    have : (4 : K) = 2 * 2 := by norm_num
    rw [this]; exact mul_ne_zero h2 h2
  have fwd : (∃ a : K, a ≠ 0 ∧ SurvivesTo h (-4) epsDer a 7) →
      (h ^ 2 + 2) * (h ^ 2 + 3) * (h ^ 2 + 4) = 0 := by
    rintro ⟨a, ha, c, hc, hd⟩
    have e := epsClass_not_survivesTo_E7 h a c hc (by
      intro x y v hw; exact hd x y v (by push_cast at hw ⊢; linarith))
    rcases mul_eq_zero.mp e with e | e
    · exact absurd e ha
    · rcases mul_eq_zero.mp e with e | e
      · rcases mul_eq_zero.mp e with e | e
        · rcases mul_eq_zero.mp e with e | e
          · exact absurd (pow_eq_zero_iff (by norm_num) |>.mp e) h0
          · rw [e]; ring
        · rw [e]; ring
      · rw [pow_eq_zero_iff (by norm_num)] at e; rw [e]; ring
  have bwd : (h ^ 2 + 2) * (h ^ 2 + 3) * (h ^ 2 + 4) = 0 →
      ∃ a : K, a ≠ 0 ∧ ∀ r : ℕ, SurvivesTo h (-4) epsDer a r := by
    intro e
    rcases mul_eq_zero.mp e with e | e
    · rcases mul_eq_zero.mp e with e | e
      · exact ⟨2 * 1, by simpa using h2, epsClass_cocycle_sq2 h e 1⟩
      · exact ⟨2 * 1, by simpa using h2, epsClass_cocycle_sq3 h e 1⟩
    · exact ⟨4 * 1, by simpa using h4, epsClass_cocycle_sq4 h e 1⟩
  refine ⟨⟨fun ⟨a, ha, hr⟩ => fwd ⟨a, ha, hr 7⟩, bwd⟩, ⟨fwd, fun e => ?_⟩⟩
  obtain ⟨a, ha, hr⟩ := bwd e
  exact ⟨a, ha, hr 7⟩

end QOU.BraidKnot.LengthSpectralSequence.H4
