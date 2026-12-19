import HeckeTemperleyLieb.KaroubiTLDecomp
import MathlibExt.MatrixSemisimple

/-!
# Wedderburn blocks of the Temperley–Lieb algebra at generic `q`

At generic `q` (every quantum integer `[k]`, `k ≥ 1`, a unit in the commutative ring `K`), the
endomorphism ring of any object of `Karoubi (TLCat K δ)` that is decomposed into simple objects
(`KaroubiTLDecomp.Decomp`) is the ring of **block-diagonal matrices**: square matrices over `K`,
indexed by the summands, whose entry `(i, j)` vanishes when the `i`-th and `j`-th summands are
different simple objects. For `N` strands the blocks have the ballot sizes of `decompT_mult`, so
`TL_N(δ)` is a product of full matrix rings `Mat_{ballot(N, j)}(K)`.

## How

A morphism `f : X ⟶ X` gives the matrix of scalars `Φ f i j = coef (ιⱼ ≫ f ≫ πᵢ)`. Here
`coef : Hom(S a, S b) → K` reads off the scalar: `Hom(S a, S b) = 0` for `a ≠ b`
(`hom_S_eq_zero`) and `End(S a) ≃+* K` (`endJWRectEquiv` for a Jones–Wenzl projector, `endT0Equiv`
below for the empty object). `coef` is additive and multiplicative, so inserting
`𝟙 = ∑ⱼ πⱼ ≫ ιⱼ` (`Decomp.total`) makes `Φ` a ring map; `ιᵢ ≫ πⱼ = 0` for `i ≠ j` makes it
injective and lets every block-diagonal matrix be reached.

## Main statements

Hypothesis `hg : ∀ k, IsUnit (qint δ (k + 1))`. Ring-first: `K` a commutative ring.

* `endT0Equiv : End (T δ 0) ≃+* K`.
* `coef`, `coef_comp`, `coef_add`, `coef_id`: the scalar of a morphism between simple objects.
* `Decomp.toMatrix D : End X →+* Matrix D.J D.J K` and `Decomp.toMatrix_injective`.
* `Decomp.range_toMatrix`: its range is the set of block-diagonal matrices `Decomp.blockDiag`.
* `Decomp.endEquiv D : End X ≃+* (D.toMatrix).range`.
* `tlWedderburn hg n : TLFin K δ n ≃+* (toMatrix (decompT hg (n + 1))).range`: **the Wedderburn
  decomposition of `TL_{n+1}(δ)`**, with blocks of sizes `tlMult (n + 1) t`, the ballot numbers
  (`tlMult_ballot`); `tlWedderburn_block_card` counts the summands of each block.
* `blockEquiv s`: block-diagonal matrices for a labelling `s` are the product of their diagonal
  blocks `Matrix (Block s t) (Block s t) K`.
* Over a field `F`, with every `[k]` nonzero: `tlBlocks : TL_{n+1}(δ) ≃+* ∏ₜ Mat_{m(t)}(F)`,
  `tl_isSemisimpleRing`, and **`Ext¹` vanishing** in the form that every module over
  `TL_{n+1}(δ)` is semisimple (`tl_isSemisimpleModule`), so every submodule has a complement
  (`tl_exists_isCompl`) and every short exact sequence of modules splits.
* Non-vacuity at `δ = 5/2` over `ℚ`.

## Not proved here

* Vanishing of the Hochschild cohomology `HH²(TL_{n+1}(δ))` (rigidity of the algebra under
  deformation). Over a field it follows from separability of a split semisimple algebra, which
  needs the enveloping algebra `A ⊗ Aᵒᵖ`; that is not formalised here.
* Over a commutative ring that is not a field, `Ext¹` between arbitrary modules need not vanish
  (a matrix ring over `K` has the module category of `K`), so the module statements are over a
  field only. The ring isomorphism `tlWedderburn` holds over every commutative ring.

No `sorry`, no axiom, no `native_decide`.

-- Ref: [goodman-delaharpe-jones1989] Goodman, de la Harpe, Jones, Coxeter Graphs and Towers of Algebras, MSRI Publ. 14 (1989), chapter 2 (Temperley–Lieb tower, generic semisimplicity)
-/

set_option autoImplicit false

universe u

namespace QOU.HeckeTemperleyLieb.KaroubiTLWedderburn

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect
open QOU.HeckeTemperleyLieb.KaroubiTLDecomp
open RTL

variable {K : Type u} [CommRing K] {δ : K}

/-! ## `End` of the empty object is `K` -/

section End0

theorem diagram00_eq (d : TLDiagram 0 0) : d = TLDiagram.id 0 := by
  apply TLDiagram.ext'
  have h1 := d.len
  have h2 := (TLDiagram.id 0).len
  simp only [Nat.add_zero] at h1 h2
  rw [List.length_eq_zero_iff.mp h1, List.length_eq_zero_iff.mp h2]

/-- Every endomorphism of the empty object is a scalar multiple of the identity. -/
theorem end0_eq_smul (f : obj δ 0 ⟶ obj δ 0) : f = f (TLDiagram.id 0) • 𝟙 (obj δ 0) := by
  funext d
  rw [diagram00_eq d, hom_smul_apply, id_eq_dg]
  simp [dg]

/-- **`End` of the empty object is `K`**, in the Karoubi envelope: the value on the empty diagram. -/
noncomputable def endT0Equiv : End (T δ 0) ≃+* K where
  toFun g := g.f (TLDiagram.id 0)
  invFun c := ⟨c • 𝟙 (obj δ 0), by simp⟩
  left_inv g := by
    apply Karoubi.hom_ext
    exact (end0_eq_smul g.f).symm
  right_inv c := by
    show (c • 𝟙 (obj δ 0)) (TLDiagram.id 0) = c
    rw [hom_smul_apply, id_eq_dg]
    simp [dg]
  map_mul' g h := by
    show (h ≫ g).f (TLDiagram.id 0) = g.f (TLDiagram.id 0) * h.f (TLDiagram.id 0)
    rw [Karoubi.comp_f, end0_eq_smul h.f, end0_eq_smul g.f, Linear.smul_comp, Linear.comp_smul]
    have hid : (dg (TLDiagram.id 0) ≫ dg (TLDiagram.id 0) : obj δ 0 ⟶ obj δ 0) =
        dg (TLDiagram.id 0) := by
      rw [← id_eq_dg]; exact Category.comp_id _
    simp only [hom_smul_apply, id_eq_dg, hid, dg, if_true, mul_one]
    ring
  map_add' g h := by
    show (g + h).f (TLDiagram.id 0) = g.f (TLDiagram.id 0) + h.f (TLDiagram.id 0)
    rfl

end End0

/-! ## The scalar of a morphism between simple objects -/

section Coef

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

/-- `End(S t) ≃+* K` for every simple object. -/
noncomputable def endS : ∀ t, End (S hg t) ≃+* K
  | 0 => endT0Equiv
  | s + 1 => KaroubiTLSemisimple.endJWRectEquiv δ s (hgB hg s)

variable {hg}

/-- The scalar of a morphism between simple objects: zero between different simple objects,
and the `End(S b) ≃+* K` value between equal ones. -/
noncomputable def coef {a b : ℕ} (g : S hg a ⟶ S hg b) : K :=
  if h : a = b then endS hg b (eqToHom (congrArg (S hg) h).symm ≫ g) else 0

theorem coef_self {a : ℕ} (g : S hg a ⟶ S hg a) : coef g = endS hg a g := by
  simp [coef]

theorem coef_zero {a b : ℕ} : coef (0 : S hg a ⟶ S hg b) = 0 := by
  unfold coef
  split_ifs with h
  · subst h; simp only [eqToHom_refl, Category.id_comp, map_zero]
  · rfl

theorem coef_add {a b : ℕ} (g g' : S hg a ⟶ S hg b) : coef (g + g') = coef g + coef g' := by
  unfold coef
  split_ifs with h
  · subst h; simp only [eqToHom_refl, Category.id_comp, map_add]
  · simp

theorem coef_id (a : ℕ) : coef (𝟙 (S hg a)) = 1 := by
  rw [coef_self]
  exact map_one (endS hg a)

theorem coef_comp {a b c : ℕ} (g : S hg a ⟶ S hg b) (g' : S hg b ⟶ S hg c) :
    coef (g ≫ g') = coef g * coef g' := by
  by_cases hab : a = b
  · subst hab
    by_cases hbc : a = c
    · subst hbc
      rw [coef_self, coef_self, coef_self, ← End.mul_def, map_mul, mul_comm]
    · rw [hom_S_eq_zero hg hbc g', Limits.comp_zero, coef_zero, mul_zero]
  · rw [hom_S_eq_zero hg hab g, Limits.zero_comp, coef_zero, coef_zero, zero_mul]

/-- `coef` as an additive map. -/
noncomputable def coefHom (a b : ℕ) : (S hg a ⟶ S hg b) →+ K where
  toFun := coef
  map_zero' := coef_zero
  map_add' := coef_add

/-- The morphism with a given scalar: `c` on `End(S a)` transported to `S b` if `a = b`, else `0`. -/
noncomputable def lift (a b : ℕ) (c : K) : S hg a ⟶ S hg b :=
  if h : a = b then (endS hg a).symm c ≫ eqToHom (congrArg (S hg) h) else 0

theorem coef_lift (a b : ℕ) (c : K) (h : a = b) : coef (lift (hg := hg) a b c) = c := by
  subst h
  simp [lift, coef_self]

/-- `coef` is injective. -/
theorem eq_of_coef_eq {a b : ℕ} (g g' : S hg a ⟶ S hg b) (h : coef g = coef g') : g = g' := by
  by_cases hab : a = b
  · subst hab
    rw [coef_self, coef_self] at h
    exact (endS hg a).injective h
  · rw [hom_S_eq_zero hg hab g, hom_S_eq_zero hg hab g']

theorem coef_sum {a b : ℕ} {ι : Type*} (s : Finset ι) (g : ι → (S hg a ⟶ S hg b)) :
    coef (∑ j ∈ s, g j) = ∑ j ∈ s, coef (g j) :=
  map_sum (coefHom a b) g s

end Coef

end QOU.HeckeTemperleyLieb.KaroubiTLWedderburn

namespace QOU.HeckeTemperleyLieb.KaroubiTLDecomp

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect
open RTL

variable {K : Type u} [CommRing K] {δ : K}
open QOU.HeckeTemperleyLieb.KaroubiTLWedderburn

/-! ## The matrix of an endomorphism of a decomposed object -/

section Matrix

variable {hg} {X : Karoubi (TLCat K δ)} (D : Decomp hg X)

/-- Composing with the inclusions and projections of a decomposition: summing `πⱼ ≫ (ιⱼ ≫ u)`
over `j` gives back `u`. -/
theorem Decomp.sum_π_ι_comp {Y : Karoubi (TLCat K δ)} (u : X ⟶ Y) :
    ∑ j, D.π j ≫ D.ι j ≫ u = u := by
  simp_rw [← Category.assoc, ← Preadditive.sum_comp, D.total, Category.id_comp]

/-- `ιₖ ≫ πⱼ ≫ v` summed over `j` keeps only `j = k`. -/
theorem Decomp.sum_ι_π_comp (k : D.J) {Y : Karoubi (TLCat K δ)} (v : ∀ j, S hg (D.s j) ⟶ Y) :
    ∑ j, D.ι k ≫ D.π j ≫ v j = v k := by
  rw [Finset.sum_eq_single k]
  · rw [← Category.assoc, D.ι_π, Category.id_comp]
  · intro j _ hjk
    rw [← Category.assoc, D.ι_π_ne k j (Ne.symm hjk), Limits.zero_comp]
  · intro h; exact absurd (Finset.mem_univ k) h

/-- `u ≫ ιⱼ ≫ πₗ` summed over `j` keeps only `j = l`. -/
theorem Decomp.sum_comp_ι_π (l : D.J) {Y : Karoubi (TLCat K δ)} (u : ∀ j, Y ⟶ S hg (D.s j)) :
    ∑ j, u j ≫ D.ι j ≫ D.π l = u l := by
  rw [Finset.sum_eq_single l]
  · rw [D.ι_π, Category.comp_id]
  · intro j _ hjl
    rw [D.ι_π_ne j l hjl, Limits.comp_zero]
  · intro h; exact absurd (Finset.mem_univ l) h

/-- **The matrix of an endomorphism**: entry `(i, j)` is the scalar of `ιⱼ ≫ f ≫ πᵢ`. A ring
map, because `𝟙 = ∑ⱼ πⱼ ≫ ιⱼ` and `coef` is additive and multiplicative. -/
noncomputable def Decomp.toMatrix : End X →+* Matrix D.J D.J K where
  toFun f := Matrix.of fun i j => coef (D.ι j ≫ f ≫ D.π i)
  map_one' := by
    ext i j
    simp only [Matrix.of_apply, Matrix.one_apply]
    show coef (D.ι j ≫ 𝟙 X ≫ D.π i) = _
    rw [Category.id_comp]
    by_cases hij : i = j
    · subst hij; rw [D.ι_π, coef_id, if_pos rfl]
    · rw [D.ι_π_ne j i (Ne.symm hij), coef_zero, if_neg hij]
  map_mul' f g := by
    ext i k
    simp only [Matrix.of_apply, Matrix.mul_apply]
    show coef (D.ι k ≫ (g ≫ f) ≫ D.π i) = _
    have h : D.ι k ≫ (g ≫ f) ≫ D.π i = ∑ j, (D.ι k ≫ g ≫ D.π j) ≫ (D.ι j ≫ f ≫ D.π i) := by
      conv_lhs => rw [Category.assoc, ← D.sum_π_ι_comp (f ≫ D.π i)]
      simp only [Preadditive.comp_sum, Category.assoc]
    rw [h, coef_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [coef_comp, mul_comm]
  map_zero' := by
    ext i j
    show coef (D.ι j ≫ (0 : X ⟶ X) ≫ D.π i) = 0
    rw [Limits.zero_comp, Limits.comp_zero, coef_zero]
  map_add' f g := by
    ext i j
    simp only [Matrix.of_apply, Matrix.add_apply]
    rw [Preadditive.add_comp, Preadditive.comp_add, coef_add]

theorem Decomp.toMatrix_apply (f : End X) (i j : D.J) :
    D.toMatrix f i j = coef (D.ι j ≫ f ≫ D.π i) := rfl

/-- Every endomorphism is the sum of its pieces `πⱼ ≫ (ιⱼ ≫ f ≫ πᵢ) ≫ ιᵢ`. -/
theorem Decomp.eq_sum_pieces (f : X ⟶ X) :
    f = ∑ j, ∑ i, D.π j ≫ (D.ι j ≫ f ≫ D.π i) ≫ D.ι i := by
  conv_lhs => rw [← D.sum_π_ι_comp f]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Preadditive.comp_sum]
  congr 1
  simp only [Category.assoc]
  rw [← Preadditive.comp_sum, ← Preadditive.comp_sum, D.total, Category.comp_id]

/-- **The matrix determines the endomorphism.** -/
theorem Decomp.toMatrix_injective : Function.Injective D.toMatrix := by
  intro f g h
  have hp : ∀ i j, D.ι j ≫ f ≫ D.π i = D.ι j ≫ g ≫ D.π i := fun i j =>
    eq_of_coef_eq _ _ (by
      have := congrFun (congrFun h i) j
      rwa [Decomp.toMatrix_apply, Decomp.toMatrix_apply] at this)
  rw [D.eq_sum_pieces f, D.eq_sum_pieces g]
  simp_rw [hp]

/-- The block-diagonal matrices: entry `(i, j)` vanishes when the `i`-th and `j`-th summands are
different simple objects. -/
def Decomp.blockDiag : Set (Matrix D.J D.J K) :=
  {M | ∀ i j, D.s i ≠ D.s j → M i j = 0}

/-- **The range of `toMatrix` is exactly the block-diagonal matrices.** -/
theorem Decomp.range_toMatrix : Set.range D.toMatrix = D.blockDiag := by
  ext M
  constructor
  · rintro ⟨f, rfl⟩ i j hij
    rw [Decomp.toMatrix_apply, hom_S_eq_zero hg (Ne.symm hij) (D.ι j ≫ f ≫ D.π i), coef_zero]
  · intro hM
    refine ⟨∑ i, ∑ j, D.π j ≫ lift (hg := hg) (D.s j) (D.s i) (M i j) ≫ D.ι i, ?_⟩
    ext l k
    rw [Decomp.toMatrix_apply, Preadditive.sum_comp, Preadditive.comp_sum]
    have h1 : ∀ i, D.ι k ≫ (∑ j, D.π j ≫ lift (hg := hg) (D.s j) (D.s i) (M i j) ≫ D.ι i) ≫ D.π l =
        lift (hg := hg) (D.s k) (D.s i) (M i k) ≫ D.ι i ≫ D.π l := by
      intro i
      rw [Preadditive.sum_comp, Preadditive.comp_sum]
      simp only [Category.assoc]
      exact D.sum_ι_π_comp k (fun j => lift (D.s j) (D.s i) (M i j) ≫ D.ι i ≫ D.π l)
    simp_rw [h1]
    rw [D.sum_comp_ι_π l (fun i => lift (hg := hg) (D.s k) (D.s i) (M i k))]
    by_cases hkl : D.s k = D.s l
    · rw [coef_lift _ _ _ hkl]
    · rw [hM l k (Ne.symm hkl)]
      unfold KaroubiTLWedderburn.lift
      rw [dif_neg hkl, coef_zero]

/-- **Wedderburn for a decomposed object:** `End X` is the ring of block-diagonal matrices
(as a subring of `Matrix D.J D.J K`, `range_toMatrix`). -/
noncomputable def Decomp.endEquiv : End X ≃+* D.toMatrix.range :=
  RingEquiv.ofBijective D.toMatrix.rangeRestrict
    ⟨fun _ _ h => D.toMatrix_injective (congrArg Subtype.val h), D.toMatrix.rangeRestrict_surjective⟩

end Matrix

end QOU.HeckeTemperleyLieb.KaroubiTLDecomp

namespace QOU.HeckeTemperleyLieb.KaroubiTLWedderburn

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect
open RTL

variable {K : Type u} [CommRing K] {δ : K}
open QOU.HeckeTemperleyLieb.KaroubiTLDecomp

/-! ## The Temperley–Lieb algebra -/

section TL

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

/-- `End` in `TLCat` and in its Karoubi envelope agree for the identity idempotent. -/
noncomputable def endToKaroubi (N : ℕ) : End (obj δ N) ≃+* End (T δ N) :=
  { (Functor.FullyFaithful.ofFullyFaithful (toKaroubi (TLCat K δ))).mulEquivEnd (obj δ N) with
    map_add' := fun _ _ => (toKaroubi (TLCat K δ)).map_add }

/-- **Wedderburn decomposition of `TL_{n+1}(δ)` at generic `q`.** The algebra is isomorphic to the
ring of block-diagonal matrices over the summands of `decompT hg (n + 1)`; the block of the simple
object with `t` strands has size `tlMult (n + 1) t` (`decompT_mult`), the ballot number
`C(n + 1, j) − C(n + 1, j − 1)` for `t = n + 1 − 2j` (`tlMult_ballot`). -/
noncomputable def tlWedderburn (n : ℕ) :
    TLFin K δ n ≃+* (Decomp.toMatrix (decompT hg (n + 1))).range :=
  ((TLRect.toEndEquiv δ n).toRingEquiv.trans (endToKaroubi (n + 1))).trans
    (Decomp.endEquiv (decompT hg (n + 1)))

/-- The block sizes: the number of summands that are the simple object with `t` strands. -/
theorem tlWedderburn_block_card (N t : ℕ) :
    (Finset.univ.filter fun j => (decompT hg N).s j = t).card = tlMult N t := by
  rw [← decompT_mult hg N t, Decomp.mult, Finset.card_filter]

end TL

/-! ## Block-diagonal matrices are a product of full matrix rings -/

section Blocks

variable {J τ : Type*} [Fintype J] [DecidableEq J] [DecidableEq τ] (s : J → τ)

/-- The block-diagonal matrices for the labelling `s`, as a subring. -/
def blockSubring : Subring (Matrix J J K) where
  carrier := {M | ∀ i j, s i ≠ s j → M i j = 0}
  one_mem' i j h := by
    rw [Matrix.one_apply, if_neg]
    rintro rfl
    exact h rfl
  mul_mem' {M N} hM hN i j h := by
    rw [Matrix.mul_apply]
    refine Finset.sum_eq_zero fun k _ => ?_
    by_cases hik : s i = s k
    · rw [hN k j (hik ▸ h), mul_zero]
    · rw [hM i k hik, zero_mul]
  zero_mem' _ _ _ := rfl
  add_mem' {M N} hM hN i j h := by
    rw [Matrix.add_apply, hM i j h, hN i j h, add_zero]
  neg_mem' {M} hM i j h := by
    rw [Matrix.neg_apply, hM i j h, neg_zero]

/-- One block: the summands with label `t`. -/
abbrev Block (t : Set.range s) : Type _ := {j // s j = t.1}

omit [CommRing K] [Fintype J] [DecidableEq J] [DecidableEq τ] in
theorem pi_congr (F : ∀ t : Set.range s, Matrix (Block s t) (Block s t) K)
    {t t' : Set.range s} (h : t = t') (a b : Block s t) (a' b' : Block s t')
    (ha : a.1 = a'.1) (hb : b.1 = b'.1) : F t a b = F t' a' b' := by
  subst h
  rw [Subtype.ext ha, Subtype.ext hb]

/-- **Block-diagonal matrices are the product of the diagonal blocks.** -/
noncomputable def blockEquiv :
    blockSubring (K := K) s ≃+* ∀ t : Set.range s, Matrix (Block s t) (Block s t) K where
  toFun M t a b := M.1 a.1 b.1
  invFun F := ⟨Matrix.of fun i j => if h : s i = s j then
      F ⟨s i, i, rfl⟩ ⟨i, rfl⟩ ⟨j, h.symm⟩ else 0, fun i j h => by simp [h]⟩
  left_inv M := by
    ext i j
    simp only [Matrix.of_apply]
    split_ifs with h
    · rfl
    · exact (M.2 i j h).symm
  right_inv F := by
    funext t a b
    simp only [Matrix.of_apply]
    rw [dif_pos (a.2.trans b.2.symm)]
    exact pi_congr s F (Subtype.ext a.2) _ _ _ _ rfl rfl
  map_mul' M N := by
    funext t a b
    simp only [Subring.coe_mul, Matrix.mul_apply, Pi.mul_apply]
    rw [← Finset.sum_filter_of_ne (p := fun k => s k = t.1)]
    · exact Finset.sum_subtype _ (fun k => by simp) (fun k => M.1 a.1 k * N.1 k b.1)
    · intro k _ hk
      by_contra hkt
      apply hk
      rw [M.2 a.1 k (fun h => hkt (h ▸ a.2)), zero_mul]
  map_add' M N := by
    funext t a b
    rfl

end Blocks

/-! ## Over a field: semisimplicity, so every module splits -/

section Field

variable {F : Type u} [Field F] {δ' : F} (hgF : ∀ k, IsUnit (qint δ' (k + 1)))

/-- **`TL_{n+1}(δ)` is a product of full matrix rings over `F`** when every `[k]` is nonzero. -/
noncomputable def tlBlocks (n : ℕ) :
    TLFin F δ' n ≃+* ∀ t : Set.range (decompT hgF (n + 1)).s,
      Matrix (Block (decompT hgF (n + 1)).s t) (Block (decompT hgF (n + 1)).s t) F :=
  ((tlWedderburn hgF n).trans (RingEquiv.subringCongr (by
      ext M
      rw [RingHom.mem_range, ← Set.mem_range, Decomp.range_toMatrix]
      rfl))).trans (blockEquiv (decompT hgF (n + 1)).s)

include hgF in
/-- **Semisimplicity of `TL_{n+1}(δ)` at generic `q` over a field.** -/
theorem tl_isSemisimpleRing (n : ℕ) : IsSemisimpleRing (TLFin F δ' n) :=
  (tlBlocks hgF n).symm.isSemisimpleRing

include hgF in
/-- **`Ext¹` vanishes: every module over `TL_{n+1}(δ)` is semisimple** at generic `q` over a
field, so every submodule has a complement and every short exact sequence of modules splits. -/
theorem tl_isSemisimpleModule (n : ℕ) (M : Type*) [AddCommGroup M] [Module (TLFin F δ' n) M] :
    IsSemisimpleModule (TLFin F δ' n) M :=
  haveI := tl_isSemisimpleRing hgF n
  inferInstance

include hgF in
theorem tl_exists_isCompl (n : ℕ) {M : Type*} [AddCommGroup M] [Module (TLFin F δ' n) M]
    (N : Submodule (TLFin F δ' n) M) : ∃ N', IsCompl N N' :=
  haveI := tl_isSemisimpleModule hgF n M
  exists_isCompl N

end Field

/-! ## Non-vacuity at `δ = 5/2` over `ℚ` -/

/-- `TL_4(5/2)` over `ℚ` is semisimple. -/
example : IsSemisimpleRing (TLFin ℚ (5 / 2 : ℚ) 3) := tl_isSemisimpleRing hg52 3

/-- In `TL_4(5/2)` the block of the two-strand simple object has size `3`. -/
example : (Finset.univ.filter fun j => (decompT hg52 4).s j = 2).card = 3 := by
  rw [tlWedderburn_block_card]; decide

end QOU.HeckeTemperleyLieb.KaroubiTLWedderburn
