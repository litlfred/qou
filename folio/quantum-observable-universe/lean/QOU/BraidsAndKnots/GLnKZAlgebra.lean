import QOU.BraidsAndKnots.GLnResidues
import QOU.BraidsAndKnots.KZResidues

/-!
# The `𝔤𝔩_n` KZ residues on `V^{⊗4}`: pure-braid relations and non-resonance

The algebraic half of `QOU/Transcendental/BraidsAndKnots/GLnKZ.lean`, moved out of the
transcendental boundary by the per-theorem strangler (owner 2026-12-04, bean `qou-tnz5`).

For `𝔤𝔩_n` with the trace form the split Casimir on legs `i, j` of `V^{⊗m}` is the flip `P_{ij}`
(`GLnResidues.casimirLeg_eq_flipP`), so the KZ residues are `t_{ij} = ℏ P_{ij}` (`kzRes`).

* `kzRes_rel`: the infinitesimal pure-braid relations `KZ4.Res.Rel`, for every `ℏ`;
* `nonResonant_smul_P`, `nonResonant_T123`, `nonResonant_T234`: non-resonance of `ℏ P_{ij}`,
  `T₁₂₃ = ℏ(P₁₂ + P₁₃ + P₂₃)` and `T₂₃₄` whenever `ℏ ∉ ℚ`, from the integer-root identities
  `S³ = 9S` and `(Q² − 1)(Q² − 4) = 0` (`nonResonant_smul_sum_three`, `nonResonant_smul_sum_two`).

All of this is finite matrix algebra over `ℂ` (as a field; no norm, limit or exponential). The KZ
associator evaluated on these residues (`pentagon_gln`, `hexagon_gln`) stays behind the boundary.
Names are unchanged (namespace `QOU.KZ.GLnKZ`).

-- Ref: [leitner2026] beans/defs/qou-zoyv (stage S1)
-/

namespace QOU.KZ.GLnKZ

open Polynomial QOU.KZ.FuchsianFormal QOU.KZ.GLnResidues QOU.KZ.KZ4

section NonResonance

variable {K R : Type*} [Field K] [CharZero K] [Ring R] [Algebra K R]

/-- `c (a + b + c')` is non-resonant for three involutions with the `S₃` conjugation relations,
whenever `c ∉ ℚ`. -/
theorem nonResonant_smul_sum_three (a b c' : R) (ha : a * a = 1) (hb : b * b = 1)
    (hc' : c' * c' = 1) (h1 : a * b = b * c') (h2 : b * c' = c' * a) (h3 : a * c' = c' * b)
    (h4 : c' * b = b * a) (c : K) (hc : ∀ r : ℚ, (r : K) ≠ c) :
    NonResonant (c • (a + b + c')) := by
  refine nonResonant_of_int_roots (ι := Fin 3) ![0, 3, -3] c hc _
    (aeval_smul_of_roots (fun i => ((![0, 3, -3] : Fin 3 → ℤ) i : K)) c _ ?_)
  have hcube := sum_three_cube a b c' ha hb hc' h1 h2 h3 h4
  set S := a + b + c'
  simp only [Fin.prod_univ_three, map_mul, map_sub, aeval_X, aeval_C]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
    Matrix.tail_cons, Int.cast_zero, Int.cast_ofNat, Int.cast_neg, map_zero, map_neg, map_ofNat,
    sub_zero, sub_neg_eq_add]
  have e : S * (S - 3) * (S + 3) = S * S * S - 9 • S := by
    rw [nsmul_eq_mul]; noncomm_ring; simp [zsmul_eq_mul]
  rw [e, hcube, sub_self]

/-- `c (a + b)` is non-resonant for two involutions with `aba = bab`, whenever `c ∉ ℚ`. -/
theorem nonResonant_smul_sum_two (a b : R) (ha : a * a = 1) (hb : b * b = 1)
    (hab : a * b * a = b * a * b) (c : K) (hc : ∀ r : ℚ, (r : K) ≠ c) :
    NonResonant (c • (a + b)) := by
  refine nonResonant_of_int_roots (ι := Fin 4) ![1, -1, 2, -2] c hc _
    (aeval_smul_of_roots (fun i => ((![1, -1, 2, -2] : Fin 4 → ℤ) i : K)) c _ ?_)
  have hq := sum_two_quartic a b ha hb hab
  set Q := a + b
  simp only [Fin.prod_univ_four, map_mul, map_sub, aeval_X, aeval_C]
  simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val_three,
    Matrix.head_cons, Matrix.tail_cons, Int.cast_one, Int.cast_ofNat, Int.cast_neg, map_one,
    map_neg, map_ofNat, sub_neg_eq_add]
  have e : (Q - 1) * (Q + 1) * (Q - 2) * (Q + 2) =
      Q * Q * (Q * Q) + 4 • 1 - 5 • (Q * Q) := by
    simp only [nsmul_eq_mul, mul_one]; noncomm_ring; simp [zsmul_eq_mul]; abel
  rw [e, hq, sub_self]

end NonResonance

/-! ### The concrete residues -/

section Concrete

variable (n : ℕ)

/-- `End(V^{⊗m})`, `V = ℂⁿ`, as matrices indexed by `Fin m → Fin n`. -/
abbrev Mat (m : ℕ) := Matrix (Fin m → Fin n) (Fin m → Fin n) ℂ

/-- The flip `P_{ij}` on `V^{⊗m}` over `ℂ`. -/
noncomputable abbrev P {m : ℕ} (i j : Fin m) : Mat n m := flipP ℂ n i j

/-- Relations among flips: the equality of two products of flips reduces to an equality of
permutations. -/
theorem P_mul_P {m : ℕ} (i j k l : Fin m) :
    P n i j * P n k l = permP ℂ n (Equiv.swap k l * Equiv.swap i j) :=
  permP_mul ℂ n _ _

/-- The residues are the split Casimir tensors: `ℏ t_{ij} = ℏ P_{ij}` for `i ≠ j`. -/
theorem smul_casimirLeg {m : ℕ} {i j : Fin m} (hij : i ≠ j) (c : ℂ) :
    c • casimirLeg ℂ n i j = c • P n i j := by
  rw [casimirLeg_eq_flipP ℂ n hij]

/-- The four-point `𝔤𝔩_n` KZ residues `t_{ij} = ℏ P_{ij}`. -/
noncomputable def kzRes (c : ℂ) : Res (Mat n 4) where
  t12 := c • P n 0 1
  t13 := c • P n 0 2
  t23 := c • P n 1 2
  t24 := c • P n 1 3
  t34 := c • P n 2 3

/-- `[P_{ij}, P_{kl}] = 0` from an equality of permutations. -/
theorem commute_P {m : ℕ} {i j k l : Fin m}
    (h : Equiv.swap k l * Equiv.swap i j = Equiv.swap i j * Equiv.swap k l) :
    Commute (P n i j) (P n k l) := by
  show P n i j * P n k l = P n k l * P n i j
  rw [P_mul_P, P_mul_P, h]

/-- `[P_{ij}, P_{kl} + P_{k'l'}] = 0` when conjugation by `(ij)` swaps `(kl)` and `(k'l')`. -/
theorem commute_P_add {m : ℕ} {i j k l k' l' : Fin m}
    (h1 : Equiv.swap k l * Equiv.swap i j = Equiv.swap i j * Equiv.swap k' l')
    (h2 : Equiv.swap k' l' * Equiv.swap i j = Equiv.swap i j * Equiv.swap k l) :
    Commute (P n i j) (P n k l + P n k' l') := by
  show P n i j * (P n k l + P n k' l') = (P n k l + P n k' l') * P n i j
  rw [mul_add, add_mul, P_mul_P, P_mul_P, P_mul_P, P_mul_P, h1, h2, add_comm]

/-- **The infinitesimal pure-braid relations** for `t_{ij} = ℏ P_{ij}`. -/
theorem kzRes_rel (c : ℂ) : (kzRes n c).Rel where
  r1 := ((commute_P n (by decide)).smul_left c).smul_right c
  r2 := ((commute_P n (by decide)).smul_left c).smul_right c
  r3 := by
    show Commute (c • P n 0 1) (c • P n 0 2 + c • P n 1 2)
    rw [← smul_add]; exact ((commute_P_add n (by decide) (by decide)).smul_left c).smul_right c
  r4 := by
    show Commute (c • P n 1 2) (c • P n 0 1 + c • P n 0 2)
    rw [← smul_add]; exact ((commute_P_add n (by decide) (by decide)).smul_left c).smul_right c
  r5 := by
    show Commute (c • P n 1 2) (c • P n 1 3 + c • P n 2 3)
    rw [← smul_add]; exact ((commute_P_add n (by decide) (by decide)).smul_left c).smul_right c
  r6 := by
    show Commute (c • P n 1 3) (c • P n 1 2 + c • P n 2 3)
    rw [← smul_add]; exact ((commute_P_add n (by decide) (by decide)).smul_left c).smul_right c

variable {n}

theorem P_mul_self {m : ℕ} (i j : Fin m) : P n i j * P n i j = 1 := flipP_mul_self ℂ n i j

/-- Non-resonance of a single residue `ℏ P_{ij}`. -/
theorem nonResonant_smul_P {m : ℕ} (i j : Fin m) {c : ℂ} (hc : ∀ r : ℚ, (r : ℂ) ≠ c) :
    NonResonant (c • P n i j) :=
  nonResonant_smul_involution_of_irrational (K := ℂ) _ (P_mul_self i j) c hc

theorem nonResonant_T123 {c : ℂ} (hc : ∀ r : ℚ, (r : ℂ) ≠ c) :
    NonResonant (kzRes n c).T123 := by
  have : (kzRes n c).T123 = c • (P n 0 1 + P n 0 2 + P n 1 2) := by
    simp only [Res.T123, kzRes, smul_add]
  rw [this]
  refine nonResonant_smul_sum_three _ _ _ (P_mul_self _ _) (P_mul_self _ _) (P_mul_self _ _)
    ?_ ?_ ?_ ?_ c hc <;> (rw [P_mul_P, P_mul_P]; congr 1; decide)

theorem nonResonant_T234 {c : ℂ} (hc : ∀ r : ℚ, (r : ℂ) ≠ c) :
    NonResonant (kzRes n c).T234 := by
  have : (kzRes n c).T234 = c • (P n 1 2 + P n 1 3 + P n 2 3) := by
    simp only [Res.T234, kzRes, smul_add]
  rw [this]
  refine nonResonant_smul_sum_three _ _ _ (P_mul_self _ _) (P_mul_self _ _) (P_mul_self _ _)
    ?_ ?_ ?_ ?_ c hc <;> (rw [P_mul_P, P_mul_P]; congr 1; decide)

end Concrete

end QOU.KZ.GLnKZ
