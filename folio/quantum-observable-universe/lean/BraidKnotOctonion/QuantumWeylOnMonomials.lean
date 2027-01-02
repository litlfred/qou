import BraidKnotOctonion.QuantumDualPairDet
import BraidKnotOctonion.QuantumBraidCoefficients
import Mathlib.LinearAlgebra.TensorProduct.Basis

/-!
# The quantum Weyl element on functions of a quantum matrix

Lusztig's quantum Weyl element of `U_q(sl₂)` acts on a vector of weight `n` by

  `Σ_{i−j+k = −n} (−1)^j q^{j−ik} E^(i) F^(j) E^(k)`   (`weylOp ρ N n`, with `i, k < N`).

This file computes the pieces used in `QuantumWeylEqRMatrix`.

* `V R`: functions of a quantum `2 × 2` matrix, with the basis `X a b c d = x₁₁^a x₂₁^b x₁₂^c x₂₂^d`.
  `act` lets the four oscillators act on it.
* `det_X`, `rowF_X`: the quantum determinant and the row operator `F` on the basis.
* `weylOp_Y`, `weylOp_column`: on one column, `x₁₁^a x₂₁^b ↦ (−q)^a q^{ab} x₁₁^b x₂₁^a`.

-- Ref: [lusztig1993] 5.2.1; [toledano-laredo2000] §6.
-/

namespace QOU.Mass.QuantumSl2

open QOU.SchurWeyl.QSchurWeightIdempotent Finset
open scoped TensorProduct

variable {R : Type*} [CommRing R] {q qi : R}

/-! ### Lusztig's operator -/

/-- The divided power `x^i / [i]!`. -/
noncomputable def divPow {A : Type*} [Ring A] [Algebra R A] (q qi : R) (x : A) (i : ℕ) : A :=
  Ring.inverse (qfactOf q qi i) • x ^ i

/-- **Lusztig's quantum Weyl element on the weight `n`**: the sum over `i, k < N` of
`(−1)^j q^{j−ik} E^(i) F^(j) E^(k)` with `j = i + k + n`. -/
noncomputable def weylOp {A : Type*} [Ring A] [Algebra R A] (ρ : Alg.RepIn q qi A) (N : ℕ) (n : ℤ) :
    A :=
  ∑ i ∈ range N, ∑ k ∈ range N, if 0 ≤ (i : ℤ) + k + n then
    ((-q) ^ ((i : ℤ) + k + n).toNat * qi ^ (i * k)) •
      (divPow q qi ρ.E i * divPow q qi ρ.F ((i : ℤ) + k + n).toNat * divPow q qi ρ.E k) else 0

lemma commute_weylOp {A : Type*} [Ring A] [Algebra R A] (ρ : Alg.RepIn q qi A) {T : A}
    (hE : Commute T ρ.E) (hF : Commute T ρ.F) (N : ℕ) (n : ℤ) : Commute T (weylOp ρ N n) := by
  have h : ∀ {x : A} (i : ℕ), Commute T x → Commute T (divPow q qi x i) := fun i hx =>
    (hx.pow_right i).smul_right _
  refine Commute.sum_right _ _ _ fun i _ => Commute.sum_right _ _ _ fun k _ => ?_
  split_ifs
  · exact (((h i hE).mul_right (h _ hF)).mul_right (h k hE)).smul_right _
  · exact Commute.zero_right T

/-! ### The space of functions -/

noncomputable instance instAddCommGroupNatFinsupp : AddCommGroup (ℕ →₀ R) := Finsupp.instAddCommGroup

/-- Functions of one column `(x, y)`: polynomials in `x` tensor polynomials in `y`. -/
abbrev Col (R : Type*) [CommRing R] : Type _ := (ℕ →₀ R) ⊗[R] (ℕ →₀ R)

/-- The monomial `x^a y^b`. -/
noncomputable def Y (R : Type*) [CommRing R] (a b : ℕ) : Col R :=
  Finsupp.single a 1 ⊗ₜ Finsupp.single b 1

/-- Functions of a quantum `2 × 2` matrix: polynomials in `x₁₁, x₂₁` tensor those in `x₁₂, x₂₂`. -/
abbrev V (R : Type*) [CommRing R] : Type _ := ((ℕ →₀ R) ⊗[R] (ℕ →₀ R)) ⊗[R] ((ℕ →₀ R) ⊗[R] (ℕ →₀ R))

noncomputable instance : AddCommGroup (V R) :=
  inferInstanceAs (AddCommGroup (((ℕ →₀ R) ⊗[R] (ℕ →₀ R)) ⊗[R] ((ℕ →₀ R) ⊗[R] (ℕ →₀ R))))

/-- The monomial `x₁₁^a x₂₁^b x₁₂^c x₂₂^d`. -/
noncomputable def X (R : Type*) [CommRing R] (a b c d : ℕ) : V R :=
  (Finsupp.single a 1 ⊗ₜ Finsupp.single b 1) ⊗ₜ (Finsupp.single c 1 ⊗ₜ Finsupp.single d 1)

/-- The monomials form a basis. -/
noncomputable def monomialBasis (R : Type*) [CommRing R] : Module.Basis ((ℕ × ℕ) × (ℕ × ℕ)) R (V R) :=
  (Finsupp.basisSingleOne.tensorProduct Finsupp.basisSingleOne).tensorProduct
    (Finsupp.basisSingleOne.tensorProduct Finsupp.basisSingleOne)

lemma monomialBasis_apply (a b c d : ℕ) : monomialBasis R ((a, b), (c, d)) = X R a b c d := by
  simp [monomialBasis, X]

/-- Operators on the four tensor factors. -/
noncomputable def act (R : Type*) [CommRing R] :
    (Module.End R (ℕ →₀ R) ⊗[R] Module.End R (ℕ →₀ R)) ⊗[R]
      (Module.End R (ℕ →₀ R) ⊗[R] Module.End R (ℕ →₀ R)) →ₐ[R] Module.End R (V R) :=
  (Module.endTensorEndAlgHom (R := R) (S := R) (A := R)).comp
    (Algebra.TensorProduct.map Module.endTensorEndAlgHom Module.endTensorEndAlgHom)

lemma act_X (f g h k : Module.End R (ℕ →₀ R)) (a b c d : ℕ) :
    act R ((f ⊗ₜ g) ⊗ₜ (h ⊗ₜ k)) (X R a b c d) =
      (f (Finsupp.single a 1) ⊗ₜ g (Finsupp.single b 1)) ⊗ₜ
        (h (Finsupp.single c 1) ⊗ₜ k (Finsupp.single d 1)) := rfl

section Monomials

variable (hq : q * qi = 1)

lemma mono_x (m : ℕ) : (Alg.Osc.monomials hq).x (Finsupp.single m 1) = Finsupp.single (m + 1) 1 := by
  simp [Alg.Osc.monomials]

lemma mono_d (m : ℕ) : (Alg.Osc.monomials hq).d (Finsupp.single m 1) =
    qintOf q qi m • Finsupp.single (m - 1) 1 := by
  simp [Alg.Osc.monomials]

lemma mono_k (m : ℕ) : (Alg.Osc.monomials hq).k (Finsupp.single m 1) =
    q ^ m • Finsupp.single m 1 := by
  simp [Alg.Osc.monomials]

lemma mono_ki (m : ℕ) : (Alg.Osc.monomials hq).ki (Finsupp.single m 1) =
    qi ^ m • Finsupp.single m 1 := by
  simp [Alg.Osc.monomials]

/-- `U_q(sl₂)` acting on the two rows. -/
noncomputable def cols : Alg.RepIn q qi (Module.End R (V R)) :=
  let o := Alg.Osc.monomials hq
  (Alg.Osc.colRep o o o o hq).map (act R)

/-- `U_q(sl₂)` acting on the two columns. -/
noncomputable def rows : Alg.RepIn q qi (Module.End R (V R)) :=
  let o := Alg.Osc.monomials hq
  (Alg.Osc.rowRep o o o o hq).map (act R)

/-- Multiplication by the quantum determinant. -/
noncomputable def detOp : Module.End R (V R) :=
  let o := Alg.Osc.monomials hq
  act R (Alg.Osc.det o o o o)

lemma detOp_X (a b c d : ℕ) : detOp hq (X R a b c d) =
    q ^ (1 + b + c) • X R (a + 1) b c (d + 1) - X R a (b + 1) (c + 1) d := by
  rw [detOp, Alg.Osc.det, map_add, LinearMap.add_apply, act_X, act_X]
  simp only [LinearMap.smul_apply, LinearMap.neg_apply, Module.End.one_apply, mono_x, mono_k,
    TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul, TensorProduct.neg_tmul]
  rw [sub_eq_add_neg, X, X]
  congr 2
  ring

lemma rowsF_X (a b c d : ℕ) : (rows hq).F (X R a b c d) =
    qintOf q qi a • X R (a - 1) b (c + 1) d +
      (qintOf q qi b * qi ^ a * q ^ c) • X R a (b - 1) c (d + 1) := by
  have h : (rows hq).F = act R (Alg.Osc.rowRep _ _ _ _ hq).F := rfl
  rw [h, Alg.Osc.rowF_eq, map_add, LinearMap.add_apply, act_X, act_X]
  simp only [Module.End.one_apply, mono_x, mono_k, mono_d, mono_ki,
    TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul]
  rw [X, X]
  congr 2
  ring

/-- `U_q(sl₂)` acting on one column: `E = x ∂_y`, `F = ∂_x y`. -/
noncomputable def column : Alg.RepIn q qi (Module.End R (Col R)) :=
  ((Alg.Osc.monomials hq).rep (Alg.Osc.monomials hq) hq).map
    (Module.endTensorEndAlgHom (R := R) (S := R) (A := R))

lemma columnE_Y (a b : ℕ) : (column hq).E (Y R a b) = qintOf q qi b • Y R (a + 1) (b - 1) := by
  change (Alg.Osc.monomials hq).x _ ⊗ₜ (Alg.Osc.monomials hq).d _ = _
  rw [mono_x, mono_d, TensorProduct.tmul_smul]; rfl

lemma columnF_Y (a b : ℕ) : (column hq).F (Y R a b) = qintOf q qi a • Y R (a - 1) (b + 1) := by
  change (Alg.Osc.monomials hq).d _ ⊗ₜ (Alg.Osc.monomials hq).x _ = _
  rw [mono_x, mono_d, ← TensorProduct.smul_tmul']; rfl

lemma columnKp_Y (a b : ℕ) : (column hq).Kp (Y R a b) = (q ^ a * qi ^ b) • Y R a b := by
  change (Alg.Osc.monomials hq).k _ ⊗ₜ (Alg.Osc.monomials hq).ki _ = _
  rw [mono_k, mono_ki, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul, mul_comm]; rfl

lemma columnKm_Y (a b : ℕ) : (column hq).Km (Y R a b) = (qi ^ a * q ^ b) • Y R a b := by
  change (Alg.Osc.monomials hq).ki _ ⊗ₜ (Alg.Osc.monomials hq).k _ = _
  rw [mono_k, mono_ki, TensorProduct.tmul_smul, ← TensorProduct.smul_tmul', smul_smul, mul_comm]; rfl

/-- The action on two columns is the tensor product of the actions on one column. -/
lemma cols_tmul (u v : Col R) :
    (cols hq).E (u ⊗ₜ v) = (column hq).E u ⊗ₜ (column hq).Kp v + u ⊗ₜ (column hq).E v ∧
    (cols hq).F (u ⊗ₜ v) = (column hq).F u ⊗ₜ v + (column hq).Km u ⊗ₜ (column hq).F v := by
  have hE : (cols hq).E = act R (Alg.Osc.colRep _ _ _ _ hq).E := rfl
  have hF : (cols hq).F = act R (Alg.Osc.colRep _ _ _ _ hq).F := rfl
  have h1 : ∀ u : Col R, (Module.endTensorEndAlgHom (R := R) (S := R) (A := R)
      ((1 : Module.End R (ℕ →₀ R)) ⊗ₜ[R] (1 : Module.End R (ℕ →₀ R)))) u = u := fun u =>
    LinearMap.congr_fun (map_one (Module.endTensorEndAlgHom (R := R) (S := R) (A := R))) u
  constructor
  · rw [hE, Alg.Osc.colE_eq, map_add]
    exact congrArg (fun w : Col R =>
      ((column hq).E u ⊗ₜ[R] (column hq).Kp v + w ⊗ₜ[R] (column hq).E v : V R)) (h1 u)
  · rw [hF, Alg.Osc.colF_eq, map_add]
    exact congrArg (fun w : Col R =>
      ((column hq).F u ⊗ₜ[R] w + (column hq).Km u ⊗ₜ[R] (column hq).F v : V R)) (h1 v)

lemma detOp_comm : Commute (detOp hq) (cols hq).E ∧ Commute (detOp hq) (cols hq).F :=
  ⟨(Alg.Osc.det_colE _ _ _ _ hq).map (act R), (Alg.Osc.det_colF _ _ _ _ hq).map (act R)⟩

lemma rowsF_comm : Commute (rows hq).F (cols hq).E ∧ Commute (rows hq).F (cols hq).F :=
  ⟨((Alg.Osc.colE_rowF _ _ _ _ hq).map (act R)).symm, ((Alg.Osc.colF_rowF _ _ _ _ hq).map (act R)).symm⟩

/-! ### One column -/

lemma isUnit_qfactOf (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (n : ℕ) : IsUnit (qfactOf q qi n) := by
  rw [qfactOf]
  exact IsUnit.prod_iff.2 fun i _ => hu i

/-- A divided power of an operator that acts by `[m]`, `[m−1]`, … . -/
lemma divPow_chain (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) {W : Type*} [AddCommGroup W] [Module R W]
    (T : Module.End R W) (m : ℕ) (Y : ℕ → W)
    (h : ∀ i, T (Y i) = qintOf q qi (m - i) • Y (i + 1)) (i : ℕ) :
    divPow q qi T i (Y 0) = qbin q qi m i • Y i := by
  have : (T ^ i) (Y 0) = qfall q qi m i • Y i := by
    induction i with
    | zero => simp [qfall]
    | succ i ih => rw [pow_succ', Module.End.mul_apply, ih, map_smul, h, smul_smul, qfall_succ]
  rw [divPow, LinearMap.smul_apply, this, smul_smul, qfall_eq, ← mul_assoc,
    Ring.inverse_mul_cancel _ (isUnit_qfactOf hu i), one_mul]

lemma divPow_E (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b i : ℕ) :
    divPow q qi (column hq).E i (Y R a b) = qbin q qi b i • Y R (a + i) (b - i) :=
  divPow_chain hu _ b (fun i => Y R (a + i) (b - i)) (fun _ => columnE_Y hq _ _) i

lemma divPow_F (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b i : ℕ) :
    divPow q qi (column hq).F i (Y R a b) = qbin q qi a i • Y R (a - i) (b + i) :=
  divPow_chain hu _ a (fun i => Y R (a - i) (b + i)) (fun _ => columnF_Y hq _ _) i

include hq in
/-- **The quantum Weyl element on one column.** -/
theorem weylOp_Y (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b N : ℕ) (hN : b < N) :
    weylOp (column hq) N ((a : ℤ) - b) (Y R a b) = ((-q) ^ a * q ^ (a * b)) • Y R b a := by
  have hz : ∀ i k, b < i ∨ b < k → (if 0 ≤ (i : ℤ) + k + (a - b) then
      ((-q) ^ ((i : ℤ) + k + (a - b)).toNat * qi ^ (i * k)) •
      (divPow q qi (column hq).E i * divPow q qi (column hq).F ((i : ℤ) + k + (a - b)).toNat *
        divPow q qi (column hq).E k) else 0) (Y R a b) = 0 := by
    intro i k h
    split_ifs with h0
    · obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le h0
      rw [hj, Int.toNat_natCast, LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply,
        divPow_E hq hu, map_smul, divPow_F hq hu, map_smul, map_smul, divPow_E hq hu]
      rcases lt_or_ge b k with hk | hk
      · rw [qbin_eq_zero_of_lt q qi hk, zero_smul, smul_zero]
      · have hi : b < i := h.resolve_right (by omega)
        rw [qbin_eq_zero_of_lt q qi (by omega : a + k < j), zero_smul, smul_zero, smul_zero]
    · rfl
  have hs : ∀ i ≤ b, ∀ k ≤ b, (if 0 ≤ (i : ℤ) + k + (a - b) then
      ((-q) ^ ((i : ℤ) + k + (a - b)).toNat * qi ^ (i * k)) •
      (divPow q qi (column hq).E i * divPow q qi (column hq).F ((i : ℤ) + k + (a - b)).toNat *
        divPow q qi (column hq).E k) else 0) (Y R a b) =
      ((-q) ^ (a + i) * (-qi) ^ b * qbin q qi (a + i) i *
        ((-(q * qi ^ i)) ^ k * qbin q qi (a + k) (b - i) * qbin q qi b k)) • Y R b a := by
    intro i hi k hk
    split_ifs with h0
    · obtain ⟨j, hj⟩ := Int.eq_ofNat_of_zero_le h0
      have hj' : j + b = i + k + a := by omega
      rw [hj, Int.toNat_natCast, LinearMap.smul_apply, Module.End.mul_apply, Module.End.mul_apply,
        divPow_E hq hu, map_smul, divPow_F hq hu, map_smul, map_smul, divPow_E hq hu]
      have hp : (-q) ^ j = (-q) ^ (a + i) * (-q) ^ k * (-qi) ^ b := by
        have : (-q) ^ b * (-qi) ^ b = 1 := by rw [← mul_pow, neg_mul_neg, hq, one_pow]
        rw [← pow_add, show a + i + k = j + b by omega, pow_add, mul_assoc, this, mul_one]
      have hk' : (-(q * qi ^ i)) ^ k = (-q) ^ k * qi ^ (i * k) := by
        rw [← neg_mul, mul_pow, pow_mul]
      rcases lt_or_ge (a + k) j with h | h
      · omega
      · rw [show b - k + j = a + i by omega, show a + k - j + i = b by omega,
          show a + i - i = a by omega, smul_smul, smul_smul, smul_smul, hp, hk']
        have := qbin_symm (q := q) (qi := qi) j (b - i)
        rw [show j + (b - i) = a + k by omega] at this
        rw [this]
        congr 1
        ring
    · rw [LinearMap.zero_apply, qbin_eq_zero_of_lt q qi (by omega : a + k < b - i)]
      simp
  rw [weylOp, LinearMap.sum_apply, ← sum_subset (range_subset_range.2 (Nat.succ_le_of_lt hN))]
  swap
  · intro i _ hi
    rw [LinearMap.sum_apply]
    exact sum_eq_zero fun k _ => hz i k (Or.inl (by simpa using hi))
  have h1 : ∀ i ∈ range (b + 1), (∑ k ∈ range N, if 0 ≤ (i : ℤ) + k + (a - b) then
      ((-q) ^ ((i : ℤ) + k + (a - b)).toNat * qi ^ (i * k)) •
      (divPow q qi (column hq).E i * divPow q qi (column hq).F ((i : ℤ) + k + (a - b)).toNat *
        divPow q qi (column hq).E k) else 0) (Y R a b) =
      (if i = 0 then (-q) ^ a * q ^ (a * b) else 0) • Y R b a := by
    intro i hi
    have hi : i ≤ b := Nat.lt_succ_iff.1 (mem_range.1 hi)
    rw [LinearMap.sum_apply, ← sum_subset (range_subset_range.2 (Nat.succ_le_of_lt hN))]
    swap
    · intro k _ hk
      exact hz i k (Or.inr (by simpa using hk))
    rw [sum_congr rfl fun k hk => hs i hi k (Nat.lt_succ_iff.1 (mem_range.1 hk)), ← sum_smul,
      ← mul_sum]
    have := sum_qbin hq (b - i) i a
    rw [Nat.sub_add_cancel hi] at this
    rw [this]
    split_ifs with h
    · subst h
      have e : (-qi) ^ b * (-q ^ (a + 1)) ^ b = q ^ (a * b) := by
        rw [← mul_pow, show -qi * -q ^ (a + 1) = q ^ a by linear_combination q ^ a * hq, ← pow_mul]
      rw [Nat.add_zero, Nat.sub_zero, show qbin q qi a 0 = 1 by cases a <;> rfl]
      congr 1
      linear_combination (-q) ^ a * e
    · rw [mul_zero]
  rw [sum_congr rfl h1, ← sum_smul, sum_ite_eq' (range (b + 1)) 0 fun _ => (-q) ^ a * q ^ (a * b),
    if_pos (mem_range.2 (Nat.succ_pos b))]

/-- A linear map that intertwines `E` and `F` intertwines the quantum Weyl elements. -/
lemma map_weylOp {M M' : Type*} [AddCommGroup M] [Module R M] [AddCommGroup M'] [Module R M']
    (ρ : Alg.RepIn q qi (Module.End R M)) (ρ' : Alg.RepIn q qi (Module.End R M')) (f : M →ₗ[R] M')
    (hE : ∀ x, f (ρ.E x) = ρ'.E (f x)) (hF : ∀ x, f (ρ.F x) = ρ'.F (f x)) (N : ℕ) (n : ℤ) (x : M) :
    f (weylOp ρ N n x) = weylOp ρ' N n (f x) := by
  have hp : ∀ {e : Module.End R M} {e' : Module.End R M'}, (∀ x, f (e x) = e' (f x)) →
      ∀ i x, f (divPow q qi e i x) = divPow q qi e' i (f x) := by
    intro e e' h i x
    have : ∀ x, f ((e ^ i) x) = (e' ^ i) (f x) := by
      induction i with
      | zero => intro x; rfl
      | succ i ih => intro x; rw [pow_succ, Module.End.mul_apply, ih, h, pow_succ]; rfl
    rw [divPow, divPow, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, this]
  rw [weylOp, weylOp, LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine sum_congr rfl fun i _ => ?_
  rw [LinearMap.sum_apply, LinearMap.sum_apply, map_sum]
  refine sum_congr rfl fun k _ => ?_
  split_ifs
  · simp only [LinearMap.smul_apply, Module.End.mul_apply, map_smul, hp hE, hp hF]
  · simp

/-- The quantum Weyl element on the first column of a quantum matrix. -/
theorem weylOp_column (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b N : ℕ) (hN : b < N) :
    weylOp (cols hq) N ((a : ℤ) - b) (X R a b 0 0) = ((-q) ^ a * q ^ (a * b)) • X R b a 0 0 := by
  let f : Col R →ₗ[R] V R := (TensorProduct.mk R (Col R) (Col R)).flip (Y R 0 0)
  have h := map_weylOp (column hq) (cols hq) f
    (fun x => by
      change _ = (cols hq).E (x ⊗ₜ Y R 0 0)
      rw [(cols_tmul hq _ _).1, columnE_Y, columnKp_Y, qintOf_zero, zero_smul,
        TensorProduct.tmul_zero, add_zero, pow_zero, pow_zero, mul_one, one_smul]; rfl)
    (fun x => by
      change _ = (cols hq).F (x ⊗ₜ Y R 0 0)
      rw [(cols_tmul hq _ _).2, columnF_Y, qintOf_zero, zero_smul, TensorProduct.tmul_zero,
        add_zero]; rfl) N ((a : ℤ) - b) (Y R a b)
  rw [weylOp_Y hq hu a b N hN, map_smul] at h
  exact h.symm

end Monomials

end QOU.Mass.QuantumSl2
