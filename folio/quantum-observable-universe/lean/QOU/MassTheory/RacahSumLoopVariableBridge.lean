import Mathlib.Algebra.Polynomial.Laurent
import MathlibExt.QuantumSixJ.Racah
import QOU.MassTheory.RacahSchultenGordon

/-!
# The balanced Racah sum is the loop-variable Racah sum at `δ = q + q⁻¹`

`QOU.MassTheory.RacahSchultenGordon` states the Racah sum of the quantum `6j` symbol for a unit
`q` of a commutative ring, with balanced quantum integers defined through powers of `q` and
`q⁻¹` (`qintB`, `qfactB`, `gaussB`, `qmultB`, `racahSumB`).  `MathlibExt.QuantumSixJ` states it
in the loop variable `δ` alone (`qInt`, `qFact`, `qBinom`, `qMult`, `racahSum`).  This file
proves that the first is the second at `δ = q + q⁻¹`, declaration by declaration, so results
proved on either side transfer.

The binomials are defined by two different Pascal rules.  They are identified at the generic
point `T ∈ ℤ[T, T⁻¹]`, where quantum factorials can be cancelled, and then at every unit `q` by
evaluation.

No `sorry`, no axiom, no real numbers.

## References

* [kirillovreshetikhin1989] A. N. Kirillov, N. Yu. Reshetikhin, *Representations of the algebra
  `U_q(sl(2))`, `q`-orthogonal polynomials and invariants of links*, 1989, §5.
-/

set_option autoImplicit false

namespace QOU.MassTheory.RacahSchultenGordon

open Finset LaurentPolynomial MathlibExt.QuantumSixJ

/-! ## Ring maps and the generic unit -/

section Map

variable {R S : Type*} [CommRing R] [CommRing S] (f : R →+* S) (q : Rˣ)

/-- The image unit `f q`. -/
abbrev mapU : Sˣ := Units.map (f : R →* S) q

theorem map_qintB : ∀ n, f (qintB q n) = qintB (mapU f q) n
  | 0 => by simp [qintB]
  | n + 1 => by
    simp only [qintB, map_add, map_mul, map_pow, map_qintB n, mapU, Units.coe_map,
      Units.coe_map_inv, MonoidHom.coe_coe]

theorem map_qfactB : ∀ n, f (qfactB q n) = qfactB (mapU f q) n
  | 0 => by simp [qfactB]
  | n + 1 => by rw [qfactB_succ, qfactB_succ, map_mul, map_qintB, map_qfactB n]

theorem map_gaussB : ∀ a b, f (gaussB q a b) = gaussB (mapU f q) a b
  | 0, _ => by simp [gaussB]
  | _ + 1, 0 => by simp [gaussB]
  | a + 1, b + 1 => by
    simp only [gaussB, map_add, map_mul, map_pow, map_gaussB a (b + 1), map_gaussB (a + 1) b,
      mapU, Units.coe_map, Units.coe_map_inv, MonoidHom.coe_coe]

theorem map_qmultB : ∀ ps : List ℕ, f (qmultB q ps) = qmultB (mapU f q) ps
  | [] => by simp [qmultB]
  | p :: ps => by simp only [qmultB, map_mul, map_gaussB, map_qmultB ps]

end Map

section Generic

/-- The generic unit `T ∈ ℤ[T, T⁻¹]`. -/
noncomputable def genT : (LaurentPolynomial ℤ)ˣ := (isUnit_T 1).unit

/-- Evaluation `ℤ[T, T⁻¹] → R`, `T ↦ q`. -/
noncomputable abbrev evalAt {R : Type*} [CommRing R] (q : Rˣ) : LaurentPolynomial ℤ →+* R :=
  LaurentPolynomial.eval₂ (Int.castRingHom R) q

theorem mapU_evalAt_genT {R : Type*} [CommRing R] (q : Rˣ) : mapU (evalAt q) genT = q := by
  ext
  simp [mapU, genT, evalAt]

/-- At `q = 2 ∈ ℚ`, every `[n]`, `n ≥ 1`, is positive. -/
private theorem qintB_two_pos : ∀ n, 0 < n → 0 < qintB (Units.mk0 (2 : ℚ) two_ne_zero) n
  | 0, h => absurd h (lt_irrefl 0)
  | n + 1, _ => by
    have h0 : ∀ m, 0 ≤ qintB (Units.mk0 (2 : ℚ) two_ne_zero) m := by
      intro m
      induction m with
      | zero => simp [qintB]
      | succ m ih =>
        simp only [qintB, Units.val_mk0, Units.val_inv_eq_inv_val]
        positivity
    simp only [qintB, Units.val_mk0, Units.val_inv_eq_inv_val]
    have := h0 n
    positivity

/-- The generic `[n]_T`, `n ≥ 1`, is non-zero. -/
theorem qintB_genT_ne_zero (n : ℕ) (hn : 0 < n) : qintB genT n ≠ 0 := by
  intro h
  have h2 := congrArg (evalAt (Units.mk0 (2 : ℚ) two_ne_zero)) h
  rw [map_qintB, mapU_evalAt_genT, map_zero] at h2
  exact (qintB_two_pos n hn).ne' h2

end Generic

/-! ## The comparison -/

variable {R : Type*} [CommRing R]

/-- The loop value of a unit: `δ = q + q⁻¹`. -/
def loopOf (q : Rˣ) : R := (q : R) + ((q⁻¹ : Rˣ) : R)

theorem map_loopOf {S : Type*} [CommRing S] (f : R →+* S) (q : Rˣ) :
    f (loopOf q) = loopOf (mapU f q) := by
  simp [loopOf, mapU]

/-- Balanced quantum integers are the quantum integers in the loop variable. -/
theorem qintB_eq_qInt (q : Rˣ) : ∀ n, qintB q n = qInt (loopOf q) n
  | 0 => by simp [qintB]
  | 1 => by simp [qintB]
  | n + 2 => by
    have h1 := qintB_eq_qInt q (n + 1)
    have h0 := qintB_eq_qInt q n
    have hq : (q : R) * ((q⁻¹ : Rˣ) : R) = 1 := Units.mul_inv q
    rw [qInt_add_two, ← h1, ← h0]
    simp only [qintB, loopOf]
    linear_combination (-qintB q n) * hq

theorem qfactB_eq_qFact (q : Rˣ) : ∀ n, qfactB q n = qFact (loopOf q) n
  | 0 => by simp [qfactB]
  | n + 1 => by
    rw [qfactB_succ, qFact_succ, qintB_eq_qInt, qfactB_eq_qFact q n, mul_comm]

private theorem qfactB_genT_ne_zero : ∀ n, qfactB genT n ≠ 0
  | 0 => by simp [qfactB]
  | n + 1 => by
    rw [qfactB_succ]
    exact mul_ne_zero (qintB_genT_ne_zero (n + 1) (Nat.succ_pos n)) (qfactB_genT_ne_zero n)

/-- The two Pascal rules define the same binomial: at the generic point by cancellation, then
at every unit by evaluation. -/
theorem gaussB_eq_qBinom (q : Rˣ) (a b : ℕ) : gaussB q a b = qBinom (loopOf q) a b := by
  have key : gaussB genT a b = qBinom (loopOf genT) a b := by
    have h1 := gaussB_mul_qfactB genT a b
    have h2 := qBinom_mul_qFact (loopOf genT) a b
    rw [← qfactB_eq_qFact, ← qfactB_eq_qFact, ← qfactB_eq_qFact] at h2
    have hne : qfactB genT a * qfactB genT b ≠ 0 :=
      mul_ne_zero (qfactB_genT_ne_zero a) (qfactB_genT_ne_zero b)
    apply mul_right_cancel₀ hne
    linear_combination h1 - h2
  have h := congrArg (evalAt q) key
  rwa [map_gaussB, map_qBinom, map_loopOf, mapU_evalAt_genT] at h

theorem qmultB_eq_qMult (q : Rˣ) : ∀ ps : List ℕ, qmultB q ps = qMult (loopOf q) ps
  | [] => by simp [qmultB]
  | p :: ps => by
    simp only [qmultB, qMult_cons, gaussB_eq_qBinom, qmultB_eq_qMult q ps]

/-- The Racah data of a tetrahedron with integer labels `j₁ … j₆` (edges `j₁ j₄`, `j₂ j₅`,
`j₃ j₆` opposite): the four face sums. -/
def faceSums (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) : Fin 4 → ℕ :=
  ![j₁ + j₂ + j₃, j₁ + j₅ + j₆, j₂ + j₄ + j₆, j₃ + j₄ + j₅]

/-- The three sums over pairs of opposite edges. -/
def pairSums (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) : Fin 3 → ℕ :=
  ![j₁ + j₂ + j₄ + j₅, j₁ + j₃ + j₄ + j₆, j₂ + j₃ + j₅ + j₆]

theorem parts_eq_racahParts (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ) :
    parts j₁ j₂ j₃ j₄ j₅ j₆ z
      = racahParts (faceSums j₁ j₂ j₃ j₄ j₅ j₆) (pairSums j₁ j₂ j₃ j₄ j₅ j₆) z := by
  simp [parts, racahParts, faceSums, pairSums, List.ofFn_succ]

theorem racahTermB_eq_racahTerm (q : Rˣ) (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ) :
    racahTermB q j₁ j₂ j₃ j₄ j₅ j₆ z
      = racahTerm (loopOf q) (faceSums j₁ j₂ j₃ j₄ j₅ j₆) (pairSums j₁ j₂ j₃ j₄ j₅ j₆) z := by
  rw [racahTermB, racahTerm, qintB_eq_qInt, qmultB_eq_qMult, parts_eq_racahParts]

/-- **The balanced Racah sum is the loop-variable Racah sum at `δ = q + q⁻¹`.** -/
theorem racahSumB_eq_racahSum (q : Rˣ) (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) :
    racahSumB q j₁ j₂ j₃ j₄ j₅ j₆
      = racahSum (loopOf q) (faceSums j₁ j₂ j₃ j₄ j₅ j₆) (pairSums j₁ j₂ j₃ j₄ j₅ j₆) := by
  have hlo : lo j₁ j₂ j₃ j₄ j₅ j₆ = racahLo (faceSums j₁ j₂ j₃ j₄ j₅ j₆) := by
    simp [lo, racahLo, faceSums]
  have hhi : hi j₁ j₂ j₃ j₄ j₅ j₆ = racahHi (pairSums j₁ j₂ j₃ j₄ j₅ j₆) := by
    simp [hi, racahHi, pairSums]
  unfold racahSumB racahSum
  rw [hlo, hhi]
  exact sum_congr rfl fun z _ => by rw [racahTermB_eq_racahTerm]

/-- The symmetries proved in the loop variable transfer to the balanced sum: `racahSumB` is
invariant under every permutation of the face sums and of the pair sums. -/
theorem racahSumB_eq_racahSum_comp_perm (q : Rˣ) (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ)
    (σ : Equiv.Perm (Fin 4)) (τ : Equiv.Perm (Fin 3)) :
    racahSumB q j₁ j₂ j₃ j₄ j₅ j₆
      = racahSum (loopOf q) (faceSums j₁ j₂ j₃ j₄ j₅ j₆ ∘ σ)
          (pairSums j₁ j₂ j₃ j₄ j₅ j₆ ∘ τ) := by
  rw [racahSum_comp_perm, racahSumB_eq_racahSum]

end QOU.MassTheory.RacahSchultenGordon
