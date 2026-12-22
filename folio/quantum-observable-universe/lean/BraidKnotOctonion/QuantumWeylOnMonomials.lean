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
* `weylOp_column`: on one column, `x₁₁^a x₂₁^b ↦ (−q)^a q^{ab} x₁₁^b x₂₁^a`.

-- Ref: [lusztig1993] 5.2.1; [toledanolaredo2002] §6.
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

/-- Functions of a quantum `2 × 2` matrix: polynomials in `x₁₁, x₂₁` tensor those in `x₁₂, x₂₂`. -/
abbrev V (R : Type*) [CommRing R] : Type _ := ((ℕ →₀ R) ⊗[R] (ℕ →₀ R)) ⊗[R] ((ℕ →₀ R) ⊗[R] (ℕ →₀ R))

noncomputable instance : AddCommGroup (V R) := TensorProduct.addCommGroup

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

lemma colsE_X (a b : ℕ) : (cols hq).E (X R a b 0 0) =
    qintOf q qi b • X R (a + 1) (b - 1) 0 0 := by
  have h : (cols hq).E = act R (Alg.Osc.colRep _ _ _ _ hq).E := rfl
  rw [h, Alg.Osc.colE_eq, map_add, LinearMap.add_apply, act_X, act_X]
  simp only [Module.End.one_apply, mono_x, mono_k, mono_d, mono_ki, pow_zero, one_smul,
    qintOf_zero, zero_smul, TensorProduct.tmul_zero, add_zero,
    TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
  rfl

lemma colsF_X (a b : ℕ) : (cols hq).F (X R a b 0 0) =
    qintOf q qi a • X R (a - 1) (b + 1) 0 0 := by
  have h : (cols hq).F = act R (Alg.Osc.colRep _ _ _ _ hq).F := rfl
  rw [h, Alg.Osc.colF_eq, map_add, LinearMap.add_apply, act_X, act_X]
  simp only [Module.End.one_apply, mono_x, mono_k, mono_d, mono_ki,
    qintOf_zero, zero_smul, TensorProduct.tmul_zero, TensorProduct.zero_tmul, add_zero,
    TensorProduct.tmul_smul, ← TensorProduct.smul_tmul']
  rfl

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
    divPow q qi (cols hq).E i (X R a b 0 0) = qbin q qi b i • X R (a + i) (b - i) 0 0 :=
  divPow_chain hu _ b (fun i => X R (a + i) (b - i) 0 0) (fun _ => colsE_X hq _ _) i

lemma divPow_F (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b i : ℕ) :
    divPow q qi (cols hq).F i (X R a b 0 0) = qbin q qi a i • X R (a - i) (b + i) 0 0 :=
  divPow_chain hu _ a (fun i => X R (a - i) (b + i) 0 0) (fun _ => colsF_X hq _ _) i

include hq in
/-- **The quantum Weyl element on one column.** -/
theorem weylOp_column (hu : ∀ n, IsUnit (qintOf q qi (n + 1))) (a b N : ℕ) (hN : b < N) :
    weylOp (cols hq) N ((a : ℤ) - b) (X R a b 0 0) = ((-q) ^ a * q ^ (a * b)) • X R b a 0 0 := by
  have hz : ∀ i k, b < i ∨ b < k → (if 0 ≤ (i : ℤ) + k + (a - b) then
      ((-q) ^ ((i : ℤ) + k + (a - b)).toNat * qi ^ (i * k)) •
      (divPow q qi (cols hq).E i * divPow q qi (cols hq).F ((i : ℤ) + k + (a - b)).toNat *
        divPow q qi (cols hq).E k) else 0) (X R a b 0 0) = 0 := by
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
      (divPow q qi (cols hq).E i * divPow q qi (cols hq).F ((i : ℤ) + k + (a - b)).toNat *
        divPow q qi (cols hq).E k) else 0) (X R a b 0 0) =
      ((-q) ^ (a + i) * (-qi) ^ b * qbin q qi (a + i) i *
        ((-(q * qi ^ i)) ^ k * qbin q qi (a + k) (b - i) * qbin q qi b k)) • X R b a 0 0 := by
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
      (divPow q qi (cols hq).E i * divPow q qi (cols hq).F ((i : ℤ) + k + (a - b)).toNat *
        divPow q qi (cols hq).E k) else 0) (X R a b 0 0) =
      (if i = 0 then (-q) ^ a * q ^ (a * b) else 0) • X R b a 0 0 := by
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

end Monomials

end QOU.Mass.QuantumSl2
