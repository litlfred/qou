import QOU.Transcendental.HeckeTemperleyLieb.KZHolonomy.BraidRep
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# A branch of `log(z_a − z_b)` on the region that carries the braid generators

There `−i(z_b − z_a)`, `a < b`, avoids the negative real axis, so the principal logarithm is a
branch. Its derivative along a path is the value of `d log(z_a − z_b)`.

Archimedean step: T3 `hasDerivWithinAt_logDiff` (derivative of the logarithm).
-/

set_option autoImplicit false

open Set Complex

namespace KZHolonomy

variable {m : ℕ}

/-- The branch of `log(z_a − z_b)` on the region, up to a constant: the principal logarithm of
`−i(z_b − z_a)` for `a < b`. -/
noncomputable def logDiff (z : Fin (m + 1) → ℂ) (a b : Fin (m + 1)) : ℂ :=
  if a < b then Complex.log (-I * (z b - z a)) else Complex.log (-I * (z a - z b))

theorem hasDerivWithinAt_logDiff {γ : ℝ → Fin (m + 1) → ℂ} {γ' : Fin (m + 1) → ℂ} {t : ℝ}
    {I' : Set ℝ} (hγ : HasDerivWithinAt γ γ' I' t) (hmem : γ t ∈ kzRegion (m + 1))
    (a b : Fin (m + 1)) :
    HasDerivWithinAt (fun t => logDiff (γ t) a b) (dlogPair (γ t) γ' a b) I' t := by
  have hslit : ∀ {w : ℂ}, GoodDiff w → -I * w ∈ slitPlane := fun {w} h => by
    rw [mem_slitPlane_iff]
    rcases h with h | h
    · right; simpa using h
    · left; simpa using h
  have key : ∀ a b : Fin (m + 1), a < b →
      HasDerivWithinAt (fun t => Complex.log (-I * (γ t b - γ t a)))
        ((γ' b - γ' a) / (γ t b - γ t a)) I' t := fun a b hab => by
    have hγ' := hasDerivWithinAt_pi.1 hγ
    have h := (((hγ' b).sub (hγ' a)).const_mul (-I)).clog_real
      (hslit (hmem a b hab))
    refine h.congr_deriv ?_
    rw [mul_div_mul_left _ _ (neg_ne_zero.2 I_ne_zero)]
    rfl
  unfold logDiff dlogPair
  rcases lt_trichotomy a b with h | h | h
  · simp only [h, if_true]
    refine (key a b h).congr_deriv ?_
    rw [← neg_sub (γ' a), ← neg_sub (γ t a), neg_div_neg_eq]
  · subst h
    simpa using hasDerivWithinAt_const t I' (Complex.log (-I * 0))
  · simp only [h.not_gt, if_false]
    exact key b a h

end KZHolonomy
