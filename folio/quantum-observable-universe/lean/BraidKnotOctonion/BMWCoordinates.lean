import BraidKnotOctonion.BMWVectorKernel

/-!
# Coordinates on tensor powers

The standard basis of `(K^N)^{⊗n}` (`powBasis`), and the expansion of an operator on
`K^N ⊗ K^N` in elementary operators whose coefficients are its matrix coefficients
(`sum_coeff_smul`). A strand operator is therefore a combination of fixed operators with the
matrix coefficients of the two-strand operator (`strand_eq_sum`), and self-adjoint operators have a
symmetric matrix (`repr_symm`).
-/

namespace QOU.KohnoBCD.BMWTensor

open TensorProduct HeckeTemperleyLieb.YangBaxterBraidAction PairExtension RMatrixBraid
open LinearMap (BilinForm)

universe u

/-- The index type of the standard basis of `(K^N)^{⊗n}`. -/
def Idx (N : ℕ) : ℕ → Type
  | 0 => Unit
  | n + 1 => Idx N n × Fin N

instance Idx.fintype (N : ℕ) : ∀ n, Fintype (Idx N n)
  | 0 => inferInstanceAs (Fintype Unit)
  | n + 1 => letI := Idx.fintype N n; inferInstanceAs (Fintype (Idx N n × Fin N))

instance Idx.decidableEq (N : ℕ) : ∀ n, DecidableEq (Idx N n)
  | 0 => inferInstanceAs (DecidableEq Unit)
  | n + 1 => letI := Idx.decidableEq N n; inferInstanceAs (DecidableEq (Idx N n × Fin N))

variable {K : Type u} [CommRing K] {N : ℕ}

variable (K N) in
/-- The standard basis of `(K^N)^{⊗n}`. -/
noncomputable def powBasis : ∀ n, Module.Basis (Idx N n) K (TPow K (Fin N → K) n)
  | 0 => Module.Basis.singleton Unit K
  | n + 1 => (powBasis n).tensorProduct (Pi.basisFun K (Fin N))

lemma powForm_powBasis : ∀ n (i j : Idx N n),
    powForm (stdForm K N) n (powBasis K N n i) (powBasis K N n j) = if i = j then 1 else 0
  | 0, i, j => by
    have hij : i = j := Subsingleton.elim (α := Unit) i j
    refine Eq.trans ?_ (if_pos hij).symm
    exact (congrArg₂ (· * ·) (Module.Basis.singleton_apply Unit K i)
      (Module.Basis.singleton_apply Unit K j)).trans (mul_one 1)
  | n + 1, (i, i'), (j, j') => by
    have h : tf (powForm (stdForm K N) n) (stdForm K N) (powBasis K N n i ⊗ₜ e i')
        (powBasis K N n j ⊗ₜ e j') = if i = j ∧ i' = j' then 1 else 0 := by
      rw [tmul_apply, powForm_powBasis n, stdForm_e, ite_and, ite_mul, one_mul, zero_mul]
    have e1 (i i') : powBasis K N (n + 1) (i, i') = powBasis K N n i ⊗ₜ e i' :=
      Module.Basis.tensorProduct_apply _ _ _ _
    rw [e1, e1]
    refine Eq.trans h ?_
    by_cases hi : i = j <;> by_cases hi' : i' = j' <;> simp [hi, hi', Prod.ext_iff, Idx]

lemma powForm_apply_basis (n : ℕ) (u : TPow K (Fin N → K) n) (i : Idx N n) :
    powForm (stdForm K N) n u (powBasis K N n i) = (powBasis K N n).repr u i := by
  rw [HasON.apply_eq _ (powForm_powBasis n), Module.Basis.repr_self]
  simp only [Finsupp.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq, Finset.mem_univ,
    if_true]

/-- A self-adjoint operator has a symmetric matrix. -/
lemma repr_symm {n : ℕ} {a : Module.End K (TPow K (Fin N → K) n)}
    (h : Adj (powForm (stdForm K N) n) a a) (i j : Idx N n) :
    (powBasis K N n).repr (a (powBasis K N n i)) j =
      (powBasis K N n).repr (a (powBasis K N n j)) i := by
  rw [← powForm_apply_basis, ← powForm_apply_basis, h, (hasON_stdForm.pow n).symm]

/-- The matrix coefficients of an operator on `K^N ⊗ K^N`. -/
noncomputable def coeff₂ (c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K)))
    (p : (Fin N × Fin N) × (Fin N × Fin N)) : K :=
  tf (stdForm K N) (stdForm K N) (c (e p.1.1 ⊗ₜ e p.1.2)) (e p.2.1 ⊗ₜ e p.2.2)

/-- The elementary operator `e_a ⊗ e_b ↦ e_{a'} ⊗ e_{b'}`. -/
noncomputable def unit₂ (p : (Fin N × Fin N) × (Fin N × Fin N)) :
    Module.End K ((Fin N → K) ⊗[K] (Fin N → K)) :=
  (tf (stdForm K N) (stdForm K N) (e p.1.1 ⊗ₜ e p.1.2)).smulRight (e p.2.1 ⊗ₜ e p.2.2)

lemma sum_coeff_smul (c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) :
    c = ∑ p, coeff₂ c p • unit₂ p := by
  let b := (Pi.basisFun K (Fin N)).tensorProduct (Pi.basisFun K (Fin N))
  have hb (i) : b i = e i.1 ⊗ₜ e i.2 := Module.Basis.tensorProduct_apply _ _ _ _
  have hform (i j) : tf (stdForm K N) (stdForm K N) (b i) (b j) = if i = j then 1 else 0 := by
    rw [hb, hb, tmul_apply, stdForm_e, stdForm_e]
    simp only [Prod.ext_iff, ite_and, ite_mul, one_mul, zero_mul]
  refine b.ext fun i => ?_
  have h1 := b.sum_repr (c (b i))
  have h2 (j) : b.repr (c (b i)) j = coeff₂ c (i, j) := by
    rw [coeff₂, ← hb, ← hb, HasON.apply_eq b hform, Module.Basis.repr_self]
    simp only [Finsupp.single_apply, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq,
      Finset.mem_univ, if_true]
  have h3 (p : (Fin N × Fin N) × (Fin N × Fin N)) :
      unit₂ (K := K) p (b i) = if p.1 = i then b p.2 else 0 := by
    rw [unit₂, LinearMap.smulRight_apply, ← hb, ← hb, hform, ite_smul, one_smul, zero_smul]
  rw [LinearMap.sum_apply, Fintype.sum_prod_type, Finset.sum_eq_single i, ← h1]
  · exact Finset.sum_congr rfl fun j _ => by
      rw [LinearMap.smul_apply, h3, if_pos rfl, h2]
  · exact fun j _ hj => Finset.sum_eq_zero fun k _ => by
      rw [LinearMap.smul_apply, h3, if_neg hj, smul_zero]
  · exact fun h => absurd (Finset.mem_univ _) h

/-- A strand operator is a combination of fixed operators with the matrix coefficients of `c`. -/
lemma strand_eq_sum (c : Module.End K ((Fin N → K) ⊗[K] (Fin N → K))) (n i : ℕ) :
    strand c n i = ∑ p, coeff₂ c p • strand (unit₂ p) n i := by
  obtain ⟨φ, hφ⟩ := exists_strandHom (K := K) (V := Fin N → K) n i
  rw [← hφ]
  conv_lhs => rw [sum_coeff_smul c]
  rw [map_sum]
  exact Finset.sum_congr rfl fun p _ => by rw [map_smul, hφ]

end QOU.KohnoBCD.BMWTensor
