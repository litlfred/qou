import QOU.MassTheory.NucleusTraceOrthogonality
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.NormNum

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The PSD-dominant block of a single nucleon

For the atom braid of one proton or of one neutron (`NucleusTraceOrthogonality.nucleusElt` with
one nucleon, on three strands) and every unit `q > 1` of a linearly ordered commutative ring, the
PSD-dominant block is `(2, 1)`, and no other (`nucleon_isPSDDominant_iff`).

**Proof.** The block `(3)` is excluded by `BlockLowerBound.not_isPSDDominant_rowPart`. On the block
`(1, 1, 1)` the braid is a negative scalar `s`. On `(2, 1)` a vector `v` with
`⟨x v, v⟩ < s ⟨v, v⟩` excludes `(1, 1, 1)`: with `Q = q²`, take `v = y − z` for `4 Q ≤ 7` and
`v = y` for `4 Q ≥ 7`, in the basis `z, y` of `HookModuleThree`. The two differences are explicit
polynomials in `Q`, whose signs are read off after the substitutions `Q = 1 + s`, `7 − 4 Q = r` and
`4 Q = 7 + t`.

The block `(2, 1)` has two rows. So the PSD-dominant block of a nucleus can have fewer than three
rows.

LaTeX label: `prop:psd-trace-orthogonality`

-- Ref: [leitner2026] prop:psd-trace-orthogonality (c)
-/

namespace QOU.MassTheory.NucleonPSDDominant

open QOU.Archimedean (Nucleon)
open QOU.BraidKnot.BlockLowerBound
open QOU.BraidKnot.CellModuleRowColumn
open QOU.BraidKnot.HookModuleThree
open QOU.BraidKnot.MurphyGram (gram)
open QOU.BraidKnot.CellFormPositive (gram_scalar_left)
open QOU.Hecke.IwahoriHecke (σ σInv)
open QOU.MassTheory.NucleusTraceOrthogonality

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### The signs of four polynomials -/

theorem proton_poly_neg {Q : R} (h1 : 1 ≤ Q) (h2 : 4 * Q ≤ 7) :
    Q^9 - Q^8 + 3 * Q^7 - 5 * Q^6 - 4 * Q^5 - 9 * Q^4 - 8 * Q^3 - 4 * Q^2 - Q + 1 < 0 := by
  obtain ⟨s, hs⟩ : ∃ s, s = Q - 1 := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = 7 - 4 * Q := ⟨_, rfl⟩
  have hs0 : 0 ≤ s := by rw [hs]; linarith
  have hr0 : 0 ≤ r := by rw [hr]; linarith
  have hsr : r + 4 * s = 3 := by rw [hs, hr]; ring
  have key : 3 ^ 9 * (Q^9 - Q^8 + 3 * Q^7 - 5 * Q^6 - 4 * Q^5 - 9 * Q^4 - 8 * Q^3 - 4 * Q^2 - Q + 1)
      = -(27 * r^9 + 1263 * r^8 * s + 25998 * r^7 * s^2 + 308649 * r^6 * s^3 +
        2323311 * r^5 * s^4 + 11452611 * r^4 * s^5 + 36723912 * r^3 * s^6 +
        73010667 * r^2 * s^7 + 79858896 * r * s^8 + 34808493 * s^9) := by
    rw [hs, hr]; ring
  have hpos : 0 < 27 * r^9 + 1263 * r^8 * s + 25998 * r^7 * s^2 + 308649 * r^6 * s^3 +
    2323311 * r^5 * s^4 + 11452611 * r^4 * s^5 + 36723912 * r^3 * s^6 + 73010667 * r^2 * s^7 +
    79858896 * r * s^8 + 34808493 * s^9 := by
    rcases hs0.eq_or_lt with h | h
    · rw [← h] at hsr ⊢
      have : r = 3 := by linarith
      rw [this]; norm_num
    · positivity
  nlinarith [key, hpos]

theorem proton_poly_pos {Q : R} (h : 7 ≤ 4 * Q) :
    0 < Q^8 + 2 * Q^6 - 5 * Q^5 + 2 * Q^4 - 5 * Q^3 + 2 * Q^2 - 2 * Q + 1 := by
  obtain ⟨t, ht⟩ : ∃ t, t = 4 * Q - 7 := ⟨_, rfl⟩
  have ht0 : 0 ≤ t := by rw [ht]; linarith
  have key : 4 ^ 8 * (Q^8 + 2 * Q^6 - 5 * Q^5 + 2 * Q^4 - 5 * Q^3 + 2 * Q^2 - 2 * Q + 1)
      = t^8 + 56 * t^7 + 1404 * t^6 + 20232 * t^5 + 180902 * t^4 + 1013128 * t^3 +
        3400252 * t^2 + 6005432 * t + 3862049 := by
    rw [ht]; ring
  have hpos : 0 < t^8 + 56 * t^7 + 1404 * t^6 + 20232 * t^5 + 180902 * t^4 + 1013128 * t^3 +
    3400252 * t^2 + 6005432 * t + 3862049 := by positivity
  nlinarith [key, hpos]

theorem neutron_poly_neg {Q : R} (h1 : 1 ≤ Q) (h2 : 4 * Q ≤ 7) :
    Q^8 - Q^6 - 2 * Q^5 - 4 * Q^4 - 3 * Q^3 - Q^2 + 1 < 0 := by
  obtain ⟨s, hs⟩ : ∃ s, s = Q - 1 := ⟨_, rfl⟩
  obtain ⟨r, hr⟩ : ∃ r, r = 7 - 4 * Q := ⟨_, rfl⟩
  have hs0 : 0 ≤ s := by rw [hs]; linarith
  have hr0 : 0 ≤ r := by rw [hr]; linarith
  have hsr : r + 4 * s = 3 := by rw [hs, hr]; ring
  have key : 3 ^ 8 * (Q^8 - Q^6 - 2 * Q^5 - 4 * Q^4 - 3 * Q^3 - Q^2 + 1)
      = -(9 * r^8 + 393 * r^7 * s + 7341 * r^6 * s^2 + 76473 * r^5 * s^3 + 483339 * r^4 * s^4 +
        1877376 * r^3 * s^5 + 4280445 * r^2 * s^6 + 4976016 * r * s^7 + 1916367 * s^8) := by
    rw [hs, hr]; ring
  have hpos : 0 < 9 * r^8 + 393 * r^7 * s + 7341 * r^6 * s^2 + 76473 * r^5 * s^3 +
    483339 * r^4 * s^4 + 1877376 * r^3 * s^5 + 4280445 * r^2 * s^6 + 4976016 * r * s^7 +
    1916367 * s^8 := by
    rcases hs0.eq_or_lt with h | h
    · rw [← h] at hsr ⊢
      have : r = 3 := by linarith
      rw [this]; norm_num
    · positivity
  nlinarith [key, hpos]

theorem neutron_poly_pos {Q : R} (h : 7 ≤ 4 * Q) :
    0 < Q^6 - 2 * Q^5 + 2 * Q^4 - 3 * Q^3 + 2 * Q^2 - 2 * Q + 1 := by
  obtain ⟨t, ht⟩ : ∃ t, t = 4 * Q - 7 := ⟨_, rfl⟩
  have ht0 : 0 ≤ t := by rw [ht]; linarith
  have key : 4 ^ 6 * (Q^6 - 2 * Q^5 + 2 * Q^4 - 3 * Q^3 + 2 * Q^2 - 2 * Q + 1)
      = t^6 + 34 * t^5 + 487 * t^4 + 3644 * t^3 + 14463 * t^2 + 25602 * t + 9017 := by
    rw [ht]; ring
  have hpos : 0 < t^6 + 34 * t^5 + 487 * t^4 + 3644 * t^3 + 14463 * t^2 + 25602 * t +
    9017 := by positivity
  nlinarith [key, hpos]

/-! ### The crossings on the block `(2, 1)` -/

section Action

variable (q : R) [Invertible q]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- A crossing as a multiple of `(pos + neg) σ − neg (Q − 1)`. -/
theorem elt_eq (c : Crossing R) (i : Fin 2) :
    c.elt q i = ⅟q • ((c.pos + c.neg) • σ R (q ^ 2) 2 i - (c.neg * (q ^ 2 - 1)) • 1) := by
  have h : q * ⅟(q ^ 2) = ⅟q := by
    rw [invOf_pow, pow_two, ← mul_assoc, mul_invOf_self, one_mul]
  rw [Crossing.elt, σInv, smul_smul q, h, smul_comm c.pos, smul_comm c.neg, ← smul_add,
    smul_sub c.neg, smul_smul c.neg, add_smul, add_sub_assoc]

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem elt_smul_vec (c : Crossing R) (i : Fin 2) {a b a' b' : R}
    (h : σ R (q ^ 2) 2 i • vec R (q ^ 2) a b = vec R (q ^ 2) a' b') :
    c.elt q i • vec R (q ^ 2) a b
      = ⅟q • vec R (q ^ 2) ((c.pos + c.neg) * a' - c.neg * (q ^ 2 - 1) * a)
          ((c.pos + c.neg) * b' - c.neg * (q ^ 2 - 1) * b) := by
  rw [elt_eq, smul_assoc, sub_smul ((c.pos + c.neg) • σ R (q ^ 2) 2 i) ((c.neg * (q ^ 2 - 1)) • 1)
      (vec R (q ^ 2) a b), smul_assoc, smul_assoc, one_smul, h, smul_vec, smul_vec,
    sub_eq_add_neg, ← neg_one_smul R (vec R (q ^ 2) _ _), smul_vec, add_vec]
  congr 2 <;> ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem gen_zero_vec (a b : R) : (gen : Crossing R).elt q (0 : Fin 2) • vec R (q ^ 2) a b
    = ⅟q • vec R (q ^ 2) (q ^ 2 * a - b) (-b) := by
  rw [elt_smul_vec q gen 0 (σ_zero_vec R (q ^ 2) a b)]
  congr 2 <;> simp [gen]

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem inv_one_vec (a b : R) : (inv : Crossing R).elt q (1 : Fin 2) • vec R (q ^ 2) a b
    = ⅟q • vec R (q ^ 2) (q ^ 2 * b - (q ^ 2 - 1) * a) a := by
  rw [elt_smul_vec q inv 1 (σ_one_vec R (q ^ 2) a b)]
  congr 2 <;> simp [inv]

variable (half : R)

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem mean_zero_vec (a b : R) : (mean half).elt q (0 : Fin 2) • vec R (q ^ 2) a b
    = (⅟q * half) • vec R (q ^ 2) (2 * (q ^ 2 * a - b) - (q ^ 2 - 1) * a)
        (-(2 * b) - (q ^ 2 - 1) * b) := by
  rw [elt_smul_vec q (mean half) 0 (σ_zero_vec R (q ^ 2) a b), mul_smul, smul_vec R (q ^ 2) half]
  congr 2 <;> simp only [mean] <;> ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
theorem mean_one_vec (a b : R) : (mean half).elt q (1 : Fin 2) • vec R (q ^ 2) a b
    = (⅟q * half) • vec R (q ^ 2) (2 * (q ^ 2 * b) - (q ^ 2 - 1) * a)
        (2 * (a + (q ^ 2 - 1) * b) - (q ^ 2 - 1) * b) := by
  rw [elt_smul_vec q (mean half) 1 (σ_one_vec R (q ^ 2) a b), mul_smul, smul_vec R (q ^ 2) half]
  congr 2 <;> simp only [mean] <;> ring

end Action

/-! ### One nucleon -/

/-- The atom braid of a single nucleon, on three strands. -/
noncomputable def nucleonElt (q : R) [Invertible q] (half : R) (c : Nucleon) :
    QOU.Hecke.IwahoriHecke R (q ^ 2) 2 :=
  wordElt q ((nucleonLetters half c).map fun l => (l.1, cond l.2 (1 : Fin 2) 0))

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The atom braid of a nucleus with one nucleon is the braid of that nucleon; the bond weight `t`
does not enter. -/
theorem nucleusElt_one (q : R) [Invertible q] (half t : R) (c : Nucleon) :
    nucleusElt q half t (m := 0) (fun _ => c) = nucleonElt q half c := by
  cases c <;> rfl

/-- The common factor of the values below. -/
def scale (q half : R) [Invertible q] : R := ⅟q ^ 11 * half ^ 2

theorem one_add_sq_cancel (q : R) (x : R) (h : (1 + q ^ 2) * x = 0) : x = 0 :=
  (mul_eq_zero.1 h).resolve_left (by positivity)

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The value of the proton braid on the block `(1, 1, 1)`. -/
theorem proton_smul_col (q : R) [Invertible q] (half : R)
    (v : QOU.BraidKnot.MurphyCellular.cellModule R (q ^ 2) (colPart 2)) :
    nucleonElt q half .p • v
      = (scale q half * -((q ^ 2) ^ 3 * ((q ^ 2) + 1) ^ 2)) • v := by
  rw [nucleonElt, wordElt_smul (M := QOU.BraidKnot.MurphyCellular.cellModule R (q ^ 2) (colPart 2))
    (-1) (-1) (by ring) (σ_smul_col R (q ^ 2)), nucleonLetters]
  congr 1
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, gen, inv, mean, scale]
  have h : q * -1 = ⅟q * -(q ^ 2) := by linear_combination q * mul_invOf_self q
  rw [h]
  ring

theorem proton_form_sub (q : R) [Invertible q] (half : R) :
    gram R (q ^ 2) hook (nucleonElt q half .p
        • vec R (q ^ 2) (-1) 1) (vec R (q ^ 2) (-1) 1)
      = scale q half * (-((q ^ 2) ^ 3 * ((q ^ 2) +
        1) ^ 2) * gram R (q ^ 2) hook (vec R (q ^ 2) (-1) 1) (vec R (q ^ 2) (-1) 1)
        + q ^ 2 * ((q ^ 2 - 1) * (q ^ 2 + 1)) *
          ((q ^ 2)^9 - (q ^ 2)^8 + 3 * (q ^ 2)^7 - 5 * (q ^ 2)^6 - 4 * (q ^ 2)^5 -
            9 * (q ^ 2)^4 - 8 * (q ^ 2)^3 - 4 * (q ^ 2)^2 - (q ^ 2) + 1)) := by
  rw [nucleonElt, nucleonLetters]
  simp only [wordElt, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, cond_true,
    cond_false, mul_smul, one_smul]
  simp only [gen_zero_vec, inv_one_vec, mean_zero_vec, mean_one_vec, smul_comm']
  simp only [gram_scalar_left, gram_vec _ _ (one_add_sq_cancel q), scale]
  ring

theorem proton_form_one (q : R) [Invertible q] (half : R) :
    gram R (q ^ 2) hook (nucleonElt q half .p
        • vec R (q ^ 2) (0) 1) (vec R (q ^ 2) (0) 1)
      = scale q half * (-((q ^ 2) ^ 3 * ((q ^ 2) +
        1) ^ 2) * gram R (q ^ 2) hook (vec R (q ^ 2) (0) 1) (vec R (q ^ 2) (0) 1)
        - q ^ 2 * (1) *
          ((q ^ 2)^8 + 2 * (q ^ 2)^6 - 5 * (q ^ 2)^5 + 2 * (q ^ 2)^4 - 5 * (q ^ 2)^3 +
            2 * (q ^ 2)^2 - 2 * (q ^ 2) + 1)) := by
  rw [nucleonElt, nucleonLetters]
  simp only [wordElt, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, cond_true,
    cond_false, mul_smul, one_smul]
  simp only [gen_zero_vec, inv_one_vec, mean_zero_vec, mean_one_vec, smul_comm']
  simp only [gram_scalar_left, gram_vec _ _ (one_add_sq_cancel q), scale]
  ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- The value of the neutron braid on the block `(1, 1, 1)`. -/
theorem neutron_smul_col (q : R) [Invertible q] (half : R)
    (v : QOU.BraidKnot.MurphyCellular.cellModule R (q ^ 2) (colPart 2)) :
    nucleonElt q half .n • v
      = (scale q half * -((q ^ 2) ^ 4 * ((q ^ 2) + 1) ^ 2)) • v := by
  rw [nucleonElt, wordElt_smul (M := QOU.BraidKnot.MurphyCellular.cellModule R (q ^ 2) (colPart 2))
    (-1) (-1) (by ring) (σ_smul_col R (q ^ 2)), nucleonLetters]
  congr 1
  simp only [List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, gen, inv, mean, scale]
  have h : q * -1 = ⅟q * -(q ^ 2) := by linear_combination q * mul_invOf_self q
  rw [h]
  ring

theorem neutron_form_sub (q : R) [Invertible q] (half : R) :
    gram R (q ^ 2) hook (nucleonElt q half .n
        • vec R (q ^ 2) (-1) 1) (vec R (q ^ 2) (-1) 1)
      = scale q half * (-((q ^ 2) ^ 4 * ((q ^ 2) +
        1) ^ 2) * gram R (q ^ 2) hook (vec R (q ^ 2) (-1) 1) (vec R (q ^ 2) (-1) 1)
        + q ^ 2 * ((q ^ 2 - 1) * (q ^ 2 + 1) ^ 2) *
          ((q ^ 2)^8 - (q ^ 2)^6 - 2 * (q ^ 2)^5 - 4 * (q ^ 2)^4 - 3 * (q ^ 2)^3 - (q ^ 2)^2 +
            1)) := by
  rw [nucleonElt, nucleonLetters]
  simp only [wordElt, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, cond_true,
    cond_false, mul_smul, one_smul]
  simp only [gen_zero_vec, inv_one_vec, mean_zero_vec, smul_comm']
  simp only [gram_scalar_left, gram_vec _ _ (one_add_sq_cancel q), scale]
  ring

theorem neutron_form_one (q : R) [Invertible q] (half : R) :
    gram R (q ^ 2) hook (nucleonElt q half .n
        • vec R (q ^ 2) (0) 1) (vec R (q ^ 2) (0) 1)
      = scale q half * (-((q ^ 2) ^ 4 * ((q ^ 2) +
        1) ^ 2) * gram R (q ^ 2) hook (vec R (q ^ 2) (0) 1) (vec R (q ^ 2) (0) 1)
        - q ^ 2 * ((q ^ 2 + 1) ^ 2) *
          ((q ^ 2)^6 - 2 * (q ^ 2)^5 + 2 * (q ^ 2)^4 - 3 * (q ^ 2)^3 + 2 * (q ^ 2)^2 -
            2 * (q ^ 2) + 1)) := by
  rw [nucleonElt, nucleonLetters]
  simp only [wordElt, List.map_cons, List.map_nil, List.prod_cons, List.prod_nil, cond_true,
    cond_false, mul_smul, one_smul]
  simp only [gen_zero_vec, inv_one_vec, mean_zero_vec, smul_comm']
  simp only [gram_scalar_left, gram_vec _ _ (one_add_sq_cancel q), scale]
  ring

/-! ### The PSD-dominant block -/

theorem scale_pos {q half : R} [Invertible q] (hq : 0 < q) (hh : half + half = 1) :
    0 < scale q half := by
  have h : 0 < half := by
    by_contra h
    push_neg at h
    linarith
  have h2 : 0 < ⅟q := invOf_pos' hq
  exact mul_pos (pow_pos h2 _) (pow_pos h 2)

/-- At `q > 1` the smallest value on `(2, 1)` is below the value on `(1, 1, 1)`. -/
theorem exists_vec_lt {q half : R} [Invertible q] (hq : 1 < q) (hh : half + half = 1)
    (c : Nucleon) : ∃ (k : R) (v : QOU.BraidKnot.MurphyCellular.cellModule R (q ^ 2) hook),
      (∀ u : QOU.BraidKnot.MurphyCellular.cellModule R (q ^ 2) (colPart 2),
        nucleonElt q half c • u = k • u) ∧
      gram R (q ^ 2) hook (nucleonElt q half c • v) v < k * gram R (q ^ 2) hook v v := by
  have hs : 0 < scale q half := scale_pos (by linarith) hh
  have hQ : 1 < q ^ 2 := one_lt_pow₀ hq two_ne_zero
  cases c with
  | p =>
    rcases le_total (4 * q ^ 2) 7 with h | h
    · refine ⟨_, vec R (q ^ 2) (-1) 1, proton_smul_col q half, ?_⟩
      rw [proton_form_sub, mul_assoc (scale q half)]
      refine mul_lt_mul_of_pos_left ?_ hs
      have h1 := proton_poly_neg hQ.le h
      have h2 : 0 < q ^ 2 * ((q ^ 2 - 1) * (q ^ 2 + 1)) :=
        mul_pos (by linarith) (mul_pos (by linarith) (by linarith))
      linarith [mul_neg_of_pos_of_neg h2 h1]
    · refine ⟨_, vec R (q ^ 2) 0 1, proton_smul_col q half, ?_⟩
      rw [proton_form_one, mul_assoc (scale q half)]
      refine mul_lt_mul_of_pos_left ?_ hs
      have h1 := proton_poly_pos h
      have h2 : 0 < q ^ 2 * 1 := by linarith
      linarith [mul_pos h2 h1]
  | n =>
    rcases le_total (4 * q ^ 2) 7 with h | h
    · refine ⟨_, vec R (q ^ 2) (-1) 1, neutron_smul_col q half, ?_⟩
      rw [neutron_form_sub, mul_assoc (scale q half)]
      refine mul_lt_mul_of_pos_left ?_ hs
      have h1 := neutron_poly_neg hQ.le h
      have h2 : 0 < q ^ 2 * ((q ^ 2 - 1) * (q ^ 2 + 1) ^ 2) :=
        mul_pos (by linarith) (mul_pos (by linarith) (pow_pos (by linarith) 2))
      linarith [mul_neg_of_pos_of_neg h2 h1]
    · refine ⟨_, vec R (q ^ 2) 0 1, neutron_smul_col q half, ?_⟩
      rw [neutron_form_one, mul_assoc (scale q half)]
      refine mul_lt_mul_of_pos_left ?_ hs
      have h1 := neutron_poly_pos h
      have h2 : 0 < q ^ 2 * (q ^ 2 + 1) ^ 2 := mul_pos (by linarith) (pow_pos (by linarith) 2)
      linarith [mul_pos h2 h1]

/-- The one-column block is not PSD-dominant for a single nucleon at `q > 1`. -/
theorem not_isPSDDominant_colPart {q half : R} [Invertible q] (hq : 1 < q)
    (hh : half + half = 1) (c : Nucleon) :
    ¬ IsPSDDominant q (nucleonElt q half c) (colPart 2) := by
  intro h
  obtain ⟨k, v, hk, hlt⟩ := exists_vec_lt hq hh c
  have hcol : LowerBound q (nucleonElt q half c) (colPart 2) k 1 := by
    intro u
    rw [hk u, gram_scalar_left, one_mul]
  have h1 := h k 1 one_pos hcol hook v
  rw [one_mul] at h1
  exact absurd h1 (not_le.2 hlt)

/-- **The PSD-dominant block of a proton and of a neutron is `(2, 1)`**, and no other, at every
unit `q > 1` of a linearly ordered commutative ring. -/
theorem nucleon_isPSDDominant_iff {q half t : R} [Invertible q] (hq : 1 < q)
    (hh : half + half = 1) (h0 : 0 ≤ t) (h1 : t ≤ 1) (c : Nucleon)
    (p : Nat.Partition (2 + 1)) :
    IsPSDDominant q (nucleusElt q half t (m := 0) (fun _ => c)) p ↔ p = hook := by
  have hq0 : 0 < q := by linarith
  have hrow : ¬ IsPSDDominant q (nucleonElt q half c) (rowPart 2) := by
    rw [← nucleusElt_one q half t c]
    intro h
    exact (nucleus_traceOrthogonal hq0 hh h0 h1 (m := 0) (fun _ => c)).2.2 _
      ⟨(isTraceDominant_iff hq0 _).2 rfl, h⟩
  have hne : ∀ r : Nat.Partition (2 + 1), IsPSDDominant q (nucleonElt q half c) r → r = hook := by
    intro r hr
    rcases partition_three r with rfl | rfl | rfl
    · exact absurd hr hrow
    · rfl
    · exact absurd hr (not_isPSDDominant_colPart hq hh c)
  rw [nucleusElt_one]
  refine ⟨hne p, ?_⟩
  rintro rfl
  obtain ⟨r, hr⟩ := exists_isPSDDominant hq0 (nucleonElt q half c)
  exact hne r hr ▸ hr

/-- The PSD-dominant block of a single nucleon has an empty third row, so it is not a shape with
three or more rows. -/
theorem nucleon_psd_two_rows {q half t : R} [Invertible q] (hq : 1 < q)
    (hh : half + half = 1) (h0 : 0 ≤ t) (h1 : t ≤ 1) (c : Nucleon) (p : Nat.Partition (2 + 1))
    (hp : IsPSDDominant q (nucleusElt q half t (m := 0) (fun _ => c)) p) :
    (QOU.Mathlib.partitionShape p).rowLen 2 = 0 := by
  obtain rfl := (nucleon_isPSDDominant_iff hq hh h0 h1 c p).1 hp
  have h := shape_hook
  have h2 : QOU.Mathlib.partitionShape hook = (hookShape 1).1 := congrArg Subtype.val h
  rw [h2, hookShape]
  by_contra hne
  have h3 := YoungDiagram.mem_iff_lt_rowLen.2 (Nat.pos_of_ne_zero hne)
  rw [YoungDiagram.mem_ofRowLens] at h3
  obtain ⟨h4, -⟩ := h3
  simp [hookRows] at h4

end QOU.MassTheory.NucleonPSDDominant
