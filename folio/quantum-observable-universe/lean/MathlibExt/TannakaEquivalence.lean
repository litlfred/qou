import MathlibExt.TannakaCriterion
import MathlibExt.FibreCoendFunctor
import Mathlib.CategoryTheory.Equivalence
import Mathlib.RingTheory.Flat.Basic
import Mathlib.RingTheory.Finiteness.Projective

/-!
# Tannaka–Krein reconstruction

Let `C` be an abelian `R`-linear monoidal category with a faithful exact fibre functor `F` to finitely
generated projective modules over a commutative ring `R`, and let `A` be its coend. The coaction of `A`
on the fibres is a functor from `C` to the finitely generated projective `A`-comodules (`compare`).

* It is fully faithful (`compare_full`, `compare_faithful`).
* It is an equivalence (`compare_isEquivalence`).

Over a field this is the theorem of Saavedra Rivano and Deligne; here `R` is any commutative ring. The
proof is elementary. The criterion of `TannakaCriterion` for the vanishing of a matrix coefficient shows
that a finitely generated subcomodule of `F X` that is cut out by finitely many functionals comes from a
subobject of `X` (`exists_subobject`). The graph of a comodule map is such a subcomodule, which gives
fullness. For a comodule `M` the finitely many coefficients of `M` are coefficients of one object `X`,
which gives a linear map `M → F X`. It commutes with the coactions up to finitely many vectors that the
coefficients do not see, and the criterion divides them away. The image of `M` is then the image of a
projection, hence a subcomodule of the kind above.

Reference: P. Deligne, *Catégories tannakiennes*, The Grothendieck Festschrift II (1990).
-/

set_option autoImplicit false

namespace MathlibExt.FibreCoend

open CategoryTheory MonoidalCategory Limits TensorProduct Module

universe w v u

/-! ## Comodules -/

/-- A finitely generated projective right comodule over a coalgebra. -/
structure FGComodule (R : Type w) [CommRing R] (A : Type*) [AddCommGroup A] [Module R A]
    [Coalgebra R A] where
  carrier : Type w
  [grp : AddCommGroup carrier]
  [mod : Module R carrier]
  [finite : Module.Finite R carrier]
  [projective : Module.Projective R carrier]
  coact : carrier →ₗ[R] carrier ⊗[R] A
  coassoc : ∀ m, TensorProduct.assoc R _ _ _ (coact.rTensor A (coact m)) =
    (Coalgebra.comul (R := R) (A := A)).lTensor carrier (coact m)
  counit : ∀ m, TensorProduct.rid R _ ((Coalgebra.counit (R := R) (A := A)).lTensor carrier (coact m)) = m

namespace FGComodule

attribute [instance] FGComodule.grp FGComodule.mod FGComodule.finite FGComodule.projective

variable {R : Type w} [CommRing R] {A : Type*} [AddCommGroup A] [Module R A] [Coalgebra R A]

/-- Comodule maps. -/
@[ext] structure Hom (M N : FGComodule R A) where
  lin : M.carrier →ₗ[R] N.carrier
  comm : ∀ m, N.coact (lin m) = lin.rTensor A (M.coact m)

instance : Category (FGComodule R A) where
  Hom := Hom
  id M := ⟨LinearMap.id, fun m => by simp⟩
  comp f g := ⟨g.lin ∘ₗ f.lin, fun m => by
    rw [LinearMap.comp_apply, g.comm, f.comm, LinearMap.rTensor_comp, LinearMap.comp_apply]⟩

@[simp] theorem id_lin (M : FGComodule R A) : Hom.lin (𝟙 M) = LinearMap.id := rfl

@[simp] theorem comp_lin {M N P : FGComodule R A} (f : M ⟶ N) (g : N ⟶ P) :
    Hom.lin (f ≫ g) = g.lin ∘ₗ f.lin := rfl

theorem hom_ext {M N : FGComodule R A} {f g : M ⟶ N} (h : f.lin = g.lin) : f = g := Hom.ext h

/-- A bijective comodule map is an isomorphism. -/
noncomputable def isoOfBijective {M N : FGComodule R A} (f : M ⟶ N)
    (hf : Function.Bijective f.lin) : M ≅ N where
  hom := f
  inv := ⟨(LinearEquiv.ofBijective f.lin hf).symm.toLinearMap, fun n => by
    obtain ⟨m, rfl⟩ := hf.2 n
    have h : (LinearEquiv.ofBijective f.lin hf).symm.toLinearMap ∘ₗ f.lin = LinearMap.id :=
      LinearMap.ext fun x => (LinearEquiv.ofBijective f.lin hf).symm_apply_apply x
    rw [f.comm, ← LinearMap.comp_apply (LinearMap.rTensor A _), ← LinearMap.rTensor_comp, h,
      LinearMap.rTensor_id, LinearMap.id_apply]
    exact congrArg M.coact (LinearMap.congr_fun h m)⟩
  hom_inv_id := hom_ext (LinearMap.ext fun x =>
    (LinearEquiv.ofBijective f.lin hf).symm_apply_apply x)
  inv_hom_id := hom_ext (LinearMap.ext fun x =>
    (LinearEquiv.ofBijective f.lin hf).apply_symm_apply x)

/-- The coefficient `(μ ⊗ id) ρ(m)` of a comodule. -/
noncomputable def cf (M : FGComodule R A) (μ : Dual R M.carrier) : M.carrier →ₗ[R] A :=
  (TensorProduct.lid R A).toLinearMap ∘ₗ μ.rTensor A ∘ₗ M.coact

theorem comul_cf (M : FGComodule R A) (μ : Dual R M.carrier) (m : M.carrier) :
    Coalgebra.comul (R := R) (M.cf μ m) = (M.cf μ).rTensor A (M.coact m) := by
  have h1 : ∀ t : M.carrier ⊗[R] A, Coalgebra.comul (R := R) (TensorProduct.lid R A (μ.rTensor A t)) =
      TensorProduct.lid R (A ⊗[R] A) (μ.rTensor (A ⊗[R] A)
        ((Coalgebra.comul (R := R) (A := A)).lTensor M.carrier t)) := fun t => by
    induction t with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul m a => simp
  have h2 : ∀ y : (M.carrier ⊗[R] A) ⊗[R] A,
      ((TensorProduct.lid R A).toLinearMap ∘ₗ μ.rTensor A).rTensor A y =
        TensorProduct.lid R (A ⊗[R] A) (μ.rTensor (A ⊗[R] A) (TensorProduct.assoc R _ _ _ y)) :=
    fun y => by
      induction y with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul t a =>
        induction t with
        | zero => simp
        | add a b ha hb => simp only [TensorProduct.add_tmul, map_add, ha, hb]
        | tmul m b => simp [TensorProduct.smul_tmul']
  rw [cf, ← LinearMap.comp_assoc, LinearMap.rTensor_comp, LinearMap.comp_apply,
    LinearMap.comp_apply (LinearMap.rTensor A _), h2, M.coassoc, ← h1]
  rfl

theorem counit_cf (M : FGComodule R A) (μ : Dual R M.carrier) (m : M.carrier) :
    Coalgebra.counit (R := R) (M.cf μ m) = μ m := by
  conv_rhs => rw [← M.counit m]
  rw [cf, LinearMap.comp_apply, LinearMap.comp_apply]
  generalize M.coact m = t
  induction t with
  | zero => simp
  | add a b ha hb => simp only [map_add, ha, hb]
  | tmul m a => simp [mul_comm]

theorem cf_comp {M N : FGComodule R A} (f : M ⟶ N) (ν : Dual R N.carrier) (m : M.carrier) :
    N.cf ν (f.lin m) = M.cf (ν ∘ₗ f.lin) m := by
  simp only [cf, LinearMap.comp_apply, f.comm]
  rw [LinearMap.rTensor_comp]; rfl

end FGComodule

variable {R : Type w} [CommRing R] {C : Type u} [Category.{v} C] [MonoidalCategory C]

/-- The comodule `F X`. -/
noncomputable def fibreComodule (F : FibreFunctor.{w, v, u} R C) (X : C) : FGComodule R (Coend F) :=
  let s : (F.idx X → R) →ₗ[R] F.obj X := Fintype.linearCombination R (F.e X)
  let i : F.obj X →ₗ[R] (F.idx X → R) := LinearMap.pi (F.e' X)
  have h : s ∘ₗ i = LinearMap.id := LinearMap.ext fun x => by
    simpa [s, i, Fintype.linearCombination_apply] using F.sum_e X x
  { carrier := F.obj X
    finite := Module.Finite.of_surjective s fun x => ⟨i x, LinearMap.congr_fun h x⟩
    projective := Module.Projective.of_split i s h
    coact := coact X
    coassoc := coact_coassoc X
    counit := coact_counit X }

/-- **The comparison functor** from `C` to the comodules over the coend. -/
noncomputable def compare (F : FibreFunctor.{w, v, u} R C) : C ⥤ FGComodule R (Coend F) where
  obj := fibreComodule F
  map f := ⟨F.map f, coact_nat f⟩
  map_id X := FGComodule.hom_ext (LinearMap.ext (F.map_id X))
  map_comp f g := FGComodule.hom_ext (LinearMap.ext (F.map_comp f g))

theorem fibreComodule_cf {F : FibreFunctor.{w, v, u} R C} (X : C) (ψ : Dual R (F.obj X)) (x : F.obj X) :
    (fibreComodule F X).cf ψ x = coeff X ψ x := dual_coact X ψ x

variable [Abelian C] [Linear R C] {F : FibreFunctor.{w, v, u} R C}

section

variable (hF : F.IsExact)

include hF

/-! ## Subcomodules come from subobjects -/

/-- **Subcomodules come from subobjects**: let `W ⊆ F X` be finitely generated and cut out by finitely
many functionals `ψ i`, such that `t_X(ψ i, w) = 0` for `w ∈ W`. Then `W = F Z` for a subobject `Z`. -/
theorem exists_subobject {X : C} {ι : Type*} (S : Finset ι) (ψ : ι → Dual R (F.obj X))
    (W : Submodule R (F.obj X)) (hW : W.FG) (h0 : ∀ x ∈ W, ∀ i ∈ S, coeff X (ψ i) x = 0)
    (h1 : ∀ x, (∀ i ∈ S, ψ i x = 0) → x ∈ W) :
    ∃ (Z : C) (p : Z ⟶ X), Mono p ∧ LinearMap.range (F.map p) = W := by
  obtain ⟨T, rfl⟩ := hW
  have key : ∀ T' : Finset (F.obj X), T' ⊆ T → ∃ (Z : C) (p : Z ⟶ X),
      (∀ t ∈ T', t ∈ LinearMap.range (F.map p)) ∧ ∀ i ∈ S, ψ i ∘ₗ F.map p = 0 := fun T' => by
    induction T' using Finset.cons_induction with
    | empty => exact fun _ => ⟨X, 0, by simp, fun i _ => LinearMap.ext fun x => by simp [hF.map_zero]⟩
    | cons t T' hT' ih =>
      intro hT
      obtain ⟨Z, p, hp, hS⟩ := ih fun x hx => hT (Finset.mem_cons_of_mem hx)
      obtain ⟨Z', p', z, hz, hS'⟩ := exists_of_forall_coeff_eq_zero hF S ψ
        (h0 t (Submodule.subset_span (hT (Finset.mem_cons_self t T'))))
      have hd : ∀ y, F.map (biprod.desc p p') y = F.map p (F.map biprod.fst y) +
          F.map p' (F.map biprod.snd y) := fun y => by
        rw [biprod.desc_eq, hF.map_add, F.map_comp, F.map_comp]
      refine ⟨Z ⊞ Z', biprod.desc p p', fun x hx => ?_, fun i hi => LinearMap.ext fun y => ?_⟩
      · rcases Finset.mem_cons.1 hx with rfl | hx
        · exact ⟨F.map biprod.inr z, by rw [← F.map_comp, biprod.inr_desc, hz]⟩
        · obtain ⟨y, rfl⟩ := hp x hx
          exact ⟨F.map biprod.inl y, by rw [← F.map_comp, biprod.inl_desc]⟩
      · rw [LinearMap.comp_apply, hd, map_add]
        have a1 := LinearMap.congr_fun (hS i hi) (F.map biprod.fst y)
        have a2 := LinearMap.congr_fun (hS' i hi) (F.map biprod.snd y)
        simp only [LinearMap.comp_apply, LinearMap.zero_apply] at a1 a2
        rw [a1, a2, add_zero, LinearMap.zero_apply]
  obtain ⟨Z, p, hp, hS⟩ := key T subset_rfl
  refine ⟨image p, image.ι p, inferInstance, le_antisymm ?_ (Submodule.span_le.2 fun t ht => ?_)⟩
  · rintro _ ⟨y, rfl⟩
    obtain ⟨z, rfl⟩ := hF.surjective (factorThruImage p) y
    rw [← F.map_comp, image.fac]
    exact h1 _ fun i hi => LinearMap.congr_fun (hS i hi) z
  · obtain ⟨z, rfl⟩ := hp t ht
    exact ⟨F.map (factorThruImage p) z, by rw [← F.map_comp, image.fac]⟩

variable (hf : ∀ {X Y : C} (f g : X ⟶ Y), (∀ x, F.map f x = F.map g x) → f = g)

include hf

/-- A morphism that is bijective on fibres is an isomorphism. -/
theorem isIso_of_bijective {X Y : C} (f : X ⟶ Y) (h : Function.Bijective (F.map f)) : IsIso f := by
  have h1 : Mono f := Preadditive.mono_of_cancel_zero f fun g hg => hf _ _ fun x => h.1 (by
    rw [← F.map_comp, hg, hF.map_zero, hF.map_zero, map_zero])
  have h2 : Epi f := Preadditive.epi_of_cancel_zero f fun g hg => hf _ _ fun x => by
    obtain ⟨y, rfl⟩ := h.2 x
    rw [← F.map_comp, hg, hF.map_zero, hF.map_zero]
  exact isIso_of_mono_of_epi f

omit [Abelian C] [Linear R C] hF in
theorem compare_faithful : (compare F).Faithful where
  map_injective {_ _ f g} h := hf f g fun x => LinearMap.congr_fun (congrArg FGComodule.Hom.lin h) x

/-- **Every comodule map between fibres comes from a morphism**, over every commutative ring. -/
theorem compare_full : (compare F).Full where
  map_surjective {X Y} g := by
    let g' : F.obj X →ₗ[R] F.obj Y := g.lin
    have hg : ∀ (φ : Dual R (F.obj Y)) (x : F.obj X), coeff Y φ (g' x) = coeff X (φ ∘ₗ g') x :=
      fun φ x => by
        have h := FGComodule.cf_comp g φ x
        exact (fibreComodule_cf Y φ (g' x)).symm.trans (h.trans (fibreComodule_cf X (φ ∘ₗ g') x))
    let γ : F.obj X →ₗ[R] F.obj (X ⊞ Y) := F.map biprod.inl + F.map biprod.inr ∘ₗ g'
    have γ1 : ∀ x, F.map biprod.fst (γ x) = x := fun x => by
      simp [γ, ← F.map_comp, F.map_id, hF.map_zero]
    have γ2 : ∀ x, F.map biprod.snd (γ x) = g' x := fun x => by
      simp [γ, ← F.map_comp, F.map_id, hF.map_zero]
    have hγ : ∀ v : F.obj (X ⊞ Y), F.map biprod.snd v = g' (F.map biprod.fst v) →
        γ (F.map biprod.fst v) = v := fun v hv => by
      simp only [γ, LinearMap.add_apply, LinearMap.comp_apply, ← hv, ← F.map_comp, ← hF.map_add,
        biprod.total, F.map_id]
    obtain ⟨Z, p, hp, hr⟩ := exists_subobject hF (Finset.univ : Finset (F.idx Y))
      (fun i => F.e' Y i ∘ₗ F.map biprod.snd - (F.e' Y i ∘ₗ g') ∘ₗ F.map biprod.fst)
      (LinearMap.range γ) (by
        haveI : Module.Finite R (F.obj X) := (fibreComodule F X).finite
        rw [LinearMap.range_eq_map]
        exact Module.Finite.fg_top.map γ) (by
        rintro _ ⟨x, rfl⟩ i -
        rw [map_sub, LinearMap.sub_apply, coeff_dinat, coeff_dinat, γ1, γ2, hg, sub_self])
      fun v hv => ⟨_, hγ v (F.ext_dual fun ψ => by
        rw [← F.sum_e' Y ψ]
        simp only [LinearMap.sum_apply, LinearMap.smul_apply]
        exact Finset.sum_congr rfl fun i hi => congrArg _ (sub_eq_zero.1 (hv i hi)))⟩
    have hb : Function.Bijective (F.map (p ≫ biprod.fst)) := by
      constructor
      · intro a b hab
        obtain ⟨x, hx⟩ : F.map p a ∈ LinearMap.range γ := hr ▸ ⟨a, rfl⟩
        obtain ⟨y, hy⟩ : F.map p b ∈ LinearMap.range γ := hr ▸ ⟨b, rfl⟩
        rw [F.map_comp, F.map_comp, ← hx, ← hy, γ1, γ1] at hab
        exact hF.injective p (by rw [← hx, ← hy, hab])
      · intro x
        obtain ⟨z, hz⟩ : γ x ∈ LinearMap.range (F.map p) := hr ▸ ⟨x, rfl⟩
        exact ⟨z, by rw [F.map_comp, hz, γ1]⟩
    haveI := isIso_of_bijective hF hf _ hb
    refine ⟨inv (p ≫ biprod.fst) ≫ p ≫ biprod.snd, FGComodule.hom_ext (LinearMap.ext fun x => ?_)⟩
    obtain ⟨z, rfl⟩ := hb.2 x
    change F.map _ (F.map _ z) = g' (F.map _ z)
    rw [← F.map_comp, IsIso.hom_inv_id_assoc]
    obtain ⟨x, hx⟩ : F.map p z ∈ LinearMap.range γ := hr ▸ ⟨z, rfl⟩
    rw [F.map_comp, F.map_comp, ← hx, γ1, γ2]

/-! ## Every comodule is a fibre -/

omit hf

/-- A tensor killed by the coefficients of `ψ i` is killed by dividing `X` by a subobject on which the
`ψ i` vanish. -/
theorem exists_kill {X : C} {n : ℕ} (ψ : Fin n → Dual R (F.obj X)) (t : F.obj X ⊗[R] Coend F)
    (ht : ∀ i, (coeff X (ψ i)).rTensor (Coend F) t = 0) :
    ∃ (Z : C) (p : Z ⟶ X), (∀ i, ψ i ∘ₗ F.map p = 0) ∧
      ∀ (Y : C) (q : X ⟶ Y), p ≫ q = 0 → (F.map q).rTensor (Coend F) t = 0 := by
  haveI := flat hF
  let Ψ : F.obj X →ₗ[R] (Fin n → Coend F) := LinearMap.pi fun i => coeff X (ψ i)
  have h1 : Ψ.rTensor (Coend F) t = 0 := by
    have h2 : ∀ y : (Fin n → Coend F) ⊗[R] Coend F,
        ∑ i, (LinearMap.single R (fun _ => Coend F) i).rTensor (Coend F)
          ((LinearMap.proj (R := R) (φ := fun _ : Fin n => Coend F) i).rTensor (Coend F) y) = y :=
      fun y => by
        induction y with
        | zero => simp
        | add a b ha hb => simp only [map_add, Finset.sum_add_distrib, ha, hb]
        | tmul a b =>
          simp only [LinearMap.rTensor_tmul, ← TensorProduct.sum_tmul, LinearMap.proj_apply,
            LinearMap.single_apply, Finset.univ_sum_single]
    rw [← h2 (Ψ.rTensor (Coend F) t)]
    refine Finset.sum_eq_zero fun i _ => ?_
    rw [← LinearMap.comp_apply (LinearMap.rTensor _ (LinearMap.proj i)), ← LinearMap.rTensor_comp]
    exact (congrArg _ (ht i)).trans (map_zero _)
  obtain ⟨s, rfl⟩ := (Module.Flat.rTensor_exact (Coend F) (LinearMap.exact_subtype_ker_map Ψ) t).1 h1
  clear h1 ht
  induction s with
  | zero => exact ⟨X, 0, fun i => LinearMap.ext fun x => by simp [hF.map_zero], fun Y q _ => by simp⟩
  | tmul k a =>
    obtain ⟨Z, p, z, hz, hp⟩ := exists_of_forall_coeff_eq_zero hF Finset.univ ψ (x := (k : F.obj X))
      fun i _ => congrFun k.2 i
    refine ⟨Z, p, fun i => hp i (Finset.mem_univ i), fun Y q hq => ?_⟩
    rw [LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, Submodule.subtype_apply, ← hz, ← F.map_comp,
      hq, hF.map_zero, TensorProduct.zero_tmul]
  | add s t hs ht =>
    obtain ⟨Z, p, hp, hp'⟩ := hs
    obtain ⟨W, r, hr, hr'⟩ := ht
    refine ⟨Z ⊞ W, biprod.desc p r, fun i => LinearMap.ext fun y => ?_, fun Y q hq => ?_⟩
    · have a1 := LinearMap.congr_fun (hp i) (F.map biprod.fst y)
      have a2 := LinearMap.congr_fun (hr i) (F.map biprod.snd y)
      simp only [LinearMap.comp_apply, LinearMap.zero_apply] at a1 a2
      rw [LinearMap.comp_apply, biprod.desc_eq, hF.map_add, F.map_comp, F.map_comp, map_add, a1, a2,
        add_zero, LinearMap.zero_apply]
    · rw [map_add, map_add, hp' Y q (by rw [← biprod.inl_desc p r, Category.assoc, hq, comp_zero]),
        hr' Y q (by rw [← biprod.inr_desc p r, Category.assoc, hq, comp_zero]), add_zero]

/-- The same for finitely many tensors. -/
theorem exists_kill_family {X : C} {n m : ℕ} (ψ : Fin n → Dual R (F.obj X))
    (t : Fin m → F.obj X ⊗[R] Coend F) (ht : ∀ j i, (coeff X (ψ i)).rTensor (Coend F) (t j) = 0) :
    ∃ (Z : C) (p : Z ⟶ X), (∀ i, ψ i ∘ₗ F.map p = 0) ∧
      ∀ (Y : C) (q : X ⟶ Y), p ≫ q = 0 → ∀ j, (F.map q).rTensor (Coend F) (t j) = 0 := by
  induction m with
  | zero => exact ⟨X, 0, fun i => LinearMap.ext fun x => by simp [hF.map_zero], fun Y q _ j => j.elim0⟩
  | succ m ih =>
    obtain ⟨Z, p, hp, hp'⟩ := ih (fun j => t j.castSucc) fun j i => ht _ i
    obtain ⟨W, r, hr, hr'⟩ := exists_kill hF ψ (t (Fin.last m)) (ht _)
    refine ⟨Z ⊞ W, biprod.desc p r, fun i => LinearMap.ext fun y => ?_, fun Y q hq j => ?_⟩
    · have a1 := LinearMap.congr_fun (hp i) (F.map biprod.fst y)
      have a2 := LinearMap.congr_fun (hr i) (F.map biprod.snd y)
      simp only [LinearMap.comp_apply, LinearMap.zero_apply] at a1 a2
      rw [LinearMap.comp_apply, biprod.desc_eq, hF.map_add, F.map_comp, F.map_comp, map_add, a1, a2,
        add_zero, LinearMap.zero_apply]
    · induction j using Fin.lastCases with
      | last => exact hr' Y q (by rw [← biprod.inr_desc p r, Category.assoc, hq, comp_zero])
      | cast j => exact hp' Y q (by rw [← biprod.inl_desc p r, Category.assoc, hq, comp_zero]) j

/-- **Every finitely generated projective comodule is a direct summand, as a module, of a fibre**: there
are a comodule map `T : M → F X` and a linear retraction of `T`. -/
theorem exists_embedding (M : FGComodule R (Coend F)) :
    ∃ (X : C) (T : M ⟶ fibreComodule F X) (P : F.obj X →ₗ[R] M.carrier), ∀ m, P (T.lin m) = m := by
  obtain ⟨n, e, e', he⟩ := exists_dual_basis R M.carrier
  obtain ⟨X, ψ, x, hx⟩ := exists_coeff_matrix hF fun i j => M.cf (e' i) (e j)
  let T : M.carrier →ₗ[R] F.obj X := ∑ j, (e' j).smulRight (x j)
  have hT : ∀ i, coeff X (ψ i) ∘ₗ T = M.cf (e' i) := fun i => LinearMap.ext fun m => by
    conv_rhs => rw [← he m]
    simp [T, hx]
  have hψ : ∀ i m, ψ i (T m) = e' i m := fun i m => by
    rw [← M.counit_cf (e' i) m, ← hT i, LinearMap.comp_apply, counit_coeff]
  obtain ⟨Z, p, hp, hp'⟩ := exists_kill_family hF ψ
    (fun j => coact X (T (e j)) - T.rTensor (Coend F) (M.coact (e j))) fun j i => by
      have h1 : (coeff X (ψ i)).rTensor (Coend F) (coact X (T (e j))) =
          Coalgebra.comul (R := R) (coeff X (ψ i) (T (e j))) := by
        have h2 : (fibreComodule F X).cf (ψ i) = coeff X (ψ i) :=
          LinearMap.ext fun y => fibreComodule_cf X (ψ i) y
        have h3 := (fibreComodule F X).comul_cf (ψ i) (T (e j))
        rw [h2] at h3
        exact h3.symm
      rw [map_sub, h1, ← LinearMap.comp_apply (LinearMap.rTensor _ (coeff X (ψ i))) (T.rTensor _),
        ← LinearMap.rTensor_comp, hT, ← M.comul_cf, ← hT, LinearMap.comp_apply, sub_self]
  let q := cokernel.π p
  have hq : Function.Surjective (F.map q) := hF.surjective q
  have hk : LinearMap.ker (F.map q) ≤ ⨅ i, LinearMap.ker (ψ i) := fun y hy => by
    obtain ⟨z, rfl⟩ := (hF.exact (ShortComplex.mk p q (cokernel.condition p))
      (ShortComplex.exact_of_g_is_cokernel _ (cokernelIsCokernel p)) y).1 hy
    exact (Submodule.mem_iInf _).2 fun i => LinearMap.congr_fun (hp i) z
  have hd : ∀ i, ∃ φ : Dual R (F.obj (cokernel p)), φ ∘ₗ F.map q = ψ i := fun i =>
    ⟨(LinearMap.ker (F.map q)).liftQ (ψ i) (hk.trans (iInf_le _ i)) ∘ₗ
      ((F.map q).quotKerEquivOfSurjective hq).symm.toLinearMap, LinearMap.ext fun y => by
        rw [LinearMap.comp_apply, LinearMap.comp_apply, LinearEquiv.coe_coe,
          show F.map q y = (F.map q).quotKerEquivOfSurjective hq (Submodule.Quotient.mk y) from rfl,
          LinearEquiv.symm_apply_apply, Submodule.liftQ_apply]⟩
  choose φ hφ using hd
  refine ⟨cokernel p, ⟨F.map q ∘ₗ T, fun m => ?_⟩, ∑ i, (φ i).smulRight (e i), fun m => ?_⟩
  · have h : coact (F := F) (cokernel p) ∘ₗ F.map q ∘ₗ T =
        (F.map q ∘ₗ T).rTensor (Coend F) ∘ₗ M.coact := by
      have h4 : ∀ j, coact (F := F) (cokernel p) (F.map q (T (e j))) =
          (F.map q ∘ₗ T).rTensor (Coend F) (M.coact (e j)) := fun j => by
        have h5 := hp' _ q (cokernel.condition p) j
        rw [map_sub, sub_eq_zero] at h5
        rw [coact_nat, h5, LinearMap.rTensor_comp, LinearMap.comp_apply]
      refine LinearMap.ext fun m => ?_
      rw [← he m]
      simp only [map_sum, map_smul, LinearMap.comp_apply, h4]
    exact LinearMap.congr_fun h m
  · change (∑ i, (φ i).smulRight (e i)) (F.map q (T m)) = m
    conv_rhs => rw [← he m]
    simp only [LinearMap.sum_apply, LinearMap.smulRight_apply]
    exact Finset.sum_congr rfl fun i _ => by
      rw [← LinearMap.comp_apply (φ i), hφ, hψ]

/-- **Every finitely generated projective comodule is a fibre.** -/
theorem compare_essSurj : (compare F).EssSurj where
  mem_essImage M := by
    obtain ⟨X, T, P, hP⟩ := exists_embedding hF M
    let T' : M.carrier →ₗ[R] F.obj X := T.lin
    obtain ⟨n, e, e', he⟩ := exists_dual_basis R M.carrier
    have hfix : ∀ v : F.obj X, (∀ i ∈ (Finset.univ : Finset (F.idx X)),
        (F.e' X i ∘ₗ (T' ∘ₗ P - LinearMap.id)) v = 0) → T' (P v) = v := fun v hv => by
      refine sub_eq_zero.1 ?_
      rw [← F.sum_e X (T' (P v) - v)]
      exact Finset.sum_eq_zero fun i hi => by
        rw [show F.e' X i (T' (P v) - v) = 0 from hv i hi, zero_smul]
    obtain ⟨Z, p, hp, hr⟩ := exists_subobject hF (Finset.univ : Finset (F.idx X))
      (fun i => F.e' X i ∘ₗ (T' ∘ₗ P - LinearMap.id)) (LinearMap.range T') (by
        rw [LinearMap.range_eq_map]
        exact Module.Finite.fg_top.map T') (by
        rintro _ ⟨m, rfl⟩ i -
        have h1 := FGComodule.cf_comp T (F.e' X i ∘ₗ (T' ∘ₗ P - LinearMap.id)) m
        have h2 : (F.e' X i ∘ₗ (T' ∘ₗ P - LinearMap.id)) ∘ₗ T' = 0 := LinearMap.ext fun m => by
          have h3 : P (T' m) = m := hP m
          simp [h3]
        refine (fibreComodule_cf X _ _).symm.trans (h1.trans ?_)
        change M.cf ((F.e' X i ∘ₗ (T' ∘ₗ P - LinearMap.id)) ∘ₗ T') m = 0
        rw [h2]
        simp [FGComodule.cf])
      fun v hv => ⟨P v, hfix v hv⟩
    have hz : ∀ z, ∃ m, T' m = F.map p z := fun z => by
      have h : F.map p z ∈ LinearMap.range T' := hr ▸ ⟨z, rfl⟩
      exact h
    let g : fibreComodule F Z ⟶ M := ⟨P ∘ₗ F.map p, fun z => by
      obtain ⟨m, hm⟩ := hz z
      have h1 : (T' ∘ₗ P ∘ₗ F.map p) = F.map p := LinearMap.ext fun y => by
        obtain ⟨m', hm'⟩ := hz y
        have h3 : P (T' m') = m' := hP m'
        rw [LinearMap.comp_apply, LinearMap.comp_apply, ← hm', h3]
      have h2 : P ∘ₗ T' = LinearMap.id := LinearMap.ext hP
      have h4 : coact (F := F) X (T' m) = T'.rTensor (Coend F) (M.coact m) := T.comm m
      change M.coact (P (F.map p z)) = (P ∘ₗ F.map p).rTensor (Coend F) (coact Z z)
      rw [LinearMap.rTensor_comp, LinearMap.comp_apply, ← coact_nat, ← hm, h4,
        ← LinearMap.comp_apply (LinearMap.rTensor _ P), ← LinearMap.rTensor_comp, h2,
        LinearMap.rTensor_id, LinearMap.id_apply]
      exact congrArg M.coact (hP m)⟩
    refine ⟨Z, ⟨FGComodule.isoOfBijective g ⟨fun a b hab => ?_, fun m => ?_⟩⟩⟩
    · obtain ⟨m, hm⟩ := hz a
      obtain ⟨m', hm'⟩ := hz b
      have h : P (F.map p a) = P (F.map p b) := hab
      rw [← hm, ← hm'] at h
      have h5 : m = m' := (hP m).symm.trans (h.trans (hP m'))
      exact hF.injective p (by rw [← hm, ← hm', h5])
    · have h : T' m ∈ LinearMap.range (F.map p) := hr ▸ ⟨m, rfl⟩
      obtain ⟨z, hz⟩ := h
      exact ⟨z, (congrArg P hz).trans (hP m)⟩

include hf

/-- **Tannaka–Krein reconstruction**: `C` is equivalent to the category of finitely generated projective
comodules over the coend, for every commutative ring `R`. -/
theorem compare_isEquivalence : (compare F).IsEquivalence where
  faithful := compare_faithful hf
  full := compare_full hF hf
  essSurj := compare_essSurj hF

end

end MathlibExt.FibreCoend
