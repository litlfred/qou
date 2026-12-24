import MathlibExt.DGBimodule.Basic
import MathlibExt.DGBimodule.FinsetSet
import Mathlib.Algebra.DirectSum.Decomposition

/-!
# Internal gradings

Tools for a module that is the direct sum of a family of submodules: the projections `proj`, the sign `sgn` of a module
graded by pairs `(p, g)`, equal to `(-1)^p` on degree `(p, g)`, and the submodule `homSpan` spanned by the homogeneous
elements of a family of independent submodules.
-/

set_option autoImplicit false

open TensorProduct DirectSum

noncomputable section

namespace MathlibExt.DGBimodule

section Internal

variable {R M ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [DecidableEq ι] {gr : ι → Submodule R M}

/-- The linear map with given restrictions to the homogeneous parts. -/
def glue {N : Type*} [AddCommGroup N] [Module R N] (h : IsInternal gr) (f : ∀ i, gr i →ₗ[R] N) : M →ₗ[R] N :=
  DirectSum.toModule R ι N f ∘ₗ (LinearEquiv.ofBijective (DirectSum.coeLinearMap gr) h).symm.toLinearMap

theorem glue_apply {N : Type*} [AddCommGroup N] [Module R N] (h : IsInternal gr) (f : ∀ i, gr i →ₗ[R] N) {i : ι}
    {x : M} (hx : x ∈ gr i) : glue h f x = f i ⟨x, hx⟩ := by
  have : (LinearEquiv.ofBijective (DirectSum.coeLinearMap gr) h).symm x = DirectSum.lof R ι (fun i => gr i) i ⟨x, hx⟩ := by
    rw [LinearEquiv.symm_apply_eq]
    exact (DirectSum.coeLinearMap_of gr i ⟨x, hx⟩).symm
  rw [glue, LinearMap.comp_apply, LinearEquiv.coe_coe, this, DirectSum.toModule_lof]

/-- The linear map equal to `c i` times the identity on the part of degree `i`. -/
def diag (h : IsInternal gr) (c : ι → R) : M →ₗ[R] M := glue h fun i => c i • (gr i).subtype

theorem diag_apply (h : IsInternal gr) (c : ι → R) {i : ι} {x : M} (hx : x ∈ gr i) : diag h c x = c i • x :=
  glue_apply h _ hx

/-- The projection to the part of degree `i`. -/
def proj (h : IsInternal gr) (i : ι) : M →ₗ[R] M := diag h fun j => if j = i then 1 else 0

theorem proj_same (h : IsInternal gr) {i : ι} {x : M} (hx : x ∈ gr i) : proj h i x = x := by
  rw [proj, diag_apply h _ hx, if_pos rfl, one_smul]

theorem proj_ne (h : IsInternal gr) {i j : ι} (hij : j ≠ i) {x : M} (hx : x ∈ gr j) : proj h i x = 0 := by
  rw [proj, diag_apply h _ hx, if_neg hij, zero_smul]

theorem induction (h : IsInternal gr) {p : M → Prop} (h0 : p 0) (hadd : ∀ x y, p x → p y → p (x + y))
    (hmem : ∀ i, ∀ x ∈ gr i, p x) (x : M) : p x := by
  have hx : x ∈ ⨆ i, gr i := by rw [h.submodule_iSup_eq_top]; exact Submodule.mem_top
  exact Submodule.iSup_induction gr (motive := p) hx hmem h0 hadd

/-- Two linear maps that agree on homogeneous elements are equal. -/
theorem hom_ext {N : Type*} [AddCommGroup N] [Module R N] (h : IsInternal gr) {f g : M →ₗ[R] N}
    (hfg : ∀ i, ∀ x ∈ gr i, f x = g x) : f = g :=
  LinearMap.ext fun x => induction h (p := fun x => f x = g x) (by simp only [map_zero])
    (fun x y hx hy => by simp only [map_add, hx, hy]) hfg x

theorem proj_mem (h : IsInternal gr) (i : ι) (x : M) : proj h i x ∈ gr i := by
  refine induction h (p := fun x => proj h i x ∈ gr i) (by simp only [map_zero]; exact zero_mem _)
    (fun x y hx hy => by simp only [map_add]; exact add_mem hx hy) (fun j x hx => ?_) x
  change proj h i x ∈ gr i
  by_cases hij : j = i
  · subst hij; rwa [proj_same h hx]
  · rw [proj_ne h hij hx]; exact zero_mem _

/-- An element is the sum of its homogeneous parts. -/
theorem exists_sum (h : IsInternal gr) (x : M) : ∃ s : Finset ι, x = ∑ i ∈ s, proj h i x := by
  revert x
  refine induction h ⟨∅, by simp⟩ ?_ ?_
  · rintro x y ⟨s, hs⟩ ⟨t, ht⟩
    have aux : ∀ (z : M) (s t : Finset ι), z = ∑ i ∈ s, proj h i z → z = ∑ i ∈ s ∪ t, proj h i z := by
      intro z s t hz
      refine hz.trans (Finset.sum_subset Finset.subset_union_left fun j _ hj => ?_)
      rw [hz, map_sum]
      refine Finset.sum_eq_zero fun i hi => proj_ne h ?_ (proj_mem h i z)
      rintro rfl; exact hj hi
    refine ⟨s ∪ t, ?_⟩
    simp only [map_add, Finset.sum_add_distrib]
    rw [← aux x s t hs, Finset.union_comm, ← aux y t s ht]
  · intro i x hx; exact ⟨{i}, by rw [Finset.sum_singleton, proj_same h hx]⟩

theorem eq_zero_of_proj (h : IsInternal gr) {x : M} (hx : ∀ i, proj h i x = 0) : x = 0 := by
  obtain ⟨s, hs⟩ := exists_sum h x
  rw [hs]
  exact Finset.sum_eq_zero fun i _ => hx i

/-- A family of submodules is internal if it spans and there are maps `π i` that are the identity on the part of degree
`i` and zero on the others. -/
theorem isInternal_of_proj {gr : ι → Submodule R M} (hs : ⨆ i, gr i = ⊤) (π : ι → M →ₗ[R] M)
    (h1 : ∀ i, ∀ x ∈ gr i, π i x = x) (h0 : ∀ i j, j ≠ i → ∀ x ∈ gr j, π i x = 0) : IsInternal gr := by
  rw [DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top]
  refine ⟨fun i => ?_, hs⟩
  rw [Submodule.disjoint_def]
  intro x hx hx'
  rw [← h1 i x hx]
  exact Submodule.iSup_induction _ (motive := fun x => π i x = 0) hx' (fun j y hy => by
    by_cases hij : j = i
    · rw [iSup_neg (not_not.2 hij), Submodule.mem_bot] at hy; rw [hy, map_zero]
    · rw [iSup_pos hij] at hy; exact h0 i j hij y hy) (map_zero _) fun y z hy hz => by simp only [map_add, hy, hz, add_zero]

/-- The same criterion for the submodule spanned by the family. -/
theorem isInternal_iSup {gr : ι → Submodule R M} (π : ι → M →ₗ[R] M)
    (h1 : ∀ i, ∀ x ∈ gr i, π i x = x) (h0 : ∀ i j, j ≠ i → ∀ x ∈ gr j, π i x = 0) :
    IsInternal fun i => (gr i).comap (⨆ i, gr i).subtype := by
  have hπ : ∀ i, ∀ x ∈ ⨆ i, gr i, π i x ∈ ⨆ i, gr i := fun i x hx =>
    Submodule.iSup_induction gr (motive := fun x => π i x ∈ ⨆ i, gr i) hx (fun j y hy => by
      by_cases hij : j = i
      · subst hij; simp only [h1 j y hy]; exact Submodule.mem_iSup_of_mem j hy
      · simp only [h0 i j hij y hy]; exact zero_mem _) (by simp only [map_zero]; exact zero_mem _)
      fun y z hy hz => by simp only [map_add]; exact add_mem hy hz
  refine isInternal_of_proj ?_ (fun i => (π i).restrict (hπ i)) (fun i x hx => Subtype.ext (h1 i x.1 hx))
    fun i j hij x hx => Subtype.ext (h0 i j hij x.1 hx)
  refine Submodule.map_injective_of_injective (⨆ i, gr i).injective_subtype ?_
  rw [Submodule.map_iSup, Submodule.map_top, Submodule.range_subtype]
  exact iSup_congr fun i => by rw [Submodule.map_comap_subtype, inf_eq_right]; exact le_iSup gr i

end Internal

section Hom

variable {R M N ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup ι]
  [DecidableEq ι] {gM : ι → Submodule R M} {gN : ι → Submodule R N}

/-- The part of degree `i` of a linear map between graded modules. -/
def homPart (hM : IsInternal gM) (hN : IsInternal gN) (i : ι) : (M →ₗ[R] N) →ₗ[R] M →ₗ[R] N where
  toFun φ := glue hM fun j => proj hN (j + i) ∘ₗ φ ∘ₗ (gM j).subtype
  map_add' φ ψ := hom_ext hM fun j x hx => by
    rw [LinearMap.add_apply, glue_apply hM _ hx, glue_apply hM _ hx, glue_apply hM _ hx]
    exact map_add (proj hN (j + i)) _ _
  map_smul' r φ := hom_ext hM fun j x hx => by
    rw [RingHom.id_apply, LinearMap.smul_apply, glue_apply hM _ hx, glue_apply hM _ hx]
    exact map_smul (proj hN (j + i)) _ _

theorem homPart_apply (hM : IsInternal gM) (hN : IsInternal gN) (i : ι) (φ : M →ₗ[R] N) {j : ι} {x : M} (hx : x ∈ gM j) :
    homPart hM hN i φ x = proj hN (j + i) (φ x) := glue_apply hM _ hx

theorem homPart_same (hM : IsInternal gM) (hN : IsInternal gN) {i : ι} {φ : M →ₗ[R] N}
    (h : ∀ j, ∀ x ∈ gM j, φ x ∈ gN (j + i)) : homPart hM hN i φ = φ :=
  hom_ext hM fun j x hx => by rw [homPart_apply hM hN i φ hx, proj_same hN (h j x hx)]

theorem homPart_ne (hM : IsInternal gM) (hN : IsInternal gN) {i i' : ι} (hi : i' ≠ i) {φ : M →ₗ[R] N}
    (h : ∀ j, ∀ x ∈ gM j, φ x ∈ gN (j + i')) : homPart hM hN i φ = 0 :=
  hom_ext hM fun j x hx => by
    rw [homPart_apply hM hN i φ hx, proj_ne hN (fun e => hi (add_left_cancel e)) (h j x hx), LinearMap.zero_apply]

end Hom

section Tensor

variable {R M N ι : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup ι]
  [DecidableEq ι] {gM : ι → Submodule R M} {gN : ι → Submodule R N}

variable (gM gN) in
/-- The grading of a tensor product: degree `n` is spanned by the products of parts of degrees `a` and `b` with
`a + b = n`. -/
def tensorGr (n : ι) : Submodule R (M ⊗[R] N) :=
  Submodule.span R {z | ∃ a b, a + b = n ∧ ∃ x ∈ gM a, ∃ y ∈ gN b, z = x ⊗ₜ y}

omit [DecidableEq ι] in
theorem tmul_mem {a b n : ι} (h : a + b = n) {x : M} (hx : x ∈ gM a) {y : N} (hy : y ∈ gN b) :
    x ⊗ₜ[R] y ∈ tensorGr gM gN n := Submodule.subset_span ⟨a, b, h, x, hx, y, hy, rfl⟩

theorem tensor_internal (hM : IsInternal gM) (hN : IsInternal gN) : IsInternal (tensorGr gM gN) := by
  let π : ι → M ⊗[R] N →ₗ[R] M ⊗[R] N := fun n => TensorProduct.lift
    (glue hM fun a => ((TensorProduct.mk R M N).compl₂ (proj hN (n - a))) ∘ₗ (gM a).subtype)
  have hπ : ∀ (n a : ι), ∀ x ∈ gM a, ∀ y : N, π n (x ⊗ₜ y) = x ⊗ₜ proj hN (n - a) y := fun n a x hx y => by
    exact LinearMap.congr_fun (glue_apply hM
      (fun a => ((TensorProduct.mk R M N).compl₂ (proj hN (n - a))) ∘ₗ (gM a).subtype) hx) y
  refine isInternal_of_proj ?_ π (fun n z hz => ?_) fun n m hnm z hz => ?_
  · rw [eq_top_iff, ← TensorProduct.span_tmul_eq_top, Submodule.span_le]
    rintro _ ⟨x, y, rfl⟩
    refine induction hM (p := fun x => x ⊗ₜ[R] y ∈ ⨆ i, tensorGr gM gN i) ?_ (fun x x' h h' => ?_) (fun a x hx => ?_) x
    · simp only [TensorProduct.zero_tmul]; exact zero_mem _
    · simp only [TensorProduct.add_tmul]; exact add_mem h h'
    · refine induction hN (p := fun y => x ⊗ₜ[R] y ∈ ⨆ i, tensorGr gM gN i) ?_ (fun x x' h h' => ?_) (fun b y hy => ?_) y
      · simp only [TensorProduct.tmul_zero]; exact zero_mem _
      · simp only [TensorProduct.tmul_add]; exact add_mem h h'
      · exact Submodule.mem_iSup_of_mem (a + b) (tmul_mem rfl hx hy)
  · refine Submodule.span_induction (p := fun z _ => π n z = z) ?_ (map_zero _) (fun x y _ _ hx hy => by
      simp only [map_add, hx, hy]) (fun r x _ hx => by simp only [map_smul, hx]) hz
    rintro _ ⟨a, b, rfl, x, hx, y, hy, rfl⟩
    rw [hπ _ a x hx, add_sub_cancel_left, proj_same hN hy]
  · refine Submodule.span_induction (p := fun z _ => π n z = 0) ?_ (map_zero _) (fun x y _ _ hx hy => by
      simp only [map_add, hx, hy, add_zero]) (fun r x _ hx => by simp only [map_smul, hx, smul_zero]) hz
    rintro _ ⟨a, b, rfl, x, hx, y, hy, rfl⟩
    rw [hπ _ a x hx, proj_ne hN (fun e => hnm (by rw [e]; exact add_sub_cancel a n)) hy, TensorProduct.tmul_zero]

end Tensor

end MathlibExt.DGBimodule
