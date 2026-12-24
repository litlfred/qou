import CompactQuantumMetrics.OqSU2ConjugateStar
import MathlibExt.CompactQuantum.Coamenable
import Mathlib.Algebra.Polynomial.Roots
import Mathlib.Algebra.Polynomial.Sequence

/-!
# `SU_q(2)` as a Haar algebra over a commutative ring

Let `R` be a commutative ring with an involution, `q` a unit with `star q = q` such that `q^n - 1` is a unit for `n > 0`, and let
`len n i` be units, fixed by the involution, with `(len n i)² = norm q n i`. Then `O_q(SU(2))` over `R` with the conjugate-linear star
of `OqSU2ConjugateStar` is a `HaarAlgebra` (`haarAlgebra`): the irreducible corepresentations are the unitary spin matrices `U^n`,
`n = 0, 1, 2, …`, of size `n + 1`.

* `character_mul`: `χ(U^1) χ(U^a) = χ(U^{a+1}) + χ(U^{a-1})`, over a domain;
* `positive`: if `R` is an algebra over an ordered commutative ring `K` with a real part and `q` is in `K`, the Haar functional is
  positive;
* `fusion`: the fusion graph of `U^1` is the half-line;
* `coamenable`: over an archimedean ordered field `K`, `SU_q(2)` is coamenable.

The character of `U^n` at the point `z` of the diagonal torus is `∑_i z^{n-2i}`, a polynomial of degree `n` in `z + z⁻¹`. The points
`z = q^k` give infinitely many values of `z + z⁻¹`, so no root of a quadratic equation is needed.

-- Ref: [woronowicz1987]; [banica1998-quantum-subfactors] Corollary 6.2.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.AlgebraicSubstrate.OqSU2.CompactQuantumGroup

open Finset TensorProduct Coalgebra Polynomial MathlibExt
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

/-! ## The Haar algebra -/

/-- The parameters: a generic unit `q` and the lengths of the weight vectors, all fixed by the involution. -/
structure Param (R : Type*) [CommRing R] [StarRing R] where
  /-- The parameter `q`. -/
  q : Rˣ
  star_q : star (q : R) = q
  generic : ∀ n : ℕ, 0 < n → IsUnit ((q : R) ^ n - 1)
  /-- The length of the weight vector `i` in the representation of dimension `n + 1`. -/
  len : ℕ → ℕ → Rˣ
  star_len : ∀ n i, star (len n i : R) = len n i
  len_sq : ∀ n i, i ≤ n → ((len n i * len n i : Rˣ) : R) = norm q n i

variable {R : Type*} [CommRing R] [StarRing R] (P : Param R)

noncomputable instance : StarRing (OqSU2 R P.q) := starRing P.q P.star_q

noncomputable instance : Bialgebra R (OqSU2 R P.q) := bialgebra P.q

theorem star_def (x : OqSU2 R P.q) : star x = starC P.q P.star_q x := rfl

theorem comul_def (x : OqSU2 R P.q) : comul (R := R) x = coprod P.q x := rfl

instance : StarModule R (OqSU2 R P.q) := ⟨starC_smul P.q P.star_q⟩

/-- The unitary spin matrix `U^n`. -/
noncomputable def spin (n : ℕ) : UnitaryCorep R (OqSU2 R P.q) (Fin (n + 1)) where
  mat i j := unitaryCoeff P.q P.len n i j
  comul_mat := (unitaryCoeff_isCorep P.q P.len P.generic n).coprod_eq
  star_mul_mat i j := by
    rw [← (unitaryCoeff_isCorep P.q P.len P.generic n).antipode_mul i j]
    refine sum_congr rfl fun k _ => ?_
    rw [star_def, starC_unitaryCoeff P.q P.star_q P.len (P.star_len) P.generic
      P.len_sq (Nat.lt_succ_iff.1 k.2) (Nat.lt_succ_iff.1 i.2)]
  mat_mul_star i j := by
    rw [← (unitaryCoeff_isCorep P.q P.len P.generic n).mul_antipode i j]
    refine sum_congr rfl fun k _ => ?_
    rw [star_def, starC_unitaryCoeff P.q P.star_q P.len (P.star_len) P.generic
      P.len_sq (Nat.lt_succ_iff.1 j.2) (Nat.lt_succ_iff.1 k.2)]

/-- The Peter–Weyl basis. -/
noncomputable def pwBasis : Module.Basis SpinIdx R (OqSU2 R P.q) :=
  unitaryBasis P.q P.len P.generic

theorem pwBasis_apply (I : SpinIdx) : pwBasis P I = (spin P I.1).mat I.2.1 I.2.2 :=
  unitaryBasis_apply P.q P.len P.generic I

theorem haar_basis (I J : SpinIdx) :
    haarState P.q (star (pwBasis P I) * pwBasis P J) =
      if I = J then rowWeight P.q I.1 I.2.1 else 0 := by
  obtain ⟨n, l, b⟩ := I
  obtain ⟨m, a, k⟩ := J
  rw [pwBasis_apply, pwBasis_apply]
  change haarState P.q (starC P.q P.star_q (unitaryCoeff P.q P.len n l b) *
    unitaryCoeff P.q P.len m a k) = _
  rw [starC_eq_compactStar _ _ _ (P.star_len),
    haarState_star_unitaryCoeff P.q P.len P.generic P.len_sq]
  refine if_congr ⟨?_, ?_⟩ rfl rfl
  · rintro ⟨rfl, h1, h2⟩
    rw [Fin.ext h1, Fin.ext h2]
  · intro h; cases h; exact ⟨rfl, rfl, rfl⟩

theorem spin_zero (i j : Fin 1) : (spin P 0).mat i j = 1 := by
  obtain rfl : i = 0 := Subsingleton.elim _ _
  obtain rfl : j = 0 := Subsingleton.elim _ _
  change unitaryCoeff P.q P.len 0 0 0 = 1
  have h : norm P.q 0 0 = 1 := prod_range_zero _
  rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, spinCoeff, h, Ring.inverse_one, one_smul]
  exact pow_zero _

theorem one_eq : (1 : OqSU2 R P.q) = pwBasis P ⟨0, 0, 0⟩ := by rw [pwBasis_apply, spin_zero]

theorem haar_star (x : OqSU2 R P.q) :
    haarState P.q (star x) = star (haarState P.q x) := by
  have hb : ∀ I, haarState P.q (star (pwBasis P I)) = star (haarState P.q (pwBasis P I)) := by
    intro I
    have h1 := haar_basis P I ⟨0, 0, 0⟩
    have h2 := haar_basis P ⟨0, 0, 0⟩ I
    rw [← one_eq, mul_one] at h1
    rw [← one_eq, star_one, one_mul] at h2
    rw [h1, h2]
    by_cases h : I = ⟨0, 0, 0⟩
    · subst h
      rw [if_pos rfl, rowWeight]
      simp [qSqNum]
    · rw [if_neg h, if_neg (Ne.symm h), star_zero]
  conv_lhs => rw [← (pwBasis P).linearCombination_repr x, Finsupp.linearCombination_apply]
  conv_rhs => rw [← (pwBasis P).linearCombination_repr x, Finsupp.linearCombination_apply]
  simp only [Finsupp.sum, star_sum, map_sum, star_smul, map_smul, hb, smul_eq_mul, star_mul']

/-- **`SU_q(2)` as a Haar algebra** over a commutative ring. -/
noncomputable def haarAlgebra : HaarAlgebra.{_, 0, 0} R (OqSU2 R P.q) where
  Irr := ℕ
  J n := Fin (n + 1)
  irr := spin P
  basis := pwBasis P
  basis_apply a i j := pwBasis_apply P ⟨a, i, j⟩
  triv := 0
  triv_mat := spin_zero P
  comul_star x ι s y z h := by
    rw [comul_def, star_def, coprod_starC, ← comul_def, h, map_sum]
    rfl
  haar := haarState P.q
  haar_one := haarState_one P.q
  haar_star := haar_star P
  haar_inv := haarState_leftConv P.q P.generic

/-! ## The fundamental corepresentation -/

theorem spin_one : (spin P 1).mat 0 0 = α P.q ∧ (spin P 1).mat 1 1 = δ P.q ∧
    ∃ u : Rˣ, (spin P 1).mat 0 1 = (u : R) • β P.q ∧
      (spin P 1).mat 1 0 = ((u⁻¹ : Rˣ) : R) • γ P.q := by
  obtain ⟨-, e00, e01, e10, e11⟩ := spinCoeff_one P.q
  refine ⟨?_, ?_, P.len 1 0 * (P.len 1 1)⁻¹, ?_, ?_⟩
  · change unitaryCoeff P.q P.len 1 0 0 = _
    rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, e00]
  · change unitaryCoeff P.q P.len 1 1 1 = _
    rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, e11]
  · change unitaryCoeff P.q P.len 1 0 1 = _
    rw [unitaryCoeff, e01]
  · change unitaryCoeff P.q P.len 1 1 0 = _
    rw [unitaryCoeff, e10, mul_inv_rev, inv_inv]

theorem generates : PositiveHaarAlgebra.Generates (spin P 1) := by
  obtain ⟨h0, h1, u, h2, h3⟩ := spin_one P
  set S := StarAlgebra.adjoin R {x | ∃ i j, x = (spin P 1).mat i j} with hS
  have hm : ∀ i j, (spin P 1).mat i j ∈ S := fun i j =>
    StarAlgebra.subset_adjoin R _ ⟨i, j, rfl⟩
  have hb : β P.q ∈ S := by
    have h := S.smul_mem (hm 0 1) ((u⁻¹ : Rˣ) : R)
    rwa [h2, smul_smul, Units.inv_mul, one_smul] at h
  have hg : γ P.q ∈ S := by
    have h := S.smul_mem (hm 1 0) (u : R)
    rwa [h3, smul_smul, Units.mul_inv, one_smul] at h
  refine eq_top_iff.2 fun x _ => ?_
  exact mem_of_gens (q := P.q) S.toSubalgebra (h0 ▸ hm 0 0) hb hg (h1 ▸ hm 1 1) x

theorem star_character : star (spin P 1).character = (spin P 1).character := by
  obtain ⟨h0, h1, -⟩ := spin_one P
  have h : (spin P 1).character = α P.q + δ P.q := by
    rw [Corep.character]
    refine (Fin.sum_univ_two _).trans ?_
    rw [h0, h1]
  rw [h, star_add, star_def, star_def, starC, starC, conj_alpha, conj_delta, compactStar_alpha,
    compactStar_delta, add_comm]

/-! ## Fusion with the fundamental corepresentation -/

/-- The character of `U^n` at the point `z` of the diagonal torus. -/
theorem diagChar_character (z : Rˣ) (n : ℕ) :
    diagCharAlgHom P.q z (spin P n).character = torusSum ((z⁻¹ : Rˣ) : R) z n := by
  have h : ∀ x, diagCharAlgHom P.q z x = counit P.q (torusScaleAlgHom P.q z 1 x) := by
    intro x
    have : diagCharAlgHom P.q z = (counit P.q).comp (torusScaleAlgHom P.q z 1) := by
      apply OqSU2.algHom_ext <;> simp [torusScaleAlgHom, diagCharAlgHom, OqSU2.counit]
    rw [this]; rfl
  rw [Corep.character, map_sum, torusSum, ← Fin.sum_univ_eq_sum_range
    (fun i => ((z⁻¹ : Rˣ) : R) ^ i * (z : R) ^ (n - i))]
  refine sum_congr rfl fun i _ => ?_
  change diagCharAlgHom P.q z (unitaryCoeff P.q P.len n i i) = _
  rw [unitaryCoeff, mul_inv_cancel, Units.val_one, one_smul, h, torus_spinCoeff, map_smul,
    counit_spinCoeff P.q P.generic, if_pos rfl, smul_eq_mul, mul_one, wt, ← Units.val_pow_eq_pow_val,
    ← Units.val_pow_eq_pow_val, ← Units.val_mul]
  congr 1
  have hz : z ^ n = z ^ (i : ℕ) * z ^ (n - i) := by
    rw [← pow_add, Nat.add_sub_cancel' (Nat.lt_succ_iff.1 i.2)]
  rw [hz, one_mul, inv_one, one_mul, mul_right_comm (z ^ (i : ℕ)), ← mul_pow, mul_inv_cancel,
    one_pow, one_mul, mul_comm]

/-- The values `q^k + q^{-k}` are infinitely many. -/
theorem infinite_range [IsDomain R] : (Set.range fun k : ℕ => (((P.q ^ k)⁻¹ : Rˣ) : R) + ((P.q ^ k : Rˣ) : R)).Infinite := by
  have hne : ∀ n : ℕ, 0 < n → (P.q : R) ^ n ≠ 1 := fun n hn h => (P.generic n hn).ne_zero (by rw [h, sub_self])
  refine Set.infinite_range_of_injective fun j k h => ?_
  wlog hjk : j < k generalizing j k
  · rcases eq_or_lt_of_le (not_lt.1 hjk) with h1 | h1
    · exact h1.symm
    · exact (this k j h.symm h1).symm
  exfalso
  obtain ⟨m, rfl⟩ := Nat.exists_eq_add_of_lt hjk
  set x := ((P.q ^ j : Rˣ) : R)
  set x' := (((P.q ^ j)⁻¹ : Rˣ) : R)
  set y := ((P.q ^ (j + m + 1) : Rˣ) : R)
  set y' := (((P.q ^ (j + m + 1))⁻¹ : Rˣ) : R)
  have hx : x' * x = 1 := Units.inv_mul _
  have hy : y' * y = 1 := Units.inv_mul _
  have h1 : (y - x) * (x * y - 1) = 0 := by linear_combination -(x * y) * h + y * hx - x * hy
  have e : y = x * (P.q : R) ^ (m + 1) := by simp only [x, y, Units.val_pow_eq_pow_val]; ring
  rcases mul_eq_zero.1 h1 with h2 | h2
  · refine hne (m + 1) m.succ_pos ((P.q ^ j).isUnit.mul_left_cancel ?_)
    rw [mul_one]
    exact (e.symm.trans (sub_eq_zero.1 h2))
  · refine hne (j + (j + m + 1)) (by omega) ?_
    have := sub_eq_zero.1 h2
    simpa only [x, y, Units.val_pow_eq_pow_val, ← pow_add] using this

theorem torusSum_one (x y : R) : torusSum x y 1 = x + y := by simp [torusSum, sum_range_succ, add_comm]

/-- A combination of characters on the torus is the combination of the polynomials `S_n`. -/
theorem diagChar_comb (z : Rˣ) (c : ℕ →₀ R) : diagCharAlgHom P.q z ((haarAlgebra P).comb c) =
    (Finsupp.linearCombination R (chebyS R) c).eval (((z⁻¹ : Rˣ) : R) + (z : R)) := by
  rw [HaarAlgebra.comb, Finsupp.linearCombination_apply, Finsupp.linearCombination_apply, Finsupp.sum, map_sum, Finsupp.sum,
    eval_finset_sum]
  refine sum_congr rfl fun n _ => ?_
  rw [map_smul, eval_smul, eval_chebyS (Units.inv_mul _)]
  exact congrArg _ (diagChar_character P z n)

/-- **Fusion with the fundamental corepresentation**: `U^b` is in `U^1 ⊗ U^a` once if `|a - b| = 1`, and not otherwise. -/
theorem mult_eq [IsDomain R] (a b : ℕ) :
    (haarAlgebra P).mult ((spin P 1).tensor (spin P a).toCorep) b = if a = b + 1 ∨ b = a + 1 then 1 else 0 := by
  let e : ℕ →₀ R := Finsupp.single (a + 1) 1 + if a = 0 then 0 else Finsupp.single (a - 1) 1
  have hce : (haarAlgebra P).multF ((spin P 1).tensor (spin P a).toCorep) = e := by
    refine chebyS_linearIndependent R (Polynomial.eq_of_infinite_eval_eq _ _ ((infinite_range P).mono ?_))
    rintro _ ⟨k, rfl⟩
    have he : Finsupp.linearCombination R (chebyS R) e = X * chebyS R a := by
      rw [X_mul_chebyS, map_add, Finsupp.linearCombination_single, one_smul]
      split_ifs <;> simp
    have h1 := congrArg (diagCharAlgHom P.q (P.q ^ k)) ((haarAlgebra P).character_eq ((spin P 1).tensor (spin P a).toCorep))
    rw [Corep.character_tensor, map_mul, diagChar_character, diagChar_character, diagChar_comb] at h1
    change eval _ _ = eval _ _
    rw [he, eval_mul, eval_X, ← h1, eval_chebyS (Units.inv_mul _), torusSum_one]
  have h : ∀ b : ℕ, e b = if a = b + 1 ∨ b = a + 1 then 1 else 0 := fun b => by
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
  change (haarAlgebra P).multF _ b = _
  rw [hce]
  exact h b

/-! ## Positivity -/

section Positive

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K] [Algebra K R] [RealPart K R]

theorem rowWeight_map {q : Kˣ} (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (h : (P.q : R) = algebraMap K R q) (n i : ℕ) :
    rowWeight P.q n i = algebraMap K R (rowWeight q n i) := by
  have e : qSqNum P.q n = algebraMap K R (qSqNum q n) := by simp [qSqNum, h]
  rw [rowWeight, rowWeight, map_mul, map_pow, h, e]
  congr 1
  obtain ⟨u, hu⟩ := qSqNum_isUnit_of_not_root q hq n
  rw [← hu, Ring.inverse_unit]
  exact Ring.inverse_unit (Units.map (algebraMap K R : K →* R) u)

/-- **The Haar functional of `SU_q(2)` is positive**, if `q` is in the ordered ring `K`. -/
theorem haar_pos {q : Kˣ} (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (h : (P.q : R) = algebraMap K R q)
    (hR : ∀ z : R, z ≠ 0 → 0 < RealPart.normSq K z) (x : OqSU2 R P.q) (hx : x ≠ 0) :
    0 < RealPart.re (K := K) (haarState P.q (star x * x)) := by
  set c := (pwBasis P).repr x with hc
  have hc0 : c ≠ 0 := fun h => hx ((pwBasis P).repr.map_eq_zero_iff.1 h)
  have e : haarState P.q (star x * x) =
      algebraMap K R (∑ I ∈ c.support, RealPart.normSq K (c I) * rowWeight q I.1 I.2.1) := by
    have hx' : x = ∑ I ∈ c.support, c I • pwBasis P I :=
      ((pwBasis P).linearCombination_repr x).symm
    conv_lhs => rw [hx']
    simp only [star_sum, star_smul, sum_mul_sum, smul_mul_smul_comm, map_sum, map_smul, haar_basis,
      smul_eq_mul, mul_ite, mul_zero, sum_ite_eq]
    refine sum_congr rfl fun I hI => ?_
    rw [if_pos hI, map_mul, RealPart.algebraMap_normSq, rowWeight_map P hq h]
  rw [e, RealPart.re_algebraMap]
  exact sum_pos (fun I hI => mul_pos (hR _ (Finsupp.mem_support_iff.1 hI)) (rowWeight_pos q hq _ _))
    (Finsupp.support_nonempty_iff.2 hc0)

/-- **`SU_q(2)` as a positive Haar algebra.** -/
noncomputable def positive {q : Kˣ} (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (h : (P.q : R) = algebraMap K R q)
    (hR : ∀ z : R, z ≠ 0 → 0 < RealPart.normSq K z) : PositiveHaarAlgebra.{_, 0, 0} K R (OqSU2 R P.q) where
  toHaarAlgebra := haarAlgebra P
  haar_pos := haar_pos P hq h hR

variable [IsDomain R] {q : Kˣ} (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (h : (P.q : R) = algebraMap K R q)
    (hR : ∀ z : R, z ≠ 0 → 0 < RealPart.normSq K z)

/-- **The fusion graph of `U^1` is the half-line.** -/
theorem fusion (a b : ℕ) :
    (((positive P hq h hR).fusionGraph (u := spin P 1) (star_character P)).N a) b = if a = b + 1 ∨ b = a + 1 then 1 else 0 := by
  apply PositiveHaarAlgebra.injective_algebraMap K R
  refine ((positive P hq h hR).algebraMap_multK _ _).trans ((mult_eq P a b).trans ?_)
  split_ifs <;> simp

end Positive

/-- **`SU_q(2)` is coamenable**, over every archimedean ordered field `K`. -/
theorem coamenable {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [Archimedean K] [Algebra K R] [RealPart K R] [IsDomain R]
    {q : Kˣ} (hq : ∀ n : ℕ, 0 < n → IsUnit ((q : K) ^ n - 1)) (h : (P.q : R) = algebraMap K R q)
    (hR : ∀ z : R, z ≠ 0 → 0 < RealPart.normSq K z) : (positive P hq h hR).Coamenable :=
  (positive P hq h hR).coamenable_of_halfLine (generates P) (star_character P) (Fintype.card_fin 2)
    (Equiv.refl ℕ) (fusion P hq h hR)

end QOU.AlgebraicSubstrate.OqSU2.CompactQuantumGroup
