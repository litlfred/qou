import QOU.Transcendental.MassTheory.NZVolumeCritical
import QOU.Transcendental.MassTheory.NZVolumeCritical.ExistsNzSolutionOfInteriorMax
import QOU.MassTheory.RaLAngleStructure
import QOU.MassTheory.TetraplecticNahmQuadraticClassification

/-!
# Futer–Guéritaud Interior Volume Maximum and Unconditional `RᵃL` Bloch Non-Vanishing

Bean `qou-35a8`. `NZVolumeCritical` proves the critical-point half of Casson–Rivin: if a
maximizer of `totV` on `closedPolytope A B` lies in the open simplex `Pos`, then its
trigonometric shapes `z_j = (sin β_j / sin(α_j + β_j)) e^{i α_j}` lie strictly in the upper
half plane and solve every Neumann–Zagier gluing equation `∏_j z_j^{A_kj} (1 - z_j)^{B_kj} = 1`,
yielding a nonzero Bloch regulator (`exists_nzSolution_of_interior_max`). `RaLAngleStructure`
constructs an explicit positive angle structure on the layered triangulation `(raA a, raB a)`
of `RᵃL` for every `a ≥ 3`.

This file supplies the remaining Futer–Guéritaud / Casson–Rivin boundary-exclusion argument
and discharges the interiority hypothesis unconditionally for **every** `a ≥ 3`:

1. **General Semiflat Boundary Repulsion (`no_semiflat_at_max`)**:
   Whenever `(A, B)` admits a strictly positive angle structure `(α_in, β_in)`, along the
   inward chord `(1 - t) p + t p_in` from any boundary point `p ∈ closedPolytope A B`:
   - `Lob (t * u) / t → +∞` as `t → 0⁺` for every `u > 0` (`tendsto_atTop_lob_div`, via MVT
     on `Lob` and `-log(2 sin ξ) → +∞`),
   - any non-degenerate angle `θ ∈ (0, π)` has finite inward derivative, and
   - any flat `(0, 0, π)` tetrahedron has `tetV = 0` at `t = 0` and `tetV > 0` for `t ∈ (0, 1)`.
   Consequently, no tetrahedron at a maximizer `p` can have **exactly one** zero angle:
   every tetrahedron `j` at a maximizer satisfies the **Flat-or-Interior Dichotomy**
   `TetDichotomy (p.1 j) (p.2 j)`:
     `(0 < α_j ∧ 0 < β_j ∧ α_j + β_j < π) ∨ (α_j = π ∧ β_j = 0)`
     `  ∨ (α_j = 0 ∧ β_j = π) ∨ (α_j = 0 ∧ β_j = 0)`.
2. **Flat-Tetrahedron Exclusion on `RᵃL` (`ra_pos_of_dichotomy`)**:
   Using the symplectic-adjugate scalar identity (`glue_scalar_of_mulVec`) applied to the
   symbolic border vectors `vLast a` and `vPrev a` from
   `TetraplecticNahmQuadraticClassification`, together with the gluing rows `k = 0, 1, 2, …`,
   no `(π, 0)` or `(0, π)` corner can occur on `closedPolytope (raA a) (raB a)`, and any
   single `(0, 0)` corner propagates to force `(α, β) = (0, 0)` everywhere — which has
   `totV = 0 < totV α_in β_in`. Thus every maximizer of `totV` on `closedPolytope (raA a) (raB a)`
   lies strictly inside `Pos`!
3. **Unconditional Existence & Regulator Non-Vanishing (`raClass_unconditional_ne_zero`)**:
   For **every `a ≥ 3`**, there exists an upper-half-plane solution
   `s : NZSolution ℂ (Fin (a + 1)) (raA a) (raB a)` (`∀ j, 0 < (s.w j : ℂ).im`) whose Bloch
   class `(raB a).det • nzClass s ∈ BlochGroup ℂ` has strictly positive `regulator (nzClass s)`
   and nonzero regulator `regulator ((raB a).det • nzClass s) ≠ 0`.

-- Ref: [futer-gueritaud-angled] D. Futer, F. Guéritaud, From angled triangulations to hyperbolic structures
-- Ref: [rivin1994] I. Rivin, Ann. of Math. 139 (1994) 553-580.

Archimedean step: T3 `tetV_eq_three_lob`. The remaining 6 statement(s) of this file are one per module in the `NZVolumeInteriorMax/` chain; import `QOU.Transcendental.MassTheory.NZVolumeInteriorMax.RaClassUnconditionalNeZero` for all of them.

-/

set_option autoImplicit false

namespace QOU.Archimedean.NZVolumeInteriorMax

open Real Matrix Filter Topology Set

open QOU.Archimedean _root_.DilogReflection _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky _root_.ConstantOffOnePoint QOU.Archimedean.FiveTermProof QOU.Archimedean.BlochWignerPositive

open QOU.Archimedean.NZVolumeCritical

open QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge

open QOU.Archimedean.NeumannZagierBloch QOU.Archimedean.RaLSymplectic

open QOU.Archimedean.RaLDeterminant QOU.Archimedean.RaLAngleStructure

open QOU.Archimedean.NahmRegulator QOU.Archimedean.LeptonBundleRegulator

open QOU.Archimedean.TetraplecticNahmQuadraticClassification


noncomputable section


/-! ## 1. Logarithmic Boundary Slope of the Lobachevsky Function & Semiflat Repulsion -/


/-- Three-angle symmetry of `tetV`: `tetV a b = Λ(a) + Λ(b) + Λ(π - a - b)`. -/
theorem tetV_eq_three_lob (a b : ℝ) :
    tetV a b = Lob a + Lob b + Lob (π - a - b) := by
  unfold tetV
  rw [show π - a - b = π - (a + b) by ring, Lob_pi_sub]
  ring

/-- `tetV` vanishes at all three flat corners `(0, 0)`, `(π, 0)`, `(0, π)`. -/
theorem tetV_zero_zero : tetV 0 0 = 0 := by
  simp [tetV]


theorem tetV_pi_zero : tetV π 0 = 0 := by
  simp [tetV, Lob_pi]


theorem tetV_zero_pi : tetV 0 π = 0 := by
  simp [tetV, Lob_pi]


/-- `tetV a b > 0` on the open triangle `0 < a, 0 < b, a + b < π`. -/
theorem tetV_pos {a b : ℝ} (ha : 0 < a) (hb : 0 < b) (hab : a + b < π) :
    0 < tetV a b :=
  lob_sum_pos hb (by linarith) ha (by linarith)


/-- **Infinite inward boundary slope of `Lob` at `0⁺`:** for `u > 0`,
`Lob (t * u) / t → +∞` as `t → 0⁺`. Proved via the Mean Value Theorem on `[0, t * u]`:
`Lob (t * u) / t = u * (-log(2 sin ξ))` with `0 < ξ < t * u`, and `2 sin ξ ≤ 2 ξ < 2 t u`. -/
theorem tendsto_atTop_lob_div {u : ℝ} (hu : 0 < u) :
    Tendsto (fun t : ℝ => Lob (t * u) / t) (𝓝[>] 0) atTop := by
  rw [Filter.tendsto_atTop]
  intro B
  set δ : ℝ := min (π / (2 * u)) (Real.exp (-(max B 0 / u + 1)) / (2 * u))
  have hδ : 0 < δ := by
    refine lt_min ?_ ?_
    · positivity
    · positivity
  filter_upwards [Ioo_mem_nhdsGT hδ] with t ht
  obtain ⟨ht0, htδ⟩ := ht
  have htu_pos : 0 < t * u := mul_pos ht0 hu
  have htu_lt_pi : t * u < π := by
    have h1 : t < π / (2 * u) := lt_of_lt_of_le htδ (min_le_left _ _)
    have h2 : t * (2 * u) < π := (lt_div_iff₀ (by positivity)).mp h1
    linarith
  have htu_lt_exp : 2 * (t * u) < Real.exp (-(max B 0 / u + 1)) := by
    have h1 : t < Real.exp (-(max B 0 / u + 1)) / (2 * u) :=
      lt_of_lt_of_le htδ (min_le_right _ _)
    have h2 : t * (2 * u) < Real.exp (-(max B 0 / u + 1)) :=
      (lt_div_iff₀ (by positivity)).mp h1
    linarith
  obtain ⟨ξ, hξ_mem, hξ_eq⟩ := exists_hasDerivAt_eq_slope Lob
    (fun x : ℝ => -Real.log (2 * Real.sin x)) htu_pos
    continuous_Lob.continuousOn
    (fun x hx => hasDerivAt_Lob hx.1 (lt_trans hx.2 htu_lt_pi))
  rw [Lob_zero, sub_zero, sub_zero] at hξ_eq
  have hslope : Lob (t * u) / t = u * (-Real.log (2 * Real.sin ξ)) := by
    have hmul : Lob (t * u) = -Real.log (2 * Real.sin ξ) * (t * u) :=
      (div_eq_iff htu_pos.ne').mp hξ_eq.symm
    rw [hmul]
    field_simp [ht0.ne']
  have hsin_pos : 0 < 2 * Real.sin ξ :=
    mul_pos two_pos (Real.sin_pos_of_pos_of_lt_pi hξ_mem.1 (lt_trans hξ_mem.2 htu_lt_pi))
  have hsin_lt : 2 * Real.sin ξ < Real.exp (-(max B 0 / u + 1)) := by
    have hle : Real.sin ξ ≤ ξ := Real.sin_le hξ_mem.1.le
    linarith [hξ_mem.2]
  have hlog_lt : Real.log (2 * Real.sin ξ) < -(max B 0 / u + 1) := by
    have := Real.log_lt_log hsin_pos hsin_lt
    rwa [Real.log_exp] at this
  have hB : B ≤ max B 0 := le_max_left B 0
  rw [hslope]
  have : max B 0 / u + 1 < -Real.log (2 * Real.sin ξ) := by linarith
  have hm : u * (max B 0 / u + 1) < u * (-Real.log (2 * Real.sin ξ)) :=
    mul_lt_mul_of_pos_left this hu
  have he : u * (max B 0 / u + 1) = max B 0 + u := by field_simp [hu.ne']
  linarith


/-- Finite right-hand difference-quotient limit of `Lob` at any interior angle `θ ∈ (0, π)`. -/
theorem tendsto_lob_chord_div {θ θ' : ℝ} (h0 : 0 < θ) (hπ : θ < π) :
    Tendsto (fun t : ℝ => (Lob ((1 - t) * θ + t * θ') - Lob θ) / t) (𝓝[>] 0)
      (𝓝 ((θ' - θ) * (-Real.log (2 * Real.sin θ)))) := by
  have hin : HasDerivAt (fun t : ℝ => θ + t * (θ' - θ)) (θ' - θ) 0 := by
    simpa using ((hasDerivAt_id (0 : ℝ)).mul_const (θ' - θ)).const_add θ
  have hd : HasDerivAt (Lob ∘ fun t : ℝ => θ + t * (θ' - θ))
      (-Real.log (2 * Real.sin θ) * (θ' - θ)) 0 :=
    HasDerivAt.comp_of_eq 0 (hasDerivAt_Lob h0 hπ) hin (by simp)
  have hsl := hd.tendsto_slope_zero_right
  have heq : (fun t : ℝ => (Lob ((1 - t) * θ + t * θ') - Lob θ) / t) =
      (fun t : ℝ => t⁻¹ • ((Lob ∘ fun s => θ + s * (θ' - θ)) (0 + t) -
        (Lob ∘ fun s => θ + s * (θ' - θ)) 0)) := by
    funext t
    simp only [Function.comp_apply, smul_eq_mul, zero_add, zero_mul, add_zero]
    rw [show (1 - t) * θ + t * θ' = θ + t * (θ' - θ) by ring, div_eq_inv_mul]
  rw [heq, show (θ' - θ) * (-Real.log (2 * Real.sin θ)) =
      -Real.log (2 * Real.sin θ) * (θ' - θ) by ring]
  exact hsl


/-- The Flat-or-Interior Dichotomy for a single tetrahedron `(a, b)`: either strictly
interior `(0 < a, 0 < b, a + b < π)`, or one of the three flat corners `(π, 0)`, `(0, π)`,
`(0, 0)`. -/
def TetDichotomy (a b : ℝ) : Prop :=
  (0 < a ∧ 0 < b ∧ a + b < π) ∨
    (a = π ∧ b = 0) ∨ (a = 0 ∧ b = π) ∨ (a = 0 ∧ b = 0)


/-- If `(a, b)` lies in the closed triangle `0 ≤ a, 0 ≤ b, a + b ≤ π` and violates
`TetDichotomy a b`, then along any chord to `(a', b')` in the open triangle
`0 < a', 0 < b', a' + b' < π`, the difference quotient of `tetV` diverges to `+∞` as `t → 0⁺`. -/
theorem tendsto_atTop_tetV_semiflat {a b a' b' : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b ≤ π) (hnot : ¬ TetDichotomy a b)
    (ha' : 0 < a') (hb' : 0 < b') (hab' : a' + b' < π) :
    Tendsto (fun t : ℝ =>
      (tetV ((1 - t) * a + t * a') ((1 - t) * b + t * b') - tetV a b) / t)
      (𝓝[>] 0) atTop := by
  set c : ℝ := π - a - b
  set c' : ℝ := π - a' - b'
  have hc : 0 ≤ c := by linarith
  have hc' : 0 < c' := by linarith
  have hsum : a + b + c = π := by ring
  have hRewrite : ∀ t : ℝ,
      (tetV ((1 - t) * a + t * a') ((1 - t) * b + t * b') - tetV a b) / t =
        (Lob ((1 - t) * a + t * a') - Lob a) / t +
        (Lob ((1 - t) * b + t * b') - Lob b) / t +
        (Lob ((1 - t) * c + t * c') - Lob c) / t := by
    intro t
    rw [tetV_eq_three_lob, tetV_eq_three_lob]
    have hc_t : π - ((1 - t) * a + t * a') - ((1 - t) * b + t * b') =
        (1 - t) * c + t * c' := by
      simp only [c, c']; ring
    rw [hc_t]
    ring
  simp_rw [hRewrite]
  -- Violating `TetDichotomy` on `0 ≤ a, b, c` with `a + b + c = π` leaves three semiflat cases:
  -- exactly one of `a, b, c` is `0`, and the other two lie strictly in `(0, π)`.
  rcases eq_or_lt_of_le ha with rfl | ha_pos
  · have hb_pos : 0 < b := by
      rcases eq_or_lt_of_le hb with rfl | h
      · exact absurd (Or.inr (Or.inr (Or.inr ⟨rfl, rfl⟩))) hnot
      · exact h
    have hb_lt : b < π := by
      rcases eq_or_lt_of_le (by linarith : b ≤ π) with rfl | h
      · exact absurd (Or.inr (Or.inr (Or.inl ⟨rfl, rfl⟩))) hnot
      · exact h
    have hc_pos : 0 < c := by linarith
    have hc_lt : c < π := by linarith
    have h1 : Tendsto (fun t : ℝ => (Lob ((1 - t) * 0 + t * a') - Lob 0) / t)
        (𝓝[>] 0) atTop := by
      simpa using tendsto_atTop_lob_div ha'
    have h2 := tendsto_lob_chord_div (θ' := b') hb_pos hb_lt
    have h3 := tendsto_lob_chord_div (θ' := c') hc_pos hc_lt
    exact (h1.atTop_add h2).atTop_add h3
  · rcases eq_or_lt_of_le hb with rfl | hb_pos
    · have ha_lt : a < π := by
        rcases eq_or_lt_of_le (by linarith : a ≤ π) with rfl | h
        · exact absurd (Or.inr (Or.inl ⟨rfl, rfl⟩)) hnot
        · exact h
      have hc_pos : 0 < c := by linarith
      have hc_lt : c < π := by linarith
      have h1 := tendsto_lob_chord_div (θ' := a') ha_pos ha_lt
      have h2 : Tendsto (fun t : ℝ => (Lob ((1 - t) * 0 + t * b') - Lob 0) / t)
          (𝓝[>] 0) atTop := by
        simpa using tendsto_atTop_lob_div hb'
      have h3 := tendsto_lob_chord_div (θ' := c') hc_pos hc_lt
      exact (h1.add_atTop h2).atTop_add h3
    · have hc_eq : c = 0 := by
        rcases eq_or_lt_of_le hc with h | h
        · exact h.symm
        · exact absurd (Or.inl ⟨ha_pos, hb_pos, by linarith⟩) hnot
      have ha_lt : a < π := by linarith
      have hb_lt : b < π := by linarith
      have h1 := tendsto_lob_chord_div (θ' := a') ha_pos ha_lt
      have h2 := tendsto_lob_chord_div (θ' := b') hb_pos hb_lt
      have h3 : Tendsto (fun t : ℝ => (Lob ((1 - t) * c + t * c') - Lob c) / t)
          (𝓝[>] 0) atTop := by
        rw [hc_eq]
        simpa using tendsto_atTop_lob_div hc'
      exact (h1.add h2).add_atTop h3


/-- For any tetrahedron `(a, b)` in the closed triangle and `(a', b')` in the open triangle,
the chord difference quotient of `tetV` is eventually bounded below as `t → 0⁺`. -/
theorem eventually_bddBelow_tetV_chord {a b a' b' : ℝ}
    (ha : 0 ≤ a) (hb : 0 ≤ b) (hab : a + b ≤ π)
    (ha' : 0 < a') (hb' : 0 < b') (hab' : a' + b' < π) :
    ∃ M : ℝ, ∀ᶠ t in 𝓝[>] (0 : ℝ),
      M ≤ (tetV ((1 - t) * a + t * a') ((1 - t) * b + t * b') - tetV a b) / t := by
  by_cases hD : TetDichotomy a b
  · rcases hD with ⟨ha0, hb0, habπ⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    · set c := π - a - b
      set c' := π - a' - b'
      set L : ℝ := (a' - a) * (-Real.log (2 * Real.sin a)) +
        (b' - b) * (-Real.log (2 * Real.sin b)) +
        (c' - c) * (-Real.log (2 * Real.sin c))
      have hlim : Tendsto (fun t : ℝ =>
          (Lob ((1 - t) * a + t * a') - Lob a) / t +
          (Lob ((1 - t) * b + t * b') - Lob b) / t +
          (Lob ((1 - t) * c + t * c') - Lob c) / t) (𝓝[>] 0) (𝓝 L) :=
        ((tendsto_lob_chord_div (θ' := a') ha0 (by linarith)).add
          (tendsto_lob_chord_div (θ' := b') hb0 (by linarith))).add
          (tendsto_lob_chord_div (θ := c) (θ' := c') (by linarith) (by linarith))
      refine ⟨L - 1, ?_⟩
      have hltL : L - 1 < L := by linarith
      filter_upwards [hlim.eventually (Ioi_mem_nhds hltL)] with t ht
      have hEq : (tetV ((1 - t) * a + t * a') ((1 - t) * b + t * b') - tetV a b) / t =
          (Lob ((1 - t) * a + t * a') - Lob a) / t +
          (Lob ((1 - t) * b + t * b') - Lob b) / t +
          (Lob ((1 - t) * c + t * c') - Lob c) / t := by
        rw [tetV_eq_three_lob, tetV_eq_three_lob]
        have hc_t : π - ((1 - t) * a + t * a') - ((1 - t) * b + t * b') =
            (1 - t) * c + t * c' := by simp only [c, c']; ring
        rw [hc_t]; ring
      rw [hEq]
      exact le_of_lt ht
    · refine ⟨0, ?_⟩
      filter_upwards [Ioo_mem_nhdsGT zero_lt_one] with t ht
      rw [tetV_pi_zero, sub_zero]
      have hp : 0 < tetV ((1 - t) * π + t * a') ((1 - t) * 0 + t * b') :=
        tetV_pos (by nlinarith [pi_pos, ht.1, ht.2]) (by nlinarith [ht.1])
          (by nlinarith [ht.1, ht.2])
      exact div_nonneg hp.le ht.1.le
    · refine ⟨0, ?_⟩
      filter_upwards [Ioo_mem_nhdsGT zero_lt_one] with t ht
      rw [tetV_zero_pi, sub_zero]
      have hp : 0 < tetV ((1 - t) * 0 + t * a') ((1 - t) * π + t * b') :=
        tetV_pos (by nlinarith [ht.1]) (by nlinarith [pi_pos, ht.1, ht.2])
          (by nlinarith [ht.1, ht.2])
      exact div_nonneg hp.le ht.1.le
    · refine ⟨0, ?_⟩
      filter_upwards [Ioo_mem_nhdsGT zero_lt_one] with t ht
      rw [tetV_zero_zero, sub_zero]
      have hp : 0 < tetV ((1 - t) * 0 + t * a') ((1 - t) * 0 + t * b') :=
        tetV_pos (by nlinarith [ht.1]) (by nlinarith [ht.1])
          (by nlinarith [pi_pos, ht.1, ht.2])
      exact div_nonneg hp.le ht.1.le
  · refine ⟨0, ?_⟩
    exact (tendsto_atTop_tetV_semiflat ha hb hab hD ha' hb' hab').eventually_ge_atTop 0


/-- Convexity of `closedPolytope A B` along any segment `[0, 1]`. -/
theorem chord_mem_closedPolytope {ι : Type*} [Fintype ι] [DecidableEq ι] {A B : Module.End ℤ (ι → ℤ)}
    {p q : (ι → ℝ) × (ι → ℝ)} (hp : p ∈ closedPolytope A B) (hq : q ∈ closedPolytope A B)
    {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    ((fun j => (1 - t) * p.1 j + t * q.1 j),
     (fun j => (1 - t) * p.2 j + t * q.2 j)) ∈ closedPolytope A B := by
  refine ⟨fun j => ?_, fun k => ?_⟩
  · obtain ⟨pa, pb, pab⟩ := hp.1 j
    obtain ⟨qa, qb, qab⟩ := hq.1 j
    refine ⟨by nlinarith, by nlinarith, by nlinarith⟩
  · have hk : ∑ j, ((ent A k j : ℝ) * ((1 - t) * p.1 j + t * q.1 j) -
        (ent B k j : ℝ) * ((1 - t) * p.2 j + t * q.2 j)) =
      (1 - t) * (∑ j, ((ent A k j : ℝ) * p.1 j - (ent B k j : ℝ) * p.2 j)) +
        t * (∑ j, ((ent A k j : ℝ) * q.1 j - (ent B k j : ℝ) * q.2 j)) := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [hk, hp.2 k, hq.2 k]; ring


/-- **Futer–Guéritaud / Casson–Rivin Semiflat Boundary-Repulsion Theorem.**
Whenever `(A, B)` admits a strictly positive angle structure `(α_in, β_in)`, every maximizer
`p ∈ closedPolytope A B` of `totV` satisfies `TetDichotomy (p.1 j) (p.2 j)` for every
tetrahedron `j` (no tetrahedron can have a single zero angle). -/
theorem no_semiflat_at_max {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A B : Module.End ℤ (ι → ℤ)} {α_in β_in : ι → ℝ}
    (hpos_in : Pos α_in β_in) (hglue_in : Glue A B α_in β_in)
    {p : (ι → ℝ) × (ι → ℝ)} (hp : p ∈ closedPolytope A B)
    (hmax : IsMaxOn (fun q => totV q.1 q.2) (closedPolytope A B) p) (j₀ : ι) :
    TetDichotomy (p.1 j₀) (p.2 j₀) := by
  by_contra hnot
  have hq_mem : (α_in, β_in) ∈ closedPolytope A B :=
    ⟨fun j => ⟨(hpos_in j).1.le, (hpos_in j).2.1.le, (hpos_in j).2.2.le⟩, hglue_in⟩
  let Q : ι → ℝ → ℝ := fun j t =>
    (tetV ((1 - t) * p.1 j + t * α_in j) ((1 - t) * p.2 j + t * β_in j) -
      tetV (p.1 j) (p.2 j)) / t
  have hlow : ∀ j : ι, ∃ M : ℝ, ∀ᶠ t in 𝓝[>] (0 : ℝ), M ≤ Q j t := fun j =>
    eventually_bddBelow_tetV_chord (hp.1 j).1 (hp.1 j).2.1 (hp.1 j).2.2
      (hpos_in j).1 (hpos_in j).2.1 (hpos_in j).2.2
  choose M hM using hlow
  have hev_rest : ∀ᶠ t in 𝓝[>] (0 : ℝ),
      ∑ j ∈ Finset.univ.erase j₀, M j ≤ ∑ j ∈ Finset.univ.erase j₀, Q j t := by
    have hall : ∀ᶠ t in 𝓝[>] (0 : ℝ), ∀ j ∈ Finset.univ.erase j₀, M j ≤ Q j t :=
      Filter.eventually_all_finset (Finset.univ.erase j₀) |>.2 fun j _ => hM j
    exact hall.mono fun t ht => Finset.sum_le_sum ht
  have hatTop : Tendsto (Q j₀) (𝓝[>] (0 : ℝ)) atTop :=
    tendsto_atTop_tetV_semiflat (hp.1 j₀).1 (hp.1 j₀).2.1 (hp.1 j₀).2.2 hnot
      (hpos_in j₀).1 (hpos_in j₀).2.1 (hpos_in j₀).2.2
  set Bsum : ℝ := ∑ j ∈ Finset.univ.erase j₀, M j
  have hev_pos : ∀ᶠ t in 𝓝[>] (0 : ℝ),
      0 < t ∧ t < 1 ∧ 0 < ∑ j : ι, Q j t := by
    filter_upwards [Ioo_mem_nhdsGT zero_lt_one, hev_rest,
      hatTop.eventually_gt_atTop (-Bsum + 1)] with t ht1 ht2 ht3
    refine ⟨ht1.1, ht1.2, ?_⟩
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ j₀)]
    have hgt : -Bsum + 1 < Q j₀ t := ht3
    linarith
  obtain ⟨t, ht0, ht1, hQpos⟩ := hev_pos.exists
  have hsum_eq : ∑ j : ι, Q j t =
      (totV (fun j => (1 - t) * p.1 j + t * α_in j)
            (fun j => (1 - t) * p.2 j + t * β_in j) - totV p.1 p.2) / t := by
    simp only [Q, totV, ← Finset.sum_div, Finset.sum_sub_distrib]
  rw [hsum_eq] at hQpos
  have hdiff_pos : 0 < totV (fun j => (1 - t) * p.1 j + t * α_in j)
      (fun j => (1 - t) * p.2 j + t * β_in j) - totV p.1 p.2 :=
    (div_pos_iff_of_pos_right ht0).mp hQpos
  have hle := isMaxOn_iff.1 hmax _ (chord_mem_closedPolytope hp hq_mem ht0.le ht1.le)
  linarith


/-- Any maximizer on `closedPolytope A B` has strictly positive total volume whenever a
strictly positive angle structure exists and `[Nonempty ι]`. -/
theorem totV_pos_of_isMaxOn {ι : Type*} [Fintype ι] [DecidableEq ι] [Nonempty ι]
    {A B : Module.End ℤ (ι → ℤ)} {α_in β_in : ι → ℝ}
    (hpos_in : Pos α_in β_in) (hglue_in : Glue A B α_in β_in)
    {p : (ι → ℝ) × (ι → ℝ)}
    (hmax : IsMaxOn (fun q => totV q.1 q.2) (closedPolytope A B) p) :
    0 < totV p.1 p.2 := by
  have hmem : (α_in, β_in) ∈ closedPolytope A B :=
    ⟨fun j => ⟨(hpos_in j).1.le, (hpos_in j).2.1.le, (hpos_in j).2.2.le⟩, hglue_in⟩
  have hpos : 0 < totV α_in β_in :=
    Finset.sum_pos (fun j _ => tetV_pos (hpos_in j).1 (hpos_in j).2.1 (hpos_in j).2.2)
      Finset.univ_nonempty
  exact lt_of_lt_of_le hpos (isMaxOn_iff.1 hmax (α_in, β_in) hmem)


/-! ## 2. Symplectic-Adjugate Scalar Identity & Flat-Corner Exclusion on `RᵃL` (`a ≥ 3`) -/


/-- Adjugate combination of `Glue A B α β`: for every `i`,
`det B * β i = ∑_j (adj B · A)_{i j} * α j`. -/
theorem glue_adjugate {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A B : Matrix ι ι ℤ} {α β : ι → ℝ} (hg : Glue (toLin' A) (toLin' B) α β) (i : ι) :
    (B.det : ℝ) * β i = ∑ j, ((B.adjugate * A) i j : ℝ) * α j := by
  have h0 : ∑ k, (B.adjugate i k : ℝ) *
      ∑ j, ((A k j : ℝ) * α j - (B k j : ℝ) * β j) = 0 :=
    Finset.sum_eq_zero fun k _ => by
      have hk := hg k
      simp only [← toMatrix'_apply_eq_ent, LinearMap.toMatrix'_toLin'] at hk
      rw [hk, mul_zero]
  have hCB : ∀ j : ι, ((B.adjugate * B) i j : ℝ) = if i = j then (B.det : ℝ) else 0 := by
    intro j
    have hij := congrArg (fun M => M i j) (adjugate_mul B)
    simp only [Matrix.smul_apply, Matrix.one_apply, smul_eq_mul] at hij
    rw [hij]
    split_ifs <;> simp
  have hexp : ∑ k, (B.adjugate i k : ℝ) *
      ∑ j, ((A k j : ℝ) * α j - (B k j : ℝ) * β j) =
      (∑ j, ((B.adjugate * A) i j : ℝ) * α j) -
        (∑ j, ((B.adjugate * B) i j : ℝ) * β j) := by
    simp only [Matrix.mul_apply, Int.cast_sum, Int.cast_mul, Finset.mul_sum, mul_sub,
      Finset.sum_sub_distrib, Finset.sum_mul, mul_assoc]
    congr 1 <;> exact Finset.sum_comm
  rw [hexp] at h0
  have hBsum : ∑ j, ((B.adjugate * B) i j : ℝ) * β j = (B.det : ℝ) * β i := by
    simp [hCB]
  linarith


/-- **Symplectic-Adjugate Column-to-Row Scalar Identity.** If `(A * Bᵀ).IsSymm`, `det B ≠ 0`,
and an integer column vector `v` satisfies `B *ᵥ v = d • col_i(A)`, then on every angle
assignment satisfying `Glue A B α β` we have `(d : ℝ) * β i = ∑_j (v j : ℝ) * α j`. -/
theorem glue_scalar_of_mulVec {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A B : Matrix ι ι ℤ} (hS : (A * Bᵀ).IsSymm) (hd : B.det ≠ 0)
    {v : ι → ℤ} {d : ℤ} {i : ι} (hv : B.mulVec v = d • (fun k => A k i))
    {α β : ι → ℝ} (hg : Glue (toLin' A) (toLin' B) α β) :
    (d : ℝ) * β i = ∑ j, (v j : ℝ) * α j := by
  have hadj : B.adjugate.mulVec (B.mulVec v) = B.adjugate.mulVec (d • (fun k => A k i)) :=
    congrArg B.adjugate.mulVec hv
  rw [mulVec_mulVec, adjugate_mul, smul_mulVec, one_mulVec, mulVec_smul] at hadj
  have hSymm := NeumannZagierBloch.adjugate_mul_isSymm hS hd
  have hEntry : ∀ j : ι, B.det * v j = d * (B.adjugate * A) i j := by
    intro j
    have hj := congrArg (fun w => w j) hadj
    simp only [Pi.smul_apply, smul_eq_mul, mulVec, dotProduct] at hj
    have hji : ∑ k, B.adjugate j k * A k i = (B.adjugate * A) j i := rfl
    rw [hji, hSymm.apply i j] at hj
    exact hj
  have hga := glue_adjugate hg i
  have hdR : (B.det : ℝ) ≠ 0 := by exact_mod_cast hd
  apply mul_left_cancel₀ hdR
  calc (B.det : ℝ) * ((d : ℝ) * β i)
      = (d : ℝ) * ((B.det : ℝ) * β i) := by ring
    _ = (d : ℝ) * ∑ j, ((B.adjugate * A) i j : ℝ) * α j := by rw [hga]
    _ = ∑ j, (((d * (B.adjugate * A) i j : ℤ) : ℝ) * α j) := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_
          push_cast; ring
    _ = ∑ j, (((B.det * v j : ℤ) : ℝ) * α j) := by
          refine Finset.sum_congr rfl fun j _ => by rw [hEntry j]
    _ = (B.det : ℝ) * ∑ j, (v j : ℝ) * α j := by
          rw [Finset.mul_sum]
          refine Finset.sum_congr rfl fun j _ => ?_
          push_cast; ring


/-- Real-valued version of `RaLSymplectic.sum_iz_mul`. -/
theorem sum_iz_mul_real (a : ℕ) (p : ℤ) (h0 : 0 ≤ p) (h1 : p ≤ a)
    (f : Fin (a + 1) → ℝ) :
    ∑ j : Fin (a + 1), (iz ((j : ℕ) - p) : ℝ) * f j = f ⟨p.toNat, by omega⟩ := by
  rw [Finset.sum_eq_single ⟨p.toNat, by omega⟩]
  · simp [iz, Int.toNat_of_nonneg h0]
  · intro j _ hj
    have : ((j : ℕ) : ℤ) - p ≠ 0 := by
      intro h; apply hj; ext; simp; omega
    simp [iz, this]
  · simp



/-- Regulator formula and positivity for the explicit `R³L` quartic Nahm class at any
upper-half-plane root `s` with `0 < (r3lX s).im`. -/
theorem regulator_r3lClass_pos {s : ℂ}
    (hs : s ^ 4 - 4 * s ^ 3 + 9 * s ^ 2 - 9 * s + 4 = 0)
    (hims : 0 < s.im) (himx : 0 < (r3lX s).im) :
    regulator (nahmClass (r3lSolution hs)) = 2 * blochD (r3lX s) + 2 * blochD s ∧
      0 < regulator (nahmClass (r3lSolution hs)) := by
  have heq : regulator (nahmClass (r3lSolution hs)) = 2 * blochD (r3lX s) + 2 * blochD s := by
    rw [regulator_nahmClass, Fin.sum_univ_four]
    simp only [r3lSolution, LeptonBundleNahm.mkU, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, Matrix.cons_val_three, Matrix.head_cons, Matrix.tail_cons]
    ring
  refine ⟨heq, ?_⟩
  rw [heq]
  have := blochD_pos hims
  have := blochD_pos himx
  linarith



end

end QOU.Archimedean.NZVolumeInteriorMax
