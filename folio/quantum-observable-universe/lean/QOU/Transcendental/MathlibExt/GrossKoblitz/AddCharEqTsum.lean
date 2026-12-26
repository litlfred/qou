import QOU.Transcendental.MathlibExt.GrossKoblitz.TeichmullerToZMod

/-!
# Gross–Koblitz formula: `addChar_eq_tsum`

One analytic step of the proof of the Gross–Koblitz formula (`MoritaGamma.gaussSum_eq_of_normed`, in `GrossKoblitz/GaussSumEqOfNormed.lean`).

Archimedean step: T2 addChar_eq_tsum
-/

set_option autoImplicit false
open Finset PadicInt Filter Topology fwdDiff DworkExp

namespace MoritaGamma
variable {p : ℕ} [hp : Fact p.Prime]
variable {E : Type*} [NormedField E] [NormedAlgebra ℚ_[p] E] [CompleteSpace E] [IsUltrametricDist E]

/-- The inclusion of `ℤ_p` in an algebra over `ℚ_p`. -/
noncomputable def intMap (p : ℕ) [Fact p.Prime] (E : Type*) [NormedField E] [NormedAlgebra ℚ_[p] E] :
    ℤ_[p] →+* E := (algebraMap ℚ_[p] E).comp PadicInt.Coe.ringHom

/-- An additive character with `ψ(1) ≡ 1 + π` modulo `π²` is given by Dwork's series. -/
theorem addChar_eq_tsum (hp2 : p ≠ 2) {ϖ : E} (hϖ : ϖ ^ (p - 1) = -(p : E)) {ψ : AddChar (ZMod p) E}
    (hψ : ‖ψ 1 - (1 + ϖ)‖ ≤ ‖ϖ‖ ^ 2) {ω : MulChar (ZMod p) ℤ_[p]} (hω : IsTeichmuller ω) (x : ZMod p) :
    ψ x = ∑' n, dworkSeries p ϖ n * intMap p E (ω x) ^ n := by
  obtain ⟨m, rfl⟩ := ZMod.natCast_zmod_surjective x
  have h1 := (norm_uniformizer_lt_one hϖ).le
  have hψp : ∀ y, ψ y ^ p = 1 := fun y => by
    rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, ZMod.natCast_self, zero_mul, AddChar.map_zero_eq_one]
  have hψ1 : ‖ψ 1‖ ≤ 1 := by
    have := congrArg norm (hψp 1)
    rw [norm_pow, norm_one] at this
    exact ((pow_eq_one_iff_of_nonneg (norm_nonneg _) hp.out.ne_zero).mp this).le
  have hnat : ∀ n : ℕ, ‖(n : E)‖ ≤ 1 := fun n => by
    rw [← map_natCast (algebraMap ℚ_[p] E), norm_algebraMap']
    exact_mod_cast Padic.norm_int_le_one (p := p) n
  -- `ψ(m) ≡ 1 + m π`
  have h2 : ∀ m : ℕ, ‖ψ (m : ZMod p) - (1 + m * ϖ)‖ ≤ ‖ϖ‖ ^ 2 := fun m => by
    induction m with
    | zero => simp
    | succ m ih =>
      have e : ψ ((m + 1 : ℕ) : ZMod p) - (1 + ((m + 1 : ℕ) : E) * ϖ)
          = (ψ m - (1 + m * ϖ)) * ψ 1 + ((1 + m * ϖ) * (ψ 1 - (1 + ϖ)) + m * ϖ ^ 2) := by
        push_cast; rw [AddChar.map_add_eq_mul]; ring
      rw [e]
      have h3 : ‖1 + (m : E) * ϖ‖ ≤ 1 := by
        refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le norm_one.le ?_)
        rw [norm_mul]; exact mul_le_one₀ (hnat m) (norm_nonneg _) h1
      refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_
        ((IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)))
      · rw [norm_mul]; exact (mul_le_of_le_one_right (norm_nonneg _) hψ1).trans ih
      · rw [norm_mul]; exact (mul_le_of_le_one_left (norm_nonneg _) h3).trans hψ
      · rw [norm_mul, norm_pow]; exact mul_le_of_le_one_left (by positivity) (hnat m)
  refine eq_of_pow_eq_one hϖ (hψp _) (tsum_dworkSeries_pow hp2 hϖ (pow_card_eq_self ω _)) ?_
  have h4 := norm_tsum_dworkSeries_sub_le hp2 hϖ (ω (m : ZMod p))
  have h5 : ‖ϖ * (algebraMap ℚ_[p] E (ω (m : ZMod p)) - m)‖ ≤ ‖ϖ‖ ^ 2 := by
    rw [norm_mul, sq]
    refine mul_le_mul_of_nonneg_left ?_ (norm_nonneg _)
    rw [← map_natCast (algebraMap ℚ_[p] E), ← map_sub, norm_algebraMap', ← PadicInt.coe_natCast,
      ← PadicInt.coe_sub, padic_norm_e_of_padicInt]
    refine (hω.toZMod m).trans ?_
    rw [← norm_uniformizer_pow hϖ]
    exact pow_le_of_le_one (norm_nonneg _) h1 (by have := hp.out.one_lt; omega)
  have e : ∀ s : E, ψ (m : ZMod p) - s = (ψ (m : ZMod p) - (1 + m * ϖ))
      + (-(s - (1 + ϖ * algebraMap ℚ_[p] E (ω (m : ZMod p))))
        + -(ϖ * (algebraMap ℚ_[p] E (ω (m : ZMod p)) - m))) := fun s => by ring
  rw [e]
  refine (IsUltrametricDist.norm_add_le_max _ _).trans (max_le (h2 m)
    ((IsUltrametricDist.norm_add_le_max _ _).trans (max_le ?_ ?_)))
  · rw [norm_neg]; exact h4
  · rw [norm_neg]; exact h5

end MoritaGamma
