import QOU.Transcendental.HyperbolicVolume.Neumann.Statement

/-!
# Neumann's Theorem 1 follows from its Chern–Simons part

The real part of the formula is `Surgery.volume`. So the constant is `α = α₀ + i a`, where `α₀` is the
constant of the real part and `a` is the constant of the Chern–Simons part. `chernSimons_formula` proves that part.

-- Ref: [neumann-cspaper] Neumann, *Combinatorics of triangulations and the Chern–Simons invariant for
--   hyperbolic 3-manifolds*, Theorem 1 and §3.

Archimedean step: T3 neumannTheorem1_of
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing Complex Finset

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} [Fintype ι] {B : Cusps h ι}

/-- **Theorem 1 follows from its Chern–Simons part.** -/
theorem neumannTheorem1_of (M : Surgery B) (H : ChernSimonsPart M) : NeumannTheorem1 M := by
  intro h0 c' c'' hc
  obtain ⟨a, h1, h2⟩ := H h0 c' c'' hc
  have e : ((Real.pi : ℂ) / 2) = ((Real.pi / 2 : ℝ) : ℂ) := by push_cast; ring
  have hre : ∀ M' : Surgery B, (M'.formula c' c'' (alphaZero c' c'' + a * I)).re = M'.vol :=
    fun M' => by
      have := M'.volume hc
      simp only [Surgery.formula, e, sub_re, add_re, ofReal_re, mul_re, I_re, I_im, re_sum,
        ofReal_im, neg_re, neg_im] at this ⊢
      linarith
  have him : ∀ M' : Surgery B, (M'.formula c' c'' (alphaZero c' c'' + a * I)).im =
      a - Real.pi / 2 * ∑ j, (M'.lam j).im - (simplicialSum c' c'' M'.tiling.shape).re :=
    fun M' => by
      simp only [Surgery.formula, e, sub_im, add_im, ofReal_re, mul_im, I_re, I_im, im_sum,
        ofReal_im]
      ring
  have h3 : (∀ i, (c' i).im = 0 ∧ (c'' i).im = 0) → alphaZero c' c'' = 0 := fun hr => by
    simp [alphaZero, hr]
  refine ⟨alphaZero c' c'' + a * I, fun M' hM x hx => ?_, fun hr => ?_, fun hq => ?_⟩
  · obtain ⟨k, hk⟩ := h1 M' hM x hx
    have ek : (k : ℂ) * (Real.pi ^ 2 * I) = ((k * Real.pi ^ 2 : ℝ) : ℂ) * I := by push_cast; ring
    refine ⟨k, Complex.ext ?_ ?_⟩
    · rw [add_re, add_re, hre, ek, re_ofReal_mul, re_ofReal_mul, I_re, mul_zero,
        mul_zero, ofReal_re]
    · rw [add_im, add_im, him, ek, im_ofReal_mul, im_ofReal_mul, I_im, mul_one, mul_one,
        ofReal_im, zero_add, ← hk]
  · rw [h3 hr]
    simp
  · obtain ⟨r, hr⟩ := h2 hq
    obtain ⟨q', q'', h4⟩ := hq
    refine ⟨r, ?_⟩
    rw [h3 fun i => ⟨by rw [(h4 i).1, ratCast_im], by rw [(h4 i).2, ratCast_im]⟩, hr]
    push_cast
    ring

end QOU.HyperbolicVolume.Neumann
