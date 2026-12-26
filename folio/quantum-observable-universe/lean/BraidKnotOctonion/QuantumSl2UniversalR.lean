import BraidKnotOctonion.QuantumSl2WeightBraidAction

/-!
# The universal R-matrix of `U_q(sl₂)` in a completed tensor square

The series `Θ Σ_n c_n Eⁿ ⊗ Fⁿ` does not lie in `U_q ⊗ U_q`. It lies in a completion, built here.
Let `s` be a unit of a commutative ring `R` and `q = s²`. A weight algebra (`WtAlg`) is an
`R`-algebra with a weight representation of `U_q(sl₂)` (`WtRep`: finitely many integral weights);
the endomorphism algebra of a finite-dimensional type-1 module is one. The completions are the
algebras of families, one member for each weight algebra, that are compatible with all maps of
weight algebras:

* `Hat1 = lim_X X`, `Hat2 = lim_{X,Y} X ⊗ Y`, `Hat3 = lim_{X,Y,Z} (X ⊗ Y) ⊗ Z`.

The coproduct (tensor product of representations) gives `comulHat : Hat1 → Hat2`, and applying it
to one leg gives `comulLeft`, `comulRight : Hat2 → Hat3`. The maps `hatLeg12`, `hatLeg13`, `hatLeg23` place
an element on two legs, and `flipHat` exchanges the legs.

**Theorem** (`universalR_quasitriangular`). Suppose `s² − s⁻²` and all quantum factorials are
units. Then `universalR ∈ Hat2`, whose member at `(X, Y)` is `Θ Σ_n c_n Eⁿ ⊗ Fⁿ` (a finite sum,
since `E` is nilpotent in `X`), is invertible, and

* `R Δ(x) = Δ^op(x) R` for every `x ∈ Hat1`, not only for the generators;
* `(Δ ⊗ id) R = R₁₃ R₂₃` and `(id ⊗ Δ) R = R₁₃ R₁₂`;
* `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`.

For the first axiom, conjugation by `R` followed by the flip is a map of weight algebras from
`Y ⊗ X` to `X ⊗ Y`; compatibility of `x` with this map is the claim.

`QuantumSl2CompletionEmbedding` proves that `U_q(sl₂)` and its tensor square and cube embed in
`Hat1`, `Hat2` and `Hat3`, compatibly with the coproducts.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Def. VIII.2.2, Ch. XVII
-/

universe u

namespace QOU.Mass.QuantumSl2.Alg

open QOU.Mass.QuantumSl2
open scoped TensorProduct
open Algebra.TensorProduct (tmul_mul_tmul)

section Hat

variable {R : Type u} [CommRing R] {s si : R}

/-- An `R`-algebra with a weight representation of `U_q(sl₂)`. -/
structure WtAlg (hsi : s * si = 1) where
  /-- The algebra. -/
  A : Type u
  [ring : Ring A]
  [alg : Algebra R A]
  /-- The weight representation. -/
  rep : WtRep hsi A

attribute [instance] WtAlg.ring WtAlg.alg

variable {hsi : s * si = 1}

namespace WtAlg

/-- Maps of weight algebras: algebra maps respecting the representation and the weights. -/
structure Hom (X Y : WtAlg hsi) where
  /-- The algebra map. -/
  f : X.A →ₐ[R] Y.A
  E : f X.rep.E = Y.rep.E
  F : f X.rep.F = Y.rep.F
  Kp : f X.rep.Kp = Y.rep.Kp
  P : ∀ a, f (X.rep.P a) = Y.rep.P a

lemma Hom.Km {X Y : WtAlg hsi} (φ : Hom X Y) : φ.f X.rep.Km = Y.rep.Km := by
  have h1 : φ.f X.rep.Km * Y.rep.Kp = 1 := by rw [← φ.Kp, ← map_mul, X.rep.Km_Kp, map_one]
  calc φ.f X.rep.Km = φ.f X.rep.Km * (Y.rep.Kp * Y.rep.Km) := by rw [Y.rep.Kp_Km, mul_one]
    _ = Y.rep.Km := by rw [← mul_assoc, h1, one_mul]

/-- The identity map. -/
def Hom.id (X : WtAlg hsi) : Hom X X := ⟨AlgHom.id R X.A, rfl, rfl, rfl, fun _ => rfl⟩

/-- The tensor product, with the coproduct action. -/
noncomputable def tensor (X Y : WtAlg hsi) : WtAlg hsi := ⟨X.A ⊗[R] Y.A, X.rep.tensor Y.rep⟩

/-- `f ⊗ g`. -/
noncomputable def Hom.tensor {X X' Y Y' : WtAlg hsi} (φ : Hom X X') (ψ : Hom Y Y') :
    Hom (X.tensor Y) (X'.tensor Y') where
  f := Algebra.TensorProduct.map φ.f ψ.f
  E := by
    change Algebra.TensorProduct.map φ.f ψ.f (_ ⊗ₜ _ + _ ⊗ₜ _) = _ ⊗ₜ _ + _ ⊗ₜ _
    rw [map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, φ.E, ψ.Kp, ψ.E,
      map_one]
  F := by
    change Algebra.TensorProduct.map φ.f ψ.f (_ ⊗ₜ _ + _ ⊗ₜ _) = _ ⊗ₜ _ + _ ⊗ₜ _
    rw [map_add, Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul, φ.F, φ.Km, ψ.F,
      map_one]
  Kp := by
    change Algebra.TensorProduct.map φ.f ψ.f (_ ⊗ₜ _) = _ ⊗ₜ _
    rw [Algebra.TensorProduct.map_tmul, φ.Kp, ψ.Kp]
  P d := by
    change Algebra.TensorProduct.map φ.f ψ.f (tensorP X.rep Y.rep d) = tensorP X'.rep Y'.rep d
    refine ext_PP X'.rep Y'.rep fun a b => ?_
    have h : X'.rep.P a ⊗ₜ[R] Y'.rep.P b =
        Algebra.TensorProduct.map φ.f ψ.f (X.rep.P a ⊗ₜ[R] Y.rep.P b) := by
      rw [Algebra.TensorProduct.map_tmul, φ.P, ψ.P]
    rw [tensorP_mul, h, ← map_mul, tensorP_mul]
    split_ifs <;> simp

end WtAlg

open WtAlg

variable (hsi)

/-- The completion of `U_q(sl₂)`: compatible families, one element of each weight algebra. -/
def Hat1 : Subalgebra R (∀ X : WtAlg hsi, X.A) where
  carrier := {x | ∀ X Y (φ : Hom X Y), φ.f (x X) = x Y}
  mul_mem' ha hb X Y φ := by simp only [Pi.mul_apply, map_mul, ha X Y φ, hb X Y φ]
  add_mem' ha hb X Y φ := by simp only [Pi.add_apply, map_add, ha X Y φ, hb X Y φ]
  algebraMap_mem' r X Y φ := by simp only [Pi.algebraMap_apply, AlgHom.commutes]

/-- The completed tensor square. -/
def Hat2 : Subalgebra R (∀ X : WtAlg hsi × WtAlg hsi, X.1.A ⊗[R] X.2.A) where
  carrier := {x | ∀ X X' Y Y' (φ : Hom X X') (ψ : Hom Y Y'),
    Algebra.TensorProduct.map φ.f ψ.f (x (X, Y)) = x (X', Y')}
  mul_mem' ha hb X X' Y Y' φ ψ := by
    simp only [Pi.mul_apply, map_mul, ha X X' Y Y' φ ψ, hb X X' Y Y' φ ψ]
  add_mem' ha hb X X' Y Y' φ ψ := by
    simp only [Pi.add_apply, map_add, ha X X' Y Y' φ ψ, hb X X' Y Y' φ ψ]
  algebraMap_mem' r X X' Y Y' φ ψ := by simp only [Pi.algebraMap_apply, AlgHom.commutes]

/-- The completed tensor cube. -/
def Hat3 : Subalgebra R
    (∀ X : WtAlg hsi × WtAlg hsi × WtAlg hsi, (X.1.A ⊗[R] X.2.1.A) ⊗[R] X.2.2.A) where
  carrier := {x | ∀ X X' Y Y' Z Z' (φ : Hom X X') (ψ : Hom Y Y') (χ : Hom Z Z'),
    Algebra.TensorProduct.map (Algebra.TensorProduct.map φ.f ψ.f) χ.f (x (X, Y, Z)) =
      x (X', Y', Z')}
  mul_mem' ha hb X X' Y Y' Z Z' φ ψ χ := by
    simp only [Pi.mul_apply, map_mul, ha X X' Y Y' Z Z' φ ψ χ, hb X X' Y Y' Z Z' φ ψ χ]
  add_mem' ha hb X X' Y Y' Z Z' φ ψ χ := by
    simp only [Pi.add_apply, map_add, ha X X' Y Y' Z Z' φ ψ χ, hb X X' Y Y' Z Z' φ ψ χ]
  algebraMap_mem' r X X' Y Y' Z Z' φ ψ χ := by simp only [Pi.algebraMap_apply, AlgHom.commutes]

variable {hsi}

/-! ### Structure maps -/

/-- An algebra map into families from its members. -/
def famHom {ι : Type*} {C : Type*} [Semiring C] [Algebra R C] {B : ι → Type*} [∀ i, Ring (B i)]
    [∀ i, Algebra R (B i)] (S : Subalgebra R (∀ i, B i)) (f : ∀ i, C →ₐ[R] B i)
    (h : ∀ c, (fun i => f i c) ∈ S) : C →ₐ[R] S :=
  (Pi.algHom R B f).codRestrict S h

/-- **The coproduct** `Hat1 → Hat2`: evaluate at tensor products. -/
noncomputable def comulHat : Hat1 hsi →ₐ[R] Hat2 hsi :=
  famHom (Hat2 hsi) (fun X => (Pi.evalAlgHom R (fun X : WtAlg hsi => X.A) (X.1.tensor X.2)).comp
    (Hat1 hsi).val) fun c _ _ _ _ φ ψ => c.2 _ _ (φ.tensor ψ)

/-- The exchange of the two legs. -/
noncomputable def flipHat : Hat2 hsi →ₐ[R] Hat2 hsi :=
  famHom (Hat2 hsi) (fun X => ((Algebra.TensorProduct.comm R X.2.A X.1.A).toAlgHom.comp
    (Pi.evalAlgHom R (fun X : WtAlg hsi × WtAlg hsi => X.1.A ⊗[R] X.2.A) (X.2, X.1))).comp
      (Hat2 hsi).val) fun c X X' Y Y' φ ψ => by
    change Algebra.TensorProduct.map φ.f ψ.f (Algebra.TensorProduct.comm R Y.A X.A (c.1 (Y, X))) =
      Algebra.TensorProduct.comm R Y'.A X'.A (c.1 (Y', X'))
    rw [← c.2 _ _ _ _ ψ φ]
    induction c.1 (Y, X) with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp

/-- Place an element on legs 1 and 2. -/
noncomputable def hatLeg12 : Hat2 hsi →ₐ[R] Hat3 hsi :=
  famHom (Hat3 hsi) (fun X => ((l12 (A := X.1.A) (B := X.2.1.A) (C := X.2.2.A)).comp
    (Pi.evalAlgHom R (fun X : WtAlg hsi × WtAlg hsi => X.1.A ⊗[R] X.2.A) (X.1, X.2.1))).comp
      (Hat2 hsi).val) fun c X X' Y Y' Z Z' φ ψ χ => by
    change Algebra.TensorProduct.map (Algebra.TensorProduct.map φ.f ψ.f) χ.f (l12 (c.1 (X, Y))) =
      l12 (c.1 (X', Y'))
    rw [← c.2 _ _ _ _ φ ψ]
    induction c.1 (X, Y) with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp [l12_tmul]

/-- Place an element on legs 1 and 3. -/
noncomputable def hatLeg13 : Hat2 hsi →ₐ[R] Hat3 hsi :=
  famHom (Hat3 hsi) (fun X => ((l13 (A := X.1.A) (B := X.2.1.A) (C := X.2.2.A)).comp
    (Pi.evalAlgHom R (fun X : WtAlg hsi × WtAlg hsi => X.1.A ⊗[R] X.2.A) (X.1, X.2.2))).comp
      (Hat2 hsi).val) fun c X X' Y Y' Z Z' φ ψ χ => by
    change Algebra.TensorProduct.map (Algebra.TensorProduct.map φ.f ψ.f) χ.f (l13 (c.1 (X, Z))) =
      l13 (c.1 (X', Z'))
    rw [← c.2 _ _ _ _ φ χ]
    induction c.1 (X, Z) with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp [l13_tmul]

/-- Place an element on legs 2 and 3. -/
noncomputable def hatLeg23 : Hat2 hsi →ₐ[R] Hat3 hsi :=
  famHom (Hat3 hsi) (fun X => ((l23 (A := X.1.A) (B := X.2.1.A) (C := X.2.2.A)).comp
    (Pi.evalAlgHom R (fun X : WtAlg hsi × WtAlg hsi => X.1.A ⊗[R] X.2.A) (X.2.1, X.2.2))).comp
      (Hat2 hsi).val) fun c X X' Y Y' Z Z' φ ψ χ => by
    change Algebra.TensorProduct.map (Algebra.TensorProduct.map φ.f ψ.f) χ.f (l23 (c.1 (Y, Z))) =
      l23 (c.1 (Y', Z'))
    rw [← c.2 _ _ _ _ ψ χ]
    induction c.1 (Y, Z) with
    | zero => simp
    | add a b ha hb => simp only [map_add, ha, hb]
    | tmul a b => simp [l23_tmul]

/-- **`Δ ⊗ id`**: evaluate at `(X ⊗ Y, Z)`. -/
noncomputable def comulLeft : Hat2 hsi →ₐ[R] Hat3 hsi :=
  famHom (Hat3 hsi) (fun X => (Pi.evalAlgHom R
    (fun X : WtAlg hsi × WtAlg hsi => X.1.A ⊗[R] X.2.A) (X.1.tensor X.2.1, X.2.2)).comp
      (Hat2 hsi).val) fun c _ _ _ _ _ _ φ ψ χ => c.2 _ _ _ _ (φ.tensor ψ) χ

/-- **`id ⊗ Δ`**: evaluate at `(X, Y ⊗ Z)`. -/
noncomputable def comulRight : Hat2 hsi →ₐ[R] Hat3 hsi :=
  famHom (Hat3 hsi) (fun X => ((asc R X.1.A X.2.1.A X.2.2.A).symm.toAlgHom.comp
    (Pi.evalAlgHom R (fun X : WtAlg hsi × WtAlg hsi => X.1.A ⊗[R] X.2.A)
      (X.1, X.2.1.tensor X.2.2))).comp (Hat2 hsi).val) fun c X X' Y Y' Z Z' φ ψ χ => by
    change Algebra.TensorProduct.map (Algebra.TensorProduct.map φ.f ψ.f) χ.f
      ((asc R X.A Y.A Z.A).symm (c.1 (X, Y.tensor Z))) =
      (asc R X'.A Y'.A Z'.A).symm (c.1 (X', Y'.tensor Z'))
    rw [← c.2 _ _ _ _ φ (ψ.tensor χ)]
    have key : ∀ t : X.A ⊗[R] (Y.A ⊗[R] Z.A),
        Algebra.TensorProduct.map (Algebra.TensorProduct.map φ.f ψ.f) χ.f
          ((asc R X.A Y.A Z.A).symm t) = (asc R X'.A Y'.A Z'.A).symm
            (Algebra.TensorProduct.map φ.f (Algebra.TensorProduct.map ψ.f χ.f) t) := by
      intro t
      induction t with
      | zero => simp
      | add a b ha hb => simp only [map_add, ha, hb]
      | tmul a t =>
        induction t with
        | zero => simp
        | add b c hb hc => simp only [TensorProduct.tmul_add, map_add, hb, hc]
        | tmul b c => simp
    exact key _

/-! ### The universal R-matrix -/

/-- The member of `R` at `(X, Y)`: the series `Θ Σ_n c_n Eⁿ ⊗ Fⁿ`, cut off where `E` and `F`
vanish. -/
noncomputable def rAt (X Y : WtAlg hsi) : X.A ⊗[R] Y.A :=
  rmat X.rep Y.rep (max X.rep.exists_nil.choose Y.rep.exists_nil.choose)

/-- Any later cut-off gives the same member. -/
lemma rAt_eq (X Y : WtAlg hsi) {M : ℕ} (h : X.rep.E ^ (M + 1) = 0 ∨ Y.rep.F ^ (M + 1) = 0) :
    rAt X Y = rmat X.rep Y.rep M := by
  set N := max X.rep.exists_nil.choose Y.rep.exists_nil.choose with hN
  have hX : X.rep.E ^ (N + 1) = 0 :=
    (X.rep.exists_nil.choose_spec.mono (le_max_left _ _)).1
  change rmat X.rep Y.rep N = _
  rw [← rmat_eq_of_le _ _ (le_max_left N M) (Or.inl hX), ← rmat_eq_of_le _ _ (le_max_right N M) h]

lemma theta_hom {X X' Y Y' : WtAlg hsi} (φ : Hom X X') (ψ : Hom Y Y') :
    Algebra.TensorProduct.map φ.f ψ.f (theta X.rep Y.rep) = theta X'.rep Y'.rep := by
  refine ext_PP X'.rep Y'.rep fun a b => ?_
  have h : X'.rep.P a ⊗ₜ[R] Y'.rep.P b =
      Algebra.TensorProduct.map φ.f ψ.f (X.rep.P a ⊗ₜ[R] Y.rep.P b) := by
    rw [Algebra.TensorProduct.map_tmul, φ.P, ψ.P]
  rw [theta_P, h, ← map_mul, theta_P, map_smul]

lemma rAt_hom {X X' Y Y' : WtAlg hsi} (φ : Hom X X') (ψ : Hom Y Y') :
    Algebra.TensorProduct.map φ.f ψ.f (rAt X Y) = rAt X' Y' := by
  obtain ⟨M, hM⟩ := X.rep.exists_nil
  have hM' : X'.rep.E ^ (M + 1) = 0 := by rw [← φ.E, ← map_pow, hM.1, map_zero]
  rw [rAt_eq X Y (Or.inl hM.1), rAt_eq X' Y' (Or.inl hM'), rmat, map_mul, theta_hom, rmat]
  congr 1
  simp only [rSum, map_sum, map_smul, Algebra.TensorProduct.map_tmul, map_pow, φ.E, ψ.F]

variable (hsi) in
/-- **The universal R-matrix** of `U_q(sl₂)`, as one element of the completed tensor square. -/
noncomputable def universalR : Hat2 hsi :=
  ⟨fun X => rAt X.1 X.2, fun _ _ _ _ φ ψ => rAt_hom φ ψ⟩

/-- `R` is invertible. -/
theorem isUnit_universalR : IsUnit (universalR hsi) := by
  have hu : ∀ X Y : WtAlg hsi, IsUnit (rAt X Y) := fun X Y => by
    obtain ⟨M, hM⟩ := X.rep.exists_nil
    rw [rAt_eq X Y (Or.inl hM.1)]; exact isUnit_rmat _ _ hM.1
  let v : Hat2 hsi := ⟨fun X => Ring.inverse (rAt X.1 X.2), fun X X' Y Y' φ ψ => by
    dsimp only
    refine (hu X' Y').mul_left_cancel ?_
    rw [Ring.mul_inverse_cancel _ (hu X' Y')]
    conv_lhs => rw [← rAt_hom φ ψ]
    rw [← map_mul, Ring.mul_inverse_cancel _ (hu X Y), map_one]⟩
  exact isUnit_iff_exists.mpr ⟨v, Subtype.ext (funext fun X => Ring.mul_inverse_cancel _ (hu _ _)),
    Subtype.ext (funext fun X => Ring.inverse_mul_cancel _ (hu _ _))⟩

/-- The projections of `X ⊗ Y` commute with `R`. -/
lemma rAt_tensorP (X Y : WtAlg hsi) (d : ℤ) :
    Commute (rAt X Y) (tensorP X.rep Y.rep d) := by
  refine Commute.mul_left ?_ ?_
  · refine ext_PP X.rep Y.rep fun a b => ?_
    rw [mul_assoc, tensorP_mul, mul_assoc, theta_P, mul_smul_comm, tensorP_mul]
    split_ifs
    · exact theta_P _ _ a b
    · rw [mul_zero, smul_zero]
  · refine Commute.sum_left _ _ _ fun n _ => Commute.smul_left ?_ _
    have h := shift_tensorP X.rep Y.rep (X.rep.E_pow_P n)
      (y := Y.rep.F ^ n) (j := -(2 * n)) (fun b => Y.rep.F_pow_P n b) (k := 0) (by omega) d
    rwa [add_zero] at h

lemma comm_tensorP (X Y : WtAlg hsi) (d : ℤ) :
    Algebra.TensorProduct.comm R X.A Y.A (tensorP X.rep Y.rep d) = tensorP Y.rep X.rep d := by
  refine ext_PP Y.rep X.rep fun b a => ?_
  have h : Y.rep.P b ⊗ₜ[R] X.rep.P a =
      Algebra.TensorProduct.comm R X.A Y.A (X.rep.P a ⊗ₜ[R] Y.rep.P b) := by simp
  rw [tensorP_mul, h, ← map_mul, tensorP_mul, add_comm b a]
  split_ifs <;> simp

section Axioms

variable (hu : IsUnit (s ^ 2 - si ^ 2)) (hfact : ∀ n, IsUnit (qfactOf (s ^ 2) (si ^ 2) n))
include hu hfact

/-- With `r` the member of `R` at `(X, Y)`, the algebra map `X ⊗ Y → Y ⊗ X`,
`t ↦ flip (r t r⁻¹)`, is a map of weight algebras. -/
noncomputable def braidHom (X Y : WtAlg hsi) (r : (X.A ⊗[R] Y.A)ˣ)
    (hr : (r : X.A ⊗[R] Y.A) = rAt X Y) : Hom (X.tensor Y) (Y.tensor X) :=
  let inner : X.A ⊗[R] Y.A →ₐ[R] X.A ⊗[R] Y.A :=
    { toFun := fun t => r * t * (r⁻¹ : (X.A ⊗[R] Y.A)ˣ)
      map_one' := by simp
      map_mul' := fun a b => by simp [mul_assoc]
      map_zero' := by simp
      map_add' := fun a b => by simp [mul_add, add_mul]
      commutes' := fun c => by rw [← Algebra.commutes, mul_assoc, Units.mul_inv, mul_one] }
  have key : ∀ {x y : X.A ⊗[R] Y.A}, rAt X Y * x = y * rAt X Y → inner x = y := fun {x y} h => by
    change (r : X.A ⊗[R] Y.A) * x * (r⁻¹ : (X.A ⊗[R] Y.A)ˣ) = y
    rw [hr, h, ← hr, mul_assoc, Units.mul_inv, mul_one]
  have hM := (X.rep.exists_nil.choose_spec.mono
    (le_max_left X.rep.exists_nil.choose Y.rep.exists_nil.choose)).1
  have hN := (Y.rep.exists_nil.choose_spec.mono
    (le_max_right X.rep.exists_nil.choose Y.rep.exists_nil.choose)).2
  { f := (Algebra.TensorProduct.comm R X.A Y.A).toAlgHom.comp inner
    E := by
      refine (congrArg (Algebra.TensorProduct.comm R X.A Y.A) (key (rmat_E X.rep Y.rep hu hM fun k _ => hfact _))).trans ?_
      change _ = Y.rep.E ⊗ₜ[R] X.rep.Kp + 1 ⊗ₜ[R] X.rep.E
      simp
    F := by
      refine (congrArg (Algebra.TensorProduct.comm R X.A Y.A) (key (rmat_F X.rep Y.rep hu hN fun k _ => hfact _))).trans ?_
      change _ = Y.rep.F ⊗ₜ[R] 1 + Y.rep.Km ⊗ₜ[R] X.rep.F
      simp
    Kp := by
      refine (congrArg (Algebra.TensorProduct.comm R X.A Y.A) (key (rmat_Kp X.rep Y.rep _))).trans ?_
      change _ = Y.rep.Kp ⊗ₜ[R] X.rep.Kp
      simp
    P := fun d => by
      change Algebra.TensorProduct.comm R X.A Y.A (inner (tensorP X.rep Y.rep d)) = _
      rw [key (rAt_tensorP X Y d).eq]
      exact comm_tensorP X Y d }

/-- **First axiom, on the whole completion**: `R Δ(x) = Δ^op(x) R` for every `x ∈ Hat1`. -/
theorem universalR_comul (x : Hat1 hsi) :
    universalR hsi * comulHat x = flipHat (comulHat x) * universalR hsi := by
  refine Subtype.ext (funext fun ⟨X, Y⟩ => ?_)
  let t : X.A ⊗[R] Y.A := x.1 (X.tensor Y)
  change rAt X Y * t =
    Algebra.TensorProduct.comm R Y.A X.A (x.1 (Y.tensor X)) * rAt X Y
  obtain ⟨M, hM⟩ := X.rep.exists_nil
  obtain ⟨r, hr⟩ : IsUnit (rAt X Y) := by
    rw [rAt_eq X Y (Or.inl hM.1)]; exact isUnit_rmat _ _ hM.1
  have h := x.2 _ _ (braidHom hu hfact X Y r hr)
  change Algebra.TensorProduct.comm R X.A Y.A
    ((r : X.A ⊗[R] Y.A) * t * (r⁻¹ : (X.A ⊗[R] Y.A)ˣ)) = _ at h
  have hc : ∀ t : X.A ⊗[R] Y.A,
      Algebra.TensorProduct.comm R Y.A X.A (Algebra.TensorProduct.comm R X.A Y.A t) = t :=
    fun t => (Algebra.TensorProduct.comm R X.A Y.A).symm_apply_apply t
  rw [← h, hc, ← hr, mul_assoc _ _ (r : X.A ⊗[R] Y.A), Units.inv_mul, mul_one]

omit hu in
/-- **Second axiom**: `(Δ ⊗ id) R = R₁₃ R₂₃`. -/
theorem universalR_comulLeft :
    comulLeft (universalR hsi) = hatLeg13 (universalR hsi) * hatLeg23 (universalR hsi) := by
  refine Subtype.ext (funext fun ⟨X, Y, Z⟩ => ?_)
  change rAt (X.tensor Y) Z = l13 (rAt X Z) * l23 (rAt Y Z)
  obtain ⟨M, hM⟩ := Z.rep.exists_nil
  rw [rAt_eq _ _ (Or.inr hM.2), rAt_eq _ _ (Or.inr hM.2), rAt_eq _ _ (Or.inr hM.2)]
  exact hexagon_left X.rep Y.rep Z.rep hM.2 (hfact _)

omit hu in
/-- **Third axiom**: `(id ⊗ Δ) R = R₁₃ R₁₂`. -/
theorem universalR_comulRight :
    comulRight (universalR hsi) = hatLeg13 (universalR hsi) * hatLeg12 (universalR hsi) := by
  refine Subtype.ext (funext fun ⟨X, Y, Z⟩ => ?_)
  change (asc R X.A Y.A Z.A).symm (rAt X (Y.tensor Z)) = l13 (rAt X Z) * l12 (rAt X Y)
  obtain ⟨M, hM⟩ := X.rep.exists_nil
  rw [rAt_eq _ _ (Or.inl hM.1), rAt_eq _ _ (Or.inl hM.1), rAt_eq _ _ (Or.inl hM.1)]
  exact hexagon_right X.rep Y.rep Z.rep hM.1 (hfact _)

/-- **Yang–Baxter** in the completed tensor cube: `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`. -/
theorem universalR_yang_baxter :
    hatLeg12 (universalR hsi) * hatLeg13 (universalR hsi) * hatLeg23 (universalR hsi) =
      hatLeg23 (universalR hsi) * hatLeg13 (universalR hsi) * hatLeg12 (universalR hsi) := by
  refine Subtype.ext (funext fun ⟨X, Y, Z⟩ => ?_)
  change l12 (rAt X Y) * l13 (rAt X Z) * l23 (rAt Y Z) =
    l23 (rAt Y Z) * l13 (rAt X Z) * l12 (rAt X Y)
  obtain ⟨M, hM⟩ := X.rep.exists_nil
  obtain ⟨N, hN⟩ := Z.rep.exists_nil
  have hE := (hM.mono (le_max_left M N)).1
  have hF := (hN.mono (le_max_right M N)).2
  rw [rAt_eq _ _ (Or.inl hE), rAt_eq _ _ (Or.inl hE), rAt_eq _ _ (Or.inr hF)]
  exact yang_baxter X.rep Y.rep Z.rep hu hE hF (hfact _)

/-- **The universal R-matrix of `U_q(sl₂)`** [kassel1995, Def. VIII.2.2]: `universalR` is
invertible in the completed tensor square and satisfies the three quasitriangularity axioms and
the Yang–Baxter equation. -/
theorem universalR_quasitriangular :
    IsUnit (universalR hsi) ∧
    (∀ x, universalR hsi * comulHat x = flipHat (comulHat x) * universalR hsi) ∧
    comulLeft (universalR hsi) = hatLeg13 (universalR hsi) * hatLeg23 (universalR hsi) ∧
    comulRight (universalR hsi) = hatLeg13 (universalR hsi) * hatLeg12 (universalR hsi) ∧
    hatLeg12 (universalR hsi) * hatLeg13 (universalR hsi) * hatLeg23 (universalR hsi) =
      hatLeg23 (universalR hsi) * hatLeg13 (universalR hsi) * hatLeg12 (universalR hsi) :=
  ⟨isUnit_universalR, universalR_comul hu hfact, universalR_comulLeft hfact,
    universalR_comulRight hfact, universalR_yang_baxter hu hfact⟩

end Axioms

/-! ### The generators -/

variable (hsi) in
/-- `E, F, K, K⁻¹` as elements of the completion; they satisfy the relations of `U_q(sl₂)`, so
they define an algebra map from `U_q(sl₂)` to `Hat1`. -/
def genHat : RepIn (s ^ 2) (si ^ 2) (Hat1 hsi) where
  E := ⟨fun X => X.rep.E, fun _ _ φ => φ.E⟩
  F := ⟨fun X => X.rep.F, fun _ _ φ => φ.F⟩
  Kp := ⟨fun X => X.rep.Kp, fun _ _ φ => φ.Kp⟩
  Km := ⟨fun X => X.rep.Km, fun _ _ φ => φ.Km⟩
  Kp_Km := Subtype.ext (funext fun X => X.rep.Kp_Km)
  Km_Kp := Subtype.ext (funext fun X => X.rep.Km_Kp)
  KE := Subtype.ext (funext fun X => X.rep.KE)
  KF := Subtype.ext (funext fun X => X.rep.KF)
  EF := Subtype.ext (funext fun X => X.rep.EF)

/-- The coproduct of the completion on the generators: `Δ(E) = E ⊗ K + 1 ⊗ E`,
`Δ(F) = F ⊗ 1 + K⁻¹ ⊗ F`, `Δ(K) = K ⊗ K`. -/
theorem comulHat_gen (X Y : WtAlg hsi) :
    (comulHat (genHat hsi).E).1 (X, Y) = X.rep.E ⊗ₜ[R] Y.rep.Kp + 1 ⊗ₜ[R] Y.rep.E ∧
    (comulHat (genHat hsi).F).1 (X, Y) = X.rep.F ⊗ₜ[R] 1 + X.rep.Km ⊗ₜ[R] Y.rep.F ∧
    (comulHat (genHat hsi).Kp).1 (X, Y) = X.rep.Kp ⊗ₜ[R] Y.rep.Kp :=
  ⟨rfl, rfl, rfl⟩

end Hat

end QOU.Mass.QuantumSl2.Alg
