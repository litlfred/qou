import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.GaugeDiv
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem

/-!
# The logarithms of the linear forms for two frames that differ by a rotation

Archimedean step: T3 turn_logs
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm
open QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- The connection form on a vector. -/
theorem diagAt_eq_sum (β : (Fin 3 → ℝ) → SL2C) (p w : Fin 3 → ℝ) : diagAt β p w = ∑ i, diagForm β p i * (w i : ℂ) := by
  have h3 : w = ∑ i, w i • (Pi.single i (1 : ℝ) : Fin 3 → ℝ) := by
    funext k; simp [Finset.sum_apply, Pi.single_apply]
  have h4 : ∀ i, diagForm β p i = diagAt β p (Pi.single i 1) := fun _ => rfl
  simp only [h4]
  conv_lhs => rw [h3]
  simp only [diagAt, formH, Fin.sum_univ_three, map_add, map_smul, Complex.real_smul]
  ring

/-- **The logarithms for two frames** that differ by a rotation. Let `l i` and `l' i` be the logarithms of the linear forms `x i` for the
frames `β` and `β'`. The differences `l i - l' i` agree up to multiples of `πi`, and their differential is the difference of the connection forms. -/
theorem turn_logs {β β' : (Fin 3 → ℝ) → SL2C} {p : Fin 3 → ℝ} (hβ : ∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p)
    (hβ' : ∀ i j, ContDiffAt ℝ 2 (fun q => β' q i j) p) (h : ∀ᶠ q in 𝓝 p, ∃ u : Circle, SameFrame (β' q) (β q * rotation u))
    {ι : Type*} {x : ι → Fin 2 → ℂ} {l l' : ι → (Fin 3 → ℝ) → ℂ} (hl : ∀ i, DifferentiableAt ℝ (l i) p) (hl' : ∀ i, DifferentiableAt ℝ (l' i) p)
    (e : ∀ i, ∀ᶠ q in 𝓝 p, columnForm (x i) β q ≠ 0 ∧ Complex.exp (2 * l i q) = columnForm (x i) β q ^ 2)
    (e' : ∀ i, ∀ᶠ q in 𝓝 p, Complex.exp (2 * l' i q) = columnForm (x i) β' q ^ 2) :
    (∀ i j, Complex.exp (2 * (l' i p - l i p + (l j p - l' j p))) = 1) ∧
      (∀ i j, columnForm (x i) β' p ≠ 0 ∧ Complex.exp (l i p - (l j p - l' j p)) ^ 2 = columnForm (x i) β' p ^ 2) ∧
      (∀ i w, diagAt β' p w = diagAt β p w + fderiv ℝ (fun q => l i q - l' i q) p w) ∧
      ∃ m : ℂ, m ≠ 0 ∧ ∀ i, col (β' p) i = m * col (β p) i := by
  obtain ⟨u, hu⟩ := h.self_of_nhds
  obtain ⟨a, b, c, d⟩ := rotation_entries u
  have hs := star_mul_circle u
  have hs0 : star (u : ℂ) ≠ 0 := left_ne_zero_of_mul (by rw [hs]; exact one_ne_zero)
  obtain ⟨m, hm, hc⟩ : ∃ m : ℂ, m ≠ 0 ∧ ∀ i, β' p i 1 = m * β p i 1 := by
    rcases hu with e | e
    · exact ⟨star (u : ℂ), hs0, fun i => by rw [e, mul_entry, b, d]; ring⟩
    · refine ⟨-star (u : ℂ), neg_ne_zero.2 hs0, fun i => ?_⟩
      rw [e]
      show -((β p * rotation u) i 1) = _
      rw [mul_entry, b, d]; ring
  have hf : ∀ i, columnForm (x i) β' p = m * columnForm (x i) β p := fun i => by simp only [columnForm, hc]; ring
  have e0 := fun i => (e i).self_of_nhds
  have e0' := fun i => (e' i).self_of_nhds
  have hne : ∀ i, columnForm (x i) β' p ≠ 0 := fun i => by rw [hf]; exact mul_ne_zero hm (e0 i).1
  -- the exponential of the double difference
  have hD : ∀ i, Complex.exp (2 * l' i p) = m ^ 2 * Complex.exp (2 * l i p) := fun i => by rw [e0' i, (e0 i).2, hf]; ring
  have hD2 : ∀ j, Complex.exp (2 * (l j p - l' j p)) * m ^ 2 = 1 := fun j => by
    rw [mul_sub, Complex.exp_sub, hD]
    have := Complex.exp_ne_zero (2 * l j p)
    field_simp
  refine ⟨fun i j => ?_, fun i j => ⟨hne i, ?_⟩, fun i w => ?_, m, hm, fun i => by fin_cases i <;> exact hc _⟩
  · rw [mul_add, Complex.exp_add, mul_sub, Complex.exp_sub, hD]
    have := Complex.exp_ne_zero (2 * l i p)
    rw [mul_div_assoc, div_self this, mul_one, mul_comm]
    exact hD2 j
  · have h1 := hD2 j
    have h2 : Complex.exp (2 * (l j p - l' j p)) ≠ 0 := Complex.exp_ne_zero _
    rw [← Complex.exp_nat_mul, hf, mul_pow, ← (e0 i).2]
    push_cast
    rw [mul_sub, Complex.exp_sub, div_eq_iff h2]
    linear_combination (-Complex.exp (2 * l i p)) * h1
  · have hb : ∀ {β : (Fin 3 → ℝ) → SL2C}, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) → ∀ i j, DifferentiableAt ℝ (fun q => β q i j) p := fun h i j =>
      (h i j).differentiableAt (by norm_num)
    have k1 : ∀ k, diagForm β' p k = diagForm β p k + fderiv ℝ (fun q => l i q - l' i q) p (Pi.single k 1) := fun k => by
      have k2 := ((density_turn hβ hβ' h).1.self_of_nhds (x i) (e0 i).1).2 k
      rw [dlogForm_eq_fderiv (hb hβ) (e0 i).1 (hl i) ((e i).mono fun q hq => hq.2), dlogForm_eq_fderiv (hb hβ') (hne i) (hl' i) (e' i)] at k2
      rw [fderiv_fun_sub (hl i) (hl' i), ContinuousLinearMap.sub_apply]
      linear_combination k2
    have h3 : ∀ T : (Fin 3 → ℝ) →L[ℝ] ℂ, T w = ∑ i, (w i : ℂ) * T (Pi.single i 1) := fun T => by
      have h4 : w = ∑ i, w i • (Pi.single i (1 : ℝ) : Fin 3 → ℝ) := by
        funext k; simp [Finset.sum_apply, Pi.single_apply]
      conv_lhs => rw [h4]
      simp only [map_sum, map_smul, Complex.real_smul]
    rw [diagAt_eq_sum, diagAt_eq_sum, h3]
    simp only [k1, Fin.sum_univ_three]
    ring

end QOU.HyperbolicVolume.Neumann
