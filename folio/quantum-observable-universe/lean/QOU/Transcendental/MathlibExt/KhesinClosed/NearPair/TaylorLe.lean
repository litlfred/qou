import QOU.Transcendental.MathlibExt.KhesinClosed.NearPair.NearPairSwap

/-!
# Gauss's density for two almost straight curves near a closest pair of points: `taylor_le`

One step towards `NearPair.gauss_other`; see `NearPair.lean`.

Archimedean step: T2 taylor_le
-/

set_option autoImplicit false

namespace MathlibExt.KhesinClosed

open Set QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking
local infixl:74 " ⨯₃ " => crossProduct

lemma taylor_le {S : Set ℝ} (hS : Convex ℝ S) {u u' u'' : ℝ → E3} {K : ℝ}
    (h1 : ∀ s ∈ S, HasDerivWithinAt u (u' s) S s) (h2 : ∀ s ∈ S, HasDerivWithinAt u' (u'' s) S s)
    (h3 : ∀ s ∈ S, ‖u'' s‖ ≤ K) {s t : ℝ} (hs : s ∈ S) (ht : t ∈ S) :
    ‖u' s - u' t‖ ≤ K * |s - t| ∧
      ∀ r ∈ uIcc s t, ‖u s - u t - (s - t) • u' r‖ ≤ K * (s - t) ^ 2 := by
  have h4 : ∀ {s t}, s ∈ S → t ∈ S → ‖u' s - u' t‖ ≤ K * |s - t| := fun {s t} hs ht => by
    simpa using hS.norm_image_sub_le_of_norm_hasDerivWithin_le h2 h3 ht hs
  refine ⟨h4 hs ht, fun r hr => ?_⟩
  have hK : 0 ≤ K := (norm_nonneg _).trans (h3 s hs)
  have hsub : uIcc t s ⊆ S := hS.ordConnected.uIcc_subset ht hs
  have hr' : r ∈ uIcc t s := by rwa [uIcc_comm]
  have := (convex_uIcc t s).norm_image_sub_le_of_norm_hasDerivWithin_le
    (f := fun x => u x - x • u' r) (f' := fun x => u' x - u' r) (C := K * |s - t|) (fun x hx => by
      simpa using ((h1 x (hsub hx)).mono hsub).fun_sub ((hasDerivWithinAt_id x _).smul_const (u' r)))
    (fun x hx => (h4 (hsub hx) (hsub hr')).trans (mul_le_mul_of_nonneg_left
      (abs_sub_le_of_uIcc_subset_uIcc (uIcc_subset_uIcc hr' hx)) hK))
    left_mem_uIcc right_mem_uIcc
  have e : (fun x => u x - x • u' r) s - (fun x => u x - x • u' r) t =
      u s - u t - (s - t) • u' r := by beta_reduce; rw [sub_smul]; abel
  rw [e, Real.norm_eq_abs] at this
  refine this.trans (le_of_eq ?_)
  rw [mul_assoc, abs_mul_abs_self, pow_two]

end MathlibExt.KhesinClosed
