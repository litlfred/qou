import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.BoxOrbit

/-!
# A box of whole size is the sum of its unit squares

The integral over `[0, N₁] × [0, N₂]` is the sum of the integrals over the unit squares
`[i, i + 1] × [j, j + 1]`, `i < N₁`, `j < N₂` (`box_sum`). The squares overlap only on their edges,
a null set.

Archimedean step: T1 additivity of the integral over a grid
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set

namespace MathlibExt.KhesinClosed

noncomputable section

/-- The half-open unit square at `a`. -/
def sqo (a : ℝ × ℝ) : Set (ℝ × ℝ) := Ico a.1 (a.1 + 1) ×ˢ Ico a.2 (a.2 + 1)

lemma sqo_ae (a : ℝ × ℝ) : sqo a =ᵐ[volume] sq a :=
  Measure.set_prod_ae_eq (μ := volume) (ν := volume) Ico_ae_eq_Icc Ico_ae_eq_Icc

lemma box_ae (a b : ℝ) : Ico 0 a ×ˢ Ico 0 b =ᵐ[volume] Icc 0 a ×ˢ Icc 0 b :=
  Measure.set_prod_ae_eq (μ := volume) (ν := volume) Ico_ae_eq_Icc Ico_ae_eq_Icc

lemma Ico_unit_disjoint {i i' : ℕ} (h : i ≠ i') :
    Disjoint (Ico (i : ℝ) (i + 1)) (Ico (i' : ℝ) (i' + 1)) := by
  rw [Set.Ico_disjoint_Ico]
  rcases lt_or_gt_of_ne h with h | h
  · have : ((i : ℝ) + 1) ≤ i' := by exact_mod_cast h
    exact (min_le_left _ _).trans (this.trans (le_max_right _ _))
  · have : ((i' : ℝ) + 1) ≤ i := by exact_mod_cast h
    exact (min_le_right _ _).trans (this.trans (le_max_left _ _))

lemma iUnion_sqo (N₁ N₂ : ℕ) :
    (⋃ ij ∈ Finset.range N₁ ×ˢ Finset.range N₂, sqo ((ij.1 : ℝ), (ij.2 : ℝ))) =
      Ico 0 (N₁ : ℝ) ×ˢ Ico 0 (N₂ : ℝ) := by
  ext ⟨x, y⟩
  simp only [mem_iUnion, sqo, mem_prod, mem_Ico, Finset.mem_product, Finset.mem_range,
    exists_prop, Prod.exists]
  constructor
  · rintro ⟨i, j, ⟨hi, hj⟩, ⟨h1, h2⟩, h3, h4⟩
    have hi' : ((i : ℝ) + 1) ≤ N₁ := by exact_mod_cast hi
    have hj' : ((j : ℝ) + 1) ≤ N₂ := by exact_mod_cast hj
    exact ⟨⟨(Nat.cast_nonneg i).trans h1, by linarith⟩, (Nat.cast_nonneg j).trans h3, by linarith⟩
  · rintro ⟨⟨hx0, hx⟩, hy0, hy⟩
    exact ⟨⌊x⌋₊, ⌊y⌋₊, ⟨(Nat.floor_lt hx0).2 hx, (Nat.floor_lt hy0).2 hy⟩,
      ⟨Nat.floor_le hx0, Nat.lt_floor_add_one x⟩, Nat.floor_le hy0, Nat.lt_floor_add_one y⟩

/-- **A box of whole size is the sum of its unit squares.** -/
lemma box_sum {f : ℝ × ℝ → ℝ} (N₁ N₂ : ℕ) (hf : IntegrableOn f (Icc 0 (N₁ : ℝ) ×ˢ Icc 0 (N₂ : ℝ))) :
    ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, ∫ q in sq ((i : ℝ), (j : ℝ)), f q =
      ∫ q in Icc 0 (N₁ : ℝ) ×ˢ Icc 0 (N₂ : ℝ), f q := by
  have hf' : IntegrableOn f (Ico 0 (N₁ : ℝ) ×ˢ Ico 0 (N₂ : ℝ)) :=
    hf.mono_set (prod_mono Ico_subset_Icc_self Ico_subset_Icc_self)
  rw [← setIntegral_congr_set (box_ae _ _), ← iUnion_sqo, integral_biUnion_finset, ← Finset.sum_product']
  · refine Finset.sum_congr rfl fun ij _ => (setIntegral_congr_set (sqo_ae _)).symm
  · intro ij _
    exact (measurableSet_Ico.prod measurableSet_Ico)
  · intro ij _ ij' _ hne
    simp only [Function.onFun, sqo]
    rw [Set.disjoint_prod]
    by_cases h1 : ij.1 = ij'.1
    · exact Or.inr (Ico_unit_disjoint fun h2 => hne (Prod.ext h1 h2))
    · exact Or.inl (Ico_unit_disjoint h1)
  · intro ij hij
    refine hf'.mono_set ?_
    rw [← iUnion_sqo]
    exact subset_biUnion_of_mem (u := fun ij : ℕ × ℕ => sqo ((ij.1 : ℝ), (ij.2 : ℝ))) hij

/-- **A function integrable on each unit square is integrable on the box.** -/
lemma integrableOn_box {f : ℝ × ℝ → ℝ} (N₁ N₂ : ℕ)
    (hf : ∀ i < N₁, ∀ j < N₂, IntegrableOn f (sq ((i : ℝ), (j : ℝ)))) :
    IntegrableOn f (Icc 0 (N₁ : ℝ) ×ˢ Icc 0 (N₂ : ℝ)) := by
  refine (IntegrableOn.congr_set_ae ?_ (box_ae _ _).symm)
  rw [← iUnion_sqo]
  refine integrableOn_finset_iUnion.2 fun ij hij => ?_
  rw [Finset.mem_product, Finset.mem_range, Finset.mem_range] at hij
  exact (hf _ hij.1 _ hij.2).mono_set (prod_mono Ico_subset_Icc_self Ico_subset_Icc_self)

end

end MathlibExt.KhesinClosed
