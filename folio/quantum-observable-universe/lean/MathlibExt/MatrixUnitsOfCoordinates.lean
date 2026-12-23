import MathlibExt.GlueMatrixUnits

/-!
# Matrix units from coordinates

* **`MatrixUnitsGlue.units_of_coordinates`**: let the elements of an algebra `H` have coordinates `c x l i j`, for `l` in a finite set of blocks and `i`, `j` in a finite set `ι l`,
  such that the coordinates of a product are given block by block by the rule "row times column" and the coordinates of `1` are `δ_{ij}`. Then the elements with one coordinate
  `1` and the others `0` are matrix units that span `H`.

*Proof.* Compare coordinates. ∎

Base ring: any commutative ring.
-/

set_option autoImplicit false

namespace MatrixUnitsGlue

variable {R H Λ : Type*} [CommRing R] [Ring H] [Algebra R H] [Fintype Λ] [DecidableEq Λ] {ι : Λ → Type*} [∀ l, Fintype (ι l)] [∀ l, DecidableEq (ι l)]
  (c : H ≃ₗ[R] ∀ l, ι l → ι l → R)

/-- The element with the coordinate `1` at `(l, S, T)` and the others `0`. -/
def unitOf (l : Λ) (S T : ι l) : H := c.symm (Pi.single l fun S' T' => if S' = S ∧ T' = T then 1 else 0)

theorem units_of_coordinates (hmul : ∀ x y l i k, c (x * y) l i k = ∑ j, c x l i j * c y l j k) (hone : ∀ l i j, c 1 l i j = if i = j then 1 else 0) :
    Units (R := R) (unitOf c) := by
  have hm : ∀ {l : Λ} (S T S' T' : ι l),
      unitOf c l S T * unitOf c l S' T' = if T = S' then unitOf c l S T' else 0 := fun {l} S T S' T' => by
    refine c.injective (funext fun l' => funext fun A => funext fun B => ?_)
    rw [hmul]
    by_cases hl : l' = l
    · subst hl
      have h : (∑ C : ι l', (if A = S ∧ C = T then (1 : R) else 0) * (if C = S' ∧ B = T' then 1 else 0)) = if T = S' then (if A = S ∧ B = T' then 1 else 0) else 0 := by
        rw [Finset.sum_eq_single T (fun C _ hC => by rw [if_neg fun h => hC h.2, zero_mul]) fun h => absurd (Finset.mem_univ T) h]
        by_cases h1 : A = S <;> by_cases h2 : T = S' <;> simp [h1, h2]
      by_cases hT : T = S'
      · rw [if_pos hT] at h ⊢
        simpa only [unitOf, LinearEquiv.apply_symm_apply, Pi.single_eq_same] using h
      · rw [if_neg hT] at h ⊢
        simpa only [unitOf, LinearEquiv.apply_symm_apply, Pi.single_eq_same, map_zero, Pi.zero_apply] using h
    · by_cases hT : T = S' <;> simp [unitOf, hT, Pi.single_eq_of_ne hl]
  have hsum : ∀ {l : Λ} (s : Finset (ι l))
      (f : ι l → ι l → ι l → R) (A B),
      (∑ S ∈ s, f S) A B = ∑ S ∈ s, f S A B := fun s f A B => (congrFun (Finset.sum_apply A s f) B).trans (Finset.sum_apply B s fun S => f S A)
  refine ⟨fun l i j k => (hm i j j k).trans (if_pos rfl), fun l i j j' k h => (hm i j j' k).trans (if_neg h), fun l l' i j i' j' h => ?_, ?_, ?_⟩
  · refine c.injective (funext fun l'' => funext fun A => funext fun B => ?_)
    rw [hmul, map_zero]
    refine Finset.sum_eq_zero fun C _ => ?_
    simp only [unitOf, LinearEquiv.apply_symm_apply]
    by_cases h1 : l'' = l
    · subst h1; rw [Pi.single_eq_of_ne h]; exact mul_zero _
    · rw [Pi.single_eq_of_ne h1]; exact zero_mul _
  · simp only [unitOf, ← map_sum]
    refine c.symm_apply_eq.2 (funext fun l => ?_)
    rw [Finset.sum_apply, Finset.sum_eq_single l (fun l' _ h => by
        rw [Finset.sum_apply]; exact Finset.sum_eq_zero fun S _ => Pi.single_eq_of_ne (Ne.symm h) _) fun h => absurd (Finset.mem_univ l) h, Finset.sum_apply]
    simp only [Pi.single_eq_same]
    funext A B
    rw [hsum, hone]
    by_cases hAB : A = B
    · subst hAB
      rw [if_pos rfl, Finset.sum_eq_single A (fun S _ h => if_neg fun h' => h h'.1.symm) fun h => absurd (Finset.mem_univ A) h, if_pos ⟨rfl, rfl⟩]
    · rw [if_neg hAB]
      exact Finset.sum_eq_zero fun S _ => if_neg fun h => hAB (h.1.trans h.2.symm)
  · refine eq_top_iff.2 fun x _ => ?_
    have hx : x = ∑ l, ∑ S, ∑ T, (c x l S T) • unitOf c l S T := by
      simp only [unitOf, ← map_smul, ← map_sum]
      refine (c.symm_apply_apply x).symm.trans (congrArg _ (funext fun l => ?_))
      rw [Finset.sum_apply, Finset.sum_eq_single l (fun l' _ h => by
        rw [Finset.sum_apply]; refine Finset.sum_eq_zero fun S _ => ?_
        rw [Finset.sum_apply]; refine Finset.sum_eq_zero fun T _ => ?_
        rw [Pi.smul_apply, Pi.single_eq_of_ne (Ne.symm h), smul_zero]) fun h => absurd (Finset.mem_univ l) h, Finset.sum_apply]
      simp only [Finset.sum_apply, Pi.smul_apply, Pi.single_eq_same]
      funext A B
      rw [hsum, Finset.sum_eq_single A (fun S _ h => by
        rw [hsum]; refine Finset.sum_eq_zero fun T _ => ?_
        change _ * (if A = S ∧ B = T then (1 : R) else 0) = 0
        rw [if_neg fun h' => h h'.1.symm, mul_zero]) fun h => absurd (Finset.mem_univ A) h, hsum, Finset.sum_eq_single B (fun T _ h => by
        change _ * (if A = A ∧ B = T then (1 : R) else 0) = 0
        rw [if_neg fun h' => h h'.2.symm, mul_zero]) fun h => absurd (Finset.mem_univ B) h]
      change _ = _ * (if A = A ∧ B = B then (1 : R) else 0)
      rw [if_pos ⟨rfl, rfl⟩, mul_one]
    rw [hx]
    exact Submodule.sum_mem _ fun l _ => Submodule.sum_mem _ fun S _ => Submodule.sum_mem _ fun T _ =>
      Submodule.smul_mem _ _ (Submodule.subset_span ⟨⟨l, S, T⟩, rfl⟩)

end MatrixUnitsGlue
