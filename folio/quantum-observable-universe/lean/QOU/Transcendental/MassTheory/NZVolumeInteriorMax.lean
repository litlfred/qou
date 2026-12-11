import QOU.Transcendental.MassTheory.NZVolumeCritical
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
theorem chord_mem_closedPolytope {ι : Type*} [Fintype ι] {A B : Matrix ι ι ℤ}
    {p q : (ι → ℝ) × (ι → ℝ)} (hp : p ∈ closedPolytope A B) (hq : q ∈ closedPolytope A B)
    {t : ℝ} (ht0 : 0 ≤ t) (ht1 : t ≤ 1) :
    ((fun j => (1 - t) * p.1 j + t * q.1 j),
     (fun j => (1 - t) * p.2 j + t * q.2 j)) ∈ closedPolytope A B := by
  refine ⟨fun j => ?_, fun k => ?_⟩
  · obtain ⟨pa, pb, pab⟩ := hp.1 j
    obtain ⟨qa, qb, qab⟩ := hq.1 j
    refine ⟨by nlinarith, by nlinarith, by nlinarith⟩
  · have hk : ∑ j, ((A k j : ℝ) * ((1 - t) * p.1 j + t * q.1 j) -
        (B k j : ℝ) * ((1 - t) * p.2 j + t * q.2 j)) =
      (1 - t) * (∑ j, ((A k j : ℝ) * p.1 j - (B k j : ℝ) * p.2 j)) +
        t * (∑ j, ((A k j : ℝ) * q.1 j - (B k j : ℝ) * q.2 j)) := by
      rw [Finset.mul_sum, Finset.mul_sum, ← Finset.sum_add_distrib]
      exact Finset.sum_congr rfl fun j _ => by ring
    rw [hk, hp.2 k, hq.2 k]; ring

/-- **Futer–Guéritaud / Casson–Rivin Semiflat Boundary-Repulsion Theorem.**
Whenever `(A, B)` admits a strictly positive angle structure `(α_in, β_in)`, every maximizer
`p ∈ closedPolytope A B` of `totV` satisfies `TetDichotomy (p.1 j) (p.2 j)` for every
tetrahedron `j` (no tetrahedron can have a single zero angle). -/
theorem no_semiflat_at_max {ι : Type*} [Fintype ι] [DecidableEq ι]
    {A B : Matrix ι ι ℤ} {α_in β_in : ι → ℝ}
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
theorem totV_pos_of_isMaxOn {ι : Type*} [Fintype ι] [Nonempty ι]
    {A B : Matrix ι ι ℤ} {α_in β_in : ι → ℝ}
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
    {A B : Matrix ι ι ℤ} {α β : ι → ℝ} (hg : Glue A B α β) (i : ι) :
    (B.det : ℝ) * β i = ∑ j, ((B.adjugate * A) i j : ℝ) * α j := by
  have h0 : ∑ k, (B.adjugate i k : ℝ) *
      ∑ j, ((A k j : ℝ) * α j - (B k j : ℝ) * β j) = 0 :=
    Finset.sum_eq_zero fun k _ => by rw [hg k, mul_zero]
  have hCB : ∀ j : ι, ((B.adjugate * B) i j : ℝ) = if i = j then (B.det : ℝ) else 0 := by
    intro j
    have hij := congrArg (fun M => M i j) (adjugate_mul B)
    simp only [smul_apply, one_apply, smul_eq_mul] at hij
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
    {α β : ι → ℝ} (hg : Glue A B α β) :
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
private theorem sum_iz_mul_real (a : ℕ) (p : ℤ) (h0 : 0 ≤ p) (h1 : p ≤ a)
    (f : Fin (a + 1) → ℝ) :
    ∑ j : Fin (a + 1), (iz ((j : ℕ) - p) : ℝ) * f j = f ⟨p.toNat, by omega⟩ := by
  rw [Finset.sum_eq_single ⟨p.toNat, by omega⟩]
  · simp [iz, Int.toNat_of_nonneg h0]
  · intro j _ hj
    have : ((j : ℕ) : ℤ) - p ≠ 0 := by
      intro h; apply hj; ext; simp; omega
    simp [iz, this]
  · simp

/-- Explicit scalar forms of the gluing rows `k = 0, 1, 2` and `3 ≤ k ≤ a` of `RᵃL`. -/
theorem ra_glue_rows {a : ℕ} (h3 : 3 ≤ a) {α β : Fin (a + 1) → ℝ}
    (hg : Glue (raA a) (raB a) α β) :
    ((α ⟨0, by omega⟩ + β ⟨0, by omega⟩) + α ⟨a, by omega⟩ =
        (α ⟨a - 1, by omega⟩ + β ⟨a - 1, by omega⟩) + β ⟨a, by omega⟩) ∧
    (2 * β ⟨a - 1, by omega⟩ + 2 * β ⟨a, by omega⟩ =
        (α ⟨0, by omega⟩ + β ⟨0, by omega⟩) +
          (α ⟨a - 2, by omega⟩ + β ⟨a - 2, by omega⟩)) ∧
    (2 * β ⟨0, by omega⟩ =
        (α ⟨1, by omega⟩ + β ⟨1, by omega⟩) +
          (α ⟨a, by omega⟩ + β ⟨a, by omega⟩)) ∧
    (∀ (m : ℕ) (_ : 1 ≤ m) (_ : m ≤ a - 2),
      2 * β ⟨m, by omega⟩ =
        (α ⟨m - 1, by omega⟩ + β ⟨m - 1, by omega⟩) +
          (α ⟨m + 1, by omega⟩ + β ⟨m + 1, by omega⟩)) := by
  have h2 : 2 ≤ a := by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- Row `k = 0`
    have h0 := hg ⟨0, by omega⟩
    simp only [Finset.sum_sub_distrib, raA_apply h2, raB_apply h2, rowA, rowB, reduceIte] at h0
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at h0
    have e0 : ((0 : ℤ)).toNat = 0 := rfl
    have ea1 : ((a : ℤ) - 1).toNat = a - 1 := by omega
    have ea : ((a : ℤ)).toNat = a := by omega
    simp only [e0, ea1, ea] at h0
    linarith
  · -- Row `k = 1`
    have h1 := hg ⟨1, by omega⟩
    simp only [Finset.sum_sub_distrib, raA_apply h2, raB_apply h2, rowA, rowB,
      Nat.one_ne_zero, reduceIte] at h1
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at h1
    have e0 : ((0 : ℤ)).toNat = 0 := rfl
    have ea2 : ((a : ℤ) - 2).toNat = a - 2 := by omega
    have ea1 : ((a : ℤ) - 1).toNat = a - 1 := by omega
    have ea : ((a : ℤ)).toNat = a := by omega
    simp only [e0, ea2, ea1, ea] at h1
    linarith
  · -- Row `k = 2`
    have h2r := hg ⟨2, by omega⟩
    simp only [Finset.sum_sub_distrib, raA_apply h2, raB_apply h2, rowA, rowB,
      OfNat.ofNat_ne_zero, Nat.reduceEqDiff, reduceIte] at h2r
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at h2r
    have e0 : ((0 : ℤ)).toNat = 0 := rfl
    have e1 : ((1 : ℤ)).toNat = 1 := rfl
    have ea : ((a : ℤ)).toNat = a := by omega
    simp only [e0, e1, ea] at h2r
    linarith
  · -- Row `k = m + 2` (`1 ≤ m ≤ a - 2`)
    intro m hm1 hma
    have hm := hg ⟨m + 2, by omega⟩
    have hk0 : m + 2 ≠ 0 := by omega
    have hk1 : m + 2 ≠ 1 := by omega
    have hk2 : m + 2 ≠ 2 := by omega
    simp only [Finset.sum_sub_distrib, raA_apply h2, raB_apply h2, rowA, rowB,
      hk0, hk1, hk2, reduceIte] at hm
    simp (disch := omega) only [Int.cast_add, Int.cast_sub, Int.cast_neg, Int.cast_mul,
      Int.cast_ofNat, add_mul, sub_mul, neg_mul, mul_assoc, Finset.sum_add_distrib,
      Finset.sum_sub_distrib, Finset.sum_neg_distrib, ← Finset.mul_sum,
      sum_iz_mul_real a] at hm
    have em1 : (((m + 2 : ℕ) : ℤ) - 3).toNat = m - 1 := by omega
    have em0 : (((m + 2 : ℕ) : ℤ) - 2).toNat = m := by omega
    have emp : (((m + 2 : ℕ) : ℤ) - 1).toNat = m + 1 := by omega
    simp only [em1, em0, emp] at hm
    linarith

/-- Scalar equations for `β_{a-1}`, `β_a`, and `β_{a-1} + β_a` in terms of `α` on `RᵃL`. -/
theorem ra_beta_border_formulas {a : ℕ} (h3 : 3 ≤ a) {α β : Fin (a + 1) → ℝ}
    (hg : Glue (raA a) (raB a) α β) :
    (((a : ℝ) - 2) * β ⟨a, Nat.lt_succ_self a⟩ =
        ∑ j : Fin (a + 1), (vLast a j : ℝ) * α j) ∧
    (((a : ℝ) - 2) * β ⟨a - 1, by omega⟩ =
        ∑ j : Fin (a + 1), (vPrev a j : ℝ) * α j) ∧
    (β ⟨a - 1, by omega⟩ + β ⟨a, Nat.lt_succ_self a⟩ =
        ∑ j : Fin (a + 1), (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j) := by
  have hLast : (((a : ℤ) - 2 : ℤ) : ℝ) * β ⟨a, Nat.lt_succ_self a⟩ =
      ∑ j, (vLast a j : ℝ) * α j :=
    glue_scalar_of_mulVec (ra_isSymm_all h3) (raB_det_ne_zero h3) (raB_mulVec_vLast h3) hg
  have hPrev : (((a : ℤ) - 2 : ℤ) : ℝ) * β ⟨a - 1, by omega⟩ =
      ∑ j, (vPrev a j : ℝ) * α j :=
    glue_scalar_of_mulVec (ra_isSymm_all h3) (raB_det_ne_zero h3) (raB_mulVec_vPrev h3) hg
  push_cast at hLast hPrev
  refine ⟨hLast, hPrev, ?_⟩
  have ha2 : (0 : ℝ) < (a : ℝ) - 2 := by
    have : (3 : ℝ) ≤ (a : ℝ) := by exact_mod_cast h3
    linarith
  apply mul_left_cancel₀ ha2.ne'
  rw [mul_add, hPrev, hLast, ← Finset.sum_add_distrib, Finset.mul_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  have hj := j.isLt
  by_cases hja : (j : ℕ) = a
  · have hjaZ : ((j : ℕ) : ℤ) = (a : ℤ) := by exact_mod_cast hja
    have hnlt : ¬ (j : ℕ) < a - 1 := by omega
    simp only [vPrev, vPrevFn, vLast, vLastFn, hjaZ, if_true, hnlt, if_false]
    push_cast; ring
  · by_cases hja1 : (j : ℕ) = a - 1
    · have hjaZ : ((j : ℕ) : ℤ) ≠ (a : ℤ) := by exact_mod_cast hja
      have hja1Z : ((j : ℕ) : ℤ) = (a : ℤ) - 1 := by omega
      have hnlt : ¬ (j : ℕ) < a - 1 := by omega
      simp only [vPrev, vPrevFn, vLast, vLastFn]
      rw [if_neg hjaZ, if_pos hja1Z, if_neg hjaZ, if_neg hnlt, hja1Z]
      push_cast; ring
    · have hjaZ : ((j : ℕ) : ℤ) ≠ (a : ℤ) := by exact_mod_cast hja
      have hja1Z : ((j : ℕ) : ℤ) ≠ (a : ℤ) - 1 := by omega
      have hlt : (j : ℕ) < a - 1 := by omega
      simp only [vPrev, vPrevFn, vLast, vLastFn, hjaZ, hja1Z, hlt, if_true, if_false]
      push_cast; ring

/-- **Flat-Corner Exclusion on `RᵃL` (`a ≥ 3`).** Any point `p ∈ closedPolytope (raA a) (raB a)`
that satisfies `TetDichotomy (p.1 j) (p.2 j)` for every `j` and is not identically `(0, 0)`
lies strictly in the open polytope `Pos p.1 p.2`. -/
theorem ra_pos_of_dichotomy {a : ℕ} (h3 : 3 ≤ a)
    {p : (Fin (a + 1) → ℝ) × (Fin (a + 1) → ℝ)}
    (hp : p ∈ closedPolytope (raA a) (raB a))
    (hD : ∀ j, TetDichotomy (p.1 j) (p.2 j))
    (hne : ¬ ∀ j, p.1 j = 0 ∧ p.2 j = 0) :
    Pos p.1 p.2 := by
  set α := p.1
  set β := p.2
  obtain ⟨hR0, hR1, hR2, hRm⟩ := ra_glue_rows h3 hp.2
  obtain ⟨hBLast, hBPrev, hBSum⟩ := ra_beta_border_formulas h3 hp.2
  let i0 : Fin (a + 1) := ⟨0, by omega⟩
  let i1 : Fin (a + 1) := ⟨1, by omega⟩
  let ia2 : Fin (a + 1) := ⟨a - 2, by omega⟩
  let ia1 : Fin (a + 1) := ⟨a - 1, by omega⟩
  let ia : Fin (a + 1) := ⟨a, Nat.lt_succ_self a⟩
  have hB_le_pi : β ia1 + β ia ≤ π := by
    have hs0 : α i0 + β i0 ≤ π := (hp.1 i0).2.2
    have hsa2 : α ia2 + β ia2 ≤ π := (hp.1 ia2).2.2
    linarith [hR1]
  have hc_nonneg : ∀ j : Fin (a + 1),
      0 ≤ (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j := fun j => by
    have hα0 := (hp.1 j).1
    split_ifs <;> positivity
  -- Step 1: No `(π, 0)` corner (`∀ j, α j < π`).
  have hα_lt_pi : ∀ j : Fin (a + 1), α j < π := by
    intro j
    have hle : α j ≤ π := by linarith [(hp.1 j).2.1, (hp.1 j).2.2]
    rcases lt_or_eq_of_le hle with hlt | hαeq
    · exact hlt
    exfalso
    have hβeq : β j = 0 := by linarith [(hp.1 j).2.1, (hp.1 j).2.2, hαeq]
    by_cases hjlt : (j : ℕ) < a - 1
    · have hsingle : (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j ≤
          ∑ k : Fin (a + 1), (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k :=
        Finset.single_le_sum (fun k _ => hc_nonneg k) (Finset.mem_univ j)
      simp only [hjlt, if_true, hαeq] at hsingle
      linarith [hBSum, hB_le_pi, pi_pos]
    · have hj_cases : j = ia1 ∨ j = ia := by
        have := j.isLt
        rcases (by omega : (j : ℕ) = a - 1 ∨ (j : ℕ) = a) with h | h
        · left; ext; exact h
        · right; ext; exact h
      rcases hj_cases with rfl | rfl
      · -- `j = a - 1`: `α (a - 1) = π, β (a - 1) = 0`
        have hsingle : (if (ia1 : ℕ) < a - 1 then (2 : ℝ) else 1) * α ia1 ≤
            ∑ k : Fin (a + 1), (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k :=
          Finset.single_le_sum (fun k _ => hc_nonneg k) (Finset.mem_univ ia1)
        have hia1_nlt : ¬ (ia1 : ℕ) < a - 1 := by simp [ia1]
        simp only [hia1_nlt, if_false, one_mul, hαeq] at hsingle
        have hβa_pi : β ia = π := by linarith [hBSum, hB_le_pi, hβeq]
        have hαa_0 : α ia = 0 := by linarith [(hp.1 ia).1, (hp.1 ia).2.2, hβa_pi]
        have hs0_le : α i0 + β i0 ≤ π := (hp.1 i0).2.2
        linarith [hR0, pi_pos]
      · -- `j = a`: `α a = π, β a = 0`
        have hia1_mem : ia1 ∈ Finset.univ.erase ia := by
          rw [Finset.mem_erase]
          refine ⟨?_, Finset.mem_univ _⟩
          intro e; have := congrArg Fin.val e; simp [ia1, ia] at this; omega
        have hrest : (if (ia1 : ℕ) < a - 1 then (2 : ℝ) else 1) * α ia1 ≤
            ∑ k ∈ Finset.univ.erase ia, (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k :=
          Finset.single_le_sum (fun k _ => hc_nonneg k) hia1_mem
        have hsplit := (Finset.add_sum_erase Finset.univ
          (fun k : Fin (a + 1) => (if (k : ℕ) < a - 1 then (2 : ℝ) else 1) * α k)
          (Finset.mem_univ ia)).symm
        have h1n : ¬ (ia1 : ℕ) < a - 1 := by simp [ia1]
        have h2n : ¬ (ia : ℕ) < a - 1 := by simp [ia]
        simp only [h1n, if_false, one_mul] at hrest
        simp only [h2n, if_false, one_mul, hαeq] at hsplit
        have hα1_nonneg := (hp.1 ia1).1
        have hβ1_pi : β ia1 = π := by linarith [hBSum, hB_le_pi, hβeq, hsplit, hrest]
        have hα1_0 : α ia1 = 0 := by linarith [(hp.1 ia1).1, (hp.1 ia1).2.2, hβ1_pi]
        have hs0_0 : α i0 + β i0 = 0 := by linarith [hR0]
        have hsa2_le : α ia2 + β ia2 ≤ π := (hp.1 ia2).2.2
        linarith [hR1, pi_pos]
  -- Under `∀ j, α j < π`, `TetDichotomy` gives `(s j = π ↔ α j = 0 ∧ β j = π)` and `(β j = 0 → α j = 0)`.
  have hPi_iff : ∀ j : Fin (a + 1), α j + β j = π ↔ (α j = 0 ∧ β j = π) := by
    intro j
    constructor
    · intro hs
      rcases hD j with ⟨_, _, hlt⟩ | ⟨h1, _⟩ | h0pi | ⟨h1, h2⟩
      · exfalso; linarith
      · exfalso; linarith [hα_lt_pi j]
      · exact h0pi
      · exfalso; linarith [pi_pos]
    · rintro ⟨h1, h2⟩; linarith
  have hB0_imp : ∀ j : Fin (a + 1), β j = 0 → α j = 0 := by
    intro j hb0
    rcases hD j with ⟨_, hbpos, _⟩ | ⟨h1, _⟩ | ⟨_, hbpi⟩ | ⟨h1, _⟩
    · exfalso; linarith
    · exfalso; linarith [hα_lt_pi j]
    · exfalso; linarith [pi_pos]
    · exact h1
  -- Step 2: No `(0, π)` corner (`∀ j, α j + β j < π`).
  have hs_ia1_lt : α ia1 + β ia1 < π := by
    rcases lt_or_eq_of_le (hp.1 ia1).2.2 with hlt | heq
    · exact hlt
    exfalso
    obtain ⟨hα1, hβ1⟩ := (hPi_iff ia1).1 heq
    have hβa : β ia = 0 := by linarith [(hp.1 ia).2.1, hB_le_pi]
    have hαa : α ia = 0 := hB0_imp ia hβa
    have hs0 : α i0 + β i0 = π := by linarith [hR0]
    obtain ⟨_, hβ0⟩ := (hPi_iff i0).1 hs0
    have hs1_le : α i1 + β i1 ≤ π := (hp.1 i1).2.2
    linarith [hR2, pi_pos]
  have hs_ia_lt : α ia + β ia < π := by
    rcases lt_or_eq_of_le (hp.1 ia).2.2 with hlt | heq
    · exact hlt
    exfalso
    obtain ⟨hαa, hβa⟩ := (hPi_iff ia).1 heq
    have hβ1 : β ia1 = 0 := by linarith [(hp.1 ia1).2.1, hB_le_pi]
    have hα1 : α ia1 = 0 := hB0_imp ia1 hβ1
    have hs0 : α i0 + β i0 = π := by linarith [hR0]
    have hsa2 : α ia2 + β ia2 = π := by linarith [hR1]
    obtain ⟨_, hβa2⟩ := (hPi_iff ia2).1 hsa2
    have hRow_a := hRm (a - 2) (by omega) (le_refl _)
    have heq1 : (⟨a - 2 + 1, by omega⟩ : Fin (a + 1)) = ia1 := by ext; simp [ia1]; omega
    rw [heq1] at hRow_a
    have hsa3_le : α ⟨a - 2 - 1, by omega⟩ + β ⟨a - 2 - 1, by omega⟩ ≤ π :=
      (hp.1 ⟨a - 2 - 1, by omega⟩).2.2
    linarith [hRow_a, pi_pos]
  have hs_chain_lt : ∀ d : ℕ, d ≤ a - 2 →
      α ⟨a - 1 - d, by omega⟩ + β ⟨a - 1 - d, by omega⟩ < π := by
    intro d
    induction d with
    | zero =>
      intro _
      simpa [ia1] using hs_ia1_lt
    | succ d ih =>
      intro hd
      have ih_d := ih (by omega)
      set m : ℕ := a - 1 - (d + 1)
      have hm1 : 1 ≤ m := by omega
      have hma2 : m ≤ a - 2 := by omega
      have hRow := hRm m hm1 hma2
      have hm_succ : (⟨m + 1, by omega⟩ : Fin (a + 1)) = ⟨a - 1 - d, by omega⟩ := by
        ext; simp [m]; omega
      rw [hm_succ] at hRow
      have hprev_le : α ⟨m - 1, by omega⟩ + β ⟨m - 1, by omega⟩ ≤ π :=
        (hp.1 ⟨m - 1, by omega⟩).2.2
      have hβm_lt : β ⟨m, by omega⟩ < π := by linarith [hRow, ih_d, hprev_le]
      rcases lt_or_eq_of_le (hp.1 ⟨m, by omega⟩).2.2 with hlt | heq
      · exact hlt
      · obtain ⟨_, hβpi⟩ := (hPi_iff ⟨m, by omega⟩).1 heq
        exfalso; linarith
  have hs1_lt : α i1 + β i1 < π := by
    have h := hs_chain_lt (a - 2) (le_refl _)
    have heq : (⟨a - 1 - (a - 2), by omega⟩ : Fin (a + 1)) = i1 := by ext; simp [i1]; omega
    rwa [heq] at h
  have hs0_lt : α i0 + β i0 < π := by
    have hβ0_lt : β i0 < π := by linarith [hR2, hs1_lt, hs_ia_lt]
    rcases lt_or_eq_of_le (hp.1 i0).2.2 with hlt | heq
    · exact hlt
    · obtain ⟨_, hβpi⟩ := (hPi_iff i0).1 heq
      exfalso; linarith
  have hs_all_lt : ∀ j : Fin (a + 1), α j + β j < π := by
    intro j
    have hj := j.isLt
    by_cases h0 : (j : ℕ) = 0
    · have : j = i0 := by ext; exact h0
      rwa [this]
    · by_cases ha : (j : ℕ) = a
      · have : j = ia := by ext; exact ha
        rwa [this]
      · have h := hs_chain_lt (a - 1 - (j : ℕ)) (by omega)
        have heq : (⟨a - 1 - (a - 1 - (j : ℕ)), by omega⟩ : Fin (a + 1)) = j := by
          ext; simp; omega
        rwa [heq] at h
  -- Step 3: Every tetrahedron is now either strictly `Pos` or `(0, 0)`. Propagate `(0, 0)`.
  have hPos_or_zero : ∀ j : Fin (a + 1),
      (0 < α j ∧ 0 < β j ∧ α j + β j < π) ∨ (α j = 0 ∧ β j = 0) := by
    intro j
    rcases hD j with hpos | ⟨h1, _⟩ | ⟨h1, h2⟩ | h00
    · exact Or.inl hpos
    · exfalso; linarith [hα_lt_pi j]
    · exfalso; linarith [hs_all_lt j]
    · exact Or.inr h00
  have hα0_iff_β0 : ∀ j : Fin (a + 1), α j = 0 ↔ β j = 0 := by
    intro j
    rcases hPos_or_zero j with ⟨ha0, hb0, _⟩ | ⟨ha0, hb0⟩
    · exact ⟨fun e => absurd e ha0.ne', fun e => absurd e hb0.ne'⟩
    · exact ⟨fun _ => hb0, fun _ => ha0⟩
  -- Helper: if `α ia = 0` (`β ia = 0`), then all `(α, β) = (0, 0)`.
  have hall_of_ia_zero : α ia = 0 → ∀ j, α j = 0 ∧ β j = 0 := by
    intro hαa
    have hβa : β ia = 0 := (hα0_iff_β0 ia).1 hαa
    have hLast0 : ∑ j : Fin (a + 1), (vLast a j : ℝ) * α j = 0 := by
      have h0 : p.2 ⟨a, Nat.lt_succ_self a⟩ = 0 := hβa
      have hL := hBLast
      rw [h0, mul_zero] at hL
      exact hL.symm
    have hterm_nonneg : ∀ j ∈ Finset.univ.erase ia, 0 ≤ (vLast a j : ℝ) * α j := by
      intro j hj
      have hjne : (j : ℕ) ≠ a := by
        intro e; exact (Finset.mem_erase.1 hj).1 (by ext; exact e)
      have hjval : vLast a j = 2 * (j : ℕ) := by
        simp only [vLast, vLastFn]
        rw [if_neg (by exact_mod_cast hjne)]
      rw [hjval]; push_cast
      exact mul_nonneg (by positivity) (hp.1 j).1
    have herase : ∑ j ∈ Finset.univ.erase ia, (vLast a j : ℝ) * α j = 0 := by
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ ia)] at hLast0
      simp only [hαa, mul_zero, zero_add] at hLast0
      exact hLast0
    have hzero_erase := (Finset.sum_eq_zero_iff_of_nonneg hterm_nonneg).1 herase
    have hia1_mem : ia1 ∈ Finset.univ.erase ia := by
      rw [Finset.mem_erase]
      refine ⟨?_, Finset.mem_univ _⟩
      intro e; have := congrArg Fin.val e; simp [ia1, ia] at this; omega
    have hia1_prod := hzero_erase ia1 hia1_mem
    have hv_ia1 : (vLast a ia1 : ℝ) ≠ 0 := by
      have hval : vLast a ia1 = 2 * ((a - 1 : ℕ) : ℤ) := by
        simp only [vLast, vLastFn, ia1]
        rw [if_neg (by omega)]
      rw [hval]
      exact_mod_cast (by omega : (2 * ((a - 1 : ℕ) : ℤ)) ≠ 0)
    have hα1 : α ia1 = 0 := (mul_eq_zero.1 hia1_prod).resolve_left hv_ia1
    have hβ1 : β ia1 = 0 := (hα0_iff_β0 ia1).1 hα1
    have hSum0 : ∑ j : Fin (a + 1), (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) * α j = 0 := by
      linarith [hBSum, hβ1, hβa]
    have hall_prod := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => hc_nonneg j).1 hSum0
    intro j
    have hjprod := hall_prod j (Finset.mem_univ j)
    have hc_ne : (if (j : ℕ) < a - 1 then (2 : ℝ) else 1) ≠ 0 := by split_ifs <;> norm_num
    have hαj : α j = 0 := (mul_eq_zero.1 hjprod).resolve_left hc_ne
    exact ⟨hαj, (hα0_iff_β0 j).1 hαj⟩
  -- Prove `Pos α β` by ruling out `(0, 0)` at any `j`.
  intro j
  rcases hPos_or_zero j with hpos | ⟨hαj, hβj⟩
  · exact hpos
  exfalso
  apply hne
  have hj := j.isLt
  by_cases hja : (j : ℕ) = a
  · have : j = ia := by ext; exact hja
    rw [this] at hαj
    exact hall_of_ia_zero hαj
  · by_cases hja1 : (j : ℕ) = a - 1
    · have hj_eq : j = ia1 := by ext; exact hja1
      rw [hj_eq] at hαj hβj
      have hPrev0 : ∑ k : Fin (a + 1), (vPrev a k : ℝ) * α k = 0 := by
        have h0 : p.2 ⟨a - 1, by omega⟩ = 0 := hβj
        have hP := hBPrev
        rw [h0, mul_zero] at hP
        exact hP.symm
      rw [← Finset.add_sum_erase _ _ (Finset.mem_univ ia1)] at hPrev0
      simp only [hαj, mul_zero, zero_add] at hPrev0
      have hterm_nonneg : ∀ k ∈ Finset.univ.erase ia1, 0 ≤ (vPrev a k : ℝ) * α k := by
        intro k hk
        have hkne : (k : ℕ) ≠ a - 1 := by
          intro e; exact (Finset.mem_erase.1 hk).1 (by ext; exact e)
        have hklt := k.isLt
        have hv_nonneg : (0 : ℤ) ≤ vPrev a k := by
          simp only [vPrev, vPrevFn]
          split_ifs <;> omega
        exact mul_nonneg (by exact_mod_cast hv_nonneg) (hp.1 k).1
      have hzero_erase := (Finset.sum_eq_zero_iff_of_nonneg hterm_nonneg).1 hPrev0
      have hia_mem : ia ∈ Finset.univ.erase ia1 := by
        rw [Finset.mem_erase]
        refine ⟨?_, Finset.mem_univ _⟩
        intro e; have := congrArg Fin.val e; simp [ia, ia1] at this; omega
      have hia_prod := hzero_erase ia hia_mem
      have hv_ia : (vPrev a ia : ℝ) ≠ 0 := by
        have hval : vPrev a ia = 2 * (a : ℤ) - 2 := by simp [vPrev, vPrevFn, ia]
        rw [hval]
        exact_mod_cast (by omega : 2 * (a : ℤ) - 2 ≠ 0)
      exact hall_of_ia_zero ((mul_eq_zero.1 hia_prod).resolve_left hv_ia)
    · -- `(j : ℕ) ≤ a - 2`: downward propagation to `i0`, then Row 2 gives `α ia + β ia = 0`.
      have hdown : ∀ (m : ℕ) (_ : m ≤ a - 2), α ⟨m, by omega⟩ = 0 → α i0 = 0 := by
        intro m
        induction m with
        | zero =>
          intro _ hm0
          exact hm0
        | succ m ih =>
          intro hm hms
          have hβms : β ⟨m + 1, by omega⟩ = 0 := (hα0_iff_β0 ⟨m + 1, by omega⟩).1 hms
          have hRow := hRm (m + 1) (by omega) hm
          have hsm_nonneg : 0 ≤ α ⟨m, by omega⟩ + β ⟨m, by omega⟩ :=
            add_nonneg (hp.1 _).1 (hp.1 _).2.1
          have hsm2_nonneg : 0 ≤ α ⟨m + 2, by omega⟩ + β ⟨m + 2, by omega⟩ :=
            add_nonneg (hp.1 _).1 (hp.1 _).2.1
          have hαm_nonneg := (hp.1 ⟨m, by omega⟩).1
          have hβm_nonneg := (hp.1 ⟨m, by omega⟩).2.1
          have heq1 : (⟨m + 1 - 1, by omega⟩ : Fin (a + 1)) = ⟨m, by omega⟩ := by ext; simp
          have heq2 : (⟨m + 1 + 1, by omega⟩ : Fin (a + 1)) = ⟨m + 2, by omega⟩ := rfl
          rw [heq1, heq2] at hRow
          have hαm0 : α ⟨m, by omega⟩ = 0 := by linarith
          exact ih (by omega) hαm0
      have hα0 : α i0 = 0 := hdown (j : ℕ) (by omega) hαj
      have hβ0 : β i0 = 0 := (hα0_iff_β0 i0).1 hα0
      have hs1_nonneg : 0 ≤ α i1 + β i1 := add_nonneg (hp.1 i1).1 (hp.1 i1).2.1
      have hαa_nonneg := (hp.1 ia).1
      have hβa_nonneg := (hp.1 ia).2.1
      have hαa0 : α ia = 0 := by linarith [hR2]
      exact hall_of_ia_zero hαa0

/-! ## 3. Unconditional Volume Maximizer, Upper-Half-Plane Solution, & Bloch Non-Vanishing -/

/-- Explicit real-valued positive angle structure on `RᵃL` (`a ≥ 3`), obtained by scaling
`RaLAngleStructure.ra_angleStructure` by `π / N`. -/
theorem ra_exists_pos_glue {a : ℕ} (h3 : 3 ≤ a) :
    ∃ α_in β_in : Fin (a + 1) → ℝ,
      Pos α_in β_in ∧ Glue (raA a) (raB a) α_in β_in := by
  obtain ⟨N, αZ, βZ, hposZ, hglueZ⟩ := ra_angleStructure h3
  have hNpos : (0 : ℝ) < (N : ℝ) := by
    obtain ⟨h0, h1, h2⟩ := hposZ ⟨0, by omega⟩
    have : (0 : ℤ) < N := by omega
    exact_mod_cast this
  set c : ℝ := π / (N : ℝ)
  have hc : 0 < c := div_pos pi_pos hNpos
  refine ⟨fun j => c * (αZ j : ℝ), fun j => c * (βZ j : ℝ), fun j => ?_, fun k => ?_⟩
  · obtain ⟨ha, hb, hab⟩ := hposZ j
    have haR : (0 : ℝ) < (αZ j : ℝ) := by exact_mod_cast ha
    have hbR : (0 : ℝ) < (βZ j : ℝ) := by exact_mod_cast hb
    have habR : (αZ j : ℝ) + (βZ j : ℝ) < (N : ℝ) := by exact_mod_cast hab
    refine ⟨mul_pos hc haR, mul_pos hc hbR, ?_⟩
    calc c * (αZ j : ℝ) + c * (βZ j : ℝ)
        = c * ((αZ j : ℝ) + (βZ j : ℝ)) := by ring
      _ < c * (N : ℝ) := mul_lt_mul_of_pos_left habR hc
      _ = π := div_mul_cancel₀ π hNpos.ne'
  · have hzk : ((∑ j, (raA a k j * αZ j - raB a k j * βZ j) : ℤ) : ℝ) = 0 := by
      simp [hglueZ k]
    push_cast at hzk
    calc ∑ j, ((raA a k j : ℝ) * (c * (αZ j : ℝ)) - (raB a k j : ℝ) * (c * (βZ j : ℝ)))
        = c * ∑ j, ((raA a k j : ℝ) * (αZ j : ℝ) - (raB a k j : ℝ) * (βZ j : ℝ)) := by
            rw [Finset.mul_sum]
            exact Finset.sum_congr rfl fun j _ => by ring
      _ = 0 := by rw [hzk, mul_zero]

/-- **Unconditional Interior Volume Maximum on `RᵃL` (`a ≥ 3`).**
For every `a ≥ 3`, the Lobachevsky volume functional attains an interior maximum
`IsVolMax (raA a) (raB a) α β` on the `RᵃL` angle-structure polytope. -/
theorem ra_exists_isVolMax {a : ℕ} (h3 : 3 ≤ a) :
    ∃ α β : Fin (a + 1) → ℝ, IsVolMax (raA a) (raB a) α β := by
  obtain ⟨α_in, β_in, hpos_in, hglue_in⟩ := ra_exists_pos_glue h3
  have hne : (closedPolytope (raA a) (raB a)).Nonempty :=
    ⟨(α_in, β_in),
      ⟨fun j => ⟨(hpos_in j).1.le, (hpos_in j).2.1.le, (hpos_in j).2.2.le⟩, hglue_in⟩⟩
  obtain ⟨p, hp, hmax⟩ := exists_isMaxOn_closedPolytope hne
  have hvpos : 0 < totV p.1 p.2 := totV_pos_of_isMaxOn hpos_in hglue_in hmax
  have hnot0 : ¬ ∀ j, p.1 j = 0 ∧ p.2 j = 0 := by
    intro hall
    have hz : totV p.1 p.2 = 0 := by
      unfold totV
      refine Finset.sum_eq_zero fun j _ => ?_
      rw [(hall j).1, (hall j).2, tetV_zero_zero]
    linarith
  have hint : Pos p.1 p.2 :=
    ra_pos_of_dichotomy h3 hp (fun j => no_semiflat_at_max hpos_in hglue_in hp hmax j) hnot0
  refine ⟨p.1, p.2, hint, hp.2, fun α' β' h1 h2 => ?_⟩
  exact isMaxOn_iff.1 hmax (α', β') ⟨fun j => ⟨(h1 j).1.le, (h1 j).2.1.le, (h1 j).2.2.le⟩, h2⟩

/-- **Unconditional Upper-Half-Plane Gluing Solution & Nonzero Bloch Class for Every `RᵃL`
(`a ≥ 3`).** For every integer `a ≥ 3`, there exists a solution
`s : NZSolution ℂ (Fin (a + 1)) (raA a) (raB a)` of the `RᵃL` Neumann–Zagier gluing rows
whose shapes all lie in the upper half plane, whose Bloch class
`(raB a).det • nzClass s` lies in `BlochGroup ℂ`, and whose Bloch–Wigner regulator is
nonzero (`regulator (nzClass s) > 0` and `regulator ((raB a).det • nzClass s) ≠ 0`). -/
theorem raClass_unconditional_ne_zero {a : ℕ} (h3 : 3 ≤ a) :
    ∃ s : NZSolution ℂ (Fin (a + 1)) (raA a) (raB a),
      (∀ j, 0 < (s.w j : ℂ).im) ∧
      (raB a).det • nzClass s ∈ BlochGroup ℂ ∧
      0 < regulator (nzClass s) ∧
      regulator ((raB a).det • nzClass s) ≠ 0 := by
  obtain ⟨α, β, hv⟩ := ra_exists_isVolMax h3
  obtain ⟨s, hs⟩ := exists_nzSolution_of_isVolMax (ra_isSymm_all h3) hv
  have him : ∀ j, 0 < (s.w j : ℂ).im := fun j => (hs j).2
  refine ⟨s, him, raClass_mem_blochGroup_all h3 s,
    regulator_nzClass_pos s him, regulator_raClass_ne_zero h3 s him⟩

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
