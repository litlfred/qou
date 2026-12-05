/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.RacahSchultenGordonBoundary
import Mathlib.Algebra.Polynomial.Laurent
import Mathlib.RingTheory.Localization.FractionRing

/-!
# The q-Schulten–Gordon recursion over every commutative ring

`RacahSchultenGordonBoundary.qSchultenGordon_holds` proves the recursion `QSchultenGordon q`
over a field, for `q` with `q − q⁻¹ ≠ 0` and every `[n] ≠ 0` (`n ≥ 1`). Its proof is a
q-Zeilberger certificate checked by `field_simp`; that engine only checks the certificate.

The recursion itself is division-free: a polynomial identity in `q, q⁻¹` with integer
coefficients. This file proves it **for every unit `q` of every commutative ring, with no
hypothesis**:

* every definition in the recursion commutes with ring maps (`map_qintB`, …, `map_racahCol`);
* so the recursion is pushed forward along any ring map (`QSchultenGordon.map`) and pulled back
  along any injective one (`QSchultenGordon.of_map`);
* at the generic point `T ∈ ℤ[T, T⁻¹]` (a domain, inside its fraction field) the field theorem
  applies, because `T − T⁻¹` and every `[n]_T`, `n ≥ 1`, are non-zero (evaluate at `T = 2`);
* evaluation `T ↦ q` (`LaurentPolynomial.eval₂`) then gives every unit of every ring.

Cited result: arxiv-math-0305113v3#proposition:4.1.1
-/

namespace QOU.MassTheory.RacahSchultenGordon

open Finset LaurentPolynomial QOU.MassEndomorphism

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

theorem map_racahTermB (j₁ j₂ j₃ j₄ j₅ j₆ z : ℕ) :
    f (racahTermB q j₁ j₂ j₃ j₄ j₅ j₆ z) = racahTermB (mapU f q) j₁ j₂ j₃ j₄ j₅ j₆ z := by
  simp only [racahTermB, map_mul, map_qintB, map_qmultB]

theorem map_racahSumB (j₁ j₂ j₃ j₄ j₅ j₆ : ℕ) :
    f (racahSumB q j₁ j₂ j₃ j₄ j₅ j₆) = racahSumB (mapU f q) j₁ j₂ j₃ j₄ j₅ j₆ := by
  simp only [racahSumB, map_sum, map_mul, map_pow, map_neg, map_one, map_racahTermB]

theorem map_racahCol (j₂ j₃ j₄ j₅ j₆ j : ℕ) :
    f (racahCol q j₂ j₃ j₄ j₅ j₆ j) = racahCol (mapU f q) j₂ j₃ j₄ j₅ j₆ j := by
  unfold racahCol
  split_ifs
  · exact map_racahSumB f q _ _ _ _ _ _
  · exact map_zero f

theorem map_midP (j j₂ j₃ j₄ j₅ j₆ : ℕ) :
    f (midP q j j₂ j₃ j₄ j₅ j₆) = midP (mapU f q) j j₂ j₃ j₄ j₅ j₆ := by
  simp only [midP, map_sub, map_mul, map_qintB]

theorem map_coefUp (j j₂ j₃ j₅ j₆ : ℕ) :
    f (coefUp q j j₂ j₃ j₅ j₆) = coefUp (mapU f q) j j₂ j₃ j₅ j₆ := by
  simp only [coefUp, upF, map_mul, map_qintB]

theorem map_coefDn (j j₂ j₃ j₅ j₆ : ℕ) :
    f (coefDn q j j₂ j₃ j₅ j₆) = coefDn (mapU f q) j j₂ j₃ j₅ j₆ := by
  simp only [coefDn, dnF, map_mul, map_qintB]

/-- The `f`-image of one row of the recursion. -/
theorem map_row (j j₂ j₃ j₄ j₅ j₆ : ℕ) :
    f (coefUp q j j₂ j₃ j₅ j₆ * racahCol q j₂ j₃ j₄ j₅ j₆ (j + 1)
      + midP q j j₂ j₃ j₄ j₅ j₆ * racahCol q j₂ j₃ j₄ j₅ j₆ j
      + coefDn q j j₂ j₃ j₅ j₆ * (if j = 0 then 0 else racahCol q j₂ j₃ j₄ j₅ j₆ (j - 1)))
    = coefUp (mapU f q) j j₂ j₃ j₅ j₆ * racahCol (mapU f q) j₂ j₃ j₄ j₅ j₆ (j + 1)
      + midP (mapU f q) j j₂ j₃ j₄ j₅ j₆ * racahCol (mapU f q) j₂ j₃ j₄ j₅ j₆ j
      + coefDn (mapU f q) j j₂ j₃ j₅ j₆
        * (if j = 0 then 0 else racahCol (mapU f q) j₂ j₃ j₄ j₅ j₆ (j - 1)) := by
  rw [map_add, map_add, map_mul, map_mul, map_mul, map_coefUp, map_midP, map_coefDn,
    map_racahCol, map_racahCol, apply_ite f, map_zero, map_racahCol]

/-- The recursion is pushed forward along every ring map. -/
theorem QSchultenGordon.map (h : QSchultenGordon q) : QSchultenGordon (mapU f q) := by
  intro j j₂ j₃ j₄ j₅ j₆ h246 h345 h23 h56
  rw [← map_row, h j j₂ j₃ j₄ j₅ j₆ h246 h345 h23 h56, map_zero]

/-- The recursion is pulled back along every injective ring map. -/
theorem QSchultenGordon.of_map (hf : Function.Injective f) (h : QSchultenGordon (mapU f q)) :
    QSchultenGordon q := by
  intro j j₂ j₃ j₄ j₅ j₆ h246 h345 h23 h56
  apply hf
  rw [map_row, map_zero]
  exact h j j₂ j₃ j₄ j₅ j₆ h246 h345 h23 h56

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

/-- `T − T⁻¹ ≠ 0` in `ℤ[T, T⁻¹]`. -/
theorem genT_sub_inv_ne_zero : ((genT : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ)
    - ((genT⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) ≠ 0 := by
  intro h
  have h2 := congrArg (evalAt (Units.mk0 (2 : ℚ) two_ne_zero)) h
  have e1 := congrArg Units.val (mapU_evalAt_genT (Units.mk0 (2 : ℚ) two_ne_zero))
  have e2 := congrArg (fun u => ((u⁻¹ : ℚˣ) : ℚ))
    (mapU_evalAt_genT (Units.mk0 (2 : ℚ) two_ne_zero))
  simp only [mapU, Units.coe_map, Units.coe_map_inv, MonoidHom.coe_coe] at e1 e2
  rw [map_sub, map_zero, e1, e2] at h2
  norm_num at h2

/-- **The recursion at the generic point** `T ∈ ℤ[T, T⁻¹]`. -/
theorem qSchultenGordon_genT : QSchultenGordon genT := by
  let F := FractionRing (LaurentPolynomial ℤ)
  let ι : LaurentPolynomial ℤ →+* F := algebraMap (LaurentPolynomial ℤ) F
  have hι : Function.Injective ι := IsFractionRing.injective (LaurentPolynomial ℤ) F
  refine QSchultenGordon.of_map ι genT hι (qSchultenGordon_holds (mapU ι genT) ?_ ?_)
  · rw [← Units.val_inv_eq_inv_val]
    simp only [mapU, Units.coe_map, Units.coe_map_inv, MonoidHom.coe_coe]
    rw [← map_sub]
    exact (map_ne_zero_iff ι hι).2 genT_sub_inv_ne_zero
  · intro n hn
    rw [← map_qintB]
    exact (map_ne_zero_iff ι hι).2 (qintB_genT_ne_zero n hn)

/-- **The q-Schulten–Gordon recursion over every commutative ring.** For every unit `q` of
every commutative ring `R`, the balanced Racah column satisfies the Taylor–Woodward recursion
in the `Δ = 0` convention. No hypothesis on `q`: it is the image of the generic case under
`T ↦ q`. Over a field this contains `qSchultenGordon_holds`.

Cited result: arxiv-math-0305113v3#proposition:4.1.1 -/
theorem qSchultenGordon_ring {R : Type*} [CommRing R] (q : Rˣ) : QSchultenGordon q := by
  rw [← mapU_evalAt_genT q]
  exact QSchultenGordon.map (evalAt q) genT qSchultenGordon_genT

/-- **Leonard column over a commutative ring, unconditional in the recursion.** -/
theorem racahCol_eq_overlap_ring {K : Type*} [CommRing K] (q : Kˣ)
    (hq : ∀ n, 0 < n → IsUnit (qintB q n))
    (j₀ j₂ j₃ j₄ j₅ j₆ : ℕ) (h246 : Tri j₂ j₄ j₆) (h345 : Tri j₃ j₄ j₅)
    (hj₀ : 1 ≤ j₀) (hbot : Tri j₀ j₂ j₃ ∧ Tri j₀ j₅ j₆)
    (hbelow : ¬ (Tri (j₀ - 1) j₂ j₃ ∧ Tri (j₀ - 1) j₅ j₆)) :
    ∀ n, (Tri (j₀ + n) j₂ j₃ ∧ Tri (j₀ + n) j₅ j₆) →
      racahCol q j₂ j₃ j₄ j₅ j₆ (j₀ + n) = racahCol q j₂ j₃ j₄ j₅ j₆ j₀ *
        overlapColumn
          (colA q hq j₀ j₂ j₃ j₅ j₆ hj₀ ⟨hbot.1.2.2.trans (by omega), hbot.1.2.1⟩
            ⟨hbot.2.2.2.trans (by omega), hbot.2.2.1⟩)
          (fun n => midP q (j₀ + n) j₂ j₃ j₄ j₅ j₆)
          (fun n => coefDn q (j₀ + n) j₂ j₃ j₅ j₆) 0 n :=
  racahCol_eq_overlap q (qSchultenGordon_ring q) hq j₀ j₂ j₃ j₄ j₅ j₆ h246 h345 hj₀ hbot hbelow

end Generic

end QOU.MassTheory.RacahSchultenGordon
