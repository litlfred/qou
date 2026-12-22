import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent.AnnulusPullbackMeromorphicAtOrder
import QOU.Transcendental.MathlibExt.EllipticAnnulusDescent

/-!
# `EllipticAnnulusDescent`, step 9 of 9: `annulusPullback_mul`

Split from `QOU.Transcendental.MathlibExt.EllipticAnnulusDescent` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 annulusPullback_mul
-/

open Filter Topology

namespace EllipticAnnulusDescent

open Complex Real

/-- **The second period becomes a dilation.** With `p = exp (2πi ω₂/ω₁)`,
the pull-back of a doubly periodic `f` satisfies `g (p w) = g w` for `w ≠ 0`. -/
theorem annulusPullback_mul {f : ℂ → ℂ} {ω₁ ω₂ : ℂ} (hω : ω₁ ≠ 0)
    (hper₁ : Function.Periodic f ω₁) (hper₂ : Function.Periodic f ω₂)
    {w : ℂ} (hw : w ≠ 0) :
    annulusPullback f ω₁ (exp (2 * π * I * (ω₂ / ω₁)) * w) = annulusPullback f ω₁ w := by
  have hpw : exp (2 * π * I * (ω₂ / ω₁)) * w ≠ 0 := mul_ne_zero (exp_ne_zero _) hw
  have hexp : exp (log (exp (2 * π * I * (ω₂ / ω₁)) * w))
      = exp (2 * π * I * (ω₂ / ω₁) + log w) := by
    rw [exp_log hpw, Complex.exp_add, exp_log hw]
  obtain ⟨n, hn⟩ := exp_eq_exp_iff_exists_int.mp hexp
  have h2 := two_pi_I_ne_zero
  have : ω₁ / (2 * π * I) * log (exp (2 * π * I * (ω₂ / ω₁)) * w)
      = ω₁ / (2 * π * I) * log w + ω₂ + n * ω₁ := by
    rw [hn]; field_simp; ring
  rw [annulusPullback, annulusPullback, this, (hper₁.int_mul n) _, hper₂]

end EllipticAnnulusDescent
