import MathlibExt.QMat.GlSplit

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The splitting of a quantum matrix into columns, or into rows, as comodules

The functions on `I × I` quantum matrices are a bialgebra, and it coacts on the functions on `I × J`
quantum matrices by `X_ij ↦ ∑_l X_il ⊗ X_lj` (`coact`). The same formula gives the right coaction of
the functions on `J × J` quantum matrices (`coactR`).

* `coact_coassoc`, `coact_counit`, `coactR_coassoc`, `coactR_counit`: these are coactions.
* `rowIso_coact`: the isomorphism `p₁ ⊗ ⋯ ⊗ p_n ↦ c₁(p₁) ⋯ c_n(p_n)` from the `n`-th tensor power of
  the functions on one column is a map of left comodules.
* `colIso_coactR`: the isomorphism `q₁ ⊗ ⋯ ⊗ q_k ↦ r₁(q₁) ⋯ r_k(q_k)` from the `k`-th tensor power
  of the functions on one row is a map of right comodules.

*Proof.* A coaction on a tensor product multiplies the coefficients (`tensCoact`). The coaction on
the functions is a map of algebras, and it commutes with the inclusions of the columns. So the
splitting of one column is a map of comodules, and the claim follows by induction. The second
statement is the transpose of the first.

-- Ref: [toledano-laredo2000] Toledano Laredo, Duke Math. J. 112 (2002), Lemma 5.2.
-/

set_option autoImplicit false

universe u

namespace QMat

open scoped TensorProduct

variable {R : Type u} [CommRing R] {q qi : R}

/-! ### The coactions -/

section Coaction

variable {I J K : Type} [LinearOrder I] [LinearOrder J] [LinearOrder K]

theorem IsQMat.map {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] {Y : I → J → A}
    (h : IsQMat q qi Y) (f : A →ₐ[R] B) : IsQMat q qi fun i j => f (Y i j) := fun i k j l => by
  simpa only [map_add, map_smul, map_mul] using congrArg f (h i k j l)

theorem isQMat_coact [Fintype K] : IsQMat q qi fun (i : I) (j : J) =>
    ∑ l : K, X R q qi i l ⊗ₜ[R] X R q qi l j := by
  have h := ((isQMat_X (R := R) (q := q) (qi := qi) (I := I) (J := K)).map
    (Algebra.TensorProduct.includeLeft (S := R) (B := Alg R q qi K J))).mul
    ((isQMat_X (R := R) (q := q) (qi := qi) (I := K) (J := J)).map
      (Algebra.TensorProduct.includeRight (A := Alg R q qi I K))) fun i a b j => by
        change _ * _ = _ * _
        simp
  simpa using h

variable (R q qi I J K) in
/-- The comultiplication `X_ij ↦ ∑_l X_il ⊗ X_lj` from `I × J` to `I × K` and `K × J`. -/
noncomputable def comulQ [Fintype K] :
    Alg R q qi I J →ₐ[R] Alg R q qi I K ⊗[R] Alg R q qi K J := lift isQMat_coact

theorem comulQ_X [Fintype K] (i : I) (j : J) : comulQ R q qi I J K (X R q qi i j) =
    ∑ l, X R q qi i l ⊗ₜ[R] X R q qi l j := lift_X _ i j

variable (R q qi I J) in
/-- The left coaction of the functions on `I × I` matrices. -/
noncomputable abbrev coact [Fintype I] := comulQ R q qi I J I

variable (R q qi I J) in
/-- The right coaction of the functions on `J × J` matrices. -/
noncomputable abbrev coactR [Fintype J] := comulQ R q qi I J J

/-- The comultiplication is coassociative. -/
theorem comulQ_coassoc {L : Type} [LinearOrder L] [Fintype K] [Fintype L] (x : Alg R q qi I J) :
    Algebra.TensorProduct.assoc R R R _ _ _
      (Algebra.TensorProduct.map (comulQ R q qi I L K) (AlgHom.id R _) (comulQ R q qi I J L x)) =
      Algebra.TensorProduct.map (AlgHom.id R _) (comulQ R q qi K J L) (comulQ R q qi I J K x) := by
  have h : ((Algebra.TensorProduct.assoc R R R _ _ _).toAlgHom.comp
      (Algebra.TensorProduct.map (comulQ R q qi I L K) (AlgHom.id R _))).comp
        (comulQ R q qi I J L) =
      (Algebra.TensorProduct.map (AlgHom.id R _) (comulQ R q qi K J L)).comp
        (comulQ R q qi I J K) := algHom_ext fun i j => by
    simp only [AlgHom.comp_apply, comulQ_X, map_sum, Algebra.TensorProduct.map_tmul,
      AlgHom.id_apply, TensorProduct.sum_tmul, TensorProduct.tmul_sum]
    rw [Finset.sum_comm]
    rfl
  exact DFunLike.congr_fun h x

theorem isQMat_one : IsQMat q qi fun i j : I => if i = j then (1 : R) else 0 := fun i k j l => by
  by_cases h1 : i = j <;> by_cases h2 : k = l <;> by_cases h3 : k = j <;> by_cases h4 : i = l <;>
    subst_vars <;> simp_all

variable (R q qi I) in
/-- The counit `X_ij ↦ δ_ij`. -/
noncomputable def counitQ : Alg R q qi I I →ₐ[R] R := lift isQMat_one

theorem counitQ_X (i j : I) : counitQ R q qi I (X R q qi i j) = if i = j then 1 else 0 :=
  lift_X _ i j

/-- The counit law of the left coaction. -/
theorem coact_counit [Fintype I] (x : Alg R q qi I J) : Algebra.TensorProduct.lid R _
    (Algebra.TensorProduct.map (counitQ R q qi I) (AlgHom.id R _) (coact R q qi I J x)) = x := by
  have h : ((Algebra.TensorProduct.lid R _).toAlgHom.comp
      (Algebra.TensorProduct.map (counitQ R q qi I) (AlgHom.id R _))).comp (coact R q qi I J) =
      AlgHom.id R _ := algHom_ext fun i j => by
    change Algebra.TensorProduct.lid R _ (Algebra.TensorProduct.map (counitQ R q qi I)
      (AlgHom.id R _) (comulQ R q qi I J I (X R q qi i j))) = X R q qi i j
    simp [comulQ_X, counitQ_X, map_sum, ite_smul]
  exact DFunLike.congr_fun h x

/-- The counit law of the right coaction. -/
theorem coactR_counit [Fintype J] (x : Alg R q qi I J) : Algebra.TensorProduct.rid R R _
    (Algebra.TensorProduct.map (AlgHom.id R _) (counitQ R q qi J) (coactR R q qi I J x)) = x := by
  have h : ((Algebra.TensorProduct.rid R R _).toAlgHom.comp
      (Algebra.TensorProduct.map (AlgHom.id R _) (counitQ R q qi J))).comp (coactR R q qi I J) =
      AlgHom.id R _ := algHom_ext fun i j => by
    change Algebra.TensorProduct.rid R R _ (Algebra.TensorProduct.map (AlgHom.id R _)
      (counitQ R q qi J) (comulQ R q qi I J J (X R q qi i j))) = X R q qi i j
    simp [comulQ_X, counitQ_X, map_sum, ite_smul]
  exact DFunLike.congr_fun h x

/-- The coaction commutes with a map of the columns. -/
theorem coact_map [Fintype I] (φ : Alg R q qi I J →ₐ[R] Alg R q qi I K) (f : J → K)
    (h : ∀ i j, φ (X R q qi i j) = X R q qi i (f j)) (x : Alg R q qi I J) :
    coact R q qi I K (φ x) =
      Algebra.TensorProduct.map (AlgHom.id R _) φ (coact R q qi I J x) := by
  have h1 : (coact R q qi I K).comp φ =
      (Algebra.TensorProduct.map (AlgHom.id R _) φ).comp (coact R q qi I J) :=
    algHom_ext fun i j => by
      change comulQ R q qi I K I (φ _) = Algebra.TensorProduct.map _ φ (comulQ R q qi I J I _)
      rw [h, comulQ_X, comulQ_X, map_sum]
      exact Finset.sum_congr rfl fun l _ => by
        rw [Algebra.TensorProduct.map_tmul, h]; rfl
  exact DFunLike.congr_fun h1 x

/-- The transposition exchanges the two coactions. -/
theorem coact_transpose [Fintype J] (hq : q * qi = 1) (x : Alg R q qi I J) :
    coact R q qi J I (transpose R q qi I J hq x) = Algebra.TensorProduct.map
      (transpose R q qi J J hq).toAlgHom (transpose R q qi I J hq).toAlgHom
        (Algebra.TensorProduct.comm R _ _ (coactR R q qi I J x)) := by
  have h : (coact R q qi J I).comp (transpose R q qi I J hq).toAlgHom =
      ((Algebra.TensorProduct.map (transpose R q qi J J hq).toAlgHom
        (transpose R q qi I J hq).toAlgHom).comp (Algebra.TensorProduct.comm R _ _).toAlgHom).comp
          (coactR R q qi I J) := algHom_ext fun i j => by
    change comulQ R q qi J I J (transpose R q qi I J hq _) = Algebra.TensorProduct.map _ _
      (Algebra.TensorProduct.comm R _ _ (comulQ R q qi I J J _))
    rw [transpose_X, comulQ_X, comulQ_X, map_sum, map_sum]
    refine Finset.sum_congr rfl fun l _ => ?_
    rw [Algebra.TensorProduct.comm_tmul, Algebra.TensorProduct.map_tmul]
    change _ = transpose R q qi J J hq _ ⊗ₜ transpose R q qi I J hq _
    rw [transpose_X, transpose_X]
  exact DFunLike.congr_fun h x

end Coaction

/-! ### Tensor products of comodules -/

section Tensor

variable {C : Type u} [Ring C] [Algebra R C] {M N M' N' : Type u} [AddCommGroup M] [Module R M]
  [AddCommGroup N] [Module R N] [AddCommGroup M'] [Module R M'] [AddCommGroup N'] [Module R N']

/-- The left coaction on a tensor product: `m ⊗ n ↦ m₋₁ n₋₁ ⊗ (m₀ ⊗ n₀)`. -/
noncomputable def tensCoact (δ : M →ₗ[R] C ⊗[R] M) (δ' : N →ₗ[R] C ⊗[R] N) :
    M ⊗[R] N →ₗ[R] C ⊗[R] (M ⊗[R] N) :=
  (TensorProduct.map (LinearMap.mul' R C) LinearMap.id ∘ₗ
    (TensorProduct.tensorTensorTensorComm R C M C N).toLinearMap) ∘ₗ TensorProduct.map δ δ'

/-- The right coaction on a tensor product: `m ⊗ n ↦ (m₀ ⊗ n₀) ⊗ m₁ n₁`. -/
noncomputable def tensCoactR (δ : M →ₗ[R] M ⊗[R] C) (δ' : N →ₗ[R] N ⊗[R] C) :
    M ⊗[R] N →ₗ[R] (M ⊗[R] N) ⊗[R] C :=
  (TensorProduct.map LinearMap.id (LinearMap.mul' R C) ∘ₗ
    (TensorProduct.tensorTensorTensorComm R M C N C).toLinearMap) ∘ₗ TensorProduct.map δ δ'

variable {I : Type} [LinearOrder I] (hq : q * qi = 1)

/-- The left coaction on a tensor power. -/
noncomputable def powCoact (M : GrMod R q qi I) (δ : M.carrier →ₗ[R] C ⊗[R] M.carrier) :
    ∀ n : ℕ, (M.pow hq n).carrier →ₗ[R] C ⊗[R] (M.pow hq n).carrier
  | 0 => TensorProduct.mk R C R 1
  | n + 1 => tensCoact δ (powCoact M δ n)

/-- The right coaction on a tensor power. -/
noncomputable def powCoactR (M : GrMod R q qi I) (δ : M.carrier →ₗ[R] M.carrier ⊗[R] C) :
    ∀ n : ℕ, (M.pow hq n).carrier →ₗ[R] (M.pow hq n).carrier ⊗[R] C
  | 0 => (TensorProduct.mk R R C).flip 1
  | n + 1 => tensCoactR δ (powCoactR M δ n)

end Tensor

/-! ### The splittings are maps of comodules -/

section Split

variable (hq : q * qi = 1)

theorem coact_one {I J K : Type} [LinearOrder I] [LinearOrder J] [LinearOrder K] [Fintype K]
    (r : R) :
    comulQ R q qi I J K (algebraMap R _ r) = 1 ⊗ₜ algebraMap R _ r := by
  rw [AlgHom.commutes, Algebra.TensorProduct.algebraMap_apply']

/-- The product of `a` and `b` in `C ⊗ B`, by the coaction on the tensor product. -/
theorem map_mul_map {C M N B : Type u} [Ring C] [Algebra R C] [Ring M] [Algebra R M] [Ring N]
    [Algebra R N] [Ring B] [Algebra R B] (f : M →ₐ[R] B) (g : N →ₐ[R] B) (m : M ⊗[R] N →ₗ[R] B)
    (hm : ∀ x y, m (x ⊗ₜ y) = f x * g y) (a : C ⊗[R] M) (b : C ⊗[R] N) :
    Algebra.TensorProduct.map (AlgHom.id R C) f a * Algebra.TensorProduct.map (AlgHom.id R C) g b =
      TensorProduct.map LinearMap.id m (TensorProduct.map (LinearMap.mul' R C) LinearMap.id
        (TensorProduct.tensorTensorTensorComm R C M C N (a ⊗ₜ[R] b))) := by
  have key : ∀ φ : (C ⊗[R] M) ⊗[R] (C ⊗[R] N) →ₗ[R] C ⊗[R] B,
      (∀ c x d y, φ ((c ⊗ₜ x) ⊗ₜ (d ⊗ₜ y)) = (c * d) ⊗ₜ (f x * g y)) →
      Algebra.TensorProduct.map (AlgHom.id R C) f a *
        Algebra.TensorProduct.map (AlgHom.id R C) g b = φ (a ⊗ₜ[R] b) := fun φ hφ => by
    induction a using TensorProduct.induction_on with
    | zero => rw [map_zero, zero_mul, TensorProduct.zero_tmul, map_zero]
    | add x y hx hy => rw [map_add, add_mul, TensorProduct.add_tmul, map_add, hx, hy]
    | tmul c x =>
      induction b using TensorProduct.induction_on with
      | zero => rw [map_zero, mul_zero, TensorProduct.tmul_zero, map_zero]
      | add x y hx hy => rw [map_add, mul_add, TensorProduct.tmul_add, map_add, hx, hy]
      | tmul d y =>
        rw [Algebra.TensorProduct.map_tmul, Algebra.TensorProduct.map_tmul,
          Algebra.TensorProduct.tmul_mul_tmul, hφ]
        rfl
  exact key ((TensorProduct.map LinearMap.id m ∘ₗ TensorProduct.map (LinearMap.mul' R C)
    LinearMap.id) ∘ₗ (TensorProduct.tensorTensorTensorComm R C M C N).toLinearMap)
    fun c x d y => congrArg ((c * d) ⊗ₜ[R] ·) (hm x y)

/-- The splitting of the first column is a map of comodules. -/
theorem succEquiv_coact (k n : ℕ) (z : Col R q qi (Fin k) ⊗[R] Alg R q qi (Fin k) (Fin n)) :
    coact R q qi (Fin k) (Fin (n + 1)) (succEquiv hq n z) =
      TensorProduct.map LinearMap.id (succEquiv hq n).toLinearMap
        (tensCoact (coact R q qi (Fin k) Unit).toLinearMap
          (coact R q qi (Fin k) (Fin n)).toLinearMap z) := by
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul p y =>
    rw [succEquiv_tmul, map_mul, coact_map _ (fun _ => 0) (fun i _ => colAt_cx i 0),
      coact_map _ _ fun i j => relabel_X _ i j]
    change _ = TensorProduct.map _ _ (TensorProduct.map _ _
      (TensorProduct.tensorTensorTensorComm R _ _ _ _
        (coact R q qi (Fin k) Unit p ⊗ₜ[R] coact R q qi (Fin k) (Fin n) y)))
    exact map_mul_map _ _ (succEquiv hq n).toLinearMap (succEquiv_tmul hq n) _ _

/-- A map of the second factor is a map of comodules. -/
theorem tensCoact_map {C M N N' : Type u} [Ring C] [Algebra R C] [AddCommGroup M] [Module R M]
    [AddCommGroup N] [Module R N] [AddCommGroup N'] [Module R N'] (δ : M →ₗ[R] C ⊗[R] M)
    {δ₁ : N →ₗ[R] C ⊗[R] N} {δ₂ : N' →ₗ[R] C ⊗[R] N'} (f : N →ₗ[R] N')
    (h : ∀ y, δ₂ (f y) = TensorProduct.map LinearMap.id f (δ₁ y)) (z : M ⊗[R] N) :
    tensCoact δ δ₂ (TensorProduct.map LinearMap.id f z) =
      TensorProduct.map LinearMap.id (TensorProduct.map LinearMap.id f) (tensCoact δ δ₁ z) := by
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul p y =>
    change TensorProduct.map _ _ (TensorProduct.tensorTensorTensorComm R _ _ _ _
        (δ p ⊗ₜ[R] δ₂ (f y))) = TensorProduct.map _ _ (TensorProduct.map _ _
      (TensorProduct.tensorTensorTensorComm R _ _ _ _ (δ p ⊗ₜ[R] δ₁ y)))
    rw [h]
    generalize δ p = a
    generalize δ₁ y = b
    induction a using TensorProduct.induction_on with
    | zero => simp only [map_zero, TensorProduct.zero_tmul]
    | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
    | tmul c x =>
      induction b using TensorProduct.induction_on with
      | zero => simp only [map_zero, TensorProduct.tmul_zero]
      | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, hx, hy]
      | tmul d y => simp [TensorProduct.tensorTensorTensorComm_tmul]

/-- **Toledano Laredo, Lemma 5.2**, for the columns. The isomorphism
`Φ : p₁ ⊗ ⋯ ⊗ p_n ↦ c₁(p₁) ⋯ c_n(p_n)` from the `n`-th tensor power of the functions on one column
to the functions on `k × n` quantum matrices (`rowIso`, with `rowIso_pure` and `Iso.map_gr` for the
grading) is a map of left comodules over the functions on `k × k` quantum matrices. -/
theorem rowIso_coact (k : ℕ) : ∀ (n : ℕ) (z : ((rowMod (Fin k) Unit hq).pow hq n).carrier),
    coact R q qi (Fin k) (Fin n) ((rowIso hq k n).equiv z) =
      TensorProduct.map LinearMap.id (rowIso hq k n).equiv.toLinearMap
        (powCoact hq (rowMod (Fin k) Unit hq) (coact R q qi (Fin k) Unit).toLinearMap n z)
  | 0, z => coact_one (R := R) (q := q) (qi := qi) (I := Fin k) (J := Fin 0) (K := Fin k) z
  | n + 1, z => by
    change coact R q qi (Fin k) (Fin (n + 1)) (succEquiv hq n
      (TensorProduct.map LinearMap.id (rowIso hq k n).equiv.toLinearMap z)) = _
    refine (succEquiv_coact hq k n _).trans ((congrArg _ (tensCoact_map
      (coact R q qi (Fin k) Unit).toLinearMap (rowIso hq k n).equiv.toLinearMap
        (rowIso_coact k n) z)).trans ?_)
    change TensorProduct.map _ _ (TensorProduct.map _ _ (tensCoact _ _ z)) =
      TensorProduct.map _ _ (tensCoact _ _ z)
    generalize tensCoact (coact R q qi (Fin k) Unit).toLinearMap (powCoact hq
      (rowMod (Fin k) Unit hq) (coact R q qi (Fin k) Unit).toLinearMap n) z = w
    induction w using TensorProduct.induction_on with
    | zero => simp only [map_zero]
    | add x y hx hy => simp only [map_add, hx, hy]
    | tmul c x => rfl

/-! ### The rows -/

/-- The flip, with an algebra map on the coefficients. -/
noncomputable def flipMap {C D M N : Type u} [Ring C] [Algebra R C] [Ring D] [Algebra R D]
    [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] (τ : C →ₐ[R] D) (e : M →ₗ[R] N) :
    M ⊗[R] C →ₗ[R] D ⊗[R] N :=
  TensorProduct.map τ.toLinearMap e ∘ₗ (TensorProduct.comm R M C).toLinearMap

theorem flipMap_tmul {C D M N : Type u} [Ring C] [Algebra R C] [Ring D] [Algebra R D]
    [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] (τ : C →ₐ[R] D) (e : M →ₗ[R] N)
    (m : M) (c : C) : flipMap τ e (m ⊗ₜ c) = τ c ⊗ₜ e m := rfl

theorem tensCoact_flip {C D M N M' N' : Type u} [Ring C] [Algebra R C] [Ring D] [Algebra R D]
    [AddCommGroup M] [Module R M] [AddCommGroup N] [Module R N] [AddCommGroup M'] [Module R M']
    [AddCommGroup N'] [Module R N'] (τ : C →ₐ[R] D) {e : M →ₗ[R] M'} {f : N →ₗ[R] N'}
    {ρ : M →ₗ[R] M ⊗[R] C} {ρ' : N →ₗ[R] N ⊗[R] C} {δ : M' →ₗ[R] D ⊗[R] M'}
    {δ' : N' →ₗ[R] D ⊗[R] N'} (h : ∀ x, δ (e x) = flipMap τ e (ρ x))
    (h' : ∀ x, δ' (f x) = flipMap τ f (ρ' x)) (z : M ⊗[R] N) :
    tensCoact δ δ' (TensorProduct.map e f z) =
      flipMap τ (TensorProduct.map e f) (tensCoactR ρ ρ' z) := by
  induction z using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul p y =>
    change TensorProduct.map _ _ (TensorProduct.tensorTensorTensorComm R _ _ _ _
        (δ (e p) ⊗ₜ[R] δ' (f y))) = flipMap τ _ (TensorProduct.map _ _
      (TensorProduct.tensorTensorTensorComm R _ _ _ _ (ρ p ⊗ₜ[R] ρ' y)))
    rw [h, h']
    generalize ρ p = a
    generalize ρ' y = b
    induction a using TensorProduct.induction_on with
    | zero => simp only [map_zero, TensorProduct.zero_tmul]
    | add x y hx hy => simp only [map_add, TensorProduct.add_tmul, hx, hy]
    | tmul x c =>
      induction b using TensorProduct.induction_on with
      | zero => simp only [map_zero, TensorProduct.tmul_zero]
      | add x y hx hy => simp only [map_add, TensorProduct.tmul_add, hx, hy]
      | tmul y d => simp [TensorProduct.tensorTensorTensorComm_tmul, flipMap_tmul]

/-- The tensor power of the transposition of one row exchanges the two coactions. -/
theorem powCoact_transpose (n : ℕ) : ∀ (k : ℕ) (z : ((colMod Unit (Fin n) hq).pow hq k).carrier),
    powCoact hq (rowMod (Fin n) Unit hq) (coact R q qi (Fin n) Unit).toLinearMap k
        (((transposeIso Unit (Fin n) hq).pow hq k).equiv z) =
      flipMap (transpose R q qi (Fin n) (Fin n) hq).toAlgHom
        ((transposeIso Unit (Fin n) hq).pow hq k).equiv.toLinearMap
        (powCoactR hq (colMod Unit (Fin n) hq) (coactR R q qi Unit (Fin n)).toLinearMap k z)
  | 0, z => by
    change (1 : Alg R q qi (Fin n) (Fin n)) ⊗ₜ[R] (z : R) =
      transpose R q qi (Fin n) (Fin n) hq 1 ⊗ₜ[R] (z : R)
    rw [map_one]
  | k + 1, z => tensCoact_flip _ (fun x => coact_transpose hq x) (powCoact_transpose n k) z

/-- **Toledano Laredo, Lemma 5.2.** The isomorphism `Φ : p₁ ⊗ ⋯ ⊗ p_n ↦ c₁(p₁) ⋯ c_n(p_n)` from the
`n`-th tensor power of the functions on one column to the functions on `k × n` quantum matrices is a
map of left comodules over the functions on `k × k` quantum matrices. The isomorphism
`Ψ : q₁ ⊗ ⋯ ⊗ q_k ↦ r₁(q₁) ⋯ r_k(q_k)` from the `k`-th tensor power of the functions on one row is a
map of right comodules over the functions on `n × n` quantum matrices. Both preserve the degree.

Cited result: arxiv-math-0009181v3#lemma:5.2 -/
theorem split_comodule (k n : ℕ) :
    ((∀ p : Fin n → Col R q qi (Fin k),
        (rowIso hq k n).equiv ((rowMod (Fin k) Unit hq).pure hq p) = colProd p) ∧
      (∀ d, (((rowMod (Fin k) Unit hq).pow hq n).gr d).map (rowIso hq k n).equiv.toLinearMap =
        homog R q qi (Fin k) (Fin n) d) ∧
      ∀ z, coact R q qi (Fin k) (Fin n) ((rowIso hq k n).equiv z) =
        TensorProduct.map LinearMap.id (rowIso hq k n).equiv.toLinearMap
          (powCoact hq (rowMod (Fin k) Unit hq) (coact R q qi (Fin k) Unit).toLinearMap n z)) ∧
    ((∀ p : Fin k → Alg R q qi Unit (Fin n),
        (colIso hq n k).equiv ((colMod Unit (Fin n) hq).pure hq p) =
          (List.ofFn fun i => rowAt hq i (p i)).prod) ∧
      (∀ d, (((colMod Unit (Fin n) hq).pow hq k).gr d).map (colIso hq n k).equiv.toLinearMap =
        homog R q qi (Fin k) (Fin n) d) ∧
      ∀ z, coactR R q qi (Fin k) (Fin n) ((colIso hq n k).equiv z) =
        TensorProduct.map (colIso hq n k).equiv.toLinearMap LinearMap.id
          (powCoactR hq (colMod Unit (Fin n) hq)
            (coactR R q qi Unit (Fin n)).toLinearMap k z)) := by
  refine ⟨⟨rowIso_pure hq k, (rowIso hq k n).map_gr, rowIso_coact hq k n⟩,
    ⟨colIso_pure hq n k, (colIso hq n k).map_gr, fun z => ?_⟩⟩
  set τ := transpose R q qi (Fin n) (Fin n) hq with hτ
  set t := transpose R q qi (Fin k) (Fin n) hq with ht
  -- the flip is injective
  have hinj : Function.Injective (flipMap τ.toAlgHom t.toLinearMap) :=
    (TensorProduct.congr τ.toLinearEquiv t.toLinearEquiv).injective.comp
      (TensorProduct.comm R _ _).injective
  apply hinj
  have h1 : t ((colIso hq n k).equiv z) = (rowIso hq n k).equiv
      (((transposeIso Unit (Fin n) hq).pow hq k).equiv z) := t.apply_symm_apply _
  refine (coact_transpose hq _).symm.trans ?_
  change coact R q qi (Fin n) (Fin k) (t _) = _
  rw [h1, rowIso_coact, powCoact_transpose]
  generalize powCoactR hq (colMod Unit (Fin n) hq) (coactR R q qi Unit (Fin n)).toLinearMap k z = w
  induction w using TensorProduct.induction_on with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | tmul x c =>
    change τ c ⊗ₜ[R] (rowIso hq n k).equiv _ = τ c ⊗ₜ[R] t ((colIso hq n k).equiv x)
    exact congrArg (τ c ⊗ₜ[R] ·) (t.apply_symm_apply _).symm

end Split

end QMat
