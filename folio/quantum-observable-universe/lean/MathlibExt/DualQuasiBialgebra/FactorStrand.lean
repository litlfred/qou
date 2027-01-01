import MathlibExt.DualQuasiBialgebra.ElementaryLetters
import MathlibExt.DualQuasiBialgebra.IndependentSectors

/-!
# A strand of one factor, seen over the whole

`i : K → P` is a map of bialgebras over a commutative ring `R`, for example the inclusion of a factor in a product. A
comodule `Y` of `K` becomes a comodule `along i Y` of `P`, with the same module.

* `along_trivialAlong`: if `p ∘ i` is the counit, `along i Y` is trivial along `p`.
* `alongExactPairing`: a dual of `Y` is a dual of `along i Y`.
* `along_quantumLetters`, `along_volume`: if the crossing of `P` restricts to the crossing of `K`, the letters of `Y` keep
  the quantum crossing, and a volume form that is a map of comodules remains one.

So the results on exterior powers and on elementary strands for `Y` hold for `along i Y`.
-/

set_option autoImplicit false

open TensorProduct CategoryTheory MonoidalCategory MathlibExt.StrandsSplit MathlibExt.ForceOfAStrand

namespace DualQuasiBialgebra.Comod

universe u w w'

variable {R : Type u} {K : Type w} {P : Type w'} [CommRing R] [Ring K] [Bialgebra R K] [Ring P] [Bialgebra R P]
  (i : K →ₐc[R] P)

theorem along_trivialAlong {A : Type*} [Ring A] [Bialgebra R A] (p : P →ₐc[R] A)
    (h : ∀ k, p (i k) = algebraMap R A (Coalgebra.counit k)) (Y : Comod (ofBialgebra R K)) :
    TrivialAlong p (along i Y) := fun v => by
  have h1 : ((p : P →ₗ[R] A) ∘ₗ (i : K →ₗ[R] P)) = (Algebra.linearMap R A) ∘ₗ Coalgebra.counit := LinearMap.ext h
  have h2 : ∀ t : Y.carrier ⊗[R] K, TensorProduct.map .id ((Algebra.linearMap R A) ∘ₗ Coalgebra.counit) t =
      TensorProduct.rid R Y.carrier (TensorProduct.map .id Coalgebra.counit t) ⊗ₜ[R] (1 : A) := fun t => by
    induction t with
    | add a b ha hb => simp only [map_add, ha, hb, TensorProduct.add_tmul]
    | tmul y k =>
      change y ⊗ₜ[R] algebraMap R A (Coalgebra.counit k) = (Coalgebra.counit (R := R) k • y) ⊗ₜ[R] (1 : A)
      rw [Algebra.algebraMap_eq_smul_one, TensorProduct.smul_tmul]
  refine (map_map_apply _ _ _ _ _).trans ?_
  have h3 := (h2 (Y.coaction.ρ v)).trans (congrArg (· ⊗ₜ[R] (1 : A)) (Y.coaction.rid_counit v))
  rw [← h1] at h3
  exact h3

/-- The coaction of a tensor product of two strands along `i`. -/
theorem along_tensor (X Y : Comod (ofBialgebra R K)) (t : X.carrier ⊗[R] Y.carrier) :
    (along i X ⊗ along i Y).coaction.ρ t = TensorProduct.map .id (i : K →ₗ[R] P) ((X ⊗ Y).coaction.ρ t) := by
  have key : ∀ (s : X.carrier ⊗[R] K) (t : Y.carrier ⊗[R] K),
      TensorProduct.map .id (i : K →ₗ[R] P) (TensorProduct.map .id (LinearMap.mul' R K)
        (TensorProduct.tensorTensorTensorComm R X.carrier K Y.carrier K (s ⊗ₜ[R] t))) =
      TensorProduct.map .id (LinearMap.mul' R P) (TensorProduct.tensorTensorTensorComm R X.carrier P Y.carrier P
        (TensorProduct.map .id (i : K →ₗ[R] P) s ⊗ₜ[R] TensorProduct.map .id (i : K →ₗ[R] P) t)) := by
    intro s t
    induction s with
    | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]
    | tmul x h =>
      induction t with
      | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]
      | tmul y k => exact congrArg ((x ⊗ₜ[R] y) ⊗ₜ[R] ·) (map_mul i h k)
  exact LinearMap.congr_fun (f := (along i X ⊗ along i Y).coaction.ρ)
    (g := TensorProduct.map .id (i : K →ₗ[R] P) ∘ₗ (X ⊗ Y).coaction.ρ)
    (TensorProduct.ext' fun x y => (key (X.coaction.ρ x) (Y.coaction.ρ y)).symm) t

theorem along_unit (r : R) : (𝟙_ (Comod (ofBialgebra R P))).coaction.ρ r =
    TensorProduct.map .id (i : K →ₗ[R] P) ((𝟙_ (Comod (ofBialgebra R K))).coaction.ρ r) :=
  congrArg (r ⊗ₜ[R] ·) (map_one i).symm

/-! ### Duals -/

section Dual

variable {i}

/-- A linear map that is covariant over `K` is covariant over `P`. -/
theorem lift_covariant {V W : Type u} [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    {ρ : V →ₗ[R] V ⊗[R] K} {ρ' : V →ₗ[R] V ⊗[R] P} {σ : W →ₗ[R] W ⊗[R] K} {σ' : W →ₗ[R] W ⊗[R] P}
    (h : ∀ v, ρ' v = TensorProduct.map .id (i : K →ₗ[R] P) (ρ v))
    (h' : ∀ w, σ' w = TensorProduct.map .id (i : K →ₗ[R] P) (σ w)) {f : V →ₗ[R] W}
    (hf : σ ∘ₗ f = TensorProduct.map f .id ∘ₗ ρ) : σ' ∘ₗ f = TensorProduct.map f .id ∘ₗ ρ' := LinearMap.ext fun v => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, h, h', map_map_apply, LinearMap.id_comp, LinearMap.comp_id]
  have h1 := congrArg (TensorProduct.map .id (i : K →ₗ[R] P)) (LinearMap.congr_fun hf v)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, map_map_apply, LinearMap.id_comp, LinearMap.comp_id] at h1
  exact h1

variable (i)

/-- **A dual of `Y` is a dual of `along i Y`.** -/
@[reducible] noncomputable def alongExactPairing (Y D : Comod (ofBialgebra R K)) [ExactPairing Y D] :
    ExactPairing (along i Y) (along i D) where
  coevaluation' := homMk (η_ Y D).lin (lift_covariant (along_unit i) (along_tensor i Y D) (hom_comm (η_ Y D)))
  evaluation' := homMk (ε_ Y D).lin (lift_covariant (along_tensor i D Y) (along_unit i) (hom_comm (ε_ Y D)))
  coevaluation_evaluation' := Hom.ext (LinearMap.ext fun t => by
    have h := LinearMap.congr_fun (congrArg Hom.lin (ExactPairing.coevaluation_evaluation Y D)) t
    have a := assoc_inv_lin_apply D Y D (TensorProduct.map .id (η_ Y D).lin t)
    have a' := assoc_inv_lin_apply (along i D) (along i Y) (along i D) (TensorProduct.map .id (η_ Y D).lin t)
    exact (congrArg (TensorProduct.map (ε_ Y D).lin .id) (a'.trans a.symm)).trans h)
  evaluation_coevaluation' := Hom.ext (LinearMap.ext fun t => by
    have h := LinearMap.congr_fun (congrArg Hom.lin (ExactPairing.evaluation_coevaluation Y D)) t
    have a := assoc_hom_lin_apply Y D Y (TensorProduct.map (η_ Y D).lin .id t)
    have a' := assoc_hom_lin_apply (along i Y) (along i D) (along i Y) (TensorProduct.map (η_ Y D).lin .id t)
    exact (congrArg (TensorProduct.map .id (ε_ Y D).lin) (a'.trans a.symm)).trans h)

end Dual

/-! ### The crossing -/

section Crossing

variable {i} {T : Quasitriangular (ofBialgebra R K)} {T' : Quasitriangular (ofBialgebra R P)}
  (hT : ∀ a b, T'.r.1 (i a ⊗ₜ[R] i b) = T.r.1 (a ⊗ₜ[R] b))
include hT

/-- **The crossing of two strands along `i`** is their crossing over `K`. -/
theorem along_braid (X Y : Comod (ofBialgebra R K)) (t : X.carrier ⊗[R] Y.carrier) :
    braidEquiv (along i X).coaction (along i Y).coaction T' t = braidEquiv X.coaction Y.coaction T t := by
  have h := ((X.coaction.covariant_push (i : K →ₗc[R] P)).tensor (Y.coaction.covariant_push (i : K →ₗc[R] P))).map_act
    T'.r.1 t
  have hp : pull (tmap (i : K →ₗc[R] P) (i : K →ₗc[R] P)) T'.r.1 = T.r.1 :=
    Convolution.ext fun t => by
      induction t with
      | add a b ha hb => rw [map_add, map_add, ha, hb]
      | tmul a b => exact hT a b
  rw [hp, TensorProduct.map_id] at h
  exact congrArg (TensorProduct.comm R X.carrier Y.carrier) h.symm

variable {n : ℕ} {Y : Comod (ofBialgebra R K)} {e : Module.Basis (Fin n) R Y.carrier} {q r : Rˣ}

theorem along_quantumLetters (h : letI := braided T; QuantumLetters Y e q r) :
    letI := braided T'; QuantumLetters (along i Y) e q r := fun a b =>
  (along_braid hT Y Y _).trans (h a b)

end Crossing

/-! ### The volume form -/

section Volume

variable (Y : Comod (ofBialgebra R K))

/-- The copies of `Y` and of `along i Y` have the same module. -/
noncomputable def copiesAlong : ∀ k, (copies Y k).carrier ≃ₗ[R] (copies (along i Y) k).carrier
  | 0 => LinearEquiv.refl R R
  | k + 1 => TensorProduct.congr (LinearEquiv.refl R Y.carrier) (copiesAlong k)

theorem copiesAlong_coaction : ∀ (k : ℕ) (t : (copies Y k).carrier), (copies (along i Y) k).coaction.ρ (copiesAlong i Y k t) =
    TensorProduct.map (copiesAlong i Y k).toLinearMap (i : K →ₗ[R] P) ((copies Y k).coaction.ρ t)
  | 0, r => along_unit i r
  | k + 1, t => by
    have key : ∀ (s : Y.carrier ⊗[R] K) (t : (copies Y k).carrier ⊗[R] K),
        TensorProduct.map .id (LinearMap.mul' R P) (TensorProduct.tensorTensorTensorComm R _ P _ P
          (TensorProduct.map .id (i : K →ₗ[R] P) s ⊗ₜ[R]
            TensorProduct.map (copiesAlong i Y k).toLinearMap (i : K →ₗ[R] P) t)) =
        TensorProduct.map (copiesAlong i Y (k + 1)).toLinearMap (i : K →ₗ[R] P) (TensorProduct.map .id (LinearMap.mul' R K)
          (TensorProduct.tensorTensorTensorComm R _ K _ K (s ⊗ₜ[R] t))) := by
      intro s t
      induction s with
      | add a b ha hb => simp only [map_add, TensorProduct.add_tmul, ha, hb]; rfl
      | tmul x h =>
        induction t with
        | add a b ha hb => simp only [map_add, TensorProduct.tmul_add, ha, hb]; rfl
        | tmul y l => exact congrArg ((x ⊗ₜ[R] copiesAlong i Y k y) ⊗ₜ[R] ·) (map_mul i h l).symm
    refine LinearMap.congr_fun (f := (copies (along i Y) (k + 1)).coaction.ρ ∘ₗ (copiesAlong i Y (k + 1)).toLinearMap)
      (g := TensorProduct.map (copiesAlong i Y (k + 1)).toLinearMap (i : K →ₗ[R] P) ∘ₗ (copies Y (k + 1)).coaction.ρ)
      (TensorProduct.ext' fun x y => ?_) t
    refine .trans ?_ (key (Y.coaction.ρ x) ((copies Y k).coaction.ρ y))
    exact congrArg (fun z => TensorProduct.map .id (LinearMap.mul' R P) (TensorProduct.tensorTensorTensorComm R _ P _ P
      (TensorProduct.map .id (i : K →ₗ[R] P) (Y.coaction.ρ x) ⊗ₜ[R] z))) (copiesAlong_coaction k y)

variable {Y} {n : ℕ} (e : Module.Basis (Fin n) R Y.carrier)

theorem copiesAlong_letterVec : ∀ (k : ℕ) (l : List (Fin n)),
    copiesAlong i Y k (letterVec Y e k l) = letterVec (along i Y) e k l
  | 0, _ => rfl
  | _ + 1, [] => map_zero _
  | k + 1, a :: l => congrArg (e a ⊗ₜ[R] ·) (copiesAlong_letterVec k l)

variable {i e} {q : Rˣ}

/-- **The volume form stays a map of comodules.** -/
theorem along_volume (hv : (𝟙_ (Comod (ofBialgebra R K))).coaction.ρ ∘ₗ volume e q =
    TensorProduct.map (volume e q) .id ∘ₗ (copies Y n).coaction.ρ) :
    (𝟙_ (Comod (ofBialgebra R P))).coaction.ρ ∘ₗ volume (Y := along i Y) e q =
      TensorProduct.map (volume (Y := along i Y) e q) .id ∘ₗ (copies (along i Y) n).coaction.ρ := by
  have h1 : volume (Y := along i Y) e q ∘ₗ (copiesAlong i Y n).toLinearMap = volume e q :=
    letterVec_ext Y e n fun l hl => by
      refine (congrArg (volume (Y := along i Y) e q) (copiesAlong_letterVec i e n l)).trans ?_
      exact (ofWords_letterVec (along i Y) e n _ l hl).trans (ofWords_letterVec Y e n _ l hl).symm
  have h2 : ∀ t, volume (Y := along i Y) e q (copiesAlong i Y n t) = volume e q t := LinearMap.congr_fun h1
  refine LinearMap.ext fun t => ?_
  obtain ⟨t, rfl⟩ := (copiesAlong i Y n).surjective t
  rw [LinearMap.comp_apply, LinearMap.comp_apply, copiesAlong_coaction, map_map_apply, h1, h2, LinearMap.id_comp]
  refine (along_unit i _).trans ?_
  have h3 := congrArg (TensorProduct.map .id (i : K →ₗ[R] P)) (LinearMap.congr_fun hv t)
  rw [LinearMap.comp_apply, LinearMap.comp_apply, map_map_apply, LinearMap.id_comp, LinearMap.comp_id] at h3
  exact h3

end Volume

/-! ### Independent strands -/

section Strand

variable {i} {T : Quasitriangular (ofBialgebra R K)} {T' : Quasitriangular (ofBialgebra R P)}
  (hT : ∀ a b, T'.r.1 (i a ⊗ₜ[R] i b) = T.r.1 (a ⊗ₜ[R] b)) {n : ℕ} {Y : Comod (ofBialgebra R K)}
  {e : Module.Basis (Fin n) R Y.carrier} {q r : Rˣ} (h : letI := braided T; QuantumLetters Y e q r)
include hT h

/-- **The strand of a factor has trivial determinant over the whole.** -/
theorem along_hasTrivialDet (hq : IsUnit (1 + (q : R) ^ 2)) (hv : (𝟙_ (Comod (ofBialgebra R K))).coaction.ρ ∘ₗ
    volume e q = TensorProduct.map (volume e q) .id ∘ₗ (copies Y n).coaction.ρ) :
    letI := braided T'
    HasTrivialDet (-(r * (q⁻¹ : Rˣ)) : R) (along i Y) n :=
  letI := braided T'
  hasTrivialDet (along_quantumLetters hT h) hq (along_volume hv)

/-- **The strand of a factor is elementary over the whole.** -/
theorem along_elementary (hn : 2 ≤ n) (hq : ∀ x : R, x * ((q : R) ^ 2 - 1) = 0 → x = 0)
    (hq' : ∀ m : ℕ, 0 < m → (q : R) ^ m ≠ 1) :
    letI := braided T'
    Elementary R (along i Y) :=
  letI := braided T'
  (along_quantumLetters hT h).elementary hn hq hq'

end Strand

/-- A strand of a factor and its dual lie in the sector of that factor. -/
theorem along_sector {ι : Type*} {p : ι → Quotient.{u, w'} R P} {I : Set ι}
    (hp : ∀ j, j ∉ I → ∀ k, (p j).map (i k) = algebraMap R (p j).carrier (Coalgebra.counit k))
    (Y : Comod (ofBialgebra R K)) [hf : Module.Finite R Y.carrier] [hY : Module.Free R Y.carrier] :
    Sector p I (along i Y) :=
  ⟨hf, hY, fun j hj => along_trivialAlong i (p j).map (hp j hj) Y⟩

/-- **Strands of different factors are separated.** `K j` is a family of bialgebras with maps `i j` to `P`, and the
quotients `p j` of `P` are independent and do not see the other factors. `I` and `J` are sets of factors without a common
element. Then every map between words in strands of the factors in `I` and words in strands of the factors in `J` passes
through the unit object, in one way. -/
theorem separated_factors {ι : Type*} {K : ι → Type w} [∀ j, Ring (K j)] [∀ j, Bialgebra R (K j)]
    (i : ∀ j, K j →ₐc[R] P) {p : ι → Quotient.{u, w'} R P} (hp : Independent p)
    (hpi : ∀ j l, j ≠ l → ∀ k, (p j).map (i l k) = algebraMap R (p j).carrier (Coalgebra.counit k))
    [IsDomain R] [IsPrincipalIdealRing R] [Module.Flat R P] {I J : Set ι} (hIJ : Disjoint I J) :
    Separated R (fun A => ∃ j ∈ I, ∃ Y : Comod (ofBialgebra R (K j)), Module.Finite R Y.carrier ∧
        Module.Free R Y.carrier ∧ A = along (i j) Y)
      (fun A => ∃ j ∈ J, ∃ Y : Comod (ofBialgebra R (K j)), Module.Finite R Y.carrier ∧
        Module.Free R Y.carrier ∧ A = along (i j) Y) := by
  have key : ∀ (I : Set ι) (A : Comod (ofBialgebra R P)), (∃ j ∈ I, ∃ Y : Comod (ofBialgebra R (K j)),
      Module.Finite R Y.carrier ∧ Module.Free R Y.carrier ∧ A = along (i j) Y) → Sector p I A := by
    rintro I _ ⟨j, hj, Y, _, _, rfl⟩
    exact along_sector (i j) (fun l hl => hpi l j fun h => hl (h ▸ hj)) Y
  exact separated_of_independent hp hIJ (key I) (key J)

end DualQuasiBialgebra.Comod
