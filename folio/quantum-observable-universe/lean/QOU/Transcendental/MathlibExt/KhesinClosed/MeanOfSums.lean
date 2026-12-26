import QOU.Transcendental.MathlibExt.KhesinClosed.MeanErgodicMap

/-!
# A quantity that is almost a double sum over two orbits has a mean limit

`φ` and `ψ` preserve a finite measure `μ`, and `Λ` is integrable. The quantity `N (S, T)` differs
in `L¹(μ)` from the double sum of `Λ (ψʲ φⁱ x)` over `i < ⌊S⌋`, `j < ⌊T⌋` by at most
`C (1 + S + T)`. Then `N (S, T) / (S T)` converges in `L¹(μ)` as `S, T → ∞` independently. The limit
depends only on `Λ`, and has the integral of `Λ` (`exists_mean_limit`).

For the linking number of two closed orbits, `Λ (x, y)` is the linking number of the loops of unit
time at `x` and at `y`, and the difference comes from the paths that close the orbits.

Archimedean step: T2 passage to the limit in `L¹`
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open scoped ENNReal

namespace MathlibExt.KhesinClosed

open AsymptoticLinking

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω} [IsFiniteMeasure μ]

/-- The sum of `Λ (ψʲ φⁱ x)` over `i < ⌊S⌋` and `j < ⌊T⌋`. -/
noncomputable def orbitSum (φ ψ : Ω → Ω) (Λ : Ω → ℝ) (T : ℝ × ℝ) (x : Ω) : ℝ :=
  ∑ i ∈ Finset.range ⌊T.1⌋₊, ∑ j ∈ Finset.range ⌊T.2⌋₊, Λ (ψ^[j] (φ^[i] x))

omit [MeasurableSpace Ω] in
lemma orbitSum_eq (φ ψ : Ω → Ω) (Λ : Ω → ℝ) {T : ℝ × ℝ} (h1 : 1 ≤ T.1) (h2 : 1 ≤ T.2) (x : Ω) :
    orbitSum φ ψ Λ T x = ⌊T.1⌋₊ * ⌊T.2⌋₊ * bav φ ⌊T.1⌋₊ (bav ψ ⌊T.2⌋₊ Λ) x := by
  have a1 : (⌊T.1⌋₊ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.floor_pos.2 h1).ne'
  have a2 : (⌊T.2⌋₊ : ℝ) ≠ 0 := Nat.cast_ne_zero.2 (Nat.floor_pos.2 h2).ne'
  simp only [orbitSum, bav, ← Finset.mul_sum]
  field_simp

/-- **The mean limit.** -/
theorem exists_mean_limit {φ ψ : Ω → Ω} {Λ : Ω → ℝ} (hφ : MeasurePreserving φ μ μ)
    (hψ : MeasurePreserving ψ μ μ) (hΛ : Integrable Λ μ) :
    ∃ Q : Ω → ℝ, Integrable Q μ ∧ ∫ x, Q x ∂μ = ∫ x, Λ x ∂μ ∧
      ∀ (l : Filter (ℝ × ℝ)) (N : ℝ × ℝ → Ω → ℝ) (C : ℝ), l ≤ atTop ×ˢ atTop →
        (∀ᶠ T in l, AEStronglyMeasurable (N T) μ ∧
          n1 μ (fun x => N T x - orbitSum φ ψ Λ T x) ≤ ENNReal.ofReal (C * (1 + T.1 + T.2))) →
        Tendsto (fun T : ℝ × ℝ => n1 μ fun x => N T x / (T.1 * T.2) - Q x) l (𝓝 0) := by
  obtain ⟨Q, hQ, hQi, hlim⟩ := exists_tendsto_bav₂ hφ hψ hΛ
  refine ⟨Q, hQ, hQi, fun l N C hl hN => ?_⟩
  let r : ℝ × ℝ → ℝ := fun T => (⌊T.1⌋₊ / T.1) * (⌊T.2⌋₊ / T.2)
  have t1 : Tendsto (fun T : ℝ × ℝ => T.1) l atTop := tendsto_fst.mono_left hl
  have t2 : Tendsto (fun T : ℝ × ℝ => T.2) l atTop := tendsto_snd.mono_left hl
  have hr : Tendsto r l (𝓝 1) := by
    simpa using ((tendsto_nat_floor_div_atTop (R := ℝ)).comp t1).mul
      ((tendsto_nat_floor_div_atTop (R := ℝ)).comp t2)
  have b1 : Tendsto (fun T : ℝ × ℝ => ENNReal.ofReal (C * (1 + T.1 + T.2) / (T.1 * T.2))) l
      (𝓝 0) := by
    have i1 := tendsto_inv_atTop_zero.comp t1
    have i2 := tendsto_inv_atTop_zero.comp t2
    have h := (((i1.mul i2).add i2).add i1).const_mul C
    simp only [mul_zero, add_zero] at h
    rw [← ENNReal.ofReal_zero]
    refine ENNReal.tendsto_ofReal (h.congr' ?_)
    filter_upwards [t1.eventually_gt_atTop 0, t2.eventually_gt_atTop 0] with T h1 h2
    simp only [Function.comp_apply]
    field_simp
  have b2 : Tendsto (fun T : ℝ × ℝ => ‖r T‖ₑ * n1 μ (fun x =>
      bav φ ⌊T.1⌋₊ (bav ψ ⌊T.2⌋₊ Λ) x - Q x)) l (𝓝 0) := by
    have hf := (tendsto_nat_floor_atTop (α := ℝ))
    have h := ENNReal.Tendsto.mul hr.enorm (Or.inr ENNReal.zero_ne_top)
      (hlim.comp ((hf.comp t1).prodMk (hf.comp t2))) (Or.inr (by simp))
    simpa using h
  have b3 : Tendsto (fun T : ℝ × ℝ => ‖r T - 1‖ₑ * n1 μ Q) l (𝓝 0) := by
    have h := ENNReal.Tendsto.mul_const (b := n1 μ Q) (hr.sub_const 1).enorm
      (Or.inr hQ.2.ne)
    simpa using h
  have hsum := (b1.add b2).add b3
  simp only [add_zero] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
    (Eventually.of_forall fun _ => zero_le _) ?_
  filter_upwards [hN, t1.eventually_ge_atTop 1, t2.eventually_ge_atTop 1] with T hT h1 h2
  have p1 : 0 < T.1 := by linarith
  have p2 : 0 < T.2 := by linarith
  set B := bav φ ⌊T.1⌋₊ (bav ψ ⌊T.2⌋₊ Λ)
  have hB : Integrable B μ := integrable_bav hφ (integrable_bav hψ hΛ _) _
  have hS : AEStronglyMeasurable (orbitSum φ ψ Λ T) μ := by
    have : orbitSum φ ψ Λ T = fun x => ⌊T.1⌋₊ * ⌊T.2⌋₊ * B x := funext fun x =>
      orbitSum_eq φ ψ Λ h1 h2 x
    rw [this]
    exact hB.1.const_mul _
  have e : (fun x => N T x / (T.1 * T.2) - Q x) = fun x =>
      ((T.1 * T.2)⁻¹ * (N T x - orbitSum φ ψ Λ T x) + r T * (B x - Q x)) + (r T - 1) * Q x := by
    funext x
    rw [orbitSum_eq φ ψ Λ h1 h2 x]
    simp only [r, B]
    field_simp
    ring
  rw [e]
  have m1 := (hT.1.sub hS).const_mul (T.1 * T.2)⁻¹
  have m2 := (hB.1.sub hQ.1).const_mul (r T)
  refine (n1_add_le (m1.add m2)).trans (add_le_add ((n1_add_le m1).trans (add_le_add ?_ ?_)) ?_)
  · simp only [Pi.sub_apply]
    rw [n1_const_mul, Real.enorm_eq_ofReal (by positivity)]
    refine (mul_le_mul_left' hT.2 _).trans (le_of_eq ?_)
    rw [← ENNReal.ofReal_mul (by positivity)]
    congr 1
    rw [div_eq_inv_mul]
  · simp only [Pi.sub_apply]
    rw [n1_const_mul]
  · rw [n1_const_mul]

end MathlibExt.KhesinClosed
