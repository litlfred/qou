import Mathlib.RingTheory.TensorProduct.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Quasitriangular algebras satisfy the Yang–Baxter equation

Let `A` be a `K`-algebra with an algebra map `Δ : A → A ⊗ A` and `R ∈ A ⊗ A`. In
`(A ⊗ A) ⊗ A` write `R₁₂ = R ⊗ 1`, and `R₁₃`, `R₂₃` for the images of `R` under
`a ⊗ b ↦ (a ⊗ 1) ⊗ b` and `a ⊗ b ↦ (1 ⊗ a) ⊗ b`. The quasitriangularity axioms
[kassel1995, Def. VIII.2.1] are

    R Δ(x) = Δ^op(x) R,   (Δ ⊗ id) R = R₁₃ R₂₃,   (id ⊗ Δ) R = R₁₃ R₁₂,

the last one in `A ⊗ (A ⊗ A)`. From the first two, `R` satisfies the quantum Yang–Baxter equation

    R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂            (`Quasitriangular.yang_baxter`)

[kassel1995, Th. VIII.2.4]. `braid_of_yang_baxter` turns the Yang–Baxter equation into the braid
relation `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂` for `Ř_i = P_i R_{i,i+1}` in any ring in which the flips
`P₁₂, P₂₃` satisfy the braid relation and conjugate the `R_ij` as they conjugate the legs.

No inverse of `R` and no field are needed.

-- Ref: [kassel1995] Kassel, "Quantum Groups", Ch. VIII
-/

namespace Quasitriangular

open TensorProduct Algebra.TensorProduct

variable {K : Type*} [CommRing K] {A : Type*} [Ring A] [Algebra K A]

/-- `R₁₂ = R ⊗ 1` in `(A ⊗ A) ⊗ A`. -/
noncomputable def r12 (R : A ⊗[K] A) : (A ⊗[K] A) ⊗[K] A := R ⊗ₜ 1

/-- `R₁₃`: the image of `R` under `a ⊗ b ↦ (a ⊗ 1) ⊗ b`. -/
noncomputable def r13 (R : A ⊗[K] A) : (A ⊗[K] A) ⊗[K] A :=
  map (includeLeft : A →ₐ[K] A ⊗[K] A) (AlgHom.id K A) R

/-- `R₂₃`: the image of `R` under `a ⊗ b ↦ (1 ⊗ a) ⊗ b`. -/
noncomputable def r23 (R : A ⊗[K] A) : (A ⊗[K] A) ⊗[K] A :=
  map (includeRight : A →ₐ[K] A ⊗[K] A) (AlgHom.id K A) R

/-- `R₁₃` in `A ⊗ (A ⊗ A)`: the image of `R` under `a ⊗ b ↦ a ⊗ (1 ⊗ b)`. -/
noncomputable def r13' (R : A ⊗[K] A) : A ⊗[K] (A ⊗[K] A) :=
  map (AlgHom.id K A) (includeRight : A →ₐ[K] A ⊗[K] A) R

/-- `R₁₂` in `A ⊗ (A ⊗ A)`: the image of `R` under `a ⊗ b ↦ a ⊗ (b ⊗ 1)`. -/
noncomputable def r12' (R : A ⊗[K] A) : A ⊗[K] (A ⊗[K] A) :=
  map (AlgHom.id K A) (includeLeft : A →ₐ[K] A ⊗[K] A) R

/-- The quasitriangularity axioms for `(Δ, R)` [kassel1995, Def. VIII.2.1]. -/
structure IsQuasitriangular (Δ : A →ₐ[K] A ⊗[K] A) (R : A ⊗[K] A) : Prop where
  conj : ∀ x : A, R * Δ x = Algebra.TensorProduct.comm K A A (Δ x) * R
  comul_left : map Δ (AlgHom.id K A) R = r13 R * r23 R
  comul_right : map (AlgHom.id K A) Δ R = r13' R * r12' R

/-- The flip of the first two legs sends `R₁₃` to `R₂₃`. -/
lemma comm_map_r13 (R : A ⊗[K] A) :
    map (Algebra.TensorProduct.comm K A A).toAlgHom (AlgHom.id K A) (r13 R) = r23 R := by
  induction R using TensorProduct.induction_on with
  | zero => simp [r13, r23]
  | tmul a b => simp [r13, r23]
  | add x y hx hy => simp only [r13, r23, map_add] at hx hy ⊢; rw [hx, hy]

/-- The flip of the first two legs sends `R₂₃` to `R₁₃`. -/
lemma comm_map_r23 (R : A ⊗[K] A) :
    map (Algebra.TensorProduct.comm K A A).toAlgHom (AlgHom.id K A) (r23 R) = r13 R := by
  induction R using TensorProduct.induction_on with
  | zero => simp [r13, r23]
  | tmul a b => simp [r13, r23]
  | add x y hx hy => simp only [r23, r13, map_add] at hx hy ⊢; rw [hx, hy]

/-- `R₁₂ (Δ ⊗ id)(y) = (Δ^op ⊗ id)(y) R₁₂` for every `y ∈ A ⊗ A`. -/
lemma r12_mul_map_comul {Δ : A →ₐ[K] A ⊗[K] A} {R : A ⊗[K] A}
    (hconj : ∀ x : A, R * Δ x = Algebra.TensorProduct.comm K A A (Δ x) * R) (y : A ⊗[K] A) :
    r12 R * map Δ (AlgHom.id K A) y =
      map ((Algebra.TensorProduct.comm K A A).toAlgHom.comp Δ) (AlgHom.id K A) y * r12 R := by
  induction y using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => simp [r12, hconj a]
  | add y z hy hz => rw [map_add, map_add, mul_add, add_mul, hy, hz]

/-- **Quantum Yang–Baxter equation** [kassel1995, Th. VIII.2.4]:
`R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`. -/
theorem yang_baxter {Δ : A →ₐ[K] A ⊗[K] A} {R : A ⊗[K] A} (h : IsQuasitriangular Δ R) :
    r12 R * r13 R * r23 R = r23 R * r13 R * r12 R := by
  have hc : ∀ y : A ⊗[K] A,
      map ((Algebra.TensorProduct.comm K A A).toAlgHom.comp Δ) (AlgHom.id K A) y =
        map (Algebra.TensorProduct.comm K A A).toAlgHom (AlgHom.id K A)
          (map Δ (AlgHom.id K A) y) := fun y => by
    induction y using TensorProduct.induction_on with
    | zero => (try simp)
    | tmul a b => simp
    | add x y hx hy => rw [map_add, map_add, map_add, hx, hy]
  rw [mul_assoc, ← h.comul_left, r12_mul_map_comul h.conj, hc, h.comul_left, map_mul,
    comm_map_r13, comm_map_r23]

/-- **Braid relation from Yang–Baxter.** In a ring, let `P₁₂, P₂₃` satisfy the braid relation
and conjugate `R₁₂, R₁₃, R₂₃` as flips conjugate the legs. If `R₁₂ R₁₃ R₂₃ = R₂₃ R₁₃ R₁₂`, then
`Ř₁ = P₁₂ R₁₂` and `Ř₂ = P₂₃ R₂₃` satisfy `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂`. -/
theorem braid_of_yang_baxter {B : Type*} [Monoid B] (P12 P23 R12 R13 R23 : B)
    (hP12 : P12 * P12 = 1) (hP23 : P23 * P23 = 1)
    (hbraid : P12 * P23 * P12 = P23 * P12 * P23)
    (h1 : P12 * R13 * P12 = R23) (h2 : P12 * R23 * P12 = R13)
    (h3 : P23 * R12 * P23 = R13) (h4 : P23 * R13 * P23 = R12)
    (hYB : R12 * R13 * R23 = R23 * R13 * R12) :
    (P12 * R12) * (P23 * R23) * (P12 * R12) = (P23 * R23) * (P12 * R12) * (P23 * R23) := by
  have e1 : R12 * P23 = P23 * R13 := by rw [← h3, ← mul_assoc, ← mul_assoc, hP23, one_mul]
  have e2 : R23 * P12 = P12 * R13 := by rw [← h1, mul_assoc, hP12, mul_one]
  have e3 : R13 * P12 = P12 * R23 := by rw [← h2, mul_assoc, hP12, mul_one]
  have e4 : R13 * P23 = P23 * R12 := by rw [← h4, ← mul_assoc, ← mul_assoc, hP23, one_mul]
  calc (P12 * R12) * (P23 * R23) * (P12 * R12)
      = P12 * P23 * P12 * (R23 * R13 * R12) := by
        simp only [mul_assoc]; rw [← mul_assoc R12 P23, e1]; simp only [mul_assoc]
        rw [← mul_assoc R23 P12, e2]; simp only [mul_assoc]
        rw [← mul_assoc R13 P12, e3]; simp only [mul_assoc]
    _ = P23 * P12 * P23 * (R12 * R13 * R23) := by rw [hbraid, hYB]
    _ = (P23 * R23) * (P12 * R12) * (P23 * R23) := by
        simp only [mul_assoc]; rw [← mul_assoc R23 P12, e2]; simp only [mul_assoc]
        rw [← mul_assoc R12 P23, e1]; simp only [mul_assoc]
        rw [← mul_assoc R13 P23, e4]; simp only [mul_assoc]

/-! ### The braid relation on `V ⊗ V ⊗ V` -/

section Rep

variable {V : Type*} [AddCommGroup V] [Module K V]

/-- `End V ⊗ End W → End (V ⊗ W)`. -/
noncomputable abbrev endTensor (V W : Type*) [AddCommGroup V] [Module K V] [AddCommGroup W]
    [Module K W] : Module.End K V ⊗[K] Module.End K W →ₐ[K] Module.End K (V ⊗[K] W) :=
  Module.endTensorEndAlgHom (R := K) (S := K) (A := K)

/-- The action of `(A ⊗ A) ⊗ A` on `(V ⊗ V) ⊗ V` through `ρ : A → End V`. -/
noncomputable def act3 (ρ : A →ₐ[K] Module.End K V) :
    (A ⊗[K] A) ⊗[K] A →ₐ[K] Module.End K ((V ⊗[K] V) ⊗[K] V) :=
  (endTensor (V ⊗[K] V) V).comp (map ((endTensor V V).comp (map ρ ρ)) ρ)

lemma act3_tmul (ρ : A →ₐ[K] Module.End K V) (a b c : A) :
    act3 ρ ((a ⊗ₜ b) ⊗ₜ c) = TensorProduct.map (TensorProduct.map (ρ a) (ρ b)) (ρ c) := rfl

variable (K V) in
/-- The flip of the first two factors of `(V ⊗ V) ⊗ V`. -/
noncomputable def flip12 : Module.End K ((V ⊗[K] V) ⊗[K] V) :=
  LinearMap.rTensor V (TensorProduct.comm K V V).toLinearMap

variable (K V) in
/-- The flip of the last two factors of `(V ⊗ V) ⊗ V`. -/
noncomputable def flip23 : Module.End K ((V ⊗[K] V) ⊗[K] V) :=
  (TensorProduct.assoc K V V V).symm.toLinearMap ∘ₗ
    LinearMap.lTensor V (TensorProduct.comm K V V).toLinearMap ∘ₗ
      (TensorProduct.assoc K V V V).toLinearMap

lemma flip12_tmul (x y z : V) : flip12 K V ((x ⊗ₜ y) ⊗ₜ z) = (y ⊗ₜ x) ⊗ₜ z := rfl

lemma flip23_tmul (x y z : V) : flip23 K V ((x ⊗ₜ y) ⊗ₜ z) = (x ⊗ₜ z) ⊗ₜ y := rfl

lemma flip12_sq : flip12 K V * flip12 K V = 1 :=
  TensorProduct.ext_threefold fun _ _ _ => rfl

lemma flip23_sq : flip23 K V * flip23 K V = 1 :=
  TensorProduct.ext_threefold fun _ _ _ => rfl

lemma flip_braid :
    flip12 K V * flip23 K V * flip12 K V = flip23 K V * flip12 K V * flip23 K V :=
  TensorProduct.ext_threefold fun _ _ _ => rfl

/-- Conjugation of the image of `R` under a fixed linear map, by an endomorphism, checked on
pure tensors. -/
lemma conj_eq_of_tmul (P : Module.End K ((V ⊗[K] V) ⊗[K] V))
    (f g : A ⊗[K] A →ₗ[K] Module.End K ((V ⊗[K] V) ⊗[K] V))
    (h : ∀ a b : A, P * f (a ⊗ₜ b) * P = g (a ⊗ₜ b)) (R : A ⊗[K] A) : P * f R * P = g R := by
  induction R using TensorProduct.induction_on with
  | zero => simp
  | tmul a b => exact h a b
  | add x y hx hy => rw [map_add, map_add, mul_add, add_mul, hx, hy]

variable (ρ : A →ₐ[K] Module.End K V)

lemma flip12_r13 (R : A ⊗[K] A) :
    flip12 K V * act3 ρ (r13 R) * flip12 K V = act3 ρ (r23 R) :=
  conj_eq_of_tmul _ ((act3 ρ).toLinearMap ∘ₗ (map (includeLeft : A →ₐ[K] A ⊗[K] A)
    (AlgHom.id K A)).toLinearMap) ((act3 ρ).toLinearMap ∘ₗ (map (includeRight : A →ₐ[K] A ⊗[K] A)
    (AlgHom.id K A)).toLinearMap)
    (fun a b => TensorProduct.ext_threefold fun x y z => by simp [act3_tmul, flip12_tmul]) R

lemma flip12_r23 (R : A ⊗[K] A) :
    flip12 K V * act3 ρ (r23 R) * flip12 K V = act3 ρ (r13 R) :=
  conj_eq_of_tmul _ ((act3 ρ).toLinearMap ∘ₗ (map (includeRight : A →ₐ[K] A ⊗[K] A)
    (AlgHom.id K A)).toLinearMap) ((act3 ρ).toLinearMap ∘ₗ (map (includeLeft : A →ₐ[K] A ⊗[K] A)
    (AlgHom.id K A)).toLinearMap)
    (fun a b => TensorProduct.ext_threefold fun x y z => by simp [act3_tmul, flip12_tmul]) R

lemma flip23_r12 (R : A ⊗[K] A) :
    flip23 K V * act3 ρ (r12 R) * flip23 K V = act3 ρ (r13 R) :=
  conj_eq_of_tmul _ ((act3 ρ).toLinearMap ∘ₗ (includeLeft : A ⊗[K] A →ₐ[K] _).toLinearMap)
    ((act3 ρ).toLinearMap ∘ₗ (map (includeLeft : A →ₐ[K] A ⊗[K] A)
    (AlgHom.id K A)).toLinearMap)
    (fun a b => TensorProduct.ext_threefold fun x y z => by
      simp [act3_tmul, flip23_tmul]) R

lemma flip23_r13 (R : A ⊗[K] A) :
    flip23 K V * act3 ρ (r13 R) * flip23 K V = act3 ρ (r12 R) :=
  conj_eq_of_tmul _ ((act3 ρ).toLinearMap ∘ₗ (map (includeLeft : A →ₐ[K] A ⊗[K] A)
    (AlgHom.id K A)).toLinearMap)
    ((act3 ρ).toLinearMap ∘ₗ (includeLeft : A ⊗[K] A →ₐ[K] _).toLinearMap)
    (fun a b => TensorProduct.ext_threefold fun x y z => by
      simp [act3_tmul, flip23_tmul]) R

/-- **The braid relation on `V ⊗ V ⊗ V`** [kassel1995, §VIII.3]: for a quasitriangular `(Δ, R)`
and a representation `ρ : A → End V`, the operators `Ř₁ = P₁₂ ρ(R)₁₂` and `Ř₂ = P₂₃ ρ(R)₂₃`
satisfy `Ř₁ Ř₂ Ř₁ = Ř₂ Ř₁ Ř₂`. -/
theorem braid_relation {Δ : A →ₐ[K] A ⊗[K] A} {R : A ⊗[K] A} (h : IsQuasitriangular Δ R) :
    (flip12 K V * act3 ρ (r12 R)) * (flip23 K V * act3 ρ (r23 R)) *
        (flip12 K V * act3 ρ (r12 R)) =
      (flip23 K V * act3 ρ (r23 R)) * (flip12 K V * act3 ρ (r12 R)) *
        (flip23 K V * act3 ρ (r23 R)) := by
  refine braid_of_yang_baxter _ _ _ (act3 ρ (r13 R)) _ flip12_sq flip23_sq flip_braid
    (flip12_r13 ρ R) (flip12_r23 ρ R) (flip23_r12 ρ R) (flip23_r13 ρ R) ?_
  rw [← map_mul, ← map_mul, yang_baxter h, map_mul, map_mul]

end Rep

end Quasitriangular
