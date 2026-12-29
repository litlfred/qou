/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Tactic.LinearCombination

/-!
# QOU.MassTheory.AssociatorChargeReflection — the reversal identity for associator-carried charges

In the Drinfeld–Kohno picture of `(C²)^{⊗3}` in the bracketing `(12)3`, the second generator is
`σ₂ = Φ⁻¹ σ₂^{loc} Φ`, and the pair charge `Q₂₃` reaches `(12)3` as `Φ⁻¹ Q₂₃ Φ`. Let `J` be the
reversal of tensor factors. It swaps `σ₁` with `σ₂^{loc}` and `Q₁₂` with `Q₂₃`; the KZ duality
`Φ(B, A) = Φ(A, B)⁻¹` (Drinfeld) says `J Φ J = Φ⁻¹`. This file proves, from these hypotheses
alone and over any commutative ring, that

  `tr(Φ⁻¹ Q₂₃ Φ · (σ₁σ₂⁻¹)³) = tr(Q₁₂ · (σ₂σ₁⁻¹)³)`.

So the associator-carried adjacent insertion equals the `Q₁₂` insertion against the inverse word.
The KZ duality itself is a cited hypothesis here, not proved. No numerical value enters.

Ring-first: the operators live in an arbitrary `R`-algebra `A` (the endomorphisms of the weight
space are one instance), and `tr` is any cyclic `R`-linear functional `A → R` (`CyclicTrace`).
No matrix coordinates are used.
-/

namespace QOU.MassTheory.AssociatorChargeReflection

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

/-- A cyclic trace on an `R`-algebra: additive, `R`-homogeneous, `tr 1`-free, and
`tr (X Y) = tr (Y X)`. -/
structure CyclicTrace (R A : Type*) [CommRing R] [Ring A] [Algebra R A] where
  /-- The trace map. -/
  toFun : A → R
  map_add' : ∀ X Y, toFun (X + Y) = toFun X + toFun Y
  map_smul' : ∀ (c : R) X, toFun (c • X) = c * toFun X
  comm' : ∀ X Y, toFun (X * Y) = toFun (Y * X)

namespace CyclicTrace

variable (tr : CyclicTrace R A)

theorem map_sub (X Y : A) : tr.toFun (X - Y) = tr.toFun X - tr.toFun Y := by
  have h := tr.map_add' (X - Y) Y
  rw [sub_add_cancel] at h
  rw [h]; ring

/-- Trace is invariant under conjugation by an involution. -/
theorem conj_invol (J X : A) (hJ : J * J = 1) :
    tr.toFun (J * X * J) = tr.toFun X := by
  rw [tr.comm', ← mul_assoc, hJ, one_mul]

end CyclicTrace

variable (tr : CyclicTrace R A)

/-- The reversal identity. Hypotheses: `J² = 1`; `Φi Φ = 1`, `s1i s1 = 1`, `s2l s2li = 1`;
`J s1 J = s2l`, `J Φ J = Φi` (KZ duality), `J q12 J = q23`. -/
theorem trace_associator_reflection (J Φ Φi s1 s1i s2l s2li q12 q23 : A)
    (hJ : J * J = 1) (hΦ' : Φi * Φ = 1) (h1' : s1i * s1 = 1) (h2 : s2l * s2li = 1)
    (hs : J * s1 * J = s2l) (hP : J * Φ * J = Φi) (hq : J * q12 * J = q23) :
    tr.toFun ((Φi * q23 * Φ) * ((s1 * (Φi * s2li * Φ)) * (s1 * (Φi * s2li * Φ)) *
        (s1 * (Φi * s2li * Φ)))) =
      tr.toFun (q12 * (((Φi * s2l * Φ) * s1i) * ((Φi * s2l * Φ) * s1i) *
        ((Φi * s2l * Φ) * s1i))) := by
  -- conjugation by J is multiplicative
  have cm : ∀ X Y : A, J * (X * Y) * J = (J * X * J) * (J * Y * J) := by
    intro X Y
    calc J * (X * Y) * J = J * X * 1 * Y * J := by simp only [mul_one, mul_assoc]
      _ = (J * X * J) * (J * Y * J) := by rw [← hJ]; simp only [mul_assoc]
  have back : ∀ X Y : A, J * X * J = Y → J * Y * J = X := by
    intro X Y h; rw [← h]; simp only [← mul_assoc, hJ, one_mul]
    rw [mul_assoc, hJ, mul_one]
  have hsJ : J * s2l * J = s1 := back _ _ hs
  have hq' : J * q23 * J = q12 := back _ _ hq
  have hPi : J * Φi * J = Φ := by
    have e : (J * Φi * J) * Φi = 1 :=
      calc (J * Φi * J) * Φi = (J * Φi * J) * (J * Φ * J) := by rw [hP]
        _ = J * (Φi * Φ) * J := (cm _ _).symm
        _ = 1 := by rw [hΦ', mul_one, hJ]
    calc J * Φi * J = (J * Φi * J) * (Φi * Φ) := by rw [hΦ', mul_one]
      _ = ((J * Φi * J) * Φi) * Φ := by simp only [mul_assoc]
      _ = Φ := by rw [e, one_mul]
  have hs2li : J * s2li * J = s1i := by
    have e : s1 * (J * s2li * J) = 1 :=
      calc s1 * (J * s2li * J) = (J * s2l * J) * (J * s2li * J) := by rw [hsJ]
        _ = J * (s2l * s2li) * J := (cm _ _).symm
        _ = 1 := by rw [h2, mul_one, hJ]
    calc J * s2li * J = (s1i * s1) * (J * s2li * J) := by rw [h1', one_mul]
      _ = s1i * (s1 * (J * s2li * J)) := by simp only [mul_assoc]
      _ = s1i := by rw [e, mul_one]
  have e : ∀ M : A, tr.toFun (Φ * M * Φi) = tr.toFun M := by
    intro M; rw [tr.comm', ← mul_assoc, hΦ', one_mul]
  rw [← tr.conj_invol J _ hJ]
  simp only [cm, hq', hPi, hP, hs, hs2li]
  calc _ = tr.toFun (Φ * (q12 * (((Φi * s2l * Φ) * s1i) * ((Φi * s2l * Φ) * s1i) *
        ((Φi * s2l * Φ) * s1i))) * Φi) := by
        congr 1; simp only [mul_assoc]
    _ = _ := e _

/-! ## The mirror cancellation

In the KZ picture every braid operator is an `sl₂`-module map. On the proton weight space the
spin-`3/2` line is spanned by `u = e₁e₁e₂ + e₁e₂e₁ + e₂e₁e₁` (projector `E`), and `V = σ₁σ₂⁻¹` acts
there as `q·q⁻¹ = 1`. On the complement (the spin-`1/2` multiplicity plane) `det V = 1`, so `V`
satisfies `V² − τV + 1 = 0` there. Then `V³ + V⁻³ = 2E + (τ³ − 3τ)(1 − E)`, and any charge
operator `Q` with `tr Q = 0` and `tr(QE) = 0` has `tr(Q(V³ + V⁻³)) = 0`. -/

/-- The commutative core: `m³ + m⁻³ = 2e + (t³ − 3t)(1 − e)`. -/
theorem cube_add_inv_cube_comm {S : Type*} [CommRing S] (m mi e t : S) (h1 : mi * m = 1)
    (h3 : m * e = e) (h4 : (m * m - t * m + 1) * (1 - e) = 0) :
    m ^ 3 + mi ^ 3 = 2 * e + (t ^ 3 - 3 * t) * (1 - e) := by
  have h5 : mi * e = e := by linear_combination (-mi) * h3 + e * h1
  have h6 : (m + mi - t) * (1 - e) = 0 := by
    linear_combination mi * h4 - (m - t) * (1 - e) * h1
  linear_combination (m ^ 2 + m + 1) * h3 + (mi ^ 2 + mi + 1) * h5 +
    ((m + mi) ^ 2 + (m + mi) * t + t ^ 2 - 3) * h6 - 3 * (m + mi) * (1 - e) * h1

/-- The algebra form, through the commutative subalgebra generated by `M, M⁻¹, E`. -/
theorem cube_add_inv_cube (M Mi E : A) (τ : R) (h1 : Mi * M = 1) (h1' : M * Mi = 1)
    (hME : M * E = E) (hEM : E * M = E)
    (hCH : (M * M - τ • M + 1) * (1 - E) = 0) :
    M * M * M + Mi * Mi * Mi = (2 : R) • E + (τ ^ 3 - 3 * τ) • (1 - E) := by
  have hMiE : Mi * E = E :=
    calc Mi * E = Mi * (M * E) := by rw [hME]
      _ = E := by rw [← mul_assoc, h1, one_mul]
  have hEMi : E * Mi = E :=
    calc E * Mi = (E * M) * Mi := by rw [hEM]
      _ = E := by rw [mul_assoc, h1', mul_one]
  let s : Set A := {M, Mi, E}
  have hcomm : ∀ a ∈ s, ∀ b ∈ s, a * b = b * a := by
    intro a ha b hb
    simp only [s, Set.mem_insert_iff, Set.mem_singleton_iff] at ha hb
    rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
      simp only [h1, h1', hME, hEM, hMiE, hEMi]
  haveI : IsMulCommutative (Algebra.adjoin R s) :=
    Algebra.isMulCommutative_adjoin R fun a ha b hb _ => hcomm a ha b hb
  letI : CommRing (Algebra.adjoin R s) := by
    open scoped IsMulCommutative in infer_instance
  let m : Algebra.adjoin R s := ⟨M, Algebra.subset_adjoin (by simp [s])⟩
  let mi : Algebra.adjoin R s := ⟨Mi, Algebra.subset_adjoin (by simp [s])⟩
  let e : Algebra.adjoin R s := ⟨E, Algebra.subset_adjoin (by simp [s])⟩
  let t : Algebra.adjoin R s := algebraMap R _ τ
  have key := cube_add_inv_cube_comm m mi e t (Subtype.ext h1) (Subtype.ext hME) (by
    apply Subtype.ext
    simpa [m, e, t, Algebra.smul_def] using hCH)
  have := congrArg Subtype.val key
  have h2 : ((2 : Algebra.adjoin R s) : A) = 2 := by
    rw [show (2 : Algebra.adjoin R s) = algebraMap R _ 2 from (map_ofNat _ 2).symm]; exact map_ofNat _ 2
  have h3 : ((3 : Algebra.adjoin R s) : A) = 3 := by
    rw [show (3 : Algebra.adjoin R s) = algebraMap R _ 3 from (map_ofNat _ 3).symm]; exact map_ofNat _ 3
  simpa [m, mi, e, t, pow_succ, Algebra.smul_def, mul_assoc, map_ofNat, h2, h3] using this

/-- Charge insertions cancel against the mirror word. -/
theorem trace_mul_cube_add_inv_cube (Q M Mi E : A) (τ : R) (h1 : Mi * M = 1)
    (h1' : M * Mi = 1) (hME : M * E = E) (hEM : E * M = E)
    (hCH : (M * M - τ • M + 1) * (1 - E) = 0) (hQ : tr.toFun Q = 0)
    (hQE : tr.toFun (Q * E) = 0) :
    tr.toFun (Q * (M * M * M)) + tr.toFun (Q * (Mi * Mi * Mi)) = 0 := by
  rw [← tr.map_add', ← mul_add, cube_add_inv_cube M Mi E τ h1 h1' hME hEM hCH]
  rw [mul_add, tr.map_add', mul_smul_comm, mul_smul_comm, tr.map_smul', tr.map_smul', mul_sub,
    mul_one, tr.map_sub, hQ, hQE]
  ring

/-- **The associator-carried adjacent insertion vanishes** (K1 = 0). Hypotheses: the reversal
data of `trace_associator_reflection`; `V = σ₁σ₂⁻¹` and `W = σ₂σ₁⁻¹` inverse; `V` fixes the
spin-`3/2` line `E` and satisfies `V² − τV + 1 = 0` on its complement; `tr Q₁₂ = tr(Q₁₂E) = 0`. -/
theorem trace_adjacent_associator_insertion_eq_zero
    (J Φ Φi s1 s1i s2l s2li q12 q23 E : A) (τ : R)
    (hJ : J * J = 1) (hΦ' : Φi * Φ = 1) (h1' : s1i * s1 = 1) (h2 : s2l * s2li = 1)
    (hs : J * s1 * J = s2l) (hP : J * Φ * J = Φi) (hq : J * q12 * J = q23)
    (hWV : ((Φi * s2l * Φ) * s1i) * (s1 * (Φi * s2li * Φ)) = 1)
    (hVW : (s1 * (Φi * s2li * Φ)) * ((Φi * s2l * Φ) * s1i) = 1)
    (hVE : (s1 * (Φi * s2li * Φ)) * E = E) (hEV : E * (s1 * (Φi * s2li * Φ)) = E)
    (hCH : ((s1 * (Φi * s2li * Φ)) * (s1 * (Φi * s2li * Φ)) - τ • (s1 * (Φi * s2li * Φ)) + 1) *
      (1 - E) = 0)
    (hQ : tr.toFun q12 = 0) (hQE : tr.toFun (q12 * E) = 0) :
    tr.toFun ((q12 + Φi * q23 * Φ) * ((s1 * (Φi * s2li * Φ)) * (s1 * (Φi * s2li * Φ)) *
        (s1 * (Φi * s2li * Φ)))) = 0 := by
  rw [add_mul, tr.map_add',
    trace_associator_reflection tr J Φ Φi s1 s1i s2l s2li q12 q23 hJ hΦ' h1' h2 hs hP hq]
  exact trace_mul_cube_add_inv_cube tr q12 _ _ E τ hWV hVW hVE hEV hCH hQ hQE

end QOU.MassTheory.AssociatorChargeReflection
