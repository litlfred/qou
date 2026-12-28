import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnForm.ExistsHalf
import Mathlib.Analysis.Calculus.ContDiff.Operations
import Mathlib.Analysis.InnerProductSpace.Calculus
import Mathlib.Analysis.Complex.RealDeriv

/-!
# A smooth half of the phase of a nonzero function

Archimedean step: T3 exists_smooth_half
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology

/-- **A smooth square root of the phase** of a function `G` near a point where `G ≠ 0`. -/
theorem exists_smooth_half {X : Type*} [NormedAddCommGroup X] [NormedSpace ℝ X] {n : ℕ∞} {G : X → ℂ} {p : X} (hG : ContDiffAt ℝ n G p) (h0 : G p ≠ 0) :
    ∃ v : X → Circle, ContDiffAt ℝ n (fun q => (v q : ℂ)) p ∧ ∀ᶠ q in 𝓝 p, (v q : ℂ) ^ 2 * ‖G q‖ = G q := by
  obtain ⟨c, hc⟩ := exists_half (G p)
  have hc1 : star (c : ℂ) * c = 1 := by
    have := Complex.mul_conj (c : ℂ)
    rw [mul_comm]; simpa [Complex.normSq_eq_norm_sq] using this
  let H : X → ℂ := fun q => star (c : ℂ) ^ 2 * G q
  have hH : ContDiffAt ℝ n H p := contDiffAt_const.mul hG
  have hHp : H p = ‖G p‖ := by
    show star (c : ℂ) ^ 2 * G p = _
    linear_combination (-star (c : ℂ) ^ 2) * hc + (‖G p‖ : ℂ) * (star (c : ℂ) * c + 1) * hc1
  have hHn : ∀ q, ‖H q‖ = ‖G q‖ := fun q => by simp [H]
  let K : X → ℂ := fun q => H q + ‖H q‖
  have hK0 : K p ≠ 0 := by
    have h1 : K p = ((‖G p‖ + ‖G p‖ : ℝ) : ℂ) := by simp only [K, hHn, hHp]; push_cast; ring
    rw [h1]
    have := norm_pos_iff.2 h0
    exact_mod_cast (by positivity : ‖G p‖ + ‖G p‖ ≠ 0)
  have hHp0 : H p ≠ 0 := by rw [hHp]; exact_mod_cast (norm_pos_iff.2 h0).ne'
  have hK : ContDiffAt ℝ n K p := hH.add (Complex.ofRealCLM.contDiff.contDiffAt.comp p (hH.norm ℝ hHp0))
  have hv : ContDiffAt ℝ n (fun q => (c : ℂ) * (K q / ‖K q‖)) p := by
    simp only [div_eq_mul_inv]
    exact contDiffAt_const.mul (hK.mul ((Complex.ofRealCLM.contDiff.contDiffAt.comp p (hK.norm ℝ hK0)).inv
      (by simpa using hK0)))
  have hmem : ∀ q, ‖(if K q = 0 then (1 : ℂ) else (c : ℂ) * (K q / ‖K q‖))‖ = 1 := fun q => by
    split_ifs with h
    · simp
    · simp [h]
  have hne : ∀ᶠ q in 𝓝 p, K q ≠ 0 := hK.continuousAt.eventually_ne hK0
  refine ⟨fun q => ⟨_, mem_sphere_zero_iff_norm.2 (hmem q)⟩, hv.congr_of_eventuallyEq ?_, ?_⟩
  · filter_upwards [hne] with q hq
    simp [hq]
  · filter_upwards [hne] with q hq
    have h1 : ((if K q = 0 then (1 : ℂ) else (c : ℂ) * (K q / ‖K q‖))) = (c : ℂ) * (K q / ‖K q‖) := by simp [hq]
    show ((if K q = 0 then (1 : ℂ) else (c : ℂ) * (K q / ‖K q‖))) ^ 2 * _ = _
    rw [h1]
    have hn : (‖K q‖ : ℂ) ≠ 0 := by simpa using hq
    have h2 : (‖K q‖ : ℂ) ^ 2 = K q * star (K q) := by
      have := Complex.mul_conj (K q); rw [Complex.normSq_eq_norm_sq] at this; push_cast at this; exact this.symm
    have h3 : (‖H q‖ : ℂ) ^ 2 = H q * star (H q) := by
      have := Complex.mul_conj (H q); rw [Complex.normSq_eq_norm_sq] at this; push_cast at this; exact this.symm
    have h4 : star (K q) = star (H q) + ‖H q‖ := by simp [K]
    have h5 : K q * ‖H q‖ = H q * star (K q) := by rw [h4]; simp only [K]; linear_combination h3
    have h6 : G q = (c : ℂ) ^ 2 * H q := by
      show _ = (c : ℂ) ^ 2 * (star (c : ℂ) ^ 2 * G q)
      linear_combination (-G q) * (star (c : ℂ) * c + 1) * hc1
    have h7 : K q ^ 2 * ‖H q‖ = H q * (‖K q‖ : ℂ) ^ 2 := by rw [h2]; linear_combination K q * h5
    rw [← hHn, h6, mul_pow, div_pow, mul_assoc, div_mul_eq_mul_div, h7, mul_div_assoc, div_self (pow_ne_zero 2 hn), mul_one]

end QOU.HyperbolicVolume.Neumann
