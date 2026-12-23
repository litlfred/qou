import QOU.Transcendental.HyperbolicVolume.CentralIsometry.ExistsConjSimilarity
import QOU.Transcendental.HyperbolicVolume.Isometry.ExistsSqEqSmulH

/-!
# Groups with a common commuting isometry: `exists_fixed_sq_of_pow`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.HyperbolicVolume.CentralIsometry`.

Archimedean step: T3 `exists_fixed_sq_of_pow`
-/

set_option autoImplicit false

open MeasureTheory Set
open QOU.FluidDynamics

namespace QOU.HyperbolicVolume

/-- The square of an isometry of `H³` of finite order has a fixed point. -/
theorem exists_fixed_sq_of_pow (T : IsometryEquiv H3 H3) {n : ℕ} (hn : n ≠ 0) (hT : T ^ n = 1) : ∃ p, T (T p) = p := by
  obtain ⟨g, hg⟩ := exists_sq_eq_smulH T
  obtain ⟨h, m, c, hm, hmc, hK⟩ := exists_conj_similarity g
  have hA : (isom h)⁻¹ = isom h⁻¹ := by
    rw [inv_eq_iff_mul_eq_one, ← isom_mul, mul_inv_cancel, isom_one]
  set K : H3 ≃ᵢ H3 := isom (h * g * h⁻¹) with hKdef
  have hKT : K = isom h * T ^ 2 * (isom h)⁻¹ := by rw [hKdef, isom_mul, isom_mul, hg, hA]
  have hKn : K ^ n = 1 := by rw [hKT, conj_pow, ← pow_mul, mul_comm 2 n, pow_mul, hT, one_pow, mul_one, mul_inv_cancel]
  have hz : ∀ p, (K p).z = m * p.z + c := fun p => (hK p).1
  have ht : ∀ p, (K p).t = ‖m‖ * p.t := fun p => (hK p).2
  have hsucc : ∀ (j : ℕ) (p : H3), (K ^ (j + 1)) p = K ((K ^ j) p) := fun j p => by rw [pow_succ']; rfl
  have htn : ∀ (j : ℕ) (p : H3), ((K ^ j) p).t = ‖m‖ ^ j * p.t := by
    intro j
    induction j with
    | zero => intro p; simp
    | succ j ih => intro p; rw [hsucc, ht, ih]; ring
  have hm1 : ‖m‖ = 1 := by
    have h1 := htn n pO
    rw [hKn] at h1
    change (1 : ℝ) = ‖m‖ ^ n * 1 at h1
    exact (pow_eq_one_iff_of_nonneg (norm_nonneg m) hn).1 (by linarith)
  suffices hp : ∃ p, K p = p by
    obtain ⟨p, hp⟩ := hp
    refine ⟨(isom h)⁻¹ p, (isom h).injective ?_⟩
    have h1 : isom h ((T ^ 2) ((isom h)⁻¹ p)) = p := by rw [hKT] at hp; exact hp
    rw [sq] at h1
    exact h1.trans ((isom h).apply_symm_apply p).symm
  by_cases hc : c = 0
  · exact ⟨pO, H3.ext (by rw [hz, hc]; simp [pO]) (by rw [ht, hm1, one_mul])⟩
  · exfalso
    have hm' : m = 1 := hmc.resolve_right hc
    have hzn : ∀ (j : ℕ) (p : H3), ((K ^ j) p).z = p.z + j * c := by
      intro j
      induction j with
      | zero => intro p; simp
      | succ j ih => intro p; rw [hsucc, hz, ih, hm']; push_cast; ring
    have h1 := hzn n pO
    rw [hKn] at h1
    change (0 : ℂ) = 0 + n * c at h1
    rw [zero_add] at h1
    exact (mul_ne_zero (Nat.cast_ne_zero.2 hn) hc) h1.symm

end QOU.HyperbolicVolume
