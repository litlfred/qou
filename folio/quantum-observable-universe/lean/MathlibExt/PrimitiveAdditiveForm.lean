import MathlibExt.BlockHomology
import MathlibExt.MilnorMooreFree

/-!
# Additive linear forms on the homology of `GL(R)`

A linear form `l` on `H_n(GL(R); k)` is additive if its pullback along the block sum
`GL(R) × GL(R) → GL(R)` is the sum of its pullbacks along the two projections. An additive form is a
derivation over the augmentation (`KTheory.BlockGroup.extendForm_mul`). If `k` is a commutative
`ℚ`-algebra, the primitive classes generate the homology as an algebra, so an additive form of positive
degree that is zero on the primitive classes is zero (`KTheory.BlockGroup.eq_zero_of_primitive`).
-/

open CategoryTheory SSet groupHomology MonoidalCategory TensorProduct

universe u

namespace KTheory.BlockGroup

variable {R : Type u} [Ring R] {Γ : Type u} [Group Γ] (B : BlockGroup R Γ) {k : Type u}
  [CommRing k] {M : Type*} [AddCommGroup M] [Module k M] {n : ℕ}
  (l : groupHomology (Rep.trivial k Γ k) n →ₗ[k] M)

/-- A linear form on the homology in degree `n`, on the total homology. -/
noncomputable def extendForm : (B.product k).Hopf →ₗ[k] M :=
  l ∘ₗ (nerveEquiv Γ k n).toLinearMap ∘ₗ π k (N Γ) n

theorem extendForm_inc (x : SSet.H k (N Γ) n) :
    B.extendForm l ((B.product k).inc n x) = l (nerveEquiv Γ k n x) :=
  congrArg (fun y => l (nerveEquiv Γ k n y)) (π_ι n x)

theorem extendForm_inc_ne {m : ℕ} (h : m ≠ n) (x : SSet.H k (N Γ) m) :
    B.extendForm l ((B.product k).inc m x) = 0 :=
  (congrArg (fun y => l (nerveEquiv Γ k n y)) (π_ι_ne h x)).trans (by rw [map_zero, map_zero])

theorem nerveEquiv_π_HTmap {G H : Type u} [Group G] [Group H] (f : G →* H) (t : HT k (N G)) :
    nerveEquiv H k n (π k (N H) n (HTmap k (nmap f) t)) =
      homologyMap k f n (nerveEquiv G k n (π k (N G) n t)) := by
  induction t using HT_induction with
  | h0 => simp
  | ha x y hx hy => simp only [map_add, hx, hy]
  | hι m x =>
    rw [HTmap_ι]
    by_cases h : m = n
    · subst h
      rw [π_ι, π_ι, nerveEquiv_Hmap]
    · rw [π_ι_ne h, π_ι_ne h, map_zero, map_zero, map_zero]

variable {l} (hl : ∀ z, l (homologyMap k B.mul n z) =
  l (homologyMap k (MonoidHom.fst Γ Γ) n z) + l (homologyMap k (MonoidHom.snd Γ Γ) n z))

include hl in
/-- An additive form is a derivation over the augmentation. -/
theorem extendForm_mul (x y : (B.product k).Hopf) : B.extendForm l (x * y) =
    augT k (N Γ) y • B.extendForm l x + augT k (N Γ) x • B.extendForm l y := by
  have h (t : HT k (N Γ ⊗ N Γ)) : B.extendForm l (HTmap k (nerveMul B.mul) t) =
      B.extendForm l (HTmap k (SSet.fst _ _) t) + B.extendForm l (HTmap k (SSet.snd _ _) t) := by
    obtain ⟨s, rfl⟩ : ∃ s, HTmap k (prodNerve Γ Γ) s = t :=
      ⟨HTmap k (inv (prodNerve Γ Γ)) t, by rw [← HTmap_comp, IsIso.inv_hom_id, HTmap_id]⟩
    rw [← HTmap_comp, ← HTmap_comp, ← HTmap_comp, nerveMul, IsIso.hom_inv_id_assoc]
    refine (congrArg l (nerveEquiv_π_HTmap B.mul s)).trans ((hl _).trans ?_)
    exact congrArg₂ (· + ·) (congrArg l (nerveEquiv_π_HTmap (MonoidHom.fst Γ Γ) s)).symm
      (congrArg l (nerveEquiv_π_HTmap (MonoidHom.snd Γ Γ) s)).symm
  refine (h _).trans ?_
  rw [fst_crossT, snd_crossT]
  exact congrArg₂ (· + ·) (map_smul (B.extendForm l) _ _) (map_smul (B.extendForm l) _ _)

include hl in
/-- **An additive form that is zero on the primitive classes is zero.** -/
theorem eq_zero_of_primitive [Algebra ℚ k] [SSet.SplitChains k] (hn : n ≠ 0)
    (h : ∀ x ∈ primitiveHomology k Γ n, l x = 0) : l = 0 := by
  have hB := (B.product k).isGradedCocommBialgebra
  obtain ⟨hF, hF0⟩ := GradedBialgebra.degree_filtration hB (B.grading_zero_le k)
  have h₁ := (GradedBialgebra.isColorBialgebra hB).adjoin_eq_top hF hF0
  have h₂ (x : (B.product k).Hopf) : B.extendForm l x = 0 := by
    have hx : x ∈ Algebra.adjoin k _ := h₁ ▸ Algebra.mem_top
    induction hx using Algebra.adjoin_induction with
    | mem x hx =>
      obtain ⟨hx, m, z, rfl⟩ := hx
      by_cases hm : m = n
      · subst hm
        refine (B.extendForm_inc l z).trans (h _ ?_)
        exact (mem_primH_iff k _ _ z).1 (((B.product k).mem_primitive_iff _ z).1 hx)
      · exact B.extendForm_inc_ne l hm z
    | algebraMap r =>
      rw [Algebra.algebraMap_eq_smul_one, map_smul]
      exact (congrArg (r • ·) (B.extendForm_inc_ne l hn.symm _)).trans (smul_zero r)
    | add x y _ _ hx hy => rw [map_add, hx, hy, add_zero]
    | mul x y _ _ hx hy => rw [B.extendForm_mul hl, hx, hy, smul_zero, smul_zero, add_zero]
  refine LinearMap.ext fun x => ?_
  obtain ⟨z, rfl⟩ := (nerveEquiv Γ k n).surjective x
  exact (B.extendForm_inc l z).symm.trans (h₂ _)

end KTheory.BlockGroup
