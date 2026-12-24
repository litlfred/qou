import CompactQuantumMetrics.OqSU2ConjugateStar
import Mathlib.Algebra.Polynomial.Sequence
import Mathlib.Analysis.Complex.Polynomial.Basic
import QOU.Transcendental.CompactQuantumMetrics.OqSU2PeterWeylL2
import QOU.Transcendental.MathlibExt.Kesten.Banica

/-!
# `SU_q(2)` is a coamenable compact quantum group

For real `q ≠ 0, ±1` (`GenericReal`) the algebra `O_q(SU(2))` over `ℂ`, with the conjugate-linear
star of `CompactQuantumMetrics.OqSU2ConjugateStar`, is a compact quantum group in the sense of
`MathlibExt.CompactQuantumGroup`: the irreducible corepresentations are the unitary spin matrices
`U^n`, `n = 0, 1, 2, …`, of size `n + 1` (`suq2`).

* `suq2_fusion`: `U^1 ⊗ U^a` contains `U^b` once if `|a - b| = 1` and not otherwise;
* `suq2_coamenable`: `SU_q(2)` is coamenable;
* `suq2_norm`: the fusion graph of `U^1` has norm `2`.

The multiplicities come from the characters. On the diagonal torus the character of `U^n` is
`∑_i z^{n-2i}`, a polynomial of degree `n` in `z + z⁻¹`, and these polynomials are linearly
independent.

-- Ref: [woronowicz1987]; [banica1998-quantum-subfactors] Corollary 6.2.
-/

set_option autoImplicit false

namespace MathlibExt.SUq2

open Finset TensorProduct Coalgebra Polynomial
open QOU.AlgebraicSubstrate QOU.AlgebraicSubstrate.OqSU2 QOU.AlgebraicSubstrate.OqSU2.SpinCorep
open QOU.FluidDynamics.HaarFieldInvarianceFull QOU.FluidDynamics.HaarCoproductInvariance

/-! ## Characters on the torus -/

section Torus

variable {R : Type*} [CommRing R]

/-- `∑_i x^i y^{n-i}`. -/
def torusSum (x y : R) (n : ℕ) : R := ∑ i ∈ range (n + 1), x ^ i * y ^ (n - i)

theorem torusSum_succ (x y : R) (n : ℕ) :
    torusSum x y (n + 1) = y * torusSum x y n + x ^ (n + 1) := by
  rw [torusSum, sum_range_succ, torusSum, mul_sum, Nat.sub_self, pow_zero, mul_one]
  congr 1
  refine sum_congr rfl fun i hi => ?_
  rw [Nat.sub_add_comm (Nat.lt_succ_iff.1 (mem_range.1 hi)), pow_succ]; ring

theorem torusSum_mul {x y : R} (h : x * y = 1) (n : ℕ) :
    (x + y) * torusSum x y (n + 1) = torusSum x y (n + 2) + torusSum x y n := by
  rw [torusSum_succ x y (n + 1), torusSum_succ x y n]
  linear_combination torusSum x y n * h

variable (R) in
/-- The polynomial `S_n` with `S_n(z + z⁻¹) = ∑_i z^{n-2i}`. -/
noncomputable def chebyS : ℕ → R[X]
  | 0 => 1
  | 1 => X
  | n + 2 => X * chebyS (n + 1) - chebyS n

theorem eval_chebyS {x y : R} (h : x * y = 1) (n : ℕ) :
    (chebyS R n).eval (x + y) = torusSum x y n := by
  induction n using Nat.twoStepInduction with
  | zero => simp [chebyS, torusSum]
  | one => simp [chebyS, torusSum, sum_range_succ, add_comm]
  | more n h0 h1 =>
    rw [chebyS, eval_sub, eval_mul, eval_X, h0, h1, torusSum_mul h]; ring

theorem chebyS_monic [Nontrivial R] (n : ℕ) :
    (chebyS R n).Monic ∧ (chebyS R n).degree = n := by
  induction n using Nat.twoStepInduction with
  | zero => exact ⟨monic_one, degree_one⟩
  | one => exact ⟨monic_X, degree_X⟩
  | more n h0 h1 =>
    have hm : (X * chebyS R (n + 1)).Monic := monic_X.mul h1.1
    have hd : (X * chebyS R (n + 1)).degree = ((n + 2 : ℕ) : WithBot ℕ) := by
      rw [h1.1.degree_mul, degree_X, h1.2, ← Nat.cast_one, ← Nat.cast_add]
      congr 1; omega
    have hlt : (chebyS R n).degree < (X * chebyS R (n + 1)).degree := by
      rw [h0.2, hd]; exact_mod_cast (by omega : n < n + 2)
    exact ⟨hm.sub_of_left hlt, (degree_sub_eq_left_of_degree_lt hlt).trans hd⟩

theorem X_mul_chebyS (a : ℕ) :
    X * chebyS R a = chebyS R (a + 1) + if a = 0 then 0 else chebyS R (a - 1) := by
  cases a with
  | zero => simp [chebyS]
  | succ a => simp [chebyS]

theorem chebyS_linearIndependent (K : Type*) [CommRing K] [IsDomain K] :
    LinearIndependent K (chebyS K) :=
  Sequence.linearIndependent ⟨chebyS K, fun n => (chebyS_monic n).2⟩

end Torus

theorem exists_add_inv (t : ℂ) : ∃ z : ℂˣ, (z : ℂ) + ((z⁻¹ : ℂˣ) : ℂ) = t := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq (t ^ 2 / 4 - 1) (n := 2) two_pos
  have h : (t / 2 + s) * (t / 2 - s) = 1 := by linear_combination -hs
  refine ⟨⟨t / 2 + s, t / 2 - s, h, by rw [mul_comm, h]⟩, ?_⟩
  change t / 2 + s + (t / 2 - s) = t
  ring

/-! ## The parameter and the square roots in `ℂ` -/

variable (Q : GenericReal)

/-- The parameter `q` in `ℂ`. -/
noncomputable def qC : ℂˣ := Units.map (Complex.ofRealHom : ℝ →* ℂ) Q.q

theorem qC_val : (qC Q : ℂ) = ((Q.q : ℝ) : ℂ) := rfl

theorem qC_inv : (((qC Q)⁻¹ : ℂˣ) : ℂ) = (((Q.q⁻¹ : ℝˣ) : ℝ) : ℂ) := rfl

theorem star_qC : star (qC Q : ℂ) = qC Q := Complex.conj_ofReal _

theorem generic_qC (n : ℕ) (hn : 0 < n) : IsUnit ((qC Q : ℂ) ^ n - 1) := by
  have := (Q.generic n hn).map (Complex.ofRealHom : ℝ →+* ℂ)
  rwa [map_sub, map_pow, map_one] at this

theorem norm_qC (n i : ℕ) : norm (qC Q) n i = ((norm Q.q n i : ℝ) : ℂ) := by
  simp only [SpinCorep.norm, step, jk, qC_val, qC_inv]
  push_cast
  rfl

theorem rowWeight_qC (n i : ℕ) : rowWeight (qC Q) n i = ((rowWeight Q.q n i : ℝ) : ℂ) := by
  simp only [rowWeight, qSqNum, Ring.inverse_eq_inv', qC_val]
  push_cast
  rfl

/-- `√m_i` in `ℂ`. -/
noncomputable def lenC (n i : ℕ) : ℂˣ := Units.map (Complex.ofRealHom : ℝ →* ℂ) (len Q n i)

theorem star_lenC (n i : ℕ) : star (lenC Q n i : ℂ) = lenC Q n i := Complex.conj_ofReal _

theorem lenC_sq (n i : ℕ) (hi : i ≤ n) :
    ((lenC Q n i * lenC Q n i : ℂˣ) : ℂ) = norm (qC Q) n i := by
  have h : ((len Q n i * len Q n i : ℝˣ) : ℝ) = norm Q.q n i := by
    rw [len, dif_pos hi, Units.val_mul, Units.val_mk0, Real.mul_self_sqrt (norm_pos Q.q hi).le]
  rw [norm_qC, ← h, lenC, ← map_mul]; rfl

/-! ## The compact quantum group -/

noncomputable instance : StarRing (OqSU2 ℂ (qC Q)) := starRing (qC Q) (star_qC Q)

noncomputable instance : Bialgebra ℂ (OqSU2 ℂ (qC Q)) := bialgebra (qC Q)

theorem star_def (x : OqSU2 ℂ (qC Q)) : star x = starC (qC Q) (star_qC Q) x := rfl

theorem comul_def (x : OqSU2 ℂ (qC Q)) : comul (R := ℂ) x = coprod (qC Q) x := rfl

instance : StarModule ℂ (OqSU2 ℂ (qC Q)) := ⟨starC_smul (qC Q) (star_qC Q)⟩

/-- The unitary spin matrix `U^n`. -/
noncomputable def spin (n : ℕ) : UnitaryCorep (OqSU2 ℂ (qC Q)) (Fin (n + 1)) where
  mat i j := unitaryCoeff (qC Q) (lenC Q) n i j
  comul_mat := (unitaryCoeff_isCorep (qC Q) (lenC Q) (generic_qC Q) n).coprod_eq
  star_mul_mat i j := by
    rw [← (unitaryCoeff_isCorep (qC Q) (lenC Q) (generic_qC Q) n).antipode_mul i j]
    refine sum_congr rfl fun k _ => ?_
    rw [star_def, starC_unitaryCoeff (qC Q) (star_qC Q) (lenC Q) (star_lenC Q) (generic_qC Q)
      (lenC_sq Q) (Nat.lt_succ_iff.1 k.2) (Nat.lt_succ_iff.1 i.2)]
  mat_mul_star i j := by
    rw [← (unitaryCoeff_isCorep (qC Q) (lenC Q) (generic_qC Q) n).mul_antipode i j]
    refine sum_congr rfl fun k _ => ?_
    rw [star_def, starC_unitaryCoeff (qC Q) (star_qC Q) (lenC Q) (star_lenC Q) (generic_qC Q)
      (lenC_sq Q) (Nat.lt_succ_iff.1 j.2) (Nat.lt_succ_iff.1 k.2)]

/-- The Peter–Weyl basis. -/
noncomputable def pwBasis : Module.Basis SpinIdx ℂ (OqSU2 ℂ (qC Q)) :=
  unitaryBasis (qC Q) (lenC Q) (generic_qC Q)

theorem pwBasis_apply (I : SpinIdx) : pwBasis Q I = (spin Q I.1).mat I.2.1 I.2.2 :=
  unitaryBasis_apply (qC Q) (lenC Q) (generic_qC Q) I

theorem haar_basis (I J : SpinIdx) :
    haarState (qC Q) (star (pwBasis Q I) * pwBasis Q J) =
      if I = J then ((rowWeight Q.q I.1 I.2.1 : ℝ) : ℂ) else 0 := by
  obtain ⟨n, l, b⟩ := I
  obtain ⟨m, a, k⟩ := J
  rw [pwBasis_apply, pwBasis_apply]
  change haarState (qC Q) (starC (qC Q) (star_qC Q) (unitaryCoeff (qC Q) (lenC Q) n l b) *
    unitaryCoeff (qC Q) (lenC Q) m a k) = _
  rw [starC_eq_compactStar _ _ _ (star_lenC Q),
    haarState_star_unitaryCoeff (qC Q) (lenC Q) (generic_qC Q) (lenC_sq Q), rowWeight_qC]
  refine if_congr ⟨?_, ?_⟩ rfl rfl
  · rintro ⟨rfl, h1, h2⟩
    rw [Fin.ext h1, Fin.ext h2]
  · intro h; cases h; exact ⟨rfl, rfl, rfl⟩

theorem spin_zero (i j : Fin 1) : (spin Q 0).mat i j = 1 := by
  obtain rfl : i = 0 := Subsingleton.elim _ _
  obtain rfl : j = 0 := Subsingleton.elim _ _
  change unitaryCoeff (qC Q) (lenC Q) 0 0 0 = 1
  have h : norm (qC Q) 0 0 = 1 := prod_range_zero _
  rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, spinCoeff, h, Ring.inverse_one, one_smul]
  exact pow_zero _

theorem one_eq : (1 : OqSU2 ℂ (qC Q)) = pwBasis Q ⟨0, 0, 0⟩ := by rw [pwBasis_apply, spin_zero]

theorem haar_star (x : OqSU2 ℂ (qC Q)) :
    haarState (qC Q) (star x) = star (haarState (qC Q) x) := by
  have hb : ∀ I, haarState (qC Q) (star (pwBasis Q I)) = star (haarState (qC Q) (pwBasis Q I)) := by
    intro I
    have h1 := haar_basis Q I ⟨0, 0, 0⟩
    have h2 := haar_basis Q ⟨0, 0, 0⟩ I
    rw [← one_eq, mul_one] at h1
    rw [← one_eq, star_one, one_mul] at h2
    rw [h1, h2]
    by_cases h : I = ⟨0, 0, 0⟩
    · subst h; simp
    · rw [if_neg h, if_neg (Ne.symm h), star_zero]
  conv_lhs => rw [← (pwBasis Q).linearCombination_repr x, Finsupp.linearCombination_apply]
  conv_rhs => rw [← (pwBasis Q).linearCombination_repr x, Finsupp.linearCombination_apply]
  simp only [Finsupp.sum, star_sum, map_sum, star_smul, map_smul, hb, smul_eq_mul, star_mul']

theorem haar_pos (x : OqSU2 ℂ (qC Q)) (hx : x ≠ 0) :
    0 < (haarState (qC Q) (star x * x)).re := by
  set c := (pwBasis Q).repr x with hc
  have hc0 : c ≠ 0 := fun h => hx ((pwBasis Q).repr.map_eq_zero_iff.1 h)
  have e : haarState (qC Q) (star x * x) =
      ((∑ I ∈ c.support, ‖c I‖ ^ 2 * rowWeight Q.q I.1 I.2.1 : ℝ) : ℂ) := by
    have hx' : x = ∑ I ∈ c.support, c I • pwBasis Q I :=
      ((pwBasis Q).linearCombination_repr x).symm
    conv_lhs => rw [hx']
    simp only [star_sum, star_smul, sum_mul_sum, smul_mul_smul_comm, map_sum, map_smul, haar_basis,
      smul_eq_mul, mul_ite, mul_zero, sum_ite_eq]
    push_cast
    refine sum_congr rfl fun I hI => ?_
    rw [if_pos hI, Complex.star_def, ← Complex.normSq_eq_conj_mul_self, Complex.normSq_eq_norm_sq]
    push_cast; rfl
  rw [e, Complex.ofReal_re]
  exact sum_pos (fun I hI => mul_pos (pow_pos (norm_pos_iff.2 (Finsupp.mem_support_iff.1 hI)) 2)
    (rowWeight_pos Q.q Q.generic _ _)) (Finsupp.support_nonempty_iff.2 hc0)

/-- **`SU_q(2)` as a compact quantum group**, for real `q ≠ 0, ±1`. -/
noncomputable def suq2 : CompactQuantumGroup.{0, 0, 0} (OqSU2 ℂ (qC Q)) where
  Irr := ℕ
  J n := Fin (n + 1)
  irr := spin Q
  basis := pwBasis Q
  basis_apply a i j := pwBasis_apply Q ⟨a, i, j⟩
  triv := 0
  triv_mat := spin_zero Q
  comul_star x ι s y z h := by
    rw [comul_def, star_def, coprod_starC, ← comul_def, h, map_sum]
    rfl
  haar := haarState (qC Q)
  haar_one := haarState_one (qC Q)
  haar_star := haar_star Q
  haar_pos := haar_pos Q
  haar_inv := haarState_leftConv (qC Q) (generic_qC Q)

/-! ## The fundamental corepresentation -/

theorem spin_one : (spin Q 1).mat 0 0 = α (qC Q) ∧ (spin Q 1).mat 1 1 = δ (qC Q) ∧
    ∃ u : ℂˣ, (spin Q 1).mat 0 1 = (u : ℂ) • β (qC Q) ∧
      (spin Q 1).mat 1 0 = ((u⁻¹ : ℂˣ) : ℂ) • γ (qC Q) := by
  obtain ⟨-, e00, e01, e10, e11⟩ := spinCoeff_one (qC Q)
  refine ⟨?_, ?_, lenC Q 1 0 * (lenC Q 1 1)⁻¹, ?_, ?_⟩
  · change unitaryCoeff (qC Q) (lenC Q) 1 0 0 = _
    rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, e00]
  · change unitaryCoeff (qC Q) (lenC Q) 1 1 1 = _
    rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, e11]
  · change unitaryCoeff (qC Q) (lenC Q) 1 0 1 = _
    rw [unitaryCoeff, e01]
  · change unitaryCoeff (qC Q) (lenC Q) 1 1 0 = _
    rw [unitaryCoeff, e10, mul_inv_rev, inv_inv]

theorem generates : CompactQuantumGroup.Generates (spin Q 1) := by
  obtain ⟨h0, h1, u, h2, h3⟩ := spin_one Q
  set S := StarAlgebra.adjoin ℂ {x | ∃ i j, x = (spin Q 1).mat i j} with hS
  have hm : ∀ i j, (spin Q 1).mat i j ∈ S := fun i j =>
    StarAlgebra.subset_adjoin ℂ _ ⟨i, j, rfl⟩
  have hb : β (qC Q) ∈ S := by
    have h := S.smul_mem (hm 0 1) ((u⁻¹ : ℂˣ) : ℂ)
    rwa [h2, smul_smul, Units.inv_mul, one_smul] at h
  have hg : γ (qC Q) ∈ S := by
    have h := S.smul_mem (hm 1 0) (u : ℂ)
    rwa [h3, smul_smul, Units.mul_inv, one_smul] at h
  refine eq_top_iff.2 fun x _ => ?_
  exact mem_of_gens (q := qC Q) S.toSubalgebra (h0 ▸ hm 0 0) hb hg (h1 ▸ hm 1 1) x

theorem star_character : star (spin Q 1).character = (spin Q 1).character := by
  obtain ⟨h0, h1, -⟩ := spin_one Q
  have h : (spin Q 1).character = α (qC Q) + δ (qC Q) := by
    rw [Corep.character]
    refine (Fin.sum_univ_two _).trans ?_
    rw [h0, h1]
  rw [h, star_add, star_def, star_def, starC, starC, conj_alpha, conj_delta, compactStar_alpha,
    compactStar_delta, add_comm]

/-! ## Fusion with the fundamental corepresentation -/

/-- The character of `U^n` at the point `z` of the diagonal torus. -/
theorem diagChar_character (z : ℂˣ) (n : ℕ) :
    diagCharAlgHom (qC Q) z (spin Q n).character = torusSum ((z⁻¹ : ℂˣ) : ℂ) z n := by
  have h : ∀ x, diagCharAlgHom (qC Q) z x = counit (qC Q) (torusScaleAlgHom (qC Q) z 1 x) := by
    intro x
    have : diagCharAlgHom (qC Q) z = (counit (qC Q)).comp (torusScaleAlgHom (qC Q) z 1) := by
      apply OqSU2.algHom_ext <;> simp [torusScaleAlgHom, diagCharAlgHom, OqSU2.counit]
    rw [this]; rfl
  rw [Corep.character, map_sum, torusSum, ← Fin.sum_univ_eq_sum_range
    (fun i => ((z⁻¹ : ℂˣ) : ℂ) ^ i * (z : ℂ) ^ (n - i))]
  refine sum_congr rfl fun i _ => ?_
  change diagCharAlgHom (qC Q) z (unitaryCoeff (qC Q) (lenC Q) n i i) = _
  rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, h, torus_spinCoeff, map_smul,
    counit_spinCoeff (qC Q) (generic_qC Q), if_pos rfl, smul_eq_mul, mul_one, wt, ← Units.val_pow_eq_pow_val,
    ← Units.val_pow_eq_pow_val, ← Units.val_mul]
  congr 1
  have hz : z ^ n = z ^ (i : ℕ) * z ^ (n - i) := by
    rw [← pow_add, Nat.add_sub_cancel' (Nat.lt_succ_iff.1 i.2)]
  rw [hz, one_mul, inv_one, one_mul, mul_right_comm (z ^ (i : ℕ)), ← mul_pow, mul_inv_cancel,
    one_pow, one_mul, mul_comm]

/-- The multiplicities of `U^1 ⊗ U^a`: the graph of the half-line. -/
theorem suq2_fusion (a b : ℕ) :
    (((suq2 Q).fusionGraph (u := spin Q 1) (star_character Q)).N a) b =
      if a = b + 1 ∨ b = a + 1 then 1 else 0 := by
  set m : ℕ →₀ ℝ := ((suq2 Q).fusionGraph (u := spin Q 1) (star_character Q)).N a with hm
  have hc : (spin Q 1).character * (spin Q a).character = (suq2 Q).comb m := by
    rw [← Corep.character_tensor]; exact (suq2 Q).character_eq _
  let c : ℕ →₀ ℂ := m.mapRange (fun t : ℝ => (t : ℂ)) Complex.ofReal_zero
  let e : ℕ →₀ ℂ := Finsupp.single (a + 1) 1 + if a = 0 then 0 else Finsupp.single (a - 1) 1
  have key : Finsupp.linearCombination ℂ (chebyS ℂ) c = Finsupp.linearCombination ℂ (chebyS ℂ) e := by
    have he : Finsupp.linearCombination ℂ (chebyS ℂ) e = X * chebyS ℂ a := by
      rw [X_mul_chebyS, map_add, Finsupp.linearCombination_single, one_smul]
      split_ifs <;> simp
    rw [he]
    refine Polynomial.funext fun t => ?_
    obtain ⟨z, hz⟩ := exists_add_inv t
    have hz' : ((z⁻¹ : ℂˣ) : ℂ) + (z : ℂ) = t := by rw [add_comm, hz]
    have h1 := congrArg (diagCharAlgHom (qC Q) z) hc
    rw [map_mul, diagChar_character, diagChar_character, CompactQuantumGroup.comb_apply,
      Finsupp.sum, map_sum] at h1
    have h2 : ∀ n, torusSum ((z⁻¹ : ℂˣ) : ℂ) z n = (chebyS ℂ n).eval t := fun n => by
      rw [← hz', eval_chebyS (Units.inv_mul z)]
    have h3 : ∀ n, diagCharAlgHom (qC Q) z ((suq2 Q).chi n) = (chebyS ℂ n).eval t := fun n =>
      (diagChar_character Q z n).trans (h2 n)
    simp only [map_smul, h3, h2, smul_eq_mul] at h1
    rw [eval_mul, eval_X, Finsupp.linearCombination_apply,
      show c.sum (fun i t => t • chebyS ℂ i) = m.sum fun i t => (t : ℂ) • chebyS ℂ i from
        Finsupp.sum_mapRange_index (fun _ => zero_smul _ _), Finsupp.sum, eval_finset_sum]
    simp only [eval_smul, smul_eq_mul]
    refine h1.symm.trans ?_
    simp [chebyS]
  have hce : c = e := (chebyS_linearIndependent ℂ) key
  have hb : ((m b : ℝ) : ℂ) = e b := by rw [← hce]; rfl
  have h : e b = if a = b + 1 ∨ b = a + 1 then 1 else 0 := by
    simp only [e, Finsupp.add_apply, Finsupp.single_apply]
    rcases Nat.eq_zero_or_pos a with ha | ha
    · subst ha
      simp only [if_true, Finsupp.zero_apply, add_zero]
      exact if_congr (by omega) rfl rfl
    · rw [if_neg ha.ne', Finsupp.single_apply]
      by_cases h1 : a + 1 = b
      · rw [if_pos h1, if_neg (by omega), if_pos (by omega), add_zero]
      · rw [if_neg h1, zero_add]
        exact if_congr (by omega) rfl rfl
  rw [h] at hb
  split_ifs at hb ⊢ <;> exact_mod_cast hb

/-- **`SU_q(2)` is coamenable**, for every real `q ≠ 0, ±1`. -/
theorem suq2_coamenable : (suq2 Q).Coamenable :=
  (suq2 Q).coamenable_of_halfLine (generates Q) (star_character Q) (Fintype.card_fin 2)
    (Equiv.refl ℕ) (suq2_fusion Q)

/-- The fusion graph of the fundamental corepresentation has norm `2`, its dimension. -/
theorem suq2_norm (𝕜 : Type*) [RCLike 𝕜] :
    ‖((suq2 Q).fusionGraph (u := spin Q 1) (star_character Q)).l2op 𝕜‖ = 2 := by
  rw [(suq2 Q).norm_of_coamenable 𝕜 (star_character Q) (suq2_coamenable Q)]
  simp

end MathlibExt.SUq2
