import HeckeTemperleyLieb.KaroubiTLDecomp
import MathlibExt.EndSemisimpleGeneral

/-!
# Wedderburn blocks of the Temperley–Lieb algebra at generic `q`

At generic `q` (every quantum integer `[k]`, `k ≥ 1`, a unit in the commutative ring `K`), the
endomorphism ring of any object of `Karoubi (TLCat K δ)` that is decomposed into simple objects
(`KaroubiTLDecomp.Decomp`) is a product, over the simple objects `S t` that occur, of the
endomorphism rings `End_K(K^{m(t)})` of free modules, `m(t)` the number of summands isomorphic to
`S t`. For `N` strands the `m(t)` are the ballot numbers of `decompT_mult`, so `TL_N(δ)` is a
product of full endomorphism rings of free modules of ballot rank.

## How

A morphism `f : X ⟶ X` has scalars `Decomp.entry f i j = coef (ιⱼ ≫ f ≫ πᵢ)`. Here
`coef : Hom(S a, S b) → K` reads off the scalar: `Hom(S a, S b) = 0` for `a ≠ b`
(`hom_S_eq_zero`) and `End(S a) ≃+* K` (`endJWRectEquiv` for a Jones–Wenzl projector, `endT0Equiv`
below for the empty object). `coef` is additive and multiplicative, so inserting
`𝟙 = ∑ⱼ πⱼ ≫ ιⱼ` (`Decomp.total`) makes the scalars multiply like composition (`entry_mul`); they
vanish between different simple objects (`entry_eq_zero`). On block `t`, `f` therefore acts on the
free module `Block s t → K` (`toBlocks`); `ιᵢ ≫ πⱼ = 0` for `i ≠ j` makes this injective and lets
every family of block endomorphisms be reached. The statements use `Module.End`, not `Matrix`.

## Main statements

Hypothesis `hg : ∀ k, IsUnit (qint δ (k + 1))`. Ring-first: `K` a commutative ring.

* `endT0Equiv : End (T δ 0) ≃+* K`.
* `coef`, `coef_comp`, `coef_add`, `coef_id`: the scalar of a morphism between simple objects.
* `Decomp.entry`, `entry_mul`, `entry_eq_zero`, `eq_of_entry_eq`, `exists_entry_eq`.
* `endEquiv D : End X ≃+* ∀ t, Module.End K (Block D.s t → K)`.
* `tlWedderburn hg n : TLFin K δ n ≃+* ∀ t, Module.End K (Block (decompT hg (n + 1)).s t → K)`:
  **the Wedderburn decomposition of `TL_{n+1}(δ)`**; `tlWedderburn_block_card` gives the block
  ranks `tlMult (n + 1) t`, the ballot numbers (`tlMult_ballot`).
* `tl_isSemisimpleRing`, and **`Ext¹` vanishing** in the form `tl_exists_isCompl`: every
  submodule of every `TL_{n+1}(δ)`-module has a complement, so every short exact sequence of
  modules splits. Both take as a named hypothesis that the rings `Module.End K (W → K)` are
  semisimple, which holds over a semisimple ring (`EndSemisimpleGeneral`); it is discharged over `ℚ` below.
* Non-vacuity at `δ = 5/2` over `ℚ`: semisimple, complements exist, the `t = 2` block of
  `TL_4` has rank 3.

## Not proved here

* Vanishing of the Hochschild cohomology `HH¹`, `HH²` (rigidity): proved in
  `KaroubiTLRigidity`, from a separability family carried along `tlWedderburn`.
* Over a commutative ring that is not semisimple, `Ext¹` between arbitrary modules need not
  vanish (`End_K(K^m)` has the module category of `K`), hence the hypothesis on `K`. The ring
  isomorphism `tlWedderburn` holds over every commutative ring.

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
  toFun g := g.asHom.f (TLDiagram.id 0)
  invFun c := End.of ⟨c • 𝟙 (obj δ 0), by simp⟩
  left_inv g := by
    apply End.ext
    apply Karoubi.hom_ext
    exact (end0_eq_smul g.asHom.f).symm
  right_inv c := by
    show (c • 𝟙 (obj δ 0)) (TLDiagram.id 0) = c
    rw [hom_smul_apply, id_eq_dg]
    simp [dg]
  map_mul' g h := by
    show (h.asHom ≫ g.asHom).f (TLDiagram.id 0) =
      g.asHom.f (TLDiagram.id 0) * h.asHom.f (TLDiagram.id 0)
    rw [Karoubi.comp_f, end0_eq_smul h.asHom.f, end0_eq_smul g.asHom.f, Linear.smul_comp,
      Linear.comp_smul]
    have hid : (dg (TLDiagram.id 0) ≫ dg (TLDiagram.id 0) : obj δ 0 ⟶ obj δ 0) =
        dg (TLDiagram.id 0) := by
      rw [← id_eq_dg]; exact Category.comp_id _
    simp only [hom_smul_apply, id_eq_dg, hid, dg, if_true, mul_one]
    ring
  map_add' g h := by
    show (g + h).asHom.f (TLDiagram.id 0) = g.asHom.f (TLDiagram.id 0) + h.asHom.f (TLDiagram.id 0)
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

omit [CommRing K] in
theorem endOf_zero' {C : Type*} [Category C] [Preadditive C] {X : C} :
    End.of (0 : X ⟶ X) = 0 := rfl

omit [CommRing K] in
theorem endOf_add' {C : Type*} [Category C] [Preadditive C] {X : C} (f g : X ⟶ X) :
    End.of (f + g) = End.of f + End.of g := rfl

omit [CommRing K] in
theorem endOf_comp' {C : Type*} [Category C] {X : C} (f g : X ⟶ X) :
    End.of (f ≫ g) = End.of g * End.of f := rfl

/-- The scalar of a morphism between simple objects: zero between different simple objects,
and the `End(S b) ≃+* K` value between equal ones. -/
noncomputable def coef {a b : ℕ} (g : S hg a ⟶ S hg b) : K :=
  if h : a = b then endS hg b (End.of (eqToHom (congrArg (S hg) h).symm ≫ g)) else 0

theorem coef_self {a : ℕ} (g : S hg a ⟶ S hg a) : coef g = endS hg a (End.of g) := by
  simp [coef]

theorem coef_zero {a b : ℕ} : coef (0 : S hg a ⟶ S hg b) = 0 := by
  unfold coef
  split_ifs with h
  · subst h; simp only [eqToHom_refl, Category.id_comp, endOf_zero', map_zero]
  · rfl

theorem coef_add {a b : ℕ} (g g' : S hg a ⟶ S hg b) : coef (g + g') = coef g + coef g' := by
  unfold coef
  split_ifs with h
  · subst h; simp only [eqToHom_refl, Category.id_comp, endOf_add', map_add]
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
      rw [coef_self, coef_self, coef_self, endOf_comp', map_mul, mul_comm]
    · rw [hom_S_eq_zero hg hbc g', Limits.comp_zero, coef_zero, mul_zero]
  · rw [hom_S_eq_zero hg hab g, Limits.zero_comp, coef_zero, coef_zero, zero_mul]

/-- `coef` as an additive map. -/
noncomputable def coefHom (a b : ℕ) : (S hg a ⟶ S hg b) →+ K where
  toFun := coef
  map_zero' := coef_zero
  map_add' := coef_add

/-- The morphism with a given scalar: `c` on `End(S a)` transported to `S b` if `a = b`, else `0`. -/
noncomputable def lift (a b : ℕ) (c : K) : S hg a ⟶ S hg b :=
  if h : a = b then ((endS hg a).symm c).asHom ≫ eqToHom (congrArg (S hg) h) else 0

theorem coef_lift (a b : ℕ) (c : K) (h : a = b) : coef (lift (hg := hg) a b c) = c := by
  subst h
  simp only [lift, coef_self, dite_true, eqToHom_refl, Category.comp_id]
  exact (endS hg a).apply_symm_apply c

/-- `coef` is injective. -/
theorem eq_of_coef_eq {a b : ℕ} (g g' : S hg a ⟶ S hg b) (h : coef g = coef g') : g = g' := by
  by_cases hab : a = b
  · subst hab
    rw [coef_self, coef_self] at h
    exact congrArg End.asHom ((endS hg a).injective h)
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

/-! ## The scalars of an endomorphism of a decomposed object -/

section Entries

variable {hg} {X : Karoubi (TLCat K δ)} (D : Decomp hg X)

/-- Summing `πⱼ ≫ (ιⱼ ≫ u)` over `j` gives back `u`. -/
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

/-- The scalar of `ιⱼ ≫ f ≫ πᵢ`: how `f` sends the `j`-th summand into the `i`-th. -/
noncomputable def Decomp.entry (f : End X) (i j : D.J) : K := coef (D.ι j ≫ f.asHom ≫ D.π i)

theorem Decomp.entry_one (i j : D.J) : D.entry 1 i j = if i = j then 1 else 0 := by
  show coef (D.ι j ≫ 𝟙 X ≫ D.π i) = _
  rw [Category.id_comp]
  by_cases hij : i = j
  · subst hij; rw [D.ι_π, coef_id, if_pos rfl]
  · rw [D.ι_π_ne j i (Ne.symm hij), coef_zero, if_neg hij]

theorem Decomp.entry_mul (f g : End X) (i k : D.J) :
    D.entry (f * g) i k = ∑ j, D.entry f i j * D.entry g j k := by
  show coef (D.ι k ≫ (g.asHom ≫ f.asHom) ≫ D.π i) = _
  have h : D.ι k ≫ (g.asHom ≫ f.asHom) ≫ D.π i =
      ∑ j, (D.ι k ≫ g.asHom ≫ D.π j) ≫ (D.ι j ≫ f.asHom ≫ D.π i) := by
    conv_lhs => rw [Category.assoc, ← D.sum_π_ι_comp (f.asHom ≫ D.π i)]
    simp only [Preadditive.comp_sum, Category.assoc]
  rw [h, coef_sum]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [coef_comp, mul_comm]
  rfl

theorem Decomp.entry_add (f g : End X) (i j : D.J) :
    D.entry (f + g) i j = D.entry f i j + D.entry g i j := by
  show coef (D.ι j ≫ (f.asHom + g.asHom) ≫ D.π i) = _
  rw [Preadditive.add_comp, Preadditive.comp_add, coef_add]
  rfl

theorem Decomp.entry_zero (i j : D.J) : D.entry (0 : End X) i j = 0 := by
  show coef (D.ι j ≫ (0 : X ⟶ X) ≫ D.π i) = 0
  rw [Limits.zero_comp, Limits.comp_zero, coef_zero]

/-- Entries between different simple objects vanish. -/
theorem Decomp.entry_eq_zero (f : End X) {i j : D.J} (h : D.s i ≠ D.s j) : D.entry f i j = 0 := by
  rw [Decomp.entry, hom_S_eq_zero hg (Ne.symm h) (D.ι j ≫ f.asHom ≫ D.π i), coef_zero]

/-- Every endomorphism is the sum of its pieces `πⱼ ≫ (ιⱼ ≫ f ≫ πᵢ) ≫ ιᵢ`. -/
theorem Decomp.eq_sum_pieces (f : X ⟶ X) :
    f = ∑ j, ∑ i, D.π j ≫ (D.ι j ≫ f ≫ D.π i) ≫ D.ι i := by
  conv_lhs => rw [← D.sum_π_ι_comp f]
  refine Finset.sum_congr rfl fun j _ => ?_
  rw [← Preadditive.comp_sum]
  congr 1
  simp only [Category.assoc]
  rw [← Preadditive.comp_sum, ← Preadditive.comp_sum, D.total, Category.comp_id]

/-- **The entries determine the endomorphism.** -/
theorem Decomp.eq_of_entry_eq {f g : End X} (h : ∀ i j, D.entry f i j = D.entry g i j) :
    f = g := by
  have hp : ∀ i j, D.ι j ≫ f.asHom ≫ D.π i = D.ι j ≫ g.asHom ≫ D.π i := fun i j =>
    eq_of_coef_eq _ _ (h i j)
  apply End.ext
  rw [D.eq_sum_pieces f.asHom, D.eq_sum_pieces g.asHom]
  simp_rw [hp]

/-- **Every block-diagonal array of scalars is reached.** -/
theorem Decomp.exists_entry_eq (e : D.J → D.J → K) (he : ∀ i j, D.s i ≠ D.s j → e i j = 0) :
    ∃ f : End X, ∀ i j, D.entry f i j = e i j := by
  refine ⟨End.of (∑ i, ∑ j, D.π j ≫ lift (hg := hg) (D.s j) (D.s i) (e i j) ≫ D.ι i),
    fun l k => ?_⟩
  show coef (D.ι k ≫ (∑ i, ∑ j, D.π j ≫ lift (hg := hg) (D.s j) (D.s i) (e i j) ≫ D.ι i) ≫
    D.π l) = e l k
  rw [Preadditive.sum_comp, Preadditive.comp_sum]
  have h1 : ∀ i, D.ι k ≫ (∑ j, D.π j ≫ lift (hg := hg) (D.s j) (D.s i) (e i j) ≫ D.ι i) ≫ D.π l =
      lift (hg := hg) (D.s k) (D.s i) (e i k) ≫ D.ι i ≫ D.π l := by
    intro i
    rw [Preadditive.sum_comp, Preadditive.comp_sum]
    simp only [Category.assoc]
    exact D.sum_ι_π_comp k (fun j => lift (D.s j) (D.s i) (e i j) ≫ D.ι i ≫ D.π l)
  simp_rw [h1]
  rw [D.sum_comp_ι_π l (fun i => lift (hg := hg) (D.s k) (D.s i) (e i k))]
  by_cases hkl : D.s k = D.s l
  · rw [coef_lift _ _ _ hkl]
  · rw [he l k (Ne.symm hkl)]
    unfold KaroubiTLWedderburn.lift
    rw [dif_neg hkl, coef_zero]

end Entries

end QOU.HeckeTemperleyLieb.KaroubiTLDecomp

namespace QOU.HeckeTemperleyLieb.KaroubiTLWedderburn

open CategoryTheory CategoryTheory.Idempotents CategoryTheory.Limits
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.HeckeTemperleyLieb.KaroubiTLJW QOU.HeckeTemperleyLieb.TLRect
open RTL

variable {K : Type u} [CommRing K] {δ : K}
open QOU.HeckeTemperleyLieb.KaroubiTLDecomp

/-! ## The blocks: one endomorphism ring of a free module per simple object -/

section Blocks

variable {J τ : Type*} [Fintype J] [DecidableEq τ] (s : J → τ)

/-- One block: the summands with label `t`. -/
abbrev Block (t : Set.range s) : Type _ := {j // s j = t.1}

variable (K) in
/-- The endomorphism of the free module on block `t` given by an array of scalars. -/
noncomputable def blockLin (e : J → J → K) (t : Set.range s) : Module.End K (Block s t → K) where
  toFun v a := ∑ b, e a.1 b.1 * v b
  map_add' v w := by
    funext a
    simp only [Pi.add_apply, mul_add, Finset.sum_add_distrib]
  map_smul' c v := by
    funext a
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun b _ => by ring

theorem blockLin_apply (e : J → J → K) (t : Set.range s) (v : Block s t → K) (a : Block s t) :
    blockLin K s e t v a = ∑ b, e a.1 b.1 * v b := rfl

/-- A sum over all of `J` of a term that vanishes off block `t` is the sum over the block. -/
theorem sum_eq_sum_block (t : Set.range s) (g : J → K)
    (hg : ∀ j, s j ≠ t.1 → g j = 0) : ∑ j, g j = ∑ b : Block s t, g b.1 := by
  rw [← Finset.sum_filter_of_ne (p := fun k => s k = t.1) (fun k _ hk => by
    by_contra h; exact hk (hg k h))]
  exact Finset.sum_subtype _ (fun k => by simp) g

end Blocks

/-! ## `End X` as a product of endomorphism rings -/

section EndEquiv

variable {hg : ∀ k, IsUnit (qint δ (k + 1))} {X : Karoubi (TLCat K δ)} (D : Decomp hg X)

/-- **The block map**: on block `t`, `f` acts on the free module of the summands with label `t`
through its scalars `Decomp.entry`. A ring map, because the scalars multiply like composition
(`entry_mul`) and vanish between different blocks (`entry_eq_zero`). -/
noncomputable def toBlocks : End X →+* ∀ t : Set.range D.s, Module.End K (Block D.s t → K) where
  toFun f t := blockLin K D.s (D.entry f) t
  map_one' := by
    funext t
    apply LinearMap.ext; intro v; funext a
    rw [blockLin_apply, Pi.one_apply, Module.End.one_apply, Finset.sum_eq_single a]
    · rw [D.entry_one, if_pos rfl, one_mul]
    · intro b _ hba
      rw [D.entry_one, if_neg (fun h => hba (Subtype.ext h.symm)), zero_mul]
    · intro h; exact absurd (Finset.mem_univ a) h
  map_mul' f g := by
    funext t
    apply LinearMap.ext; intro v; funext a
    rw [Pi.mul_apply, Module.End.mul_apply, blockLin_apply, blockLin_apply]
    simp_rw [D.entry_mul, Finset.sum_mul]
    rw [Finset.sum_comm]
    refine (sum_eq_sum_block D.s t _ fun j hj => ?_).trans ?_
    · refine Finset.sum_eq_zero fun b _ => ?_
      rw [D.entry_eq_zero f (fun h => hj (h ▸ a.2)), zero_mul, zero_mul]
    · refine Finset.sum_congr rfl fun c _ => ?_
      rw [blockLin_apply, Finset.mul_sum]
      exact Finset.sum_congr rfl fun b _ => by ring
  map_zero' := by
    funext t
    apply LinearMap.ext; intro v; funext a
    simp only [blockLin_apply, D.entry_zero, zero_mul, Finset.sum_const_zero]
    rfl
  map_add' f g := by
    funext t
    apply LinearMap.ext; intro v; funext a
    simp only [Pi.add_apply, LinearMap.add_apply, blockLin_apply, D.entry_add, add_mul,
      Finset.sum_add_distrib]

theorem toBlocks_single (f : End X) (t : Set.range D.s) (a b : Block D.s t) :
    toBlocks D f t (Pi.single b 1) a = D.entry f a.1 b.1 := by
  show blockLin K D.s (D.entry f) t (Pi.single b 1) a = _
  rw [blockLin_apply, Finset.sum_eq_single b]
  · rw [Pi.single_eq_same, mul_one]
  · intro c _ hcb; rw [Pi.single_eq_of_ne hcb, mul_zero]
  · intro h; exact absurd (Finset.mem_univ b) h

theorem toBlocks_injective : Function.Injective (toBlocks D) := by
  intro f g h
  apply D.eq_of_entry_eq
  intro i j
  by_cases hij : D.s i = D.s j
  · have := congrArg (fun φ => φ ⟨D.s j, j, rfl⟩ (Pi.single ⟨j, rfl⟩ 1) ⟨i, hij⟩) h
    simpa only [toBlocks_single] using this
  · rw [D.entry_eq_zero f hij, D.entry_eq_zero g hij]

theorem block_congr (φ : ∀ t : Set.range D.s, Module.End K (Block D.s t → K))
    {t t' : Set.range D.s} (h : t = t') (a b : Block D.s t) (a' b' : Block D.s t')
    (ha : a.1 = a'.1) (hb : b.1 = b'.1) :
    φ t (Pi.single b 1) a = φ t' (Pi.single b' 1) a' := by
  subst h
  rw [Subtype.ext ha, Subtype.ext hb]

theorem toBlocks_surjective : Function.Surjective (toBlocks D) := by
  intro φ
  obtain ⟨f, hf⟩ := D.exists_entry_eq
    (fun i j => if h : D.s i = D.s j then φ ⟨D.s j, j, rfl⟩ (Pi.single ⟨j, rfl⟩ 1) ⟨i, h⟩ else 0)
    (fun i j h => dif_neg h)
  refine ⟨f, funext fun t => ?_⟩
  apply LinearMap.pi_ext'
  intro b
  apply LinearMap.ext_ring
  funext a
  rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearMap.single_apply, toBlocks_single, hf,
    dif_pos (a.2.trans b.2.symm)]
  exact block_congr D φ (Subtype.ext b.2) _ _ _ _ rfl rfl

/-- **Wedderburn for a decomposed object:** `End X ≃+* ∏ₜ End_K(K^{m(t)})`, one factor per simple
object, of rank the number `m(t)` of summands isomorphic to it. -/
noncomputable def endEquiv : End X ≃+* ∀ t : Set.range D.s, Module.End K (Block D.s t → K) :=
  RingEquiv.ofBijective (toBlocks D) ⟨toBlocks_injective D, toBlocks_surjective D⟩

end EndEquiv

/-! ## The Temperley–Lieb algebra -/

section TL

variable (hg : ∀ k, IsUnit (qint δ (k + 1)))

/-- `End` in `TLCat` and in its Karoubi envelope agree for the identity idempotent. -/
noncomputable def endToKaroubi (N : ℕ) : End (obj δ N) ≃+* End (T δ N) :=
  { (Functor.FullyFaithful.ofFullyFaithful (toKaroubi (TLCat K δ))).mulEquivEnd (obj δ N) with
    map_add' := fun _ _ => End.ext (toKaroubi (TLCat K δ)).map_add }

/-- **Wedderburn decomposition of `TL_{n+1}(δ)` at generic `q`**, over every commutative ring in
which the quantum integers are units: a product, over the simple objects with `t` strands occurring
in `n + 1` strands, of the endomorphism rings of free modules of rank `tlMult (n + 1) t`
(`tlWedderburn_block_card`), the ballot number `C(n + 1, j) − C(n + 1, j − 1)` for
`t = n + 1 − 2j` (`tlMult_ballot`). -/
noncomputable def tlWedderburn (n : ℕ) :
    TLFin K δ n ≃+* ∀ t : Set.range (decompT hg (n + 1)).s,
      Module.End K (Block (decompT hg (n + 1)).s t → K) :=
  ((TLRect.toEndEquiv δ n).toRingEquiv.trans (endToKaroubi (n + 1))).trans
    (endEquiv (decompT hg (n + 1)))

/-- The block sizes: the number of summands that are the simple object with `t` strands. -/
theorem tlWedderburn_block_card (N t : ℕ) :
    (Finset.univ.filter fun j => (decompT hg N).s j = t).card = tlMult N t := by
  rw [← decompT_mult hg N t, Decomp.mult, Finset.card_filter]

include hg in
/-- **Semisimplicity of `TL_{n+1}(δ)` at generic `q`**, from that of the endomorphism rings of
finite free `K`-modules (which holds over a semisimple ring, `EndSemisimpleGeneral`). -/
theorem tl_isSemisimpleRing
    (hK : ∀ (W : Type) [Fintype W] [DecidableEq W], IsSemisimpleRing (Module.End K (W → K)))
    (n : ℕ) : IsSemisimpleRing (TLFin K δ n) :=
  haveI : ∀ t : Set.range (decompT hg (n + 1)).s,
      IsSemisimpleRing (Module.End K (Block (decompT hg (n + 1)).s t → K)) := fun _ => hK _
  (tlWedderburn hg n).symm.isSemisimpleRing

include hg in
/-- **`Ext¹` vanishes**: under the same hypothesis every module over `TL_{n+1}(δ)` is semisimple,
so every submodule has a complement and every short exact sequence of modules splits. -/
theorem tl_exists_isCompl
    (hK : ∀ (W : Type) [Fintype W] [DecidableEq W], IsSemisimpleRing (Module.End K (W → K)))
    (n : ℕ) {M : Type*} [AddCommGroup M] [Module (TLFin K δ n) M]
    (N : Submodule (TLFin K δ n) M) : ∃ N', IsCompl N N' :=
  haveI := tl_isSemisimpleRing hg hK n
  exists_isCompl N

end TL

/-! ## Non-vacuity at `δ = 5/2` over `ℚ` -/

theorem endSemisimple_rat (W : Type) [Fintype W] [DecidableEq W] :
    IsSemisimpleRing (Module.End ℚ (W → ℚ)) :=
  inferInstance

/-- `TL_4(5/2)` over `ℚ` is semisimple. -/
example : IsSemisimpleRing (TLFin ℚ (5 / 2 : ℚ) 3) := tl_isSemisimpleRing hg52 endSemisimple_rat 3

/-- Every `TL_4(5/2)`-submodule of `TL_4(5/2)` has a complement. -/
example (N : Submodule (TLFin ℚ (5 / 2 : ℚ) 3) (TLFin ℚ (5 / 2 : ℚ) 3)) : ∃ N', IsCompl N N' :=
  tl_exists_isCompl hg52 endSemisimple_rat 3 N

/-- In `TL_4(5/2)` the block of the two-strand simple object has size `3`. -/
example : (Finset.univ.filter fun j => (decompT hg52 4).s j = 2).card = 3 := by
  rw [tlWedderburn_block_card]; decide

end QOU.HeckeTemperleyLieb.KaroubiTLWedderburn
