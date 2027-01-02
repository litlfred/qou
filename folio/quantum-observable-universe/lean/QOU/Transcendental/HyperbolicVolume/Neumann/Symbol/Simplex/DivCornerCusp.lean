import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Simplex.CutoffRemainder

/-!
# The divergence theorem on a tetrahedron, for a field that is not bounded at a vertex

Let the field `W` be `C¹` on the tetrahedron outside the vertex `0`, with `|W| ≤ C s^(-2 + δ)`, where `s` is the sum of the coordinates and
`0 < δ ≤ 2`. If the integrals over the tetrahedron and over the faces converge, the divergence theorem holds.

Archimedean step: T3 integral_div_corner_cusp
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.CornerSimplex
open MeasureTheory Set Filter Topology

/-- **The divergence theorem for a field with a pole at a vertex.** -/
theorem integral_div_corner_cusp {W : (Fin 3 → ℝ) → Fin 3 → ℂ} {U : Set (Fin 3 → ℝ)} (hU : IsOpen U) (hS : corner ℝ 3 \ {0} ⊆ U)
    (hW : ∀ i, ContDiffOn ℝ 1 (fun q => W q i) U) {C δ : ℝ} (hδ : 0 < δ) (hδ2 : δ ≤ 2)
    (hC : ∀ q ∈ corner ℝ 3 \ {0}, ∀ i, ‖W q i‖ ≤ C * (∑ j, q j) ^ (-2 + δ : ℝ)) (hd : IntegrableOn (div W) (corner ℝ 3))
    (h1 : IntegrableOn (fun r : Fin 2 → ℝ => W ![0, r 0, r 1] 0) (corner ℝ 2)) (h2 : IntegrableOn (fun r : Fin 2 → ℝ => W ![r 0, 0, r 1] 1) (corner ℝ 2))
    (h3 : IntegrableOn (fun r : Fin 2 → ℝ => W ![r 0, r 1, 0] 2) (corner ℝ 2)) :
    ∫ p in corner ℝ 3, div W p = (∫ r in corner ℝ 2, (W ![1 - r 0 - r 1, r 0, r 1] 0 + W ![1 - r 0 - r 1, r 0, r 1] 1 + W ![1 - r 0 - r 1, r 0, r 1] 2)) -
      (∫ r in corner ℝ 2, W ![0, r 0, r 1] 0) - (∫ r in corner ℝ 2, W ![r 0, 0, r 1] 1) - ∫ r in corner ℝ 2, W ![r 0, r 1, 0] 2 := by
  have hm : ∀ n, MeasurableSet (corner ℝ n) := fun n => (isCompact_corner n).isClosed.measurableSet
  let σ : (Fin 3 → ℝ) → ℝ := fun q => ∑ j, q j
  have hσc : ContDiff ℝ 1 σ := ContDiff.sum fun j _ => contDiff_apply ℝ (fun _ : Fin 3 => ℝ) j
  let ε : ℕ → ℝ := fun n => 1 / ((n : ℝ) + 2)
  have hε : ∀ n, 0 < ε n := fun n => by positivity
  have hε2 : ∀ n, 2 * ε n ≤ 1 := fun n => by
    simp only [ε]; rw [mul_one_div, div_le_one (by positivity)]; linarith [(Nat.cast_nonneg n : (0 : ℝ) ≤ n)]
  have hεl : Tendsto ε atTop (𝓝 0) := by
    have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
    refine this.congr fun n => ?_
    simp only [Function.comp, ε]; push_cast; ring_nf
  let χ : ℕ → (Fin 3 → ℝ) → ℝ := fun n => vertexCutoff (ε n)
  have hχ : ∀ n, ContDiff ℝ 1 (χ n) := fun n => Real.smoothTransition.contDiff.comp ((hσc.div_const _).sub contDiff_const)
  have χ0 : ∀ n q, σ q ≤ ε n → χ n q = 0 := fun n q h => Real.smoothTransition.zero_of_nonpos (by
    rw [sub_nonpos, div_le_one (hε n)]; exact h)
  have χ1 : ∀ n q, 2 * ε n ≤ σ q → χ n q = 1 := fun n q h => Real.smoothTransition.one_of_one_le (by
    rw [le_sub_iff_add_le, le_div_iff₀ (hε n)]; linarith)
  have χb : ∀ n q, ‖(χ n q : ℂ)‖ ≤ 1 := fun n q => by
    show ‖((vertexCutoff (ε n) q : ℝ) : ℂ)‖ ≤ 1
    rw [vertexCutoff, Complex.norm_real, Real.norm_of_nonneg (Real.smoothTransition.nonneg _)]; exact Real.smoothTransition.le_one _
  have χl : ∀ q, 0 < σ q → ∀ᶠ n in atTop, χ n q = 1 := fun q hq => by
    have : ∀ᶠ n in atTop, ε n < σ q / 2 := hεl.eventually (gt_mem_nhds (by linarith))
    exact this.mono fun n hn => χ1 n q (by linarith)
  have hpos : ∀ q ∈ corner ℝ 3, q ≠ 0 → 0 < σ q := fun q hq h0 =>
    lt_of_le_of_ne (Finset.sum_nonneg fun j _ => hq.1 j) fun e => h0 (funext fun j =>
      (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hq.1 j).1 e.symm j (Finset.mem_univ j))
  -- the cut field
  let Wn : ℕ → (Fin 3 → ℝ) → Fin 3 → ℂ := fun n q i => (χ n q : ℂ) * W q i
  have hWn : ∀ n i, ContDiffOn ℝ 1 (fun q => Wn n q i) (U ∪ {q | σ q < ε n}) := fun n i q hq => by
    by_cases hs : σ q < ε n
    · have e : (fun q => Wn n q i) =ᶠ[𝓝 q] fun _ => 0 := (hσc.continuous.continuousAt.eventually (gt_mem_nhds hs)).mono fun q' hq' => by
        simp only [Wn, χ0 n q' (le_of_lt hq'), Complex.ofReal_zero, zero_mul]
      exact (contDiffAt_const.congr_of_eventuallyEq e).contDiffWithinAt
    · have hqU : q ∈ U := hq.resolve_right hs
      exact ((Complex.ofRealCLM.contDiff.comp (hχ n)).contDiffAt.mul ((hW i).contDiffAt (hU.mem_nhds hqU))).contDiffWithinAt
  have hUn : ∀ n, IsOpen (U ∪ {q | σ q < ε n}) := fun n => hU.union (isOpen_lt hσc.continuous continuous_const)
  have hSn : ∀ n, corner ℝ 3 ⊆ U ∪ {q | σ q < ε n} := fun n q hq => by
    by_cases h0 : q = 0
    · right; show σ q < ε n; rw [h0]; simpa [σ] using hε n
    · exact Or.inl (hS ⟨hq, h0⟩)
  have key := fun n => integral_div_corner (hUn n) (hSn n) (hWn n)
  -- limits of the integrals with the cut-off
  have lim : ∀ {m : ℕ} (φ : (Fin m → ℝ) → Fin 3 → ℝ), Continuous φ → (∀ r ∈ corner ℝ m, r ≠ 0 → 0 < σ (φ r)) → (volume : Measure (Fin m → ℝ)) {0} = 0 →
      ∀ g : (Fin m → ℝ) → ℂ, IntegrableOn g (corner ℝ m) →
      Tendsto (fun n => ∫ r in corner ℝ m, (χ n (φ r) : ℂ) * g r) atTop (𝓝 (∫ r in corner ℝ m, g r)) := fun {m} φ hφ hpos' h0 g hg => by
    refine tendsto_integral_of_dominated_convergence (fun r => ‖g r‖) (fun n => ?_) hg.norm (fun n => ?_) ?_
    · exact ((Complex.continuous_ofReal.comp ((hχ n).continuous.comp hφ)).aestronglyMeasurable).mul hg.aestronglyMeasurable
    · refine Eventually.of_forall fun r => ?_
      rw [norm_mul]; exact mul_le_of_le_one_left (norm_nonneg _) (χb n _)
    · have h0' : ∀ᵐ r ∂(volume.restrict (corner ℝ m)), r ≠ 0 := ae_restrict_of_ae (compl_mem_ae_iff.2 h0)
      filter_upwards [ae_restrict_mem (hm m), h0'] with r hr hr0
      refine tendsto_const_nhds.congr' ((χl _ (hpos' r hr hr0)).mono fun n hn => ?_)
      show g r = (χ n (φ r) : ℂ) * g r
      rw [hn, Complex.ofReal_one, one_mul]
  have z2 : (volume : Measure (Fin 2 → ℝ)) {0} = 0 := measure_singleton _
  have z3 : (volume : Measure (Fin 3 → ℝ)) {0} = 0 := measure_singleton _
  have hs2 : ∀ r ∈ corner ℝ 2, r ≠ 0 → 0 < r 0 + r 1 := fun r hr h0 =>
    lt_of_le_of_ne (add_nonneg (hr.1 0) (hr.1 1)) fun e => h0 (by
      have e0 := hr.1 0
      have e1 := hr.1 1
      funext j; fin_cases j
      · show r 0 = 0; linarith
      · show r 1 = 0; linarith)
  have L := lim id continuous_id hpos z3 _ hd
  have L1 := lim (fun r => ![0, r 0, r 1]) (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) (fun r hr h0 => by
    simpa [σ, Fin.sum_univ_three] using hs2 r hr h0) z2 _ h1
  have L2 := lim (fun r => ![r 0, 0, r 1]) (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) (fun r hr h0 => by
    simpa [σ, Fin.sum_univ_three] using hs2 r hr h0) z2 _ h2
  have L3 := lim (fun r => ![r 0, r 1, 0]) (continuous_pi fun j => by fin_cases j <;> (dsimp; fun_prop)) (fun r hr h0 => by
    simpa [σ, Fin.sum_univ_three] using hs2 r hr h0) z2 _ h3
  -- the remainder
  obtain ⟨K, hK⟩ := cutoff_remainder hU hS hW hδ2 hC hd
  have LR : Tendsto (fun n => (∫ q in corner ℝ 3, div (Wn n) q) - ∫ q in corner ℝ 3, (χ n q : ℂ) * div W q) atTop (𝓝 0) := by
    refine squeeze_zero_norm (fun n => hK (ε n) (hε n)) ?_
    have := ((hεl.rpow_const (Or.inr hδ.le)).const_mul K)
    rwa [Real.zero_rpow hδ.ne', mul_zero] at this
  have h01 : ∀ n, ∀ r : Fin 2 → ℝ, χ n ![1 - r 0 - r 1, r 0, r 1] = 1 := fun n r => χ1 n _ (by
    have : σ ![1 - r 0 - r 1, r 0, r 1] = 1 := by simp [σ, Fin.sum_univ_three]; ring
    rw [this]; exact hε2 n)
  have F := (tendsto_const_nhds (x := ∫ r in corner ℝ 2, (W ![1 - r 0 - r 1, r 0, r 1] 0 + W ![1 - r 0 - r 1, r 0, r 1] 1 +
    W ![1 - r 0 - r 1, r 0, r 1] 2)) (f := atTop (α := ℕ))).sub L1 |>.sub L2 |>.sub L3
  have G := L.add LR
  rw [add_zero] at G
  refine tendsto_nhds_unique G (F.congr fun n => ?_)
  have k := key n
  simp only [id]
  rw [add_sub_cancel, k]
  simp only [Wn, h01, Complex.ofReal_one, one_mul]

end QOU.HyperbolicVolume.Neumann
