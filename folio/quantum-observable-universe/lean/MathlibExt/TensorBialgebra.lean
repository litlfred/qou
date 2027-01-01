import MathlibExt.GaugeTerminal
import Mathlib.Algebra.RingQuot
import Mathlib.LinearAlgebra.Dual.Defs
import Mathlib.LinearAlgebra.TensorAlgebra.Basis
import Mathlib.RingTheory.Finiteness.Projective

/-!
# The universal bialgebra that preserves a family of tensors

`R` is a commutative ring and `V` a finitely generated projective `R`-module. A family `t` of tensors
consists of linear maps `t_j : T(V) → T(V)` of the tensor algebra. A linear map `V^{⊗ r} → V^{⊗ s}`, for
instance a bilinear form `V ⊗ V → R`, a braiding or a volume form, is one of them, extended by zero.

A linear map `M : V → W ⊗ B` to an algebra `B` extends to an algebra map `hat M : T(V) → T(W) ⊗ B`. It
carries `t` to `t'` when `hat M ∘ t_j = (t'_j ⊗ 1) ∘ hat M` for all `j`.

`TensorBialgebra t` is the universal algebra with a map `gen : V → V ⊗ TensorBialgebra t` that carries `t`
to `t`.

* `instBialgebra`: it is a bialgebra, and `gen` is a coaction.
* `exists_covers`: an isomorphism `g : V → V'` is covered by an algebra map from the bialgebra of `t` to
  that of `t'` if it carries `t` to `t'`.
* `exists_point`: an automorphism of `V` that preserves `t` is the action of a point.
* `tensorFamily_gaugeRigid`: any two maps that cover isomorphisms carrying `t` to `t'` differ by
  conjugation by a point. There is no condition on `R`, `V` or the tensors.
* `isTerminal_tensor_iff`: a pair is terminal up to gauge if and only if its base is terminal and all the
  modules with tensors that occur are isomorphic to its own.
-/

set_option autoImplicit false

open TensorProduct

universe u v w

namespace MathlibExt.TensorBialgebra

open FundamentalComoduleMaps GeneratedBialgebra

variable {R : Type u} [CommRing R]

/-! ### Coefficients -/

section Coef

variable {V B C : Type*} [AddCommGroup V] [Module R V] [Ring B] [Algebra R B] [Ring C] [Algebra R C]

/-- The coefficient of an element of `V ⊗ B` at a linear form on `V`. -/
noncomputable def coef (ξ : Module.Dual R V) : V ⊗[R] B →ₗ[R] B :=
  (TensorProduct.lid R B).toLinearMap ∘ₗ ξ.rTensor B

@[simp] theorem coef_tmul (ξ : Module.Dual R V) (x : V) (b : B) : coef ξ (x ⊗ₜ[R] b) = ξ x • b := by
  simp [coef]

theorem map_coef (f : B →ₐ[R] C) (ξ : Module.Dual R V) (z : V ⊗[R] B) :
    f (coef ξ z) = coef ξ (f.toLinearMap.lTensor V z) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | tmul x b => simp
  | add s t hs ht => simp only [map_add, hs, ht]

/-- An element of `V ⊗ B` with `V` projective is determined by its coefficients. -/
theorem coef_ext [Module.Projective R V] {z z' : V ⊗[R] B} (h : ∀ ξ, coef ξ z = coef ξ z') :
    z = z' := by
  obtain ⟨s, hs⟩ := Module.projective_def'.mp ‹Module.Projective R V›
  let Θ : V ⊗[R] B →ₗ[R] V →₀ B := TensorProduct.lift
    (LinearMap.mk₂ R (fun x b => Finsupp.mapRange.linearMap (LinearMap.toSpanSingleton R B b) (s x))
      (fun x y b => by simp only [map_add]) (fun r x b => by simp only [map_smul])
      (fun x b c => by ext; simp) (fun r x b => by ext; simp [smul_comm r]))
  let K : (V →₀ B) →ₗ[R] V ⊗[R] B := Finsupp.lsum R fun p => TensorProduct.mk R V B p
  have h1 : ∀ z, K (Θ z) = z := fun z => by
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul x b =>
      have h2 : Finsupp.linearCombination R id (s x) = x := LinearMap.congr_fun hs x
      have h3 : ∀ c : V →₀ R, K (Finsupp.mapRange.linearMap (LinearMap.toSpanSingleton R B b) c) =
          Finsupp.linearCombination R id c ⊗ₜ b := fun c => by
        induction c using Finsupp.induction_linear with
        | zero => simp
        | add c d hc hd => rw [map_add, map_add, hc, hd, map_add, add_tmul]
        | single p r => simp [K, smul_tmul]
      exact (h3 (s x)).trans (by rw [h2])
    | add s t hs ht => rw [map_add, map_add, hs, ht]
  have h2 : ∀ z p, Θ z p = coef (Finsupp.lapply p ∘ₗ s) z := fun z p => by
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul x b => simp [Θ]
    | add s t hs ht => rw [map_add, map_add, Finsupp.add_apply, hs, ht]
  rw [← h1 z, ← h1 z']
  exact congrArg K (Finsupp.ext fun p => by rw [h2, h2, h])

end Coef

/-- The map of tensor algebras induced by a linear map. -/
noncomputable def mapT {V W : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    (g : V →ₗ[R] W) : TensorAlgebra R V →ₐ[R] TensorAlgebra R W :=
  TensorAlgebra.lift R (TensorAlgebra.ι R ∘ₗ g)

section MapT

variable {V W Z : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
  [AddCommGroup Z] [Module R Z]

@[simp] theorem mapT_ι (g : V →ₗ[R] W) (x : V) :
    mapT g (TensorAlgebra.ι R x) = TensorAlgebra.ι R (g x) := by simp [mapT]

theorem mapT_id : mapT (LinearMap.id : V →ₗ[R] V) = AlgHom.id R _ :=
  TensorAlgebra.hom_ext (LinearMap.ext fun x => by simp)

theorem mapT_comp_mapT (h : W →ₗ[R] Z) (g : V →ₗ[R] W) : (mapT h).comp (mapT g) = mapT (h ∘ₗ g) :=
  TensorAlgebra.hom_ext (LinearMap.ext fun x => by simp)

end MapT

/-- The tensor algebra of a projective module is projective. -/
instance projective_tensorAlgebra {V : Type*} [AddCommGroup V] [Module R V] [Module.Projective R V] :
    Module.Projective R (TensorAlgebra R V) := by
  obtain ⟨s, hs⟩ := Module.projective_def'.mp ‹Module.Projective R V›
  refine Module.Projective.of_split (mapT s).toLinearMap
    (mapT (Finsupp.linearCombination R id)).toLinearMap ?_
  have h := mapT_comp_mapT (Finsupp.linearCombination R (id : V → V)) s
  rw [hs, mapT_id] at h
  exact congrArg AlgHom.toLinearMap h

theorem assoc_rTensor_rTensor {P Q B C : Type*} [AddCommGroup P] [Module R P] [AddCommGroup Q]
    [Module R Q] [AddCommGroup B] [Module R B] [AddCommGroup C] [Module R C] (s : P →ₗ[R] Q)
    (z : (P ⊗[R] B) ⊗[R] C) : TensorProduct.assoc R Q B C ((s.rTensor B).rTensor C z) =
      s.rTensor (B ⊗[R] C) (TensorProduct.assoc R P B C z) := by
  have h : (TensorProduct.assoc R Q B C).toLinearMap ∘ₗ (s.rTensor B).rTensor C =
      s.rTensor (B ⊗[R] C) ∘ₗ (TensorProduct.assoc R P B C).toLinearMap :=
    TensorProduct.ext_threefold fun _ _ _ => rfl
  exact LinearMap.congr_fun h z

/-! ### The extension to the tensor algebra -/

section Hat

variable {V W Z B C : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
  [AddCommGroup Z] [Module R Z] [Ring B] [Algebra R B] [Ring C] [Algebra R C]

/-- The algebra map `T(V) → T(W) ⊗ B` that extends `V → W ⊗ B`. -/
noncomputable def hat (M : V →ₗ[R] W ⊗[R] B) : TensorAlgebra R V →ₐ[R] TensorAlgebra R W ⊗[R] B :=
  TensorAlgebra.lift R ((TensorAlgebra.ι R).rTensor B ∘ₗ M)

@[simp] theorem hat_ι (M : V →ₗ[R] W ⊗[R] B) (x : V) :
    hat M (TensorAlgebra.ι R x) = (TensorAlgebra.ι R).rTensor B (M x) := by simp [hat]

/-- The composite of `N : V → W ⊗ C` and `M : W → Z ⊗ B`, with the coefficients in `B ⊗ C`. -/
noncomputable def compose (M : W →ₗ[R] Z ⊗[R] B) (N : V →ₗ[R] W ⊗[R] C) : V →ₗ[R] Z ⊗[R] (B ⊗[R] C) :=
  (TensorProduct.assoc R Z B C).toLinearMap ∘ₗ M.rTensor C ∘ₗ N

theorem hat_compose (M : W →ₗ[R] Z ⊗[R] B) (N : V →ₗ[R] W ⊗[R] C) (x : TensorAlgebra R V) :
    hat (compose M N) x =
      TensorProduct.assoc R (TensorAlgebra R Z) B C ((hat M).toLinearMap.rTensor C (hat N x)) := by
  have h : hat (compose M N) = (Algebra.TensorProduct.assoc R R R (TensorAlgebra R Z) B C).toAlgHom.comp
      ((Algebra.TensorProduct.map (hat M) (AlgHom.id R C)).comp (hat N)) := by
    refine TensorAlgebra.hom_ext (LinearMap.ext fun x => ?_)
    have key : ∀ z : W ⊗[R] C, (TensorAlgebra.ι R).rTensor (B ⊗[R] C)
        (TensorProduct.assoc R Z B C (M.rTensor C z)) =
        (Algebra.TensorProduct.assoc R R R (TensorAlgebra R Z) B C)
          ((Algebra.TensorProduct.map (hat M) (AlgHom.id R C)) ((TensorAlgebra.ι R).rTensor C z)) := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp
      | tmul y c =>
        simp only [LinearMap.rTensor_tmul, Algebra.TensorProduct.map_tmul, hat_ι, AlgHom.coe_id, id_eq]
        induction M y using TensorProduct.induction_on with
        | zero => simp
        | tmul z b => simp
        | add s t hs ht => simp only [add_tmul, map_add, hs, ht]
      | add s t hs ht => simp only [map_add, hs, ht]
    first
      | exact key (N x)
      | (have k := key (N x); simp [compose] at k ⊢; exact k)
      | (simp only [compose]; exact key (N x))
  rw [h]; rfl

/-- Change of the coefficient algebra. -/
noncomputable def push (f : B →ₐ[R] C) (M : V →ₗ[R] W ⊗[R] B) : V →ₗ[R] W ⊗[R] C :=
  f.toLinearMap.lTensor W ∘ₗ M

theorem hat_push (f : B →ₐ[R] C) (M : V →ₗ[R] W ⊗[R] B) (x : TensorAlgebra R V) :
    hat (push f M) x = f.toLinearMap.lTensor (TensorAlgebra R W) (hat M x) := by
  have h : hat (push f M) = (Algebra.TensorProduct.map (AlgHom.id R _) f).comp (hat M) := by
    refine TensorAlgebra.hom_ext (LinearMap.ext fun x => ?_)
    simp only [push, LinearMap.comp_apply, AlgHom.toLinearMap_apply, AlgHom.comp_apply, hat_ι]
    induction M x using TensorProduct.induction_on with
    | zero => simp
    | tmul z b => simp
    | add s t hs ht => simp only [map_add, hs, ht]
  rw [h]; rfl

theorem hat_pre (M : W →ₗ[R] Z ⊗[R] B) (g : V →ₗ[R] W) (x : TensorAlgebra R V) :
    hat (M ∘ₗ g) x = hat M (mapT g x) := by
  have h : hat (M ∘ₗ g) = (hat M).comp (mapT g) :=
    TensorAlgebra.hom_ext (LinearMap.ext fun x => by simp)
  rw [h]; rfl

theorem hat_post (g : W →ₗ[R] Z) (M : V →ₗ[R] W ⊗[R] B) (x : TensorAlgebra R V) :
    hat (g.rTensor B ∘ₗ M) x = (mapT g).toLinearMap.rTensor B (hat M x) := by
  have h : hat (g.rTensor B ∘ₗ M) =
      (Algebra.TensorProduct.map (mapT g) (AlgHom.id R B)).comp (hat M) := by
    refine TensorAlgebra.hom_ext (LinearMap.ext fun x => ?_)
    simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, AlgHom.comp_apply, hat_ι]
    induction M x using TensorProduct.induction_on with
    | zero => simp
    | tmul z b => simp
    | add s t hs ht => simp only [map_add, hs, ht]
  rw [h]; rfl

variable (B) in
/-- A linear map as a map with scalar coefficients. -/
noncomputable def scalar (g : V →ₗ[R] W) : V →ₗ[R] W ⊗[R] B := (TensorProduct.mk R W B).flip 1 ∘ₗ g

@[simp] theorem scalar_apply (g : V →ₗ[R] W) (x : V) : scalar B g x = g x ⊗ₜ 1 := rfl

theorem hat_scalar (g : V →ₗ[R] W) (x : TensorAlgebra R V) :
    hat (scalar B g) x = mapT g x ⊗ₜ 1 := by
  have h : hat (scalar B g) = Algebra.TensorProduct.includeLeft.comp (mapT g) :=
    TensorAlgebra.hom_ext (LinearMap.ext fun x => by simp)
  rw [h]; rfl

/-! ### Associativity and units of the composition -/

section Compose

variable {D : Type*} [Ring D] [Algebra R D]

theorem push_comp (f : C →ₐ[R] D) (g : B →ₐ[R] C) (M : V →ₗ[R] W ⊗[R] B) :
    push (f.comp g) M = push f (push g M) :=
  LinearMap.ext fun x => LinearMap.lTensor_comp_apply W f.toLinearMap g.toLinearMap (M x)

theorem push_id (M : V →ₗ[R] W ⊗[R] B) : push (AlgHom.id R B) M = M :=
  LinearMap.ext fun x => LinearMap.congr_fun (LinearMap.lTensor_id W B) (M x)

theorem eq_push_symm (e : B ≃ₐ[R] C) {M : V →ₗ[R] W ⊗[R] B} {N : V →ₗ[R] W ⊗[R] C}
    (h : push (e : B →ₐ[R] C) M = N) : M = push (e.symm : C →ₐ[R] B) N := by
  rw [← h, ← push_comp, AlgEquiv.symm_comp, push_id]

theorem push_map_left (f : B →ₐ[R] D) (M : W →ₗ[R] Z ⊗[R] B) (N : V →ₗ[R] W ⊗[R] C) :
    push (Algebra.TensorProduct.map f (AlgHom.id R C)) (compose M N) = compose (push f M) N := by
  have h : (Algebra.TensorProduct.map f (AlgHom.id R C)).toLinearMap.lTensor Z ∘ₗ
      (TensorProduct.assoc R Z B C).toLinearMap =
      (TensorProduct.assoc R Z D C).toLinearMap ∘ₗ (f.toLinearMap.lTensor Z).rTensor C :=
    TensorProduct.ext_threefold fun _ _ _ => rfl
  refine LinearMap.ext fun x => (LinearMap.congr_fun h (M.rTensor C (N x))).trans ?_
  exact congrArg _ (LinearMap.rTensor_comp_apply _ _ _ (N x)).symm

theorem push_map_right (f : C →ₐ[R] D) (M : W →ₗ[R] Z ⊗[R] B) (N : V →ₗ[R] W ⊗[R] C) :
    push (Algebra.TensorProduct.map (AlgHom.id R B) f) (compose M N) = compose M (push f N) := by
  have h : (Algebra.TensorProduct.map (AlgHom.id R B) f).toLinearMap.lTensor Z ∘ₗ
      (TensorProduct.assoc R Z B C).toLinearMap =
      (TensorProduct.assoc R Z B D).toLinearMap ∘ₗ f.toLinearMap.lTensor (Z ⊗[R] B) :=
    TensorProduct.ext_threefold fun _ _ _ => rfl
  refine LinearMap.ext fun x => (LinearMap.congr_fun h (M.rTensor C (N x))).trans ?_
  refine congrArg (TensorProduct.assoc R Z B D) ?_
  rw [← LinearMap.comp_apply, LinearMap.lTensor_comp_rTensor, ← LinearMap.rTensor_comp_lTensor]; rfl

theorem push_assoc_compose {U : Type*} [AddCommGroup U] [Module R U] (L : Z →ₗ[R] U ⊗[R] B)
    (M : W →ₗ[R] Z ⊗[R] C) (N : V →ₗ[R] W ⊗[R] D) :
    push (Algebra.TensorProduct.assoc R R R B C D).toAlgHom (compose (compose L M) N) =
      compose L (compose M N) := by
  have h : (Algebra.TensorProduct.assoc R R R B C D).toAlgHom.toLinearMap.lTensor U ∘ₗ
      (TensorProduct.assoc R U (B ⊗[R] C) D).toLinearMap ∘ₗ
        (TensorProduct.assoc R U B C).toLinearMap.rTensor D =
      (TensorProduct.assoc R U B (C ⊗[R] D)).toLinearMap ∘ₗ
        (TensorProduct.assoc R (U ⊗[R] B) C D).toLinearMap :=
    TensorProduct.ext_fourfold fun _ _ _ _ => rfl
  refine LinearMap.ext fun x => ?_
  have h1 := LinearMap.congr_fun h ((L.rTensor C).rTensor D (M.rTensor D (N x)))
  refine Eq.trans ?_ (h1.trans (congrArg (TensorProduct.assoc R U B (C ⊗[R] D))
    (assoc_rTensor_rTensor L _)))
  simp only [push, compose, LinearMap.comp_apply, LinearMap.rTensor_comp_apply]

theorem push_lid_compose (N : V →ₗ[R] W ⊗[R] C) :
    push (Algebra.TensorProduct.lid R C).toAlgHom (compose (scalar R LinearMap.id) N) = N := by
  have h : (Algebra.TensorProduct.lid R C).toAlgHom.toLinearMap.lTensor W ∘ₗ
      (TensorProduct.assoc R W R C).toLinearMap ∘ₗ (scalar R LinearMap.id).rTensor C =
      LinearMap.id := TensorProduct.ext' fun w c => by
    simp [scalar]
  exact LinearMap.ext fun x => LinearMap.congr_fun h (N x)

theorem push_rid_compose (M : V →ₗ[R] W ⊗[R] B) :
    push (Algebra.TensorProduct.rid R R B).toAlgHom (compose M (scalar R LinearMap.id)) = M := by
  have h : ∀ z : W ⊗[R] B, (Algebra.TensorProduct.rid R R B).toAlgHom.toLinearMap.lTensor W
      (TensorProduct.assoc R W B R (z ⊗ₜ 1)) = z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul w b => simp
    | add s t hs ht => simp only [add_tmul, map_add, hs, ht]
  exact LinearMap.ext fun x => h (M x)

/-- If `Δ` carries `M` to `M ∘ M`, the two ways to apply it twice agree on `M`. -/
theorem push_coassoc {M : V →ₗ[R] V ⊗[R] B} {Δ : B →ₐ[R] B ⊗[R] B} (h : push Δ M = compose M M) :
    push ((Algebra.TensorProduct.assoc R R R B B B).toAlgHom.comp
      ((Algebra.TensorProduct.map Δ (AlgHom.id R B)).comp Δ)) M =
      push ((Algebra.TensorProduct.map (AlgHom.id R B) Δ).comp Δ) M := by
  rw [push_comp, push_comp, push_comp, h, push_map_left, push_map_right, h, push_assoc_compose]

end Compose

/-! ### Families of tensors -/

variable {J : Type*}

variable (R V J) in
/-- A family of tensors on `V`. -/
abbrev Tensors := J → TensorAlgebra R V →ₗ[R] TensorAlgebra R V

/-- `M` carries the tensors `t` to the tensors `t'`. -/
def Carries (t : Tensors R V J) (t' : Tensors R W J) (M : V →ₗ[R] W ⊗[R] B) : Prop :=
  ∀ j x, hat M (t j x) = (t' j).rTensor B (hat M x)

/-- A linear map carries the tensors `t` to the tensors `t'`. -/
def CarriesLin (t : Tensors R V J) (t' : Tensors R W J) (g : V →ₗ[R] W) : Prop :=
  ∀ j x, mapT g (t j x) = t' j (mapT g x)

variable {t : Tensors R V J} {t' : Tensors R W J} {t'' : Tensors R Z J}

theorem CarriesLin.scalar {g : V →ₗ[R] W} (hg : CarriesLin t t' g) : Carries t t' (scalar B g) :=
  fun j x => by rw [hat_scalar, hat_scalar, hg j x, LinearMap.rTensor_tmul]

theorem carries_scalar_iff {g : V →ₗ[R] W} : Carries t t' (scalar R g) ↔ CarriesLin t t' g :=
  ⟨fun h j x => (TensorProduct.rid R _).symm.injective (by
    have := h j x
    rwa [hat_scalar, hat_scalar, LinearMap.rTensor_tmul] at this), CarriesLin.scalar⟩

theorem CarriesLin.refl (t : Tensors R V J) : CarriesLin t t LinearMap.id := fun j x => by
  simp [mapT_id]

theorem CarriesLin.trans {g : V →ₗ[R] W} {h : W →ₗ[R] Z} (hg : CarriesLin t t' g)
    (hh : CarriesLin t' t'' h) : CarriesLin t t'' (h ∘ₗ g) := fun j x => by
  rw [← mapT_comp_mapT, AlgHom.comp_apply, AlgHom.comp_apply, hg, hh]

theorem CarriesLin.symm {g : V ≃ₗ[R] W} (hg : CarriesLin t t' g.toLinearMap) :
    CarriesLin t' t g.symm.toLinearMap := fun j x => by
  have h1 : ∀ x, mapT g.symm.toLinearMap (mapT g.toLinearMap x) = x :=
    fun x => by
      rw [← AlgHom.comp_apply, mapT_comp_mapT, LinearEquiv.symm_comp, mapT_id]
      rfl
  have h2 : ∀ x, mapT g.toLinearMap (mapT g.symm.toLinearMap x) = x :=
    fun x => by
      rw [← AlgHom.comp_apply, mapT_comp_mapT, LinearEquiv.comp_symm, mapT_id]
      rfl
  have h := hg j (mapT g.symm.toLinearMap x)
  rw [h2] at h
  rw [← h, h1]

theorem Carries.compose {M : W →ₗ[R] Z ⊗[R] B} {N : V →ₗ[R] W ⊗[R] C} (hM : Carries t' t'' M)
    (hN : Carries t t' N) : Carries t t'' (compose M N) := fun j x => by
  have h : (hat M).toLinearMap ∘ₗ t' j = (t'' j).rTensor B ∘ₗ (hat M).toLinearMap :=
    LinearMap.ext (hM j)
  have key := fun z => assoc_rTensor_rTensor (B := B) (C := C) (t'' j) z
  rw [hat_compose, hat_compose, hN j x, ← LinearMap.rTensor_comp_apply, h, LinearMap.rTensor_comp_apply,
    key]

theorem Carries.push {M : V →ₗ[R] W ⊗[R] B} (hM : Carries t t' M) (f : B →ₐ[R] C) :
    Carries t t' (push f M) := fun j x => by
  rw [hat_push, hat_push, hM j x, ← LinearMap.comp_apply, ← LinearMap.comp_apply,
    LinearMap.lTensor_comp_rTensor, LinearMap.rTensor_comp_lTensor]

theorem Carries.pre {M : W →ₗ[R] Z ⊗[R] B} (hM : Carries t' t'' M) {g : V →ₗ[R] W}
    (hg : CarriesLin t t' g) : Carries t t'' (M ∘ₗ g) := fun j x => by
  rw [hat_pre, hat_pre, hg j x, hM j]

theorem Carries.post {M : V →ₗ[R] W ⊗[R] B} (hM : Carries t t' M) {g : W →ₗ[R] Z}
    (hg : CarriesLin t' t'' g) : Carries t t'' (g.rTensor B ∘ₗ M) := fun j x => by
  have h : (mapT g).toLinearMap ∘ₗ t' j = t'' j ∘ₗ (mapT g).toLinearMap :=
    LinearMap.ext (hg j)
  rw [hat_post, hat_post, hM j x, ← LinearMap.rTensor_comp_apply, h, LinearMap.rTensor_comp_apply]

end Hat

/-! ### The bialgebra -/

section Universal

variable (R) (V : Type w) [AddCommGroup V] [Module R V] [Module.Finite R V] [Module.Projective R V]

/-- A finite dual basis of a module. -/
structure DualBasis (R : Type u) [CommRing R] (V : Type w) [AddCommGroup V] [Module R V] where
  /-- The number of elements. -/
  n : ℕ
  /-- The elements. -/
  e : Fin n → V
  /-- The linear forms. -/
  f : Fin n → Module.Dual R V
  sum_smul : ∀ x, ∑ i, f i x • e i = x

/-- A finitely generated projective module has a finite dual basis. -/
theorem nonempty_dualBasis : Nonempty (DualBasis R V) := by
  obtain ⟨n, p, s, -, -, h⟩ := Module.Finite.exists_comp_eq_id_of_projective R V
  refine ⟨n, fun i => p (Pi.single i 1), fun i => LinearMap.proj i ∘ₗ s, fun x => ?_⟩
  have h1 : s x = ∑ i, s x i • (Pi.single i 1 : Fin n → R) := by
    funext k; simp [Finset.sum_apply, Pi.single_apply]
  have h2 : p (s x) = x := LinearMap.congr_fun h x
  conv_rhs => rw [← h2, h1, map_sum]
  simp

/-- The free algebra on the coefficients of `V`. -/
abbrev FreeCoef := TensorAlgebra R (Module.Dual R V ⊗[R] V)

/-- The universal map `V → V ⊗ B`. -/
noncomputable def freeGen : V →ₗ[R] V ⊗[R] FreeCoef R V :=
  ∑ i, TensorProduct.mk R V (FreeCoef R V) ((nonempty_dualBasis R V).some.e i) ∘ₗ
    TensorAlgebra.ι R ∘ₗ TensorProduct.mk R (Module.Dual R V) V ((nonempty_dualBasis R V).some.f i)

variable {R V}

theorem freeGen_apply (x : V) : freeGen R V x = ∑ i, (nonempty_dualBasis R V).some.e i ⊗ₜ[R]
    TensorAlgebra.ι R ((nonempty_dualBasis R V).some.f i ⊗ₜ[R] x) := by
  rw [freeGen, LinearMap.sum_apply]; rfl

theorem coef_freeGen (ξ : Module.Dual R V) (x : V) :
    coef ξ (freeGen R V x) = TensorAlgebra.ι R (ξ ⊗ₜ x) := by
  rw [freeGen_apply]
  generalize (nonempty_dualBasis R V).some = D
  have h1 : ξ = ∑ i, ξ (D.e i) • D.f i := LinearMap.ext fun y => by
    conv_lhs => rw [← D.sum_smul y, map_sum]
    rw [LinearMap.sum_apply]
    exact Finset.sum_congr rfl fun i _ => by
      rw [map_smul, LinearMap.smul_apply, smul_eq_mul, smul_eq_mul, mul_comm]
  conv_rhs => rw [h1, sum_tmul, map_sum]
  rw [map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [coef_tmul, ← map_smul, smul_tmul']

variable {J : Type v} (t : Tensors R V J)

/-- The relations: each tensor is a map of comodules. -/
inductive Rel : FreeCoef R V → FreeCoef R V → Prop
  | tensor (j : J) (ξ : Module.Dual R (TensorAlgebra R V)) (x : TensorAlgebra R V) :
    Rel (coef ξ (hat (freeGen R V) (t j x))) (coef ξ ((t j).rTensor _ (hat (freeGen R V) x)))

end Universal

end MathlibExt.TensorBialgebra

/-- The universal bialgebra over which the tensors `t` are maps of comodules. -/
def MathlibExt.TensorBialgebra {R : Type u} [CommRing R] {V : Type w} [AddCommGroup V] [Module R V]
    [Module.Finite R V] [Module.Projective R V] {J : Type v}
    (t : MathlibExt.TensorBialgebra.Tensors R V J) : Type (max u w) :=
  RingQuot (MathlibExt.TensorBialgebra.Rel t)

namespace MathlibExt.TensorBialgebra

open FundamentalComoduleMaps GeneratedBialgebra

variable {R : Type u} [CommRing R] {V : Type w} [AddCommGroup V] [Module R V] [Module.Finite R V]
  [Module.Projective R V] {J : Type v} (t : Tensors R V J)

noncomputable instance : Ring (TensorBialgebra t) := inferInstanceAs (Ring (RingQuot (Rel t)))

noncomputable instance : Algebra R (TensorBialgebra t) :=
  inferInstanceAs (Algebra R (RingQuot (Rel t)))

/-- The quotient map. -/
noncomputable def mk : FreeCoef R V →ₐ[R] TensorBialgebra t := RingQuot.mkAlgHom R (Rel t)

/-- The universal map that carries `t` to `t`. -/
noncomputable def gen : V →ₗ[R] V ⊗[R] TensorBialgebra t := push (mk t) (freeGen R V)

theorem coef_gen (ξ : Module.Dual R V) (x : V) :
    coef ξ (gen t x) = mk t (TensorAlgebra.ι R (ξ ⊗ₜ x)) := by
  rw [← coef_freeGen, map_coef]; rfl

theorem lTensor_rTensor_comm {P Q B C : Type*} [AddCommGroup P] [Module R P] [AddCommGroup Q]
    [Module R Q] [Ring B] [Algebra R B] [Ring C] [Algebra R C] (s : P →ₗ[R] Q) (f : B →ₗ[R] C)
    (z : P ⊗[R] B) : f.lTensor Q (s.rTensor B z) = s.rTensor C (f.lTensor P z) := by
  rw [← LinearMap.comp_apply, ← LinearMap.comp_apply, LinearMap.lTensor_comp_rTensor,
    LinearMap.rTensor_comp_lTensor]

theorem carries_gen : Carries t t (gen t) := fun j x => coef_ext fun ξ => by
  have h := RingQuot.mkAlgHom_rel R (Rel.tensor (t := t) j ξ x)
  change mk t _ = mk t _ at h
  rw [map_coef, map_coef, lTensor_rTensor_comm, ← hat_push, ← hat_push] at h
  exact h

section Lift

variable {B : Type*} [Ring B] [Algebra R B]

/-- The algebra map from the free algebra that is attached to `M : V → V ⊗ B`. -/
noncomputable def freeLift (M : V →ₗ[R] V ⊗[R] B) : FreeCoef R V →ₐ[R] B :=
  TensorAlgebra.lift R (TensorProduct.lift
    (LinearMap.mk₂ R (fun (ξ : Module.Dual R V) x => coef ξ (M x))
      (fun ξ η x => by simp [coef, LinearMap.rTensor_add])
      (fun r ξ x => by simp [coef, LinearMap.rTensor_smul])
      (fun ξ x y => by simp) (fun r ξ x => by simp)))

theorem push_freeLift (M : V →ₗ[R] V ⊗[R] B) : push (freeLift M) (freeGen R V) = M :=
  LinearMap.ext fun x => coef_ext fun ξ => by
    refine (map_coef _ _ _).symm.trans ?_
    rw [coef_freeGen]; simp [freeLift]; rfl

/-- A map `V → V ⊗ B` that carries `t` to `t` gives an algebra map. -/
noncomputable def lift (M : V →ₗ[R] V ⊗[R] B) (hM : Carries t t M) : TensorBialgebra t →ₐ[R] B :=
  RingQuot.liftAlgHom R ⟨freeLift M, by
    rintro _ _ ⟨j, ξ, x⟩
    rw [map_coef, map_coef, lTensor_rTensor_comm, ← hat_push, ← hat_push, push_freeLift, hM j x]⟩

theorem push_lift (M : V →ₗ[R] V ⊗[R] B) (hM : Carries t t M) : push (lift t M hM) (gen t) = M := by
  have h : (lift t M hM).comp (mk t) = freeLift M := AlgHom.ext fun a =>
    RingQuot.liftAlgHom_mkAlgHom_apply R _ _ _
  conv_rhs => rw [← push_freeLift M, ← h]
  refine LinearMap.ext fun x => ?_
  exact (LinearMap.lTensor_comp_apply _ _ _ _).symm

theorem algHom_ext {f g : TensorBialgebra t →ₐ[R] B} (h : push f (gen t) = push g (gen t)) : f = g := by
  refine RingQuot.ringQuot_ext' R f g (TensorAlgebra.hom_ext (TensorProduct.ext' fun ξ x => ?_))
  have key : ∀ f : TensorBialgebra t →ₐ[R] B, f (mk t (TensorAlgebra.ι R (ξ ⊗ₜ x))) =
      coef ξ (push f (gen t) x) := fun f => by rw [← coef_gen, map_coef]; rfl
  exact (key f).trans ((congrArg (fun M => coef ξ (M x)) h).trans (key g).symm)

end Lift

theorem adjoin_gen : Algebra.adjoin R
    {a | ∃ (ξ : V →ₗ[R] R) (x : V), TensorProduct.lid R _ (ξ.rTensor _ (gen t x)) = a} = ⊤ := by
  rw [eq_top_iff]
  rintro a -
  obtain ⟨a, rfl⟩ := RingQuot.mkAlgHom_surjective R (Rel t) a
  change mk t a ∈ _
  induction a using TensorAlgebra.induction with
  | algebraMap r => rw [AlgHom.commutes]; exact Subalgebra.algebraMap_mem _ r
  | ι z =>
    induction z using TensorProduct.induction_on with
    | zero => simp
    | tmul ξ x => exact Algebra.subset_adjoin ⟨ξ, x, coef_gen t ξ x⟩
    | add s t hs ht => rw [map_add, map_add]; exact add_mem hs ht
  | mul a b ha hb => rw [map_mul]; exact mul_mem ha hb
  | add a b ha hb => rw [map_add]; exact add_mem ha hb

/-- The coproduct. -/
noncomputable def comul : TensorBialgebra t →ₐ[R] TensorBialgebra t ⊗[R] TensorBialgebra t :=
  lift t (compose (gen t) (gen t)) ((carries_gen t).compose (carries_gen t))

/-- The counit. -/
noncomputable def counit : TensorBialgebra t →ₐ[R] R :=
  lift t (scalar R LinearMap.id) (CarriesLin.refl t).scalar

theorem push_comul : push (comul t) (gen t) = compose (gen t) (gen t) := push_lift t _ _

theorem push_counit : push (counit t) (gen t) = scalar R LinearMap.id := push_lift t _ _

theorem lTensor_comul (x : V) : (comul t).toLinearMap.lTensor V (gen t x) =
    TensorProduct.assoc R V _ _ ((gen t).rTensor _ (gen t x)) :=
  LinearMap.congr_fun (push_lift t _ _) x

theorem lTensor_counit (x : V) : (counit t).toLinearMap.lTensor V (gen t x) = x ⊗ₜ 1 :=
  LinearMap.congr_fun (push_lift t _ _) x

theorem counit_comul_left : (Algebra.TensorProduct.map (counit t) (AlgHom.id R _)).comp (comul t) =
    ((Algebra.TensorProduct.lid R (TensorBialgebra t)).symm : _ →ₐ[R] _) := by
  refine algHom_ext t (Eq.trans (push_comp _ _ _) ?_)
  rw [push_comul, push_map_left, push_counit]
  exact eq_push_symm _ (push_lid_compose _)

theorem counit_comul_right : (Algebra.TensorProduct.map (AlgHom.id R _) (counit t)).comp (comul t) =
    ((Algebra.TensorProduct.rid R R (TensorBialgebra t)).symm : _ →ₐ[R] _) := by
  refine algHom_ext t (Eq.trans (push_comp _ _ _) ?_)
  rw [push_comul, push_map_right, push_counit]
  exact eq_push_symm _ (push_rid_compose _)

noncomputable instance instBialgebra : Bialgebra R (TensorBialgebra t) :=
  Bialgebra.ofAlgHom (comul t) (counit t) (algHom_ext t (push_coassoc (push_comul t))) (counit_comul_left t) (counit_comul_right t)

/-- The bialgebra with its comodule `V`. -/
noncomputable def pair : GeneratedBialgebra.{u, max u w, w} R where
  A := TensorBialgebra t
  V := V
  ρ := gen t
  coassoc x := (lTensor_comul t x).symm
  counit x := lTensor_counit t x
  generates := adjoin_gen t

variable {t}

theorem act_lift (g : V →ₗ[R] V) (hg : Carries t t (scalar R g)) (x : V) :
    (pair t).act (lift t _ hg) x = g x := by
  have h := LinearMap.congr_fun (push_lift t _ hg) x
  exact (congrArg (TensorProduct.rid R V) h).trans (by simp)

/-- **An automorphism of `V` that preserves `t` is the action of a point.** -/
theorem exists_point (g : V ≃ₗ[R] V) (hg : CarriesLin t t g.toLinearMap) :
    ∃ P : (pair t).Point, P.act = g :=
  ⟨Point.ofAct (X := pair t) (lift t _ hg.scalar) (lift t _ hg.symm.scalar)
    (fun x => by
      refine (congrArg _ (act_lift _ hg.symm.scalar x)).trans ((act_lift _ hg.scalar _).trans ?_)
      exact g.apply_symm_apply x)
    (fun x => by
      refine (congrArg _ (act_lift _ hg.scalar x)).trans ((act_lift _ hg.symm.scalar _).trans ?_)
      exact g.symm_apply_apply x),
    LinearEquiv.ext fun x => act_lift _ hg.scalar x⟩

/-- **An isomorphism that carries `t` to `t'` is covered by an algebra map.** -/
theorem exists_covers {W : Type w} [AddCommGroup W] [Module R W] [Module.Finite R W]
    [Module.Projective R W] {t' : Tensors R W J} (g : V ≃ₗ[R] W) (hg : CarriesLin t t' g.toLinearMap) :
    ∃ φ : TensorBialgebra t →ₐ[R] TensorBialgebra t', Covers (X := pair t) (Y := pair t') φ g := by
  have hc : Carries t t (g.symm.toLinearMap.rTensor _ ∘ₗ (gen t' ∘ₗ g.toLinearMap)) :=
    ((carries_gen t').pre hg).post hg.symm
  refine ⟨lift t _ hc, fun x => ?_⟩
  have h := LinearMap.congr_fun (push_lift t _ hc) x
  refine Eq.symm ((map_eq_rTensor_lTensor _ _ _).trans
    ((congrArg (g.toLinearMap.rTensor _) h).trans ?_))
  change g.toLinearMap.rTensor _ (g.symm.toLinearMap.rTensor _ (gen t' (g x))) = gen t' (g x)
  rw [← LinearMap.rTensor_comp_apply, LinearEquiv.comp_symm, LinearMap.rTensor_id]; rfl

/-! ### Families -/

/-- The family of these bialgebras, for modules `V a` with tensors `T a`, `a : ι`. The allowed
isomorphisms carry the tensors of one member to those of the other. -/
noncomputable def tensorFamily {ι : Type*} (V : ι → Type w) [∀ a, AddCommGroup (V a)]
    [∀ a, Module R (V a)] [∀ a, Module.Finite R (V a)] [∀ a, Module.Projective R (V a)]
    (T : ∀ a, Tensors R (V a) J) : Family R where
  ι := ι
  H a := pair (T a)
  Allowed := fun {a b} (g : V a ≃ₗ[R] V b) => CarriesLin (T a) (T b) g.toLinearMap
  refl a := CarriesLin.refl (T a)
  trans := fun {_ _ _ _ _} hg hh => CarriesLin.trans hg hh

variable {ι : Type*} {V : ι → Type w} [∀ a, AddCommGroup (V a)] [∀ a, Module R (V a)]
  [∀ a, Module.Finite R (V a)] [∀ a, Module.Projective R (V a)] (T : ∀ a, Tensors R (V a) J)

/-- The bialgebra of `T a` maps to that of `T b` if and only if the modules with tensors are
isomorphic. -/
theorem exists_isMap_iff (a b : ι) : (∃ φ, (tensorFamily V T).IsMap (a := a) (b := b) φ) ↔
    ∃ g : V a ≃ₗ[R] V b, CarriesLin (T a) (T b) g.toLinearMap :=
  ⟨fun ⟨_, g, hg, _⟩ => ⟨g, hg⟩, fun ⟨g, hg⟩ =>
    let ⟨φ, hφ⟩ := exists_covers g hg
    ⟨φ, g, hg, hφ⟩⟩

/-- **Any two maps differ by conjugation by a point.** -/
theorem tensorFamily_gaugeRigid (a b : ι) : (tensorFamily V T).GaugeRigid a b := by
  rintro φ φ' ⟨g, hg, hφ⟩ ⟨g', hg', hφ'⟩
  change V a ≃ₗ[R] V b at g g'
  change CarriesLin (T a) (T b) g.toLinearMap at hg
  change CarriesLin (T a) (T b) g'.toLinearMap at hg'
  obtain ⟨P, hP⟩ := exists_point (g'.trans g.symm) (hg'.trans hg.symm)
  refine ⟨P, (covers_conj_iff hφ hφ' P).mpr ⟨LinearEquiv.refl R _, Covers.refl _, ?_⟩⟩
  erw [hP]
  exact LinearEquiv.ext fun x => (g.apply_symm_apply (g' x)).symm

set_option backward.isDefEq.respectTransparency false in
open CategoryTheory in
/-- **Terminal objects.** A pair is terminal up to gauge if and only if its base is terminal and its
module with tensors is isomorphic to every member of the family. -/
theorem isTerminal_tensor_iff {𝓑 : Type*} [Category 𝓑] (Y : Pair 𝓑 (tensorFamily V T)) :
    Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) ↔
      Nonempty (Limits.IsTerminal Y.base) ∧
        ∀ a : ι, ∃ g : V Y.idx ≃ₗ[R] V a, CarriesLin (T Y.idx) (T a) g.toLinearMap := by
  rw [nonempty_isTerminal_gauge_iff]
  refine and_congr_right fun _ => forall_congr' fun a => ?_
  rw [exists_isMap_iff T Y.idx a]
  exact and_iff_left (tensorFamily_gaugeRigid T Y.idx a)

end MathlibExt.TensorBialgebra
