import MathlibExt.TensorBialgebra
import MathlibExt.BialgebraConvolution
import MathlibExt.FreeComoduleMaps
import Mathlib.LinearAlgebra.Prod

/-!
# The Hopf algebra of a bilinear form, over a commutative ring

`V` is a finitely generated projective module over a commutative ring `R` and `E : V ⊗ V → R` a bilinear
form such that `V → V*` is bijective. Then there is an element `F = ∑ a_i ⊗ b_i` of `V ⊗ V` dual to `E`
(`DualForm`). The universal bialgebra that preserves `E` and `F` is the algebra `B(E)` of Dubois-Violette
and Launer. If `V = R^n` and `E` is a matrix, it has generators `u_ij` and relations `uᵀ E u = E` and
`u E⁻¹ uᵀ = E⁻¹`.

* `hopfAlgebra`: it is a Hopf algebra.
* `carries_coaction_iff`, `sum_form_dual`: for `V = R^n` these are the relations of the generators.
* `carriesLin_iff`: an isomorphism `g : V → V'` carries `(E, F)` to `(E', F')` if and only if
  `E'(g x, g y) = E(x, y)`.
* `exists_isMap_form_iff`, `form_gaugeRigid`, `isTerminal_form_iff`: maps between these Hopf algebras exist
  exactly for isometric forms, and any two differ by conjugation by a point.

Over an algebraically closed field of characteristic zero Bichon (arXiv math/0111114, Theorem 5.3 and
Remark 5.4) shows that `B(E)` and `B(F)` are isomorphic as Hopf algebras exactly for congruent forms, and that the
Hopf algebra automorphisms of `B(E)` are the matrices that preserve `E`, up to sign.

-- Ref: [bichon2003] Theorem 5.3, Remark 5.4.
-/

set_option autoImplicit false

open TensorProduct

universe u v w

namespace MathlibExt.BilinearFormHopf

open FundamentalComoduleMaps GeneratedBialgebra TensorBialgebra MulOpposite

variable {R : Type u} [CommRing R]

/-! ### The form on the tensor algebra -/

section Cap

variable {V W B : Type*} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W] [Ring B]
  [Algebra R B]

/-- The form with coefficients: `(x ⊗ b, y ⊗ c) ↦ E(x, y) b c`. -/
noncomputable def contr (E : V →ₗ[R] V →ₗ[R] R) : V ⊗[R] B →ₗ[R] V ⊗[R] B →ₗ[R] B :=
  (TensorProduct.map₂ E (LinearMap.mul R B)).compr₂ (TensorProduct.lid R B).toLinearMap

@[simp] theorem contr_tmul (E : V →ₗ[R] V →ₗ[R] R) (x y : V) (b c : B) :
    contr E (x ⊗ₜ[R] b) (y ⊗ₜ[R] c) = E x y • (b * c) := by simp [contr]

/-- `T(V)` acts on `R ⊕ V ⊕ R` by `x (a, y, c) = (E(x, y), c x, 0)`. -/
noncomputable def capRep (E : V →ₗ[R] V →ₗ[R] R) : TensorAlgebra R V →ₐ[R] Module.End R (R × V × R) :=
  TensorAlgebra.lift R (LinearMap.mk₂ R (fun x p => (E x p.2.1, p.2.2 • x, 0))
    (fun x y p => by simp) (fun r x p => by simp [smul_comm r])
    (fun x p q => by simp [add_smul]) (fun r x p => by simp [mul_smul]))

@[simp] theorem capRep_ι (E : V →ₗ[R] V →ₗ[R] R) (x : V) (p : R × V × R) :
    capRep E (TensorAlgebra.ι R x) p = (E x p.2.1, p.2.2 • x, 0) := by simp [capRep]

/-- The form `V ⊗ V → R`, extended to `T(V)` by zero in the other degrees. -/
noncomputable def cap (E : V →ₗ[R] V →ₗ[R] R) : TensorAlgebra R V →ₗ[R] R :=
  LinearMap.fst R R (V × R) ∘ₗ (LinearMap.applyₗ (0, 0, 1)) ∘ₗ (capRep E).toLinearMap

theorem cap_apply (E : V →ₗ[R] V →ₗ[R] R) (x : TensorAlgebra R V) :
    cap E x = (capRep E x (0, 0, 1)).1 := rfl

theorem cap_ι_mul_ι (E : V →ₗ[R] V →ₗ[R] R) (x y : V) :
    cap E (TensorAlgebra.ι R x * TensorAlgebra.ι R y) = E x y := by
  rw [cap_apply, map_mul, Module.End.mul_apply]; simp

theorem coef_cap_mul (E : W →ₗ[R] W →ₗ[R] R) (z z' : W ⊗[R] B) :
    coef (cap E) ((TensorAlgebra.ι R).rTensor B z * (TensorAlgebra.ι R).rTensor B z') =
      contr E z z' := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | add s t hs ht => rw [map_add, add_mul, map_add, hs, ht, map_add, LinearMap.add_apply]
  | tmul x b =>
    induction z' using TensorProduct.induction_on with
    | zero => simp
    | add s t hs ht => rw [map_add, mul_add, map_add, hs, ht, map_add]
    | tmul y c => simp [cap_ι_mul_ι]

/-- `T(W) ⊗ B` acts on `(R ⊕ W ⊕ R) ⊗ B`. -/
noncomputable def capAct (E : W →ₗ[R] W →ₗ[R] R) :
    TensorAlgebra R W ⊗[R] B →ₐ[R] Module.End R ((R × W × R) ⊗[R] B) :=
  (Module.endTensorEndAlgHom (R := R) (S := R) (A := R)).comp
    (Algebra.TensorProduct.map (capRep E) (Algebra.lmul R B))

theorem capAct_tmul (E : W →ₗ[R] W →ₗ[R] R) (x : TensorAlgebra R W) (b c : B) (p : R × W × R) :
    capAct E (x ⊗ₜ b) (p ⊗ₜ c) = capRep E x p ⊗ₜ (b * c) := rfl

/-- The map `R ⊕ V ⊕ R → (R ⊕ W ⊕ R) ⊗ B` given by `M` in the middle. -/
noncomputable def capMap (M : V →ₗ[R] W ⊗[R] B) : R × V × R →ₗ[R] (R × W × R) ⊗[R] B :=
  LinearMap.coprod ((TensorProduct.mk R (R × W × R) B).flip 1 ∘ₗ LinearMap.inl R R (W × R))
    (LinearMap.coprod ((LinearMap.inr R R (W × R) ∘ₗ LinearMap.inl R W R).rTensor B ∘ₗ M)
      ((TensorProduct.mk R (R × W × R) B).flip 1 ∘ₗ LinearMap.inr R R (W × R) ∘ₗ LinearMap.inr R W R))

theorem capMap_apply (M : V →ₗ[R] W ⊗[R] B) (p : R × V × R) : capMap M p =
    (p.1, 0, 0) ⊗ₜ 1 + ((LinearMap.inr R R (W × R) ∘ₗ LinearMap.inl R W R).rTensor B (M p.2.1) +
      (0, 0, p.2.2) ⊗ₜ 1) := rfl

variable {E : V →ₗ[R] V →ₗ[R] R} {E' : W →ₗ[R] W →ₗ[R] R} {M : V →ₗ[R] W ⊗[R] B}

theorem capAct_ι (z z' : W ⊗[R] B) (a c : R) :
    capAct E' ((TensorAlgebra.ι R).rTensor B z) ((a, 0, 0) ⊗ₜ 1 +
      ((LinearMap.inr R R (W × R) ∘ₗ LinearMap.inl R W R).rTensor B z' + (0, 0, c) ⊗ₜ 1)) =
      (1, 0, 0) ⊗ₜ contr E' z z' +
        (LinearMap.inr R R (W × R) ∘ₗ LinearMap.inl R W R).rTensor B (c • z) := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | add s t hs ht =>
    have e : capAct E' ((TensorAlgebra.ι R).rTensor B (s + t)) =
        capAct E' ((TensorAlgebra.ι R).rTensor B s) + capAct E' ((TensorAlgebra.ι R).rTensor B t) := by
      rw [map_add, map_add]
    rw [e, LinearMap.add_apply, hs, ht, map_add, LinearMap.add_apply, tmul_add, smul_add, map_add]
    abel
  | tmul x b =>
    have h1 : capAct E' ((TensorAlgebra.ι R).rTensor B (x ⊗ₜ[R] b)) ((a, (0 : W), (0 : R)) ⊗ₜ 1) = 0 := by
      rw [LinearMap.rTensor_tmul, capAct_tmul, capRep_ι, map_zero, zero_smul]
      exact zero_tmul _ _
    have h2 : capAct E' ((TensorAlgebra.ι R).rTensor B (x ⊗ₜ[R] b)) (((0 : R), (0 : W), c) ⊗ₜ 1) =
        (LinearMap.inr R R (W × R) ∘ₗ LinearMap.inl R W R).rTensor B (c • x ⊗ₜ[R] b) := by
      rw [LinearMap.rTensor_tmul, capAct_tmul, capRep_ι]; simp [smul_tmul']
    have h3 : capAct E' ((TensorAlgebra.ι R).rTensor B (x ⊗ₜ[R] b))
        ((LinearMap.inr R R (W × R) ∘ₗ LinearMap.inl R W R).rTensor B z') =
        (1, 0, 0) ⊗ₜ contr E' (x ⊗ₜ[R] b) z' := by
      induction z' using TensorProduct.induction_on with
      | zero => simp
      | add s t hs ht => rw [map_add, map_add, hs, ht, map_add, tmul_add]
      | tmul y c =>
        rw [LinearMap.rTensor_tmul, LinearMap.rTensor_tmul, capAct_tmul, capRep_ι, contr_tmul,
          ← smul_tmul]
        simp
    rw [map_add, map_add, h1, h2, h3, zero_add]

/-- If `M` preserves the forms on `V`, it preserves their extensions to `T(V)`. -/
theorem coef_cap (h : ∀ x y, contr E' (M x) (M y) = algebraMap R B (E x y)) (x : TensorAlgebra R V) :
    coef (cap E') (hat M x) = algebraMap R B (cap E x) := by
  have key : ∀ x p, capAct E' (hat M x) (capMap M p) = capMap M (capRep E x p) := by
    intro x
    induction x using TensorAlgebra.induction with
    | algebraMap r => intro p; simp only [AlgHom.commutes, Module.algebraMap_end_apply, map_smul]
    | ι x =>
      intro p
      rw [hat_ι, capMap_apply, capAct_ι, h, capRep_ι, capMap_apply, Algebra.algebraMap_eq_smul_one,
        ← smul_tmul, map_smul]
      have h0 : ((0 : R), (0 : W), (0 : R)) ⊗ₜ[R] (1 : B) = 0 := zero_tmul _ _
      simp [h0]
    | mul x y hx hy => intro p; simp only [map_mul, Module.End.mul_apply, hx, hy]
    | add x y hx hy => intro p; simp only [map_add, LinearMap.add_apply, hx, hy]
  have h1 := congrArg (coef (LinearMap.fst R R (W × R))) (key x (0, 0, 1))
  have h2 : ∀ z : TensorAlgebra R W ⊗[R] B, coef (LinearMap.fst R R (W × R))
      (capAct E' z ((0, 0, 1) ⊗ₜ 1)) = coef (cap E') z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add s t hs ht => rw [map_add, LinearMap.add_apply, map_add, hs, ht, map_add]
    | tmul x b => rw [capAct_tmul, coef_tmul, coef_tmul, mul_one]; rfl
  have h3 : ∀ p : R × V × R, coef (LinearMap.fst R R (W × R)) (capMap M p) = algebraMap R B p.1 := by
    intro p
    have : ∀ z : W ⊗[R] B, coef (LinearMap.fst R R (W × R))
        ((LinearMap.inr R R (W × R) ∘ₗ LinearMap.inl R W R).rTensor B z) = 0 := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp
      | add s t hs ht => rw [map_add, map_add, hs, ht, add_zero]
      | tmul x b => simp
    rw [capMap_apply, map_add, map_add, this]
    simp [Algebra.algebraMap_eq_smul_one]
  rw [h3] at h1
  have h4 : capMap M (0, 0, 1) = (0, 0, 1) ⊗ₜ 1 := by
    have h0 : ((0 : R), (0 : W), (0 : R)) ⊗ₜ[R] (1 : B) = 0 := zero_tmul _ _
    rw [capMap_apply, map_zero, map_zero, h0, zero_add, zero_add]
  rw [← h2, cap_apply, ← h1, h4]

end Cap

/-! ### Forms with a dual element -/

/-- A bilinear form `E` on `V` with an element `∑ a_i ⊗ b_i` of `V ⊗ V` that is dual to it. -/
structure DualForm (R : Type u) [CommRing R] (V : Type w) [AddCommGroup V] [Module R V] where
  /-- The form. -/
  E : V →ₗ[R] V →ₗ[R] R
  /-- The number of summands of the dual element. -/
  n : ℕ
  /-- The left factors. -/
  a : Fin n → V
  /-- The right factors. -/
  b : Fin n → V
  left : ∀ x, ∑ i, E x (a i) • b i = x
  right : ∀ x, ∑ i, E (b i) x • a i = x

/-- A form with `V → V*` bijective on a finitely generated projective module has a dual element. -/
theorem nonempty_dualForm {V : Type w} [AddCommGroup V] [Module R V] [Module.Finite R V]
    [Module.Projective R V] (E : V →ₗ[R] V →ₗ[R] R) (hE : Function.Bijective E) :
    ∃ D : DualForm R V, D.E = E := by
  obtain ⟨D⟩ := nonempty_dualBasis R V
  obtain ⟨b, hb⟩ : ∃ b : Fin D.n → V, ∀ i, E (b i) = D.f i := ⟨fun i => (hE.2 (D.f i)).choose,
    fun i => (hE.2 (D.f i)).choose_spec⟩
  refine ⟨⟨E, D.n, D.e, b, fun x => hE.1 (LinearMap.ext fun y => ?_), fun x => ?_⟩, rfl⟩
  · conv_rhs => rw [← D.sum_smul y, map_sum]
    rw [map_sum, LinearMap.sum_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [map_smul, LinearMap.smul_apply, hb, map_smul, smul_eq_mul, smul_eq_mul, mul_comm]
  · simp only [hb]; exact D.sum_smul x

namespace DualForm

/-- A form with `V → V*` bijective, with a dual element. -/
noncomputable def ofBijective {V : Type w} [AddCommGroup V] [Module R V] [Module.Finite R V]
    [Module.Projective R V] (E : V →ₗ[R] V →ₗ[R] R) (hE : Function.Bijective E) : DualForm R V :=
  (nonempty_dualForm E hE).choose

theorem ofBijective_E {V : Type w} [AddCommGroup V] [Module R V] [Module.Finite R V]
    [Module.Projective R V] (E : V →ₗ[R] V →ₗ[R] R) (hE : Function.Bijective E) :
    (ofBijective E hE).E = E := (nonempty_dualForm E hE).choose_spec

variable {V W : Type w} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
  (D : DualForm R V) (D' : DualForm R W)

/-- `∑_i E(x, b_i) E(y, a_i) = E(x, y)`. -/
theorem sum_form_left (x y : V) : ∑ i, D.E x (D.b i) * D.E y (D.a i) = D.E x y := by
  conv_rhs => rw [← D.left y, map_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm]

/-- `∑_i E(a_i, y) E(b_i, x) = E(x, y)`. -/
theorem sum_form_right (x y : V) : ∑ i, D.E (D.a i) y * D.E (D.b i) x = D.E x y := by
  conv_rhs => rw [← D.right x, map_sum, LinearMap.sum_apply]
  exact Finset.sum_congr rfl fun i _ => by
    rw [map_smul, LinearMap.smul_apply, smul_eq_mul, mul_comm]

/-- The dual element, in the tensor algebra. -/
noncomputable def cup : TensorAlgebra R V :=
  ∑ i, TensorAlgebra.ι R (D.a i) * TensorAlgebra.ι R (D.b i)

/-- The form and the dual element as tensors. -/
noncomputable def tensors : Tensors R V Bool := fun j =>
  bif j then (Algebra.linearMap R _) ∘ₗ cap D.E
  else (LinearMap.toSpanSingleton R _ D.cup) ∘ₗ TensorAlgebra.algebraMapInv.toLinearMap

variable {D D'} {B : Type*} [Ring B] [Algebra R B]

/-- **The relations.** `M` preserves the tensors if and only if it preserves the forms and the dual
elements. -/
theorem carries_iff {M : V →ₗ[R] W ⊗[R] B} : Carries D.tensors D'.tensors M ↔
    (∀ x y, contr D'.E (M x) (M y) = algebraMap R B (D.E x y)) ∧ hat M D.cup = D'.cup ⊗ₜ 1 := by
  have h1 : ∀ x, hat M (D.tensors true x) = 1 ⊗ₜ algebraMap R B (cap D.E x) := fun x => by
    change hat M (algebraMap R _ (cap D.E x)) = _
    rw [AlgHom.commutes, Algebra.TensorProduct.algebraMap_apply, Algebra.algebraMap_eq_smul_one,
      Algebra.algebraMap_eq_smul_one, smul_tmul]
  have h2 : ∀ z : TensorAlgebra R W ⊗[R] B, (D'.tensors true).rTensor B z = 1 ⊗ₜ coef (cap D'.E) z := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add s t hs ht => rw [map_add, hs, ht, map_add, tmul_add]
    | tmul x b =>
      rw [LinearMap.rTensor_tmul, coef_tmul, ← smul_tmul, ← Algebra.algebraMap_eq_smul_one]; rfl
  have h3 : ∀ x, hat M (D.tensors false x) = TensorAlgebra.algebraMapInv x • hat M D.cup := fun x => by
    change hat M (TensorAlgebra.algebraMapInv x • D.cup) = _
    rw [map_smul]
  have h4 : ∀ x, (D'.tensors false).rTensor B (hat M x) =
      TensorAlgebra.algebraMapInv x • (D'.cup ⊗ₜ[R] (1 : B)) := by
    have e1 : ∀ z : TensorAlgebra R W ⊗[R] B, (D'.tensors false).rTensor B z =
        D'.cup ⊗ₜ coef TensorAlgebra.algebraMapInv.toLinearMap z := by
      intro z
      induction z using TensorProduct.induction_on with
      | zero => simp
      | add s t hs ht => rw [map_add, hs, ht, map_add, tmul_add]
      | tmul x b => rw [LinearMap.rTensor_tmul, coef_tmul, ← smul_tmul]; rfl
    have e2 : ((Algebra.TensorProduct.lid R B).toAlgHom.comp (Algebra.TensorProduct.map
        TensorAlgebra.algebraMapInv (AlgHom.id R B))).comp (hat M) =
        (Algebra.ofId R B).comp TensorAlgebra.algebraMapInv := by
      refine TensorAlgebra.hom_ext (LinearMap.ext fun x => ?_)
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, AlgHom.comp_apply, hat_ι]
      have : TensorAlgebra.algebraMapInv (TensorAlgebra.ι R x) = (0 : R) := by
        simp [TensorAlgebra.algebraMapInv]
      rw [this, map_zero]
      induction M x using TensorProduct.induction_on with
      | zero => simp
      | add s t hs ht => rw [map_add, map_add, map_add, hs, ht, add_zero]
      | tmul y b => simp [TensorAlgebra.algebraMapInv]
    intro x
    have e3 : coef TensorAlgebra.algebraMapInv.toLinearMap (hat M x) =
        algebraMap R B (TensorAlgebra.algebraMapInv x) := DFunLike.congr_fun e2 x
    rw [e1, e3, Algebra.algebraMap_eq_smul_one, tmul_smul]
  constructor
  · intro h
    refine ⟨fun x y => ?_, ?_⟩
    · have h5 := h true (TensorAlgebra.ι R x * TensorAlgebra.ι R y)
      rw [h1, h2, cap_ι_mul_ι, map_mul (hat M), hat_ι, hat_ι, coef_cap_mul] at h5
      have h6 := congrArg (coef TensorAlgebra.algebraMapInv.toLinearMap) h5
      simpa using h6.symm
    · have h5 := h false 1
      rwa [h3, h4, map_one, one_smul, one_smul] at h5
  · rintro ⟨h, h'⟩ j x
    cases j with
    | true => rw [h1, h2, coef_cap h]
    | false => rw [h3, h4, h']

/-- **A linear isomorphism carries the tensors if and only if it is an isometry.** -/
theorem carriesLin_iff (g : V ≃ₗ[R] W) : CarriesLin D.tensors D'.tensors g.toLinearMap ↔
    ∀ x y, D'.E (g x) (g y) = D.E x y := by
  rw [← carries_scalar_iff, carries_iff]
  have h1 : ∀ x y, contr (B := R) D'.E (scalar R g.toLinearMap x) (scalar R g.toLinearMap y) =
      D'.E (g x) (g y) := fun x y => by simp
  simp only [h1]
  refine ⟨fun h => h.1, fun h => ⟨h, ?_⟩⟩
  rw [hat_scalar]
  congr 1
  have h2 : ∀ y, ∑ i, D'.E y (g (D.a i)) • g (D.b i) = y := fun y => by
    obtain ⟨y, rfl⟩ := g.surjective y
    simp only [h]
    conv_rhs => rw [← D.left y, map_sum]
    simp only [map_smul]
  calc mapT g.toLinearMap D.cup
      = ∑ i, TensorAlgebra.ι R (g (D.a i)) * TensorAlgebra.ι R (g (D.b i)) := by
        rw [cup, map_sum]; simp only [map_mul, mapT_ι]; rfl
    _ = ∑ i, ∑ j, TensorAlgebra.ι R (D'.a j) *
          TensorAlgebra.ι R (D'.E (D'.b j) (g (D.a i)) • g (D.b i)) := by
        refine Finset.sum_congr rfl fun i _ => ?_
        conv_lhs => rw [← D'.right (g (D.a i)), map_sum, Finset.sum_mul]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [map_smul, map_smul, smul_mul_assoc, mul_smul_comm]
    _ = D'.cup := by
        rw [Finset.sum_comm, cup]
        refine Finset.sum_congr rfl fun j _ => ?_
        rw [← Finset.mul_sum, ← map_sum, h2]

/-! ### Coordinates -/

section Coordinates

variable {n : Type w} [Fintype n] [DecidableEq n] (D : DualForm R (n → R)) (u : n → n → B)

/-- The coordinates of the form. -/
def formCo (i j : n) : R := D.E (Pi.single i 1) (Pi.single j 1)

/-- The coordinates of the dual element. -/
def dualCo (i j : n) : R := ∑ m, D.a m i * D.b m j

theorem eq_sum_single (x : n → R) : x = ∑ k, x k • (Pi.single k 1 : n → R) := by
  funext i; simp [Finset.sum_apply, Pi.single_apply]

/-- The coordinates of the dual element are inverse to those of the form. -/
theorem sum_form_dual (i j : n) : ∑ k, D.formCo i k * D.dualCo k j = if i = j then 1 else 0 := by
  have h := congrFun (D.left (Pi.single i 1)) j
  rw [Finset.sum_apply, Pi.single_apply] at h
  simp only [eq_comm (a := i), ← h, formCo, dualCo, Finset.mul_sum]
  rw [Finset.sum_comm]
  refine Finset.sum_congr rfl fun m _ => ?_
  conv_rhs => rw [eq_sum_single (D.a m), map_sum, Pi.smul_apply, smul_eq_mul, Finset.sum_mul]
  exact Finset.sum_congr rfl fun k _ => by rw [map_smul, smul_eq_mul]; ring

theorem cup_eq_sum : D.cup = ∑ k, ∑ l, D.dualCo k l •
    (TensorAlgebra.ι R (Pi.single k 1 : n → R) * TensorAlgebra.ι R (Pi.single l 1 : n → R)) := by
  have h : ∀ m, TensorAlgebra.ι R (D.a m) * TensorAlgebra.ι R (D.b m) = ∑ k, ∑ l, (D.a m k * D.b m l) •
      (TensorAlgebra.ι R (Pi.single k 1 : n → R) * TensorAlgebra.ι R (Pi.single l 1 : n → R)) := by
    intro m
    conv_lhs => rw [eq_sum_single (D.a m), eq_sum_single (D.b m), map_sum, map_sum, Finset.sum_mul_sum]
    exact Finset.sum_congr rfl fun k _ => Finset.sum_congr rfl fun l _ => by
      rw [map_smul, map_smul, smul_mul_smul_comm]
  simp only [cup, h, dualCo, Finset.sum_smul]
  rw [Finset.sum_comm]
  exact Finset.sum_congr rfl fun k _ => Finset.sum_comm

theorem hat_coaction_mul (k l : n) : hat (coaction (R := R) u)
    (TensorAlgebra.ι R (Pi.single k 1 : n → R) * TensorAlgebra.ι R (Pi.single l 1 : n → R)) =
      ∑ i, ∑ j, (TensorAlgebra.ι R (Pi.single i 1 : n → R) * TensorAlgebra.ι R (Pi.single j 1 : n → R)) ⊗ₜ
        (u i k * u j l) := by
  rw [map_mul, hat_ι, hat_ι, coaction_single, coaction_single, map_sum, map_sum, Finset.sum_mul_sum]
  simp only [LinearMap.rTensor_tmul, Algebra.TensorProduct.tmul_mul_tmul]

theorem sum_tmul_injective {x y : n → n → B}
    (h : ∑ i, ∑ j, (TensorAlgebra.ι R (Pi.single i 1 : n → R) *
        TensorAlgebra.ι R (Pi.single j 1 : n → R)) ⊗ₜ[R] x i j =
      ∑ i, ∑ j, (TensorAlgebra.ι R (Pi.single i 1 : n → R) *
        TensorAlgebra.ι R (Pi.single j 1 : n → R)) ⊗ₜ[R] y i j) (i j : n) : x i j = y i j := by
  have h1 := congrArg (coef (cap ((LinearMap.mul R R).compl₁₂
    (LinearMap.proj i : (n → R) →ₗ[R] R) (LinearMap.proj j : (n → R) →ₗ[R] R)))) h
  simpa [map_sum, cap_ι_mul_ι, Pi.single_apply, ite_and] using h1

/-- **The relations of `B(E)` in coordinates.** The coaction `e_j ↦ ∑ e_i ⊗ u_ij` preserves the form and
the dual element if and only if `uᵀ E u = E` and `u E⁻¹ uᵀ = E⁻¹`. -/
theorem carries_coaction_iff : Carries D.tensors D.tensors (coaction (R := R) u) ↔
    (∀ i j, ∑ k, ∑ l, D.formCo k l • (u k i * u l j) = algebraMap R B (D.formCo i j)) ∧
      ∀ i j, ∑ k, ∑ l, D.dualCo k l • (u i k * u j l) = algebraMap R B (D.dualCo i j) := by
  rw [carries_iff]
  refine and_congr ?_ ?_
  · have h1 : ∀ i j, contr D.E (coaction (R := R) u (Pi.single i 1)) (coaction (R := R) u (Pi.single j 1)) =
        ∑ k, ∑ l, D.formCo k l • (u k i * u l j) := fun i j => by
      simp only [coaction_single, map_sum, LinearMap.sum_apply, contr_tmul]
      exact Finset.sum_comm
    constructor
    · intro h i j; rw [← h1, h]; rfl
    · intro h x y
      have e : (contr D.E).compl₁₂ (coaction (R := R) u) (coaction (R := R) u) =
          D.E.compr₂ (Algebra.linearMap R B) :=
        pi_ext fun i => pi_ext fun j => (h1 i j).trans (h i j)
      exact LinearMap.congr_fun₂ e x y
  · have h1 : hat (coaction (R := R) u) D.cup = ∑ i, ∑ j, (TensorAlgebra.ι R (Pi.single i 1 : n → R) *
        TensorAlgebra.ι R (Pi.single j 1 : n → R)) ⊗ₜ[R] ∑ k, ∑ l, D.dualCo k l • (u i k * u j l) := by
      simp only [cup_eq_sum, map_sum, map_smul, hat_coaction_mul, Finset.smul_sum, tmul_sum, tmul_smul]
      calc _ = ∑ k, ∑ i, ∑ l, ∑ j, _ := Finset.sum_congr rfl fun k _ => Finset.sum_comm
        _ = ∑ i, ∑ k, ∑ j, ∑ l, _ := by
          rw [Finset.sum_comm]
          exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun k _ => Finset.sum_comm
        _ = _ := Finset.sum_congr rfl fun i _ => Finset.sum_comm
    have h2 : D.cup ⊗ₜ[R] (1 : B) = ∑ i, ∑ j, (TensorAlgebra.ι R (Pi.single i 1 : n → R) *
        TensorAlgebra.ι R (Pi.single j 1 : n → R)) ⊗ₜ[R] algebraMap R B (D.dualCo i j) := by
      simp only [cup_eq_sum, sum_tmul, Algebra.algebraMap_eq_smul_one, smul_tmul]
    rw [h1, h2]
    exact ⟨sum_tmul_injective, fun h => by simp only [h]⟩

end Coordinates

/-! ### The Hopf algebra -/

section Hopf

variable [Module.Finite R V] [Module.Projective R V] (D)

/-- `B(E)`. -/
abbrev Alg := TensorBialgebra D.tensors

/-- The coefficient of the coaction at `ξ` and `x`. -/
noncomputable def U (ξ : Module.Dual R V) (x : V) : D.Alg := coef ξ (gen D.tensors x)

theorem coef_sum {B : Type*} [Ring B] [Algebra R B] {ι : Type*} (s : Finset ι) (r : ι → R)
    (ξ : ι → Module.Dual R V) (z : V ⊗[R] B) :
    coef (∑ i ∈ s, r i • ξ i) z = ∑ i ∈ s, r i • coef (ξ i) z := by
  induction z using TensorProduct.induction_on with
  | zero => simp
  | add y z hy hz => simp only [map_add, hy, hz, smul_add, Finset.sum_add_distrib]
  | tmul x b => simp only [coef_tmul, LinearMap.sum_apply, LinearMap.smul_apply, Finset.sum_smul,
      smul_eq_mul, mul_smul]

theorem coef_flip_add {B : Type*} [Ring B] [Algebra R B] (z : V ⊗[R] B) (x y : V) :
    coef (D.E.flip (x + y)) z = coef (D.E.flip x) z + coef (D.E.flip y) z := by
  simpa using coef_sum Finset.univ (fun _ : Fin 2 => (1 : R)) ![D.E.flip x, D.E.flip y] z

theorem coef_flip_smul {B : Type*} [Ring B] [Algebra R B] (z : V ⊗[R] B) (r : R) (x : V) :
    coef (D.E.flip (r • x)) z = r • coef (D.E.flip x) z := by
  simpa using coef_sum Finset.univ (fun _ : Fin 1 => r) ![D.E.flip x] z

theorem sum_smul_U {ι : Type*} (s : Finset ι) (ξ : Module.Dual R V) (r : ι → R) (y : ι → V) :
    ∑ i ∈ s, r i • D.U ξ (y i) = D.U ξ (∑ i ∈ s, r i • y i) := by simp [U, map_sum]

theorem gen_eq_left (x : V) : gen D.tensors x = ∑ i, D.b i ⊗ₜ D.U (D.E.flip (D.a i)) x :=
  coef_ext fun ξ => by
    have h : ξ = ∑ i, ξ (D.b i) • D.E.flip (D.a i) := LinearMap.ext fun y => by
      conv_lhs => rw [← D.left y, map_sum]
      simp [LinearMap.sum_apply, mul_comm]
    conv_lhs => rw [h]
    rw [coef_sum, map_sum]
    exact Finset.sum_congr rfl fun i _ => (coef_tmul _ _ _).symm

theorem gen_eq_right (x : V) : gen D.tensors x = ∑ i, D.a i ⊗ₜ D.U (D.E (D.b i)) x :=
  coef_ext fun ξ => by
    have h : ξ = ∑ i, ξ (D.a i) • D.E (D.b i) := LinearMap.ext fun y => by
      conv_lhs => rw [← D.right y, map_sum]
      simp [LinearMap.sum_apply, mul_comm]
    conv_lhs => rw [h]
    rw [coef_sum, map_sum]
    exact Finset.sum_congr rfl fun i _ => (coef_tmul _ _ _).symm

/-- The coaction preserves the form. -/
theorem sum_U_cap (x y : V) :
    ∑ i, D.U (D.E.flip (D.a i)) x * D.U (D.E (D.b i)) y = algebraMap R _ (D.E x y) := by
  rw [← ((carries_iff (D := D) (D' := D)).mp (carries_gen D.tensors)).1 x y]
  have key : ∀ (z : V ⊗[R] D.Alg), ∑ i, coef (D.E.flip (D.a i)) z * D.U (D.E (D.b i)) y =
      contr D.E z (gen D.tensors y) := by
    intro z
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add s t hs ht => simp only [map_add, add_mul, Finset.sum_add_distrib, hs, ht, LinearMap.add_apply]
    | tmul v c =>
      rw [gen_eq_right D y, map_sum]
      simp only [contr_tmul, coef_tmul, LinearMap.flip_apply, smul_mul_assoc]
  exact key _

/-- The coaction preserves the dual element. -/
theorem sum_U_cup (ξ η : Module.Dual R V) :
    ∑ i, D.U ξ (D.a i) * D.U η (D.b i) = algebraMap R _ (∑ i, ξ (D.a i) * η (D.b i)) := by
  have h := ((carries_iff (D := D) (D' := D)).mp (carries_gen D.tensors)).2
  -- the form `x ⊗ y ↦ ξ(x) η(y)`
  let e : V →ₗ[R] V →ₗ[R] R := (LinearMap.mul R R).compl₁₂ ξ η
  have h1 := congrArg (coef (cap e)) h
  have h2 : ∀ z w : V ⊗[R] D.Alg, contr e z w = coef ξ z * coef η w := by
    intro z w
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add s t hs ht => simp only [map_add, add_mul, hs, ht, LinearMap.add_apply]
    | tmul v c =>
      induction w using TensorProduct.induction_on with
      | zero => simp
      | add s t hs ht => simp only [map_add, mul_add, hs, ht]
      | tmul w d =>
        rw [contr_tmul, coef_tmul, coef_tmul, smul_mul_assoc, mul_smul_comm, smul_smul]; rfl
  rw [cup, map_sum, map_sum] at h1
  simp only [map_mul, hat_ι, coef_cap_mul, h2, sum_tmul, coef_tmul, cap_ι_mul_ι, map_sum] at h1
  simp only [U, h1, map_sum]
  exact Finset.sum_congr rfl fun i _ => (Algebra.algebraMap_eq_smul_one _).symm

/-- The values of the antipode: `S` sends the coaction to `x ↦ ∑ a_i ⊗ u(E(-, x), b_i)`. -/
noncomputable def anti : V →ₗ[R] V ⊗[R] D.Algᵐᵒᵖ :=
  ∑ i, TensorProduct.mk R V D.Algᵐᵒᵖ (D.a i) ∘ₗ (opLinearEquiv R).toLinearMap ∘ₗ
    LinearMap.mk₂ R (fun (z : V ⊗[R] D.Alg) x => coef (D.E.flip x) z)
      (fun z w x => map_add _ _ _) (fun r z x => map_smul _ _ _)
      (fun z x y => D.coef_flip_add z x y) (fun r z x => D.coef_flip_smul z r x) (gen D.tensors (D.b i))

theorem anti_apply (x : V) : D.anti x = ∑ i, D.a i ⊗ₜ op (D.U (D.E.flip x) (D.b i)) := by
  rw [anti, LinearMap.sum_apply]; rfl

/-- `∑_k u(E(-, x), a_k) u(E(-, y), b_k) = E(y, x)`. -/
theorem sum_U_cup_flip (x y : V) :
    ∑ k, D.U (D.E.flip x) (D.a k) * D.U (D.E.flip y) (D.b k) = algebraMap R _ (D.E y x) := by
  rw [sum_U_cup, ← D.sum_form_right y x]; rfl

/-- `∑_i u(E(-, b_i), x) u(E(-, a_i), y) = E(x, y)`. -/
theorem sum_U_cap_flip (x y : V) :
    ∑ i, D.U (D.E.flip (D.b i)) x * D.U (D.E.flip (D.a i)) y = algebraMap R _ (D.E x y) := by
  rw [← ((carries_iff (D := D) (D' := D)).mp (carries_gen D.tensors)).1 x y]
  have key : ∀ z w : V ⊗[R] D.Alg, ∑ i, coef (D.E.flip (D.b i)) z * coef (D.E.flip (D.a i)) w =
      contr D.E z w := by
    intro z w
    induction z using TensorProduct.induction_on with
    | zero => simp
    | add s t hs ht => simp only [map_add, add_mul, Finset.sum_add_distrib, hs, ht, LinearMap.add_apply]
    | tmul v c =>
      induction w using TensorProduct.induction_on with
      | zero => simp
      | add s t hs ht => simp only [map_add, mul_add, Finset.sum_add_distrib, hs, ht]
      | tmul w d =>
        rw [contr_tmul, ← D.sum_form_left, Finset.sum_smul]
        exact Finset.sum_congr rfl fun i _ => by
          rw [coef_tmul, coef_tmul, smul_mul_assoc, mul_smul_comm, smul_smul]; rfl
  exact key _ _

theorem anti_carries : Carries D.tensors D.tensors D.anti := by
  refine carries_iff.mpr ⟨fun x y => ?_, ?_⟩
  · have h1 : contr D.E (D.anti x) (D.anti y) =
        op (∑ i, D.U (D.E.flip y) (D.a i) * D.U (D.E.flip x) (D.b i)) := by
      simp only [anti_apply, map_sum, LinearMap.sum_apply, contr_tmul]
      rw [Finset.op_sum, Finset.sum_comm]
      refine Finset.sum_congr rfl fun i _ => ?_
      conv_rhs => rw [← D.left (D.a i), ← sum_smul_U, Finset.sum_mul, Finset.op_sum]
      exact Finset.sum_congr rfl fun k _ => by rw [smul_mul_assoc, op_smul, op_mul]
    rw [h1, sum_U_cup_flip]; rfl
  · have h1 : hat D.anti D.cup = ∑ k, ∑ l, (TensorAlgebra.ι R (D.a k) * TensorAlgebra.ι R (D.a l)) ⊗ₜ
        op (∑ i, D.U (D.E.flip (D.b i)) (D.b l) * D.U (D.E.flip (D.a i)) (D.b k)) := by
      simp only [cup, map_sum, map_mul, hat_ι, anti_apply, LinearMap.rTensor_tmul, Finset.sum_mul_sum,
        Algebra.TensorProduct.tmul_mul_tmul, Finset.op_sum, tmul_sum, op_mul]
      rw [Finset.sum_comm]
      refine Finset.sum_congr rfl fun k _ => ?_
      rw [Finset.sum_comm]
    rw [h1, cup, sum_tmul]
    refine Finset.sum_congr rfl fun k _ => ?_
    conv_rhs => rw [← D.right (D.b k), map_sum, Finset.mul_sum, sum_tmul]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [sum_U_cap_flip, map_smul, mul_smul_comm, smul_tmul, Algebra.algebraMap_eq_smul_one, op_smul,
      op_one]

/-- The coproduct of a coefficient. -/
theorem comul_U (ξ : Module.Dual R V) (x : V) : Coalgebra.comul (R := R) (D.U ξ x) =
    ∑ k, D.U ξ (D.a k) ⊗ₜ[R] D.U (D.E (D.b k)) x := by
  have h := lTensor_comul D.tensors x
  have h1 : comul D.tensors (D.U ξ x) = coef ξ ((comul D.tensors).toLinearMap.lTensor V
      (gen D.tensors x)) := map_coef _ _ _
  refine h1.trans ?_
  rw [h]
  have h2 : ∀ z : (V ⊗[R] D.Alg) ⊗[R] D.Alg, coef ξ (TensorProduct.assoc R V _ _ z) =
      (coef ξ).rTensor D.Alg z := by
    intro z
    refine LinearMap.congr_fun (f := coef ξ ∘ₗ (TensorProduct.assoc R V D.Alg D.Alg).toLinearMap)
      (TensorProduct.ext_threefold fun v b c => ?_) z
    simp [smul_tmul']
  rw [h2]
  conv_lhs => rw [gen_eq_right D x]
  simp only [map_sum, LinearMap.rTensor_tmul]; rfl

theorem counit_U (ξ : Module.Dual R V) (x : V) : Coalgebra.counit (R := R) (D.U ξ x) = ξ x := by
  have h := lTensor_counit D.tensors x
  have h1 : counit D.tensors (D.U ξ x) = coef ξ ((counit D.tensors).toLinearMap.lTensor V
      (gen D.tensors x)) := map_coef _ _ _
  refine h1.trans ?_
  rw [h, coef_tmul, smul_eq_mul, mul_one]

theorem lift_anti_U (ξ : Module.Dual R V) (x : V) : lift D.tensors D.anti D.anti_carries (D.U ξ x) =
    op (∑ i, ξ (D.a i) • D.U (D.E.flip x) (D.b i)) := by
  have h := LinearMap.congr_fun (push_lift D.tensors D.anti D.anti_carries) x
  refine (map_coef _ _ _).trans ((congrArg (coef ξ) h).trans ?_)
  rw [anti_apply, map_sum, Finset.op_sum]
  exact Finset.sum_congr rfl fun i _ => by rw [coef_tmul, op_smul]

/-- **`B(E)` is a Hopf algebra.** -/
noncomputable def hopfAlgebra : HopfAlgebra R D.Alg :=
  HopfAlgebra.ofAdjoin (adjoin_gen D.tensors) (lift _ D.anti D.anti_carries)
    (by
      rintro _ ⟨ξ, x, rfl⟩
      change Bialgebra.convLeft _ _ (Coalgebra.comul (R := R) (D.U ξ x)) =
        algebraMap R _ (Coalgebra.counit (R := R) (D.U ξ x))
      rw [comul_U, counit_U, map_sum]
      simp only [Bialgebra.convLeft_tmul, lift_anti_U, unop_op, AlgHom.coe_id, id_eq, Finset.sum_mul,
        smul_mul_assoc]
      rw [Finset.sum_comm]
      simp only [← Finset.smul_sum, sum_U_cap]
      conv_rhs => rw [← D.right x, map_sum, map_sum]
      exact Finset.sum_congr rfl fun i _ => by
        rw [map_smul, smul_eq_mul, mul_comm, map_mul, Algebra.smul_def])
    (by
      rintro _ ⟨ξ, x, rfl⟩
      change Bialgebra.convRight _ _ (Coalgebra.comul (R := R) (D.U ξ x)) =
        algebraMap R _ (Coalgebra.counit (R := R) (D.U ξ x))
      rw [comul_U, counit_U, map_sum]
      simp only [Bialgebra.convRight_tmul, lift_anti_U, unop_op, AlgHom.coe_id, id_eq, sum_smul_U, D.left,
        sum_U_cup]
      congr 1
      conv_rhs => rw [← D.right x, map_sum]
      exact Finset.sum_congr rfl fun i _ => by rw [map_smul, smul_eq_mul, mul_comm]; rfl)

end Hopf

end DualForm

/-! ### Maps between these Hopf algebras -/

variable {ι : Type*} {V : ι → Type w} [∀ a, AddCommGroup (V a)] [∀ a, Module R (V a)]
  [∀ a, Module.Finite R (V a)] [∀ a, Module.Projective R (V a)] (D : ∀ a, DualForm R (V a))

/-- The family of the Hopf algebras of the forms `D a`, with the isometries. -/
noncomputable abbrev formFamily : Family R := tensorFamily V fun a => (D a).tensors

/-- **Maps exist exactly for isometric forms.** -/
theorem exists_isMap_form_iff (a b : ι) :
    (∃ φ, (formFamily D).IsMap (a := a) (b := b) φ) ↔
      ∃ g : V a ≃ₗ[R] V b, ∀ x y, (D b).E (g x) (g y) = (D a).E x y :=
  (exists_isMap_iff _ a b).trans (exists_congr fun g => DualForm.carriesLin_iff g)

/-- **Any two maps differ by conjugation by a point.** -/
theorem form_gaugeRigid (a b : ι) : (formFamily D).GaugeRigid a b :=
  tensorFamily_gaugeRigid _ a b

set_option backward.isDefEq.respectTransparency false in
open CategoryTheory in
/-- **Terminal objects.** A pair is terminal up to gauge if and only if its base is terminal and its form
is isometric to every form of the family. -/
theorem isTerminal_form_iff {𝓑 : Type*} [Category 𝓑] (Y : Pair 𝓑 (formFamily D)) :
    Nonempty (Limits.IsTerminal ((Quotient.functor gaugeRel).obj Y)) ↔
      Nonempty (Limits.IsTerminal Y.base) ∧
        ∀ a : ι, ∃ g : V Y.idx ≃ₗ[R] V a, ∀ x y, (D a).E (g x) (g y) = (D Y.idx).E x y := by
  rw [nonempty_isTerminal_gauge_iff]
  refine and_congr_right fun _ => forall_congr' fun a => ?_
  rw [exists_isMap_form_iff D Y.idx a]
  exact and_iff_left (form_gaugeRigid D Y.idx a)

end MathlibExt.BilinearFormHopf
