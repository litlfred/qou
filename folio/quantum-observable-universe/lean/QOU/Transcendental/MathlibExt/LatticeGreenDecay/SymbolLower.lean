import QOU.Transcendental.MathlibExt.LatticeGreenDecay.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The symbol is at least a multiple of the square length on the fundamental cube

Step of `QOU.Transcendental.MathlibExt.LatticeGreenDecay`; bean qou-okca.

Archimedean step: T3 symbol_lower
-/

set_option autoImplicit false

namespace LatticeGreenDecay

open Set Real

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- If the steps with positive weight generate the lattice, the symbol vanishes in the cube
`|k i| ≤ 1/2` only at `0`. -/
theorem symbol_pos_of_ne {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hgen : AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} = ⊤) {k : ι → ℝ} (hk : ∀ i, |k i| ≤ 1 / 2)
    (h0 : k ≠ 0) : 0 < ∑ e ∈ S, w e * (1 - cos (2 * π * dot e k)) := by
  have hnn : ∀ e ∈ S, 0 ≤ w e * (1 - cos (2 * π * dot e k)) := fun e he =>
    mul_nonneg (hw e he) (by linarith [cos_le_one (2 * π * dot e k)])
  refine lt_of_le_of_ne (Finset.sum_nonneg hnn) fun h => h0 ?_
  have hz := (Finset.sum_eq_zero_iff_of_nonneg hnn).1 h.symm
  have hint : ∀ e : ι → ℤ, ∃ n : ℤ, dot e k = n := by
    intro e
    have he : e ∈ AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} := by rw [hgen]; trivial
    induction he using AddSubgroup.closure_induction with
    | mem x hx =>
      have := (mul_eq_zero.1 (hz x hx.1)).resolve_left hx.2.ne'
      obtain ⟨n, hn⟩ := (cos_eq_one_iff _).1 (sub_eq_zero.1 this).symm
      exact ⟨n, by
        have hp := pi_pos
        have : 2 * π * (dot x k - n) = 0 := by linarith
        have := (mul_eq_zero.1 this).resolve_left (by positivity)
        linarith⟩
    | zero => exact ⟨0, by simp⟩
    | add x y _ _ hx hy =>
      obtain ⟨m, hm⟩ := hx; obtain ⟨n, hn⟩ := hy
      exact ⟨m + n, by rw [dot_add, hm, hn]; push_cast; ring⟩
    | neg x _ hx => obtain ⟨m, hm⟩ := hx; exact ⟨-m, by rw [dot_neg, hm]; push_cast; ring⟩
  funext i
  obtain ⟨n, hn⟩ := hint (Pi.single i 1)
  have : k i = n := by
    rw [← hn, dot, Finset.sum_eq_single i (fun j _ hj => by simp [Pi.single_eq_of_ne hj]) (by simp)]
    simp
  have h1 := hk i
  rw [this] at h1 ⊢
  have h2 : |n| < 1 := by
    have : (|n| : ℝ) < 1 := by linarith
    exact_mod_cast this
  simp [Int.abs_lt_one_iff.1 h2]

theorem symbol_lower {S : Finset (ι → ℤ)} {w : (ι → ℤ) → ℝ} (hw : ∀ e ∈ S, 0 ≤ w e)
    (hgen : AddSubgroup.closure {e | e ∈ S ∧ 0 < w e} = ⊤) {m : ℝ} (hm : 0 < m)
    (hM : ∀ k, m * sq k ≤ ∑ e ∈ S, w e * dot e k ^ 2) :
    ∃ c, 0 < c ∧ ∀ k : ι → ℝ, (∀ i, |k i| ≤ 1 / 2) →
      c * sq k ≤ ∑ e ∈ S, w e * (1 - cos (2 * π * dot e k)) := by
  set F : (ι → ℝ) → ℝ := fun k => ∑ e ∈ S, w e * (1 - cos (2 * π * dot e k))
  have hF : Continuous F := by fun_prop
  set R : ℝ := 1 + ∑ e ∈ S, sq fun i => (e i : ℝ)
  have hR : 1 ≤ R := le_add_of_nonneg_right (Finset.sum_nonneg fun _ _ => sq_nonneg' _)
  -- near the origin
  have near : ∀ k : ι → ℝ, sq k ≤ 1 / (4 * R) → 8 * m * sq k ≤ F k := by
    intro k hk
    have : ∀ e ∈ S, w e * (8 * dot e k ^ 2) ≤ w e * (1 - cos (2 * π * dot e k)) := by
      intro e he
      refine mul_le_mul_of_nonneg_left ?_ (hw e he)
      have h1 : sq (fun i => (e i : ℝ)) ≤ R := by
        have := Finset.single_le_sum (f := fun e : ι → ℤ => sq fun i => (e i : ℝ))
          (fun _ _ => sq_nonneg' _) he
        simp only [R]; linarith
      have h2 : dot e k ^ 2 ≤ (1 / 2) ^ 2 := by
        calc dot e k ^ 2 ≤ _ := dot_sq_le e k
          _ ≤ R * (1 / (4 * R)) := by gcongr; exact sq_nonneg' k
          _ = (1 / 2) ^ 2 := by field_simp; norm_num
      have h3 : |2 * π * dot e k| ≤ π := by
        rw [abs_mul, abs_of_pos (by positivity : 0 < 2 * π)]
        have := abs_le_of_sq_le_sq h2 (by norm_num)
        nlinarith [pi_pos, this]
      have h4 := cos_le_one_sub_mul_cos_sq h3
      have : 2 / π ^ 2 * (2 * π * dot e k) ^ 2 = 8 * dot e k ^ 2 := by field_simp; ring
      linarith
    calc 8 * m * sq k ≤ 8 * ∑ e ∈ S, w e * dot e k ^ 2 := by linarith [hM k]
      _ = ∑ e ∈ S, w e * (8 * dot e k ^ 2) := by
          rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ => by ring
      _ ≤ _ := Finset.sum_le_sum this
  -- away from it
  set K : Set (ι → ℝ) := Icc (fun _ => -(1 / 2)) (fun _ => 1 / 2) ∩ {k | 1 / (4 * R) ≤ sq k}
  have hK : IsCompact K := isCompact_Icc.inter_right (isClosed_le continuous_const continuous_sq)
  have hcard : ∀ k : ι → ℝ, (∀ i, |k i| ≤ 1 / 2) → sq k ≤ Fintype.card ι + 1 := by
    intro k hk
    calc sq k ≤ ∑ _i : ι, (1 : ℝ) := Finset.sum_le_sum fun i _ => by
          rw [← sq_abs]; nlinarith [hk i, abs_nonneg (k i)]
      _ ≤ _ := by simp
  obtain ⟨μ, hμ, hμK⟩ : ∃ μ, 0 < μ ∧ ∀ k ∈ K, μ ≤ F k := by
    rcases K.eq_empty_or_nonempty with h | h
    · exact ⟨1, one_pos, by simp [h]⟩
    · obtain ⟨k₀, hk₀, hmin⟩ := hK.exists_isMinOn h hF.continuousOn
      refine ⟨F k₀, symbol_pos_of_ne hw hgen (fun i => abs_le.2 ⟨hk₀.1.1 i, hk₀.1.2 i⟩) ?_, hmin⟩
      rintro rfl
      have := hk₀.2
      simp only [mem_setOf_eq, sq, Pi.zero_apply] at this
      have h2 : (0 : ℝ) < 1 / (4 * R) := by positivity
      simp at this
      linarith [this, inv_pos.2 (by positivity : (0 : ℝ) < R)]
  refine ⟨min (8 * m) (μ / (Fintype.card ι + 1)), by positivity, fun k hk => ?_⟩
  by_cases h : sq k ≤ 1 / (4 * R)
  · exact (mul_le_mul_of_nonneg_right (min_le_left _ _) (sq_nonneg' k)).trans (near k h)
  · calc _ ≤ μ / (Fintype.card ι + 1) * (Fintype.card ι + 1) :=
          mul_le_mul (min_le_right _ _) (hcard k hk) (sq_nonneg' k) (by positivity)
      _ = μ := by field_simp
      _ ≤ F k := hμK k ⟨⟨fun i => (abs_le.1 (hk i)).1, fun i => (abs_le.1 (hk i)).2⟩,
          (not_le.1 h).le⟩

end LatticeGreenDecay
