import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.PointLog

/-!
# The logarithms of nearby points are defined on a common neighbourhood

Archimedean step: T3 exists_common_nbhd
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume

/-- The linear form `x` is good for the matrix `g` if `x g` has a larger second entry. This does not change if `g` is multiplied by a diagonal
unitary matrix on the right, or if `x`, `g` are replaced by `x h⁻¹`, `h g`. -/
def GoodForm (x : Fin 2 → ℂ) (g : SL2C) : Prop := ‖x 0 * g 0 0 + x 1 * g 1 0‖ < ‖x 0 * g 0 1 + x 1 * g 1 1‖

/-- **A common neighbourhood.** Every point of the set where the frame is smooth up to sign has a neighbourhood that is contained in the domain
of the logarithm of every good form at every point of the neighbourhood. -/
theorem exists_common_nbhd {u : (Fin 3 → ℝ) → SL2C} {W : Set (Fin 3 → ℝ)} (hW : ∀ p ∈ W, ∃ U β, p ∈ U ∧ U ⊆ W ∧ IsSheet u U β) {y : Fin 3 → ℝ} (hy : y ∈ W) :
    ∃ B β, y ∈ B ∧ B ⊆ W ∧ IsSheet u B β ∧ ∀ p₀ ∈ B, ∀ x, GoodForm x (u p₀) → columnForm x u p₀ ≠ 0 ∧ B ⊆ pointNbhd u W x p₀ := by
  obtain ⟨U, β, hyU, hUW, h⟩ := hW y hy
  have hc : ∀ i j, ContinuousAt (fun q => β q i j) y := fun i j => (h.smooth i j).continuousOn.continuousAt (h.isOpen.mem_nhds hyU)
  let m : Fin 2 → (Fin 3 → ℝ) × (Fin 3 → ℝ) → ℂ := fun k z => ![β z.1 1 1 * β z.2 0 1 - β z.1 0 1 * β z.2 1 1, β z.1 0 0 * β z.2 1 1 - β z.1 1 0 * β z.2 0 1] k
  have h1 : ∀ i j, ContinuousAt (fun z : (Fin 3 → ℝ) × (Fin 3 → ℝ) => β z.1 i j) (y, y) := fun i j => ContinuousAt.comp (f := Prod.fst) (g := fun q => (β q) i j) (x := (y, y)) (hc i j) continuousAt_fst
  have h2 : ∀ i j, ContinuousAt (fun z : (Fin 3 → ℝ) × (Fin 3 → ℝ) => β z.2 i j) (y, y) := fun i j => ContinuousAt.comp (f := Prod.snd) (g := fun q => (β q) i j) (x := (y, y)) (hc i j) continuousAt_snd
  have hdet : β y 0 0 * β y 1 1 - β y 0 1 * β y 1 0 = 1 := by rw [← Matrix.det_fin_two]; exact (β y).2
  have e0 : ∀ᶠ z in 𝓝 (y, y), ‖m 0 z‖ < 1 / 4 := by
    have : ContinuousAt (m 0) (y, y) := ((h1 1 1).mul (h2 0 1)).sub ((h1 0 1).mul (h2 1 1))
    refine this.norm.eventually (gt_mem_nhds ?_)
    show ‖β y 1 1 * β y 0 1 - β y 0 1 * β y 1 1‖ < 1 / 4
    rw [mul_comm, sub_self, norm_zero]; norm_num
  have e1 : ∀ᶠ z in 𝓝 (y, y), ‖m 1 z - 1‖ < 1 / 4 := by
    have : ContinuousAt (m 1) (y, y) := ((h1 0 0).mul (h2 1 1)).sub ((h1 1 0).mul (h2 0 1))
    refine (this.sub continuousAt_const).norm.eventually (gt_mem_nhds ?_)
    show ‖β y 0 0 * β y 1 1 - β y 1 0 * β y 0 1 - 1‖ < 1 / 4
    rw [mul_comm (β y 1 0), hdet, sub_self, norm_zero]; norm_num
  obtain ⟨V, hV, hV2⟩ := mem_nhds_prod_iff'.1 (e0.and e1) |>.imp fun V => fun ⟨V', a, b, c, d, e⟩ => (⟨⟨a, b⟩, V', c, d, e⟩ : (IsOpen V ∧ y ∈ V) ∧ ∃ V', IsOpen V' ∧ y ∈ V' ∧ V ×ˢ V' ⊆ _)
  obtain ⟨V', hV'o, hyV', hsub⟩ := hV2
  refine ⟨U ∩ (V ∩ V'), β, ⟨hyU, hV.2, hyV'⟩, fun p hp => hUW hp.1, ⟨h.isOpen.inter (hV.1.inter hV'o), fun i j => (h.smooth i j).mono fun p hp => hp.1,
    fun p hp => h.same p hp.1⟩, fun p₀ hp₀ x hx => ?_⟩
  have hsq : ∀ p ∈ U, formSq u x p = columnForm x β p ^ 2 := fun p hp => by
    unfold formSq columnForm
    rcases h.same p hp with h | h
    · rw [h]
    · rw [h]; simp only [Matrix.SpecialLinearGroup.coe_neg, Matrix.neg_apply]; ring
  have hgood : ‖x 0 * β p₀ 0 0 + x 1 * β p₀ 1 0‖ < ‖columnForm x β p₀‖ := by
    unfold GoodForm at hx
    rcases h.same p₀ hp₀.1 with h | h
    · rwa [h] at hx
    · rw [h] at hx
      simp only [Matrix.SpecialLinearGroup.coe_neg, Matrix.neg_apply, mul_neg, ← neg_add, norm_neg] at hx
      exact hx
  have hne : columnForm x β p₀ ≠ 0 := norm_pos_iff.1 ((norm_nonneg _).trans_lt hgood)
  have hne' : columnForm x u p₀ ≠ 0 := fun h0 => hne (pow_eq_zero_iff two_ne_zero |>.1 (by rw [← hsq p₀ hp₀.1, formSq, h0]; ring))
  refine ⟨hne', fun p hp => ⟨hUW hp.1, ?_⟩⟩
  obtain ⟨a0, a1⟩ := hsub (Set.mk_mem_prod hp₀.2.1 hp.2.2)
  have hd : β p₀ 0 0 * β p₀ 1 1 - β p₀ 0 1 * β p₀ 1 0 = 1 := by rw [← Matrix.det_fin_two]; exact (β p₀).2
  set t := (x 0 * β p₀ 0 0 + x 1 * β p₀ 1 0) / columnForm x β p₀
  have ht : ‖t‖ ≤ 1 := by rw [norm_div]; exact div_le_one_of_le₀ hgood.le (norm_nonneg _)
  have hq : columnForm x β p / columnForm x β p₀ = m 1 (p₀, p) + t * m 0 (p₀, p) := by
    show _ = (β p₀ 0 0 * β p 1 1 - β p₀ 1 0 * β p 0 1) + (x 0 * β p₀ 0 0 + x 1 * β p₀ 1 0) / columnForm x β p₀ * (β p₀ 1 1 * β p 0 1 - β p₀ 0 1 * β p 1 1)
    rw [div_mul_eq_mul_div, div_eq_iff hne, add_mul, div_mul_cancel₀ _ hne]
    unfold columnForm
    linear_combination (-(x 0 * β p 0 1 + x 1 * β p 1 1)) * hd
  rw [hsq p hp.1, hsq p₀ hp₀.1, ← div_pow, hq]
  set z := m 1 (p₀, p) + t * m 0 (p₀, p)
  have hz : ‖z - 1‖ < 1 / 2 := by
    have : z - 1 = (m 1 (p₀, p) - 1) + t * m 0 (p₀, p) := by ring
    rw [this]
    refine (norm_add_le _ _).trans_lt ?_
    rw [norm_mul]
    have := mul_le_of_le_one_left (norm_nonneg (m 0 (p₀, p))) ht
    linarith
  have r1 := (abs_lt.1 ((Complex.abs_re_le_norm (z - 1)).trans_lt hz)).1
  have r2 := abs_lt.1 ((Complex.abs_im_le_norm (z - 1)).trans_lt hz)
  rw [Complex.sub_re, Complex.one_re] at r1
  rw [Complex.sub_im, Complex.one_im, sub_zero] at r2
  rw [pow_two, Complex.mul_re]
  nlinarith [r2.1, r2.2]

end QOU.HyperbolicVolume.Neumann
