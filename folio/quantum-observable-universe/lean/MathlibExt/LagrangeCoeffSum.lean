import Mathlib.LinearAlgebra.Lagrange
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Mathlib.LagrangeCoeffSum — coefficient extraction as a sum over interpolation nodes

Two facts about Lagrange interpolation that Mathlib states only implicitly.

| | |
|---|---|
| `coeff_lagrangeBasis` | the top coefficient of `Lagrange.basis s v i` is `∏_{j ≠ i} (v i − v j)⁻¹` |
| `sum_eval_div_prod_eq_coeff` | for `deg f < |s|`, `∑_i f(v i) / ∏_{j≠i}(v i − v j) = f.coeff (|s| − 1)` |
| `sum_prod_qratio` | `∑_i ∏_{j≠i} (Q·v i − v j)/(v i − v j) = 1 + Q + ⋯ + Q^{|s|−1}` |
| `sum_eq_bracket_mul_of_qratio_scaling` | the same, packaged as the branching identity |
| `sum_prod_qratio_weighted` | the same sum weighted by `Q·v_i/(Q·v_i − v_b)`, which sums to `Q^{|s|}/(Q−1)` |

The second is the algebraic form of "the sum of the residues of `f/∏(X − v j)` over its poles reads
off the top coefficient of `f`".  It is the workhorse: with a well-chosen `f` it turns a sum of
products over nodes into a single coefficient.

## Base ring (§7c)

The `RingForm` section works over any commutative ring with unit node differences
(`sum_eval_mul_inverse_prod_eq_coeff`, `sum_prod_qratio_weighted_ring`); the field statements use
Mathlib's `Lagrange` API.  No ordering, no `ℝ`.

LaTeX label: `lem:lagrange-coeff-sum`
-/

namespace LagrangeCoeffSum

open Polynomial Finset

/-! ## Over a commutative ring, with unit node differences

Mathlib's `Lagrange` API wants a field, but the interpolation argument only ever divides by node
differences `v i − v j`.  With those differences units, everything below holds over any
commutative ring, with `Ring.inverse` for the divisions.  Over a field the hypotheses are exactly
injectivity on the nodes. -/

section RingForm

variable {R : Type*} [CommRing R] {ι : Type*} [DecidableEq ι]

/-- **Few roots, ring form.**  A polynomial of degree `< |s|` that vanishes at nodes whose pairwise
differences are units is zero. -/
theorem eq_zero_of_eval_eq_zero_of_isUnit_sub {s : Finset ι} {v : ι → R}
    (hv : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (v i - v j)) {f : R[X]}
    (hdeg : f.degree < s.card) (hroot : ∀ i ∈ s, eval (v i) f = 0) : f = 0 := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  induction s using Finset.induction_on generalizing f with
  | empty =>
    rw [Finset.card_empty, Nat.cast_zero] at hdeg
    exact Polynomial.degree_eq_bot.mp (Nat.WithBot.lt_zero_iff.mp hdeg)
  | insert a s ha ih =>
    have hra : f.IsRoot (v a) := hroot a (Finset.mem_insert_self a s)
    obtain ⟨g, rfl⟩ := Polynomial.dvd_iff_isRoot.mpr hra
    have hg : g = 0 := by
      refine ih (fun i hi j hj hij => hv i (Finset.mem_insert_of_mem hi) j
        (Finset.mem_insert_of_mem hj) hij) ?_ ?_
      · rw [Finset.card_insert_of_notMem ha] at hdeg
        rw [mul_comm, (monic_X_sub_C (v a)).degree_mul, degree_X_sub_C] at hdeg
        rcases eq_or_ne g 0 with hg0 | hg0
        · rw [hg0, degree_zero]; exact WithBot.bot_lt_coe _
        · rw [degree_eq_natDegree hg0] at hdeg ⊢
          have : (g.natDegree + 1 : ℕ) < s.card + 1 := by exact_mod_cast hdeg
          exact_mod_cast (by omega : g.natDegree < s.card)
      · intro i hi
        have h := hroot i (Finset.mem_insert_of_mem hi)
        rw [eval_mul, eval_sub, eval_X, eval_C] at h
        have hu := hv i (Finset.mem_insert_of_mem hi) a (Finset.mem_insert_self a s)
          (by rintro rfl; exact ha hi)
        exact hu.mul_right_eq_zero.mp h
    rw [hg, mul_zero]

/-- **Coefficient extraction as a node sum, ring form.**  For `deg f < |s|` and unit node
differences, `∑_i f(v i) · (∏_{j≠i}(v i − v j))⁻¹ = f.coeff (|s| − 1)`. -/
theorem sum_eval_mul_inverse_prod_eq_coeff {s : Finset ι} {v : ι → R}
    (hv : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (v i - v j)) {f : R[X]}
    (hdeg : f.degree < s.card) :
    ∑ i ∈ s, eval (v i) f * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
      = f.coeff (s.card - 1) := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  set c : ι → R := fun i => eval (v i) f * Ring.inverse (∏ j ∈ s.erase i, (v i - v j)) with hc
  set B : ι → R[X] := fun i => ∏ j ∈ s.erase i, (X - C (v j)) with hB
  set P : R[X] := ∑ i ∈ s, C (c i) * B i with hP
  have hBm : ∀ i, (B i).Monic := fun i => monic_prod_of_monic _ _ fun j _ => monic_X_sub_C _
  have hBdeg : ∀ i ∈ s, (B i).natDegree = s.card - 1 := by
    intro i hi
    rw [hB, natDegree_prod_of_monic _ _ fun j _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, Finset.sum_const, smul_eq_mul, mul_one,
      Finset.card_erase_of_mem hi]
  have hDu : ∀ i ∈ s, IsUnit (∏ j ∈ s.erase i, (v i - v j)) := fun i hi =>
    IsUnit.prod_iff.mpr fun j hj =>
      hv i hi j (Finset.mem_of_mem_erase hj) (Finset.ne_of_mem_erase hj).symm
  have hPeval : ∀ k ∈ s, eval (v k) P = eval (v k) f := by
    intro k hk
    rw [hP, eval_finset_sum, ← Finset.add_sum_erase s _ hk]
    have hzero : ∑ i ∈ s.erase k, eval (v k) (C (c i) * B i) = 0 := by
      refine Finset.sum_eq_zero fun i hi => ?_
      rw [eval_mul, hB, eval_prod]
      refine mul_eq_zero_of_right _ (Finset.prod_eq_zero (i := k)
        (Finset.mem_erase.mpr ⟨(Finset.ne_of_mem_erase hi).symm, hk⟩) ?_)
      simp
    rw [hzero, add_zero, eval_mul, eval_C, hB, eval_prod]
    simp only [eval_sub, eval_X, eval_C, hc]
    rw [mul_assoc, Ring.inverse_mul_cancel _ (hDu k hk), mul_one]
  rcases s.eq_empty_or_nonempty with rfl | hs
  · rw [Finset.card_empty, Nat.cast_zero] at hdeg
    rw [Polynomial.degree_eq_bot.mp (Nat.WithBot.lt_zero_iff.mp hdeg)]
    simp
  have hcard : 1 ≤ s.card := Finset.card_pos.mpr hs
  have hPdeg : P.degree < s.card := by
    refine lt_of_le_of_lt (degree_sum_le _ _) ?_
    refine (Finset.sup_lt_iff (WithBot.bot_lt_coe _)).mpr fun i hi => ?_
    refine lt_of_le_of_lt (degree_mul_le _ _) ?_
    refine lt_of_le_of_lt (add_le_add degree_C_le (degree_le_natDegree)) ?_
    rw [hBdeg i hi, zero_add]
    exact_mod_cast (by omega : s.card - 1 < s.card)
  have hfP : f = P := by
    have h0 := eq_zero_of_eval_eq_zero_of_isUnit_sub hv
      (lt_of_le_of_lt (degree_sub_le f P) (max_lt hdeg hPdeg))
      (fun i hi => by rw [eval_sub, hPeval i hi, sub_self])
    exact sub_eq_zero.mp h0
  rw [hfP, hP, finset_sum_coeff]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [coeff_C_mul, ← hBdeg i hi, coeff_natDegree, (hBm i).leadingCoeff, mul_one]

theorem sub_one_mul_geom_sum_ring (Q : R) (n : ℕ) :
    (Q - 1) * ∑ k ∈ Finset.range n, Q ^ k = Q ^ n - 1 := by
  induction n with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ, mul_add, ih]; ring

/-- `C Q · X − C v = C Q · (X − C (v/Q))` for a unit `Q`. -/
theorem C_mul_X_sub_C_eq {Q : R} (hQ : IsUnit Q) (a : R) :
    (C Q * X - C a : R[X]) = C Q * (X - C (a * Ring.inverse Q)) := by
  rw [mul_sub, ← C_mul, mul_left_comm, Ring.mul_inverse_cancel _ hQ, mul_one]

/-- **The weighted `q`-ratio node sum, ring form.**  With unit node differences, unit nodes, unit
`Q`, `Q − 1` and `Q·v_i − v_b` (`i ≠ b`):

`∑_i (∏_{j≠i}(Q·v_i − v_j)) (∏_{j≠i}(v_i − v_j))⁻¹ · Q·v_i (Q·v_i − v_b)⁻¹ = Q^{|s|} (Q − 1)⁻¹`.

Over a field the hypotheses are those of `sum_prod_qratio_weighted`. -/
theorem sum_prod_qratio_weighted_ring {s : Finset ι} {v : ι → R}
    (hv : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (v i - v j)) (hv0 : ∀ i ∈ s, IsUnit (v i))
    {Q : R} (hQ : IsUnit Q) (hQ1 : IsUnit (Q - 1)) {b : ι} (hb : b ∈ s)
    (hne : ∀ i ∈ s, i ≠ b → IsUnit (Q * v i - v b)) :
    (∑ i ∈ s, (∏ j ∈ s.erase i, (Q * v i - v j)) * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
        * (Q * v i * Ring.inverse (Q * v i - v b)))
      = Q ^ s.card * Ring.inverse (Q - 1) := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  have hcard : 1 ≤ s.card := Finset.card_pos.mpr ⟨b, hb⟩
  set h : R[X] := ∏ j ∈ s.erase b, (C Q * X - C (v j)) with hh
  have hh' : h = C (Q ^ (s.card - 1)) * ∏ j ∈ s.erase b, (X - C (v j * Ring.inverse Q)) := by
    rw [hh, Finset.prod_congr rfl fun j _ => C_mul_X_sub_C_eq hQ (v j), Finset.prod_mul_distrib,
      Finset.prod_const, ← C_pow, Finset.card_erase_of_mem hb]
  have hm : (∏ j ∈ s.erase b, (X - C (v j * Ring.inverse Q))).Monic :=
    monic_prod_of_monic _ _ fun j _ => monic_X_sub_C _
  have hmdeg : (∏ j ∈ s.erase b, (X - C (v j * Ring.inverse Q))).natDegree = s.card - 1 := by
    rw [natDegree_prod_of_monic _ _ fun j _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, Finset.sum_const, smul_eq_mul, mul_one,
      Finset.card_erase_of_mem hb]
  have hdegree : h.degree < (s.card : WithBot ℕ) := by
    rw [hh']
    refine lt_of_le_of_lt (degree_mul_le _ _) ?_
    refine lt_of_le_of_lt (add_le_add degree_C_le (degree_le_natDegree)) ?_
    rw [hmdeg, zero_add]
    exact_mod_cast (by omega : s.card - 1 < s.card)
  have hcoeff : h.coeff (s.card - 1) = Q ^ (s.card - 1) := by
    rw [hh', coeff_C_mul, ← hmdeg, coeff_natDegree, hm.leadingCoeff, mul_one]
  have hq1 : (Q - 1) * Ring.inverse (Q - 1) = 1 := Ring.mul_inverse_cancel _ hQ1
  have hterm : ∀ i ∈ s,
      (∏ j ∈ s.erase i, (Q * v i - v j)) * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
          * (Q * v i * Ring.inverse (Q * v i - v b))
        = Q * Ring.inverse (Q - 1)
          * (eval (v i) h * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))) := by
    intro i hi
    have hev : eval (v i) h = ∏ j ∈ s.erase b, (Q * v i - v j) := by
      rw [hh, eval_prod]
      exact Finset.prod_congr rfl fun j _ => by simp
    rw [hev]
    generalize Ring.inverse (∏ j ∈ s.erase i, (v i - v j)) = D
    by_cases hib : i = b
    · subst hib
      have hself : Q * v i - v i = (Q - 1) * v i := by ring
      have hvi : v i * Ring.inverse (v i) = 1 := Ring.mul_inverse_cancel _ (hv0 i hi)
      rw [hself, Ring.mul_inverse_rev]
      linear_combination (norm := ring1)
        (Q * D * (∏ j ∈ s.erase i, (Q * v i - v j)) * Ring.inverse (Q - 1)) * hvi
    · have hbe : b ∈ s.erase i := Finset.mem_erase.mpr ⟨fun hc => hib hc.symm, hb⟩
      have hie : i ∈ s.erase b := Finset.mem_erase.mpr ⟨hib, hi⟩
      rw [← Finset.mul_prod_erase _ _ hbe, ← Finset.mul_prod_erase _ _ hie,
        Finset.erase_right_comm]
      generalize ∏ j ∈ (s.erase b).erase i, (Q * v i - v j) = P
      have hnb : (Q * v i - v b) * Ring.inverse (Q * v i - v b) = 1 :=
        Ring.mul_inverse_cancel _ (hne i hi hib)
      linear_combination (norm := ring1) (Q * v i * P * D) * hnb - (Q * v i * P * D) * hq1
  rw [Finset.sum_congr rfl hterm, ← Finset.mul_sum,
    sum_eval_mul_inverse_prod_eq_coeff hv hdegree, hcoeff]
  rw [show Q ^ s.card = Q * Q ^ (s.card - 1) by rw [← pow_succ']; congr 1; omega]
  ring

/-- **The `q`-ratio node sum, ring form.**  With unit node differences, unit nodes, unit `Q`
and unit `Q − 1`: `∑_i (∏_{j≠i}(Q·v_i − v_j)) (∏_{j≠i}(v_i − v_j))⁻¹ = 1 + Q + ⋯ + Q^{|s|−1}`.
Over a field the hypotheses are those of `sum_prod_qratio`. -/
theorem sum_prod_qratio_ring {s : Finset ι} {v : ι → R}
    (hv : ∀ i ∈ s, ∀ j ∈ s, i ≠ j → IsUnit (v i - v j)) (hv0 : ∀ i ∈ s, IsUnit (v i))
    {Q : R} (hQ : IsUnit Q) (hQ1 : IsUnit (Q - 1)) :
    ∑ i ∈ s, (∏ j ∈ s.erase i, (Q * v i - v j)) * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
      = ∑ k ∈ Finset.range s.card, Q ^ k := by
  rcases subsingleton_or_nontrivial R with hR | hR
  · exact Subsingleton.elim _ _
  rcases s.eq_empty_or_nonempty with rfl | hs
  · simp
  have hcard : 1 ≤ s.card := Finset.card_pos.mpr hs
  set f : R[X] := ∏ j ∈ s, (X - C (v j)) with hf
  set m : R[X] := ∏ j ∈ s, (X - C (v j * Ring.inverse Q)) with hm
  set g : R[X] := ∏ j ∈ s, (C Q * X - C (v j)) with hg
  have hfm : f.Monic := monic_prod_of_monic _ _ fun j _ => monic_X_sub_C _
  have hmm : m.Monic := monic_prod_of_monic _ _ fun j _ => monic_X_sub_C _
  have hfdeg : f.natDegree = s.card := by
    rw [hf, natDegree_prod_of_monic _ _ fun j _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, Finset.sum_const, smul_eq_mul, mul_one]
  have hmdeg : m.natDegree = s.card := by
    rw [hm, natDegree_prod_of_monic _ _ fun j _ => monic_X_sub_C _]
    simp only [natDegree_X_sub_C, Finset.sum_const, smul_eq_mul, mul_one]
  have hgm : g = C (Q ^ s.card) * m := by
    rw [hg, hm, Finset.prod_congr rfl fun j _ => C_mul_X_sub_C_eq hQ (v j),
      Finset.prod_mul_distrib, Finset.prod_const, ← C_pow]
  have hgdeg : g.degree ≤ s.card := by
    rw [hgm]
    refine le_trans (degree_mul_le _ _) ?_
    refine le_trans (add_le_add degree_C_le degree_le_natDegree) ?_
    rw [hmdeg, zero_add]
  have hgcoeff : g.coeff s.card = Q ^ s.card := by
    rw [hgm, coeff_C_mul, ← hmdeg, coeff_natDegree, hmm.leadingCoeff, mul_one]
  have hfne : f ≠ 0 := hfm.ne_zero
  have hgne : g ≠ 0 := fun h0 => by
    have := hgcoeff
    rw [h0, coeff_zero] at this
    exact (hQ.pow s.card).ne_zero this.symm
  have hfeval : ∀ i ∈ s, eval (v i) f = 0 := by
    intro i hi
    rw [hf, eval_prod]
    exact Finset.prod_eq_zero hi (by simp)
  have hgeval : ∀ i ∈ s, eval (v i) g = (Q - 1) * v i * ∏ j ∈ s.erase i, (Q * v i - v j) := by
    intro i hi
    rw [hg, eval_prod, ← Finset.mul_prod_erase s _ hi]
    simp only [eval_sub, eval_mul, eval_C, eval_X]
    ring
  have hc : g.coeff 0 = f.coeff 0 := by
    rw [coeff_zero_eq_eval_zero, coeff_zero_eq_eval_zero, hf, hg, eval_prod, eval_prod]
    simp
  have hevalDivX : ∀ (p : R[X]) (x : R), x * eval x (divX p) + p.coeff 0 = eval x p := by
    intro p x
    have h : eval x (X * divX p) + eval x (C (p.coeff 0)) = eval x p := by
      rw [← eval_add, X_mul_divX_add p]
    rw [eval_mul, eval_X, eval_C] at h
    exact h
  have hdivfdeg : (divX f).degree < (s.card : WithBot ℕ) := by
    rw [← hfdeg, ← degree_eq_natDegree hfne]
    exact degree_divX_lt hfne
  have hdivgdeg : (divX g).degree < (s.card : WithBot ℕ) :=
    lt_of_lt_of_le (degree_divX_lt hgne) hgdeg
  have hcoefff : (divX f).coeff (s.card - 1) = 1 := by
    rw [coeff_divX, Nat.sub_add_cancel hcard, ← hfdeg, coeff_natDegree]
    exact hfm
  have hcoeffg : (divX g).coeff (s.card - 1) = Q ^ s.card := by
    rw [coeff_divX, Nat.sub_add_cancel hcard, hgcoeff]
  have hA := sum_eval_mul_inverse_prod_eq_coeff hv hdivfdeg
  rw [hcoefff] at hA
  have hB := sum_eval_mul_inverse_prod_eq_coeff hv hdivgdeg
  rw [hcoeffg] at hB
  have hsplit : ∀ i ∈ s, eval (v i) (divX g) * Ring.inverse (∏ j ∈ s.erase i, (v i - v j))
      = (Q - 1) * ((∏ j ∈ s.erase i, (Q * v i - v j))
            * Ring.inverse (∏ j ∈ s.erase i, (v i - v j)))
        + eval (v i) (divX f) * Ring.inverse (∏ j ∈ s.erase i, (v i - v j)) := by
    intro i hi
    have hvi : v i * Ring.inverse (v i) = 1 := Ring.mul_inverse_cancel _ (hv0 i hi)
    have h1 : v i * eval (v i) (divX f) + f.coeff 0 = 0 := by
      rw [hevalDivX f (v i)]; exact hfeval i hi
    have h2 : v i * eval (v i) (divX g) + f.coeff 0
        = (Q - 1) * v i * ∏ j ∈ s.erase i, (Q * v i - v j) := by
      rw [← hc, hevalDivX g (v i)]; exact hgeval i hi
    generalize Ring.inverse (∏ j ∈ s.erase i, (v i - v j)) = D
    generalize ∏ j ∈ s.erase i, (Q * v i - v j) = N at h2 ⊢
    generalize eval (v i) (divX f) = ef at h1 ⊢
    generalize eval (v i) (divX g) = eg at h2 ⊢
    linear_combination (norm := ring1)
      (Ring.inverse (v i) * D) * h2 - (Ring.inverse (v i) * D) * h1
        - (D * (eg - ef - (Q - 1) * N)) * hvi
  rw [Finset.sum_congr rfl hsplit, Finset.sum_add_distrib, ← Finset.mul_sum, hA] at hB
  have hq1 : (Q - 1) * Ring.inverse (Q - 1) = 1 := Ring.mul_inverse_cancel _ hQ1
  have hgeom := sub_one_mul_geom_sum_ring Q s.card
  linear_combination (norm := ring1) Ring.inverse (Q - 1) * hB
    - Ring.inverse (Q - 1) * hgeom
    - ((∑ i ∈ s, (∏ j ∈ s.erase i, (Q * v i - v j))
        * Ring.inverse (∏ j ∈ s.erase i, (v i - v j)))
      - ∑ k ∈ Finset.range s.card, Q ^ k) * hq1

end RingForm

variable {F : Type*} [Field F] {ι : Type*} [DecidableEq ι]

/-- The top coefficient of a Lagrange basis polynomial. -/
theorem coeff_lagrangeBasis {s : Finset ι} {v : ι → F} {i : ι}
    (hv : Set.InjOn v s) (hi : i ∈ s) :
    (Lagrange.basis s v i).coeff (s.card - 1) = ∏ j ∈ s.erase i, (v i - v j)⁻¹ := by
  rw [← Lagrange.natDegree_basis hv hi, Polynomial.coeff_natDegree, Lagrange.basis,
    Polynomial.leadingCoeff_prod]
  refine Finset.prod_congr rfl fun j _ => ?_
  rw [Lagrange.basisDivisor, Polynomial.leadingCoeff_mul, Polynomial.leadingCoeff_C,
    Polynomial.leadingCoeff_X_sub_C, mul_one]

/-- **Coefficient extraction as a node sum.**

For a polynomial of degree less than the number of nodes,

`∑_{i ∈ s} f(v i) / ∏_{j ∈ s \ {i}} (v i − v j) = f.coeff (|s| − 1)`.

Proof: `f` equals its own Lagrange interpolant, and the top coefficient of the `i`-th basis
polynomial is `∏_{j ≠ i}(v i − v j)⁻¹`. -/
theorem sum_eval_div_prod_eq_coeff {s : Finset ι} {v : ι → F} (hv : Set.InjOn v s)
    {f : F[X]} (hdeg : f.degree < s.card) :
    ∑ i ∈ s, eval (v i) f / ∏ j ∈ s.erase i, (v i - v j) = f.coeff (s.card - 1) := by
  conv_rhs => rw [Lagrange.eq_interpolate hv hdeg]
  rw [Lagrange.interpolate_apply, Polynomial.finset_sum_coeff]
  refine Finset.sum_congr rfl fun i hi => ?_
  rw [Polynomial.coeff_C_mul, coeff_lagrangeBasis hv hi, Finset.prod_inv_distrib,
    ← div_eq_mul_inv]

/-! ## The `q`-ratio node sum -/

theorem sub_one_mul_geom_sum (Q : F) (n : ℕ) :
    (Q - 1) * ∑ k ∈ Finset.range n, Q ^ k = Q ^ n - 1 := by
  induction n with
  | zero => simp
  | succ m ih => rw [Finset.sum_range_succ, mul_add, ih]; ring

/-- **The `q`-ratio node sum.**

For pairwise distinct nonzero nodes `v i`, `i ∈ s`,

`∑_{i ∈ s} ∏_{j ≠ i} (Q·v i − v j)/(v i − v j) = 1 + Q + ⋯ + Q^{|s|−1}`.

This is the algebraic heart of Pieri's rule at a principal specialisation.  Writing the level-`r`
principal specialisation of `s_μ` as a Vandermonde ratio in `x_i = Q^{μ_i + r − i}`, the ratio
`s_{μ+□ in row i}/s_μ` is exactly the `i`-th summand, and the identity says those ratios sum to
`[r]_Q` — which is the branching identity.  It also explains for free why the non-addable rows may
be summed over harmlessly: if adding a box to row `i` would break the partition, then
`Q·v i = v_{i−1}` and that summand is zero.

**Two hypotheses are artefacts of the proof, not of the statement.**  The identity is a polynomial
identity and holds at `Q = 1` and at `v i = 0` too; `hQ1` and `hv0` are needed because the argument
divides by `Q − 1` and by `v i`.  Both hold in the intended application, where `v i` is a power of
`Q` and `Q` is not a root of unity.

Proof: apply `sum_eval_div_prod_eq_coeff` twice — to `divX f` and to `divX g`, where
`f = ∏_j (X − v j)` and `g = ∏_j (Q·X − v j)`.  The first pins the node sum of
`1/(v i · ∏_{j≠i}(v i − v j))` (the residue at `0`); the second produces the wanted sum plus that
same correction, and the top coefficients `1` and `Q^{|s|}` do the rest. -/
theorem sum_prod_qratio {s : Finset ι} {v : ι → F} (hv : Set.InjOn v s)
    (hv0 : ∀ i ∈ s, v i ≠ 0) {Q : F} (hQ0 : Q ≠ 0) (hQ1 : Q ≠ 1) :
    ∑ i ∈ s, ∏ j ∈ s.erase i, (Q * v i - v j) / (v i - v j)
      = ∑ k ∈ Finset.range s.card, Q ^ k := by
  have h := sum_prod_qratio_ring (s := s) (v := v)
    (fun i hi j hj hij => (sub_ne_zero.mpr fun he => hij (hv hi hj he)).isUnit)
    (fun i hi => (hv0 i hi).isUnit) hQ0.isUnit (sub_ne_zero.mpr hQ1).isUnit
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h
  simpa only [Finset.prod_div_distrib] using h

/-- **Branching, for any weight family whose box-addition ratio is the `q`-ratio.**

If `w i` — the weight of "`μ` with a box added in row `i`" — is `W`, the weight of `μ`, times the
`i`-th `q`-ratio, then `∑_i w i = [|s|]_Q · W`.  That is the branching identity, and this is the
form in which `sum_prod_qratio` delivers it.

The hypothesis `hw` is the one remaining input, and it is a genuine sub-hypothesis rather than a
restatement of the conclusion: it is the classical fact that the level-`r` principal specialisation
is the Vandermonde ratio in the shifted parts `x_i = Q^{μ_i + r − i}`, from which the box-addition
ratio follows because adding a box to row `i` sends `x_i ↦ Q·x_i` and fixes every other `x_j`.
Establishing `hw` for `QBeta.WenzlWeight.schurPrincipal` is what still stands between this and
general-`r` branching for the corpus weight.  It is *not* stated here as a `sorry`.

**Currency note (2026-08-30).**  This paragraph used to identify that gap with *"the `q`-analogue of
the Frame–Robinson–Thrall hook-length identity relating `∏_c (1 − Q^{h(c)})` to the `x_i`"*, tracked
on bean `qou-j7ln`.  That identity is **proved**, and the bean is `completed`:
`SYTBetaGapVandermonde.prodHooksF_one_sub_pow_pair` gives it in `(1 − Q^{β_i − β_j})` form (as the
`f n = 1 − Qⁿ` case of a per-row identity proved over an arbitrary commutative monoid), and
`QHookVandermonde.prodHooksF_one_sub_pow_vandermonde` converts it to the Vandermonde `(x_i − x_j)`
form this file's consumers take.  What remains is the *wiring* — feeding those to `hw` — not a
missing identity.  Recorded because reading this paragraph at face value cost a later session a
near-duplicate build of the whole chain. -/
theorem sum_eq_bracket_mul_of_qratio_scaling {s : Finset ι} {v : ι → F} (hv : Set.InjOn v s)
    (hv0 : ∀ i ∈ s, v i ≠ 0) {Q : F} (hQ0 : Q ≠ 0) (hQ1 : Q ≠ 1) (w : ι → F) (W : F)
    (hw : ∀ i ∈ s, w i = (∏ j ∈ s.erase i, (Q * v i - v j) / (v i - v j)) * W) :
    ∑ i ∈ s, w i = (∑ k ∈ Finset.range s.card, Q ^ k) * W := by
  rw [Finset.sum_congr rfl hw, ← Finset.sum_mul, sum_prod_qratio hv hv0 hQ0 hQ1]

/-! ## The weighted node sum

The Markov property needs the `q`-ratio sum **weighted** by one more factor — the seminormal
(Hoefsmit) entry, which in node coordinates is `Q·v_i/(Q·v_i − v_b)` for a distinguished node `b`.
Remarkably the weighted sum is no harder: the extra factor cancels the `j = b` term of the ratio's
numerator, and what is left is `sum_eval_div_prod_eq_coeff` applied to a **degree `|s|−1`**
polynomial — no `divX` subtraction, and, unlike the branching case, no separate treatment of `i = b`.
-/

/-- **The weighted `q`-ratio node sum.**

`∑_{i ∈ s} (∏_{j≠i} (Q·v_i − v_j)/(v_i − v_j)) · Q·v_i/(Q·v_i − v_b) = Q^{|s|}/(Q − 1)`.

The weight is exactly what the seminormal entry contributes to the Markov condition, and the whole
sum collapses to the top coefficient of `∏_{j ≠ b}(Q·t − v_j)`, which is `Q^{|s|−1}`.

**`i = b` needs no special case.**  For `i ≠ b` the weight's denominator cancels the `j = b` factor
of the numerator; at `i = b` that factor is absent but the weight is the constant `Q/(Q−1)`, and the
two land on the same expression.  I first thought this case broke the uniform shape — it does not,
and the appearance that it did came from including the `j = i` factor, which the ratio's numerator
does not have.

**`hne` is not decoration.**  Without it a term can be `0/0`: `Q·v_i = v_b` makes the ratio's
numerator vanish *and* the weight's denominator vanish, and the two sides then disagree.  In the
intended application `s` indexes the rows that admit a box, where `β_b = β_i + 1` is impossible
precisely because row `i` admits one — so the hypothesis is discharged by addability, and the
degenerate case is the one the corner identity excludes by summing over addable cells only. -/
theorem sum_prod_qratio_weighted {s : Finset ι} {v : ι → F} (hv : Set.InjOn v s)
    (hv0 : ∀ i ∈ s, v i ≠ 0) {Q : F} (hQ0 : Q ≠ 0) (hQ1 : Q ≠ 1) {b : ι} (hb : b ∈ s)
    (hne : ∀ i ∈ s, i ≠ b → Q * v i - v b ≠ 0) :
    (∑ i ∈ s, (∏ j ∈ s.erase i, (Q * v i - v j) / (v i - v j)) * (Q * v i / (Q * v i - v b)))
      = Q ^ s.card / (Q - 1) := by
  have h := sum_prod_qratio_weighted_ring (s := s) (v := v)
    (fun i hi j hj hij => (sub_ne_zero.mpr fun he => hij (hv hi hj he)).isUnit)
    (fun i hi => (hv0 i hi).isUnit) hQ0.isUnit (sub_ne_zero.mpr hQ1).isUnit hb
    (fun i hi hib => (hne i hi hib).isUnit)
  simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv] at h
  simpa only [Finset.prod_div_distrib] using h

end LagrangeCoeffSum
