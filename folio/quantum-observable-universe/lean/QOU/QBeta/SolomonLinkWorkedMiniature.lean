/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Defs
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.Ring

/-!
# Section 0.4 Worked Miniature: The Positive Solomon Link `T(2,4)` from Braid Word to Polynomial

Constructive Stage-`T2` ring-first formalization over generic `[CommRing R]` and arbitrary
(possibly non-commutative) `R`-algebras `[Ring A] [Algebra R A]` (`0 sorry`, `0` custom axioms,
`0` coordinate array types, `0` classical choice tactics, `0` division-ring or Archimedean
imports, `0` measured literals) backing `prose:intro-worked-miniature`
(`sec:introduction-worked-miniature`):

1. **Hecke Algebra Reduction of `σ₁⁴` (`sigma_fourth_hecke_normal_form`):**
   From the single quadratic Hecke relation `s * s = h • s + 1` in any `R`-algebra `A`, squaring
   reduces the four-crossing positive Solomon braid `σ₁⁴` (`W^±` on `B₂`) to the linear normal form
   `s ^ 4 = (h ^ 3 + 2 * h) • s + (h ^ 2 + 1)`, collapsing to `s ^ 4 = 1` at `h = 0` (`q = 1`).
2. **Cleared Convention-D Markov Trace (`cleared_trace_sigma_fourth_conventionD`):**
   Over any `[CommRing R]` with `q * qInv = 1`, `h = q - qInv`, and cleared Convention-D Markov
   parameter `z * (q ^ 2 + 1) = q ^ 3`, the trace functional
   `traceSigmaFourth h z = (h ^ 3 + 2 * h) * z + (h ^ 2 + 1)` satisfies
   `q ^ 2 * (q ^ 2 + 1) * traceSigmaFourth (q - qInv) z = q ^ 8 + q ^ 4 - q ^ 2 + 1`
   (collapsing to `traceSigmaFourth 0 z = 1` at `q = qInv = 1`).
3. **Solomon Link Jones Invariant & Negative Markov Stabilisation (`cleared_jones_solomon_link_conventionD`):**
   Normalising `traceSigmaFourth` on `n = 2` strands with writhe `e = 4` by `q⁻⁸ (q + q⁻¹)` cancels
   `q ^ 2 + 1` division-freely over `[CommRing R]` to give the exact Laurent polynomial
   `q⁻³ + q⁻⁷ - q⁻⁹ + q⁻¹¹` (`q ^ 11 * V(T(2,4)) = q ^ 8 + q ^ 4 - q ^ 2 + 1`, reducing to `2` at
   `q = 1`), and agrees identically with the negatively Markov-stabilised three-strand muon braid
   `σ₁⁴ σ₂⁻¹ ∈ B₃` (`n = 3`, `e = 3`, trace `(z - h) · tr_M(σ₁⁴)`).

-- Ref: [jones1987] V. F. R. Jones, Ann. of Math. (2) 126 (1987) 335-388
-- Ref: [kassel2008] C. Kassel and V. Turaev, Braid Groups, GTM 247, Springer (2008)
-- Ref: [leitner2026] QOU Section 0.4 worked miniature, prose:intro-worked-miniature
-/

set_option autoImplicit false

namespace QOU.QBeta.SolomonLinkWorkedMiniature

/-! ## 1. Hecke Algebra Normal Form of `σ₁⁴` -/

/-- In any (possibly non-commutative) `R`-algebra `A`, a generator `s : A` satisfying the Hecke
quadratic relation `s * s = algebraMap R A h * s + 1` satisfies the cubic normal form
`s ^ 3 = algebraMap R A (h ^ 2 + 1) * s + algebraMap R A h`. -/
theorem sigma_cube_hecke_normal_form
    {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (h : R) (s : A) (hs : s * s = algebraMap R A h * s + 1) :
    s ^ 3 = algebraMap R A (h ^ 2 + 1) * s + algebraMap R A h := by
  have hs2 : s ^ 2 = algebraMap R A h * s + 1 := by
    simpa [sq] using hs
  calc s ^ 3 = s ^ 2 * s := by noncomm_ring
    _ = (algebraMap R A h * s + 1) * s := by rw [hs2]
    _ = algebraMap R A h * (s * s) + s := by noncomm_ring
    _ = algebraMap R A h * (algebraMap R A h * s + 1) + s := by rw [hs]
    _ = (algebraMap R A h * algebraMap R A h + 1) * s + algebraMap R A h := by noncomm_ring
    _ = algebraMap R A (h ^ 2 + 1) * s + algebraMap R A h := by
      rw [map_add, map_pow, map_one]
      noncomm_ring

/-- **Step 2 of the Worked Miniature (`sigma_fourth_hecke_normal_form`):**
In any (possibly non-commutative) `R`-algebra `A`, `s * s = algebraMap R A h * s + 1` implies
`s ^ 4 = algebraMap R A (h ^ 3 + 2 * h) * s + algebraMap R A (h ^ 2 + 1)`, collapsing to `s ^ 4 = 1`
at the undeformed point `h = 0`. -/
theorem sigma_fourth_hecke_normal_form
    {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
    (h : R) (s : A) (hs : s * s = algebraMap R A h * s + 1) :
    s ^ 4 = algebraMap R A (h ^ 3 + 2 * h) * s + algebraMap R A (h ^ 2 + 1) ∧
    (h = 0 → s ^ 4 = 1) := by
  have hc := sigma_cube_hecke_normal_form h s hs
  have h4 : s ^ 4 = algebraMap R A (h ^ 3 + 2 * h) * s + algebraMap R A (h ^ 2 + 1) := by
    calc s ^ 4 = s ^ 3 * s := by noncomm_ring
      _ = (algebraMap R A (h ^ 2 + 1) * s + algebraMap R A h) * s := by rw [hc]
      _ = algebraMap R A (h ^ 2 + 1) * (s * s) + algebraMap R A h * s := by noncomm_ring
      _ = algebraMap R A (h ^ 2 + 1) * (algebraMap R A h * s + 1) + algebraMap R A h * s := by
        rw [hs]
      _ = (algebraMap R A (h ^ 2 + 1) * algebraMap R A h + algebraMap R A h) * s +
            algebraMap R A (h ^ 2 + 1) := by noncomm_ring
      _ = algebraMap R A (h ^ 3 + 2 * h) * s + algebraMap R A (h ^ 2 + 1) := by
        rw [← map_mul, ← map_add]
        have hpoly : (h ^ 2 + 1) * h + h = h ^ 3 + 2 * h := by ring
        rw [hpoly]
  refine ⟨h4, fun hh0 => ?_⟩
  rw [h4, hh0]
  have h0a : (0 : R) ^ 3 + 2 * (0 : R) = 0 := by ring
  have h0b : (0 : R) ^ 2 + 1 = 1 := by ring
  rw [h0a, h0b, map_zero, map_one, zero_mul, zero_add]

/-! ## 2. Cleared Convention-D Markov Trace of `σ₁⁴` -/

/-- Linear Markov-trace readout `(h³ + 2h) z + (h² + 1)` of `σ₁⁴` under `tr_M(1) = 1`, `tr_M(σ₁) = z`. -/
def traceSigmaFourth {R : Type*} [CommRing R] (h z : R) : R :=
  (h ^ 3 + 2 * h) * z + (h ^ 2 + 1)

/-- **Step 3a of the Worked Miniature (`cleared_trace_sigma_fourth_conventionD`):**
Over any `[CommRing R]` with `q * qInv = 1` and Convention-D Markov relation `z * (q ^ 2 + 1) = q ^ 3`,
`q ^ 2 * (q ^ 2 + 1) * traceSigmaFourth (q - qInv) z = q ^ 8 + q ^ 4 - q ^ 2 + 1`, and at the
undeformed point `q = qInv = 1` (`h = 0`) the trace equals `1`. -/
theorem cleared_trace_sigma_fourth_conventionD
    {R : Type*} [CommRing R] (q qInv z : R)
    (hinv : q * qInv = 1) (hD : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * (q ^ 2 + 1) * traceSigmaFourth (q - qInv) z = q ^ 8 + q ^ 4 - q ^ 2 + 1 ∧
    traceSigmaFourth (0 : R) z = 1 := by
  refine ⟨?_, by unfold traceSigmaFourth; ring⟩
  unfold traceSigmaFourth
  calc q ^ 2 * (q ^ 2 + 1) * (((q - qInv) ^ 3 + 2 * (q - qInv)) * z + ((q - qInv) ^ 2 + 1))
      = q ^ 2 * ((q - qInv) ^ 3 + 2 * (q - qInv)) * (z * (q ^ 2 + 1)) +
          q ^ 2 * (q ^ 2 + 1) * ((q - qInv) ^ 2 + 1) := by ring
    _ = q ^ 2 * ((q - qInv) ^ 3 + 2 * (q - qInv)) * q ^ 3 +
          q ^ 2 * (q ^ 2 + 1) * ((q - qInv) ^ 2 + 1) := by rw [hD]
    _ = q ^ 2 * ((q ^ 2 - q * qInv) ^ 3 + 2 * q ^ 2 * (q ^ 2 - q * qInv)) +
          (q ^ 2 + 1) * ((q ^ 2 - q * qInv) ^ 2 + q ^ 2) := by ring
    _ = q ^ 2 * ((q ^ 2 - 1) ^ 3 + 2 * q ^ 2 * (q ^ 2 - 1)) +
          (q ^ 2 + 1) * ((q ^ 2 - 1) ^ 2 + q ^ 2) := by rw [hinv]
    _ = q ^ 8 + q ^ 4 - q ^ 2 + 1 := by ring

/-! ## 3. Normalised Solomon-Link Jones Polynomial & Negative Markov Stabilisation (`W^±` ↔ `μ^-`) -/

/-- Convention-D Jones invariant `q⁻⁸ (q + q⁻¹) tr_M(σ₁⁴)` of the two-strand Solomon braid
`σ₁⁴ ∈ B₂` (`n = 2`, writhe `e = 4`, the `W^±` boson word). -/
def jonesTwoStrandSolomon {R : Type*} [CommRing R] (q qInv z : R) : R :=
  qInv ^ 8 * (q + qInv) * traceSigmaFourth (q - qInv) z

/-- Convention-D Jones invariant `q⁻⁶ (q + q⁻¹)² ((z - h) tr_M(σ₁⁴))` of the negatively
Markov-stabilised three-strand Solomon braid `σ₁⁴ σ₂⁻¹ ∈ B₃` (`n = 3`, writhe `e = 3`, the muon
word `μ⁻`, where `σ₂⁻¹ = σ₂ - h` gives `tr_M(σ₁⁴ σ₂⁻¹) = (z - h) tr_M(σ₁⁴)`). -/
def jonesThreeStrandMuonStab {R : Type*} [CommRing R] (q qInv z : R) : R :=
  qInv ^ 6 * (q + qInv) ^ 2 * ((z - (q - qInv)) * traceSigmaFourth (q - qInv) z)

/-- Negative-stabilisation unit identity `q² (q + q⁻¹) (z - (q - q⁻¹)) = 1` over `[CommRing R]`
from `q * qInv = 1` and `z * (q² + 1) = q³`. -/
theorem negative_stabilisation_factor_eq_one
    {R : Type*} [CommRing R] (q qInv z : R)
    (hinv : q * qInv = 1) (hD : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 2 * (q + qInv) * (z - (q - qInv)) = 1 := by
  have h1 : q ^ 2 * (q + qInv) * z = q ^ 4 := by
    calc q ^ 2 * (q + qInv) * z
        = q * ((q ^ 2 + q * qInv) * z) := by ring
      _ = q * (z * (q ^ 2 + 1)) := by rw [hinv]; ring
      _ = q * q ^ 3 := by rw [hD]
      _ = q ^ 4 := by ring
  have h2 : q ^ 2 * (q + qInv) * (q - qInv) = q ^ 4 - 1 := by
    calc q ^ 2 * (q + qInv) * (q - qInv)
        = q ^ 4 - (q * qInv) ^ 2 := by ring
      _ = q ^ 4 - 1 := by rw [hinv]; ring
  calc q ^ 2 * (q + qInv) * (z - (q - qInv))
      = q ^ 2 * (q + qInv) * z - q ^ 2 * (q + qInv) * (q - qInv) := by ring
    _ = q ^ 4 - (q ^ 4 - 1) := by rw [h1, h2]
    _ = 1 := by ring

/-- **Step 3b of the Worked Miniature (`cleared_jones_solomon_link_conventionD`):**
Over any `[CommRing R]` with `q * qInv = 1` and `z * (q ^ 2 + 1) = q ^ 3`:
1. The two-strand Solomon-link Jones expression `jonesTwoStrandSolomon q qInv z` equals the exact
   Laurent polynomial `qInv ^ 3 + qInv ^ 7 - qInv ^ 9 + qInv ^ 11`;
2. Clearing `q⁻¹¹` gives `q ^ 11 * jonesTwoStrandSolomon q qInv z = q ^ 8 + q ^ 4 - q ^ 2 + 1`;
3. Negative Markov stabilisation to the three-strand muon braid `σ₁⁴ σ₂⁻¹ ∈ B₃` leaves the
   invariant strictly unchanged (`jonesThreeStrandMuonStab q qInv z = jonesTwoStrandSolomon q qInv z`);
4. At `q = qInv = 1`, the link value reduces to `2` (two unlinked loops). -/
theorem cleared_jones_solomon_link_conventionD
    {R : Type*} [CommRing R] (q qInv z : R)
    (hinv : q * qInv = 1) (hD : z * (q ^ 2 + 1) = q ^ 3) :
    jonesTwoStrandSolomon q qInv z = qInv ^ 3 + qInv ^ 7 - qInv ^ 9 + qInv ^ 11 ∧
    q ^ 11 * jonesTwoStrandSolomon q qInv z = q ^ 8 + q ^ 4 - q ^ 2 + 1 ∧
    jonesThreeStrandMuonStab q qInv z = jonesTwoStrandSolomon q qInv z ∧
    jonesTwoStrandSolomon (1 : R) 1 z = 2 := by
  have htr := (cleared_trace_sigma_fourth_conventionD q qInv z hinv hD).1
  have hfac : qInv ^ 8 * (q + qInv) = qInv ^ 11 * (q ^ 2 * (q ^ 2 + 1)) := by
    calc qInv ^ 8 * (q + qInv)
        = qInv ^ 8 * (q * (q * qInv) ^ 3 + qInv * (q * qInv) ^ 2) := by rw [hinv]; ring
      _ = qInv ^ 11 * (q ^ 2 * (q ^ 2 + 1)) := by ring
  have hj : jonesTwoStrandSolomon q qInv z = qInv ^ 3 + qInv ^ 7 - qInv ^ 9 + qInv ^ 11 := by
    unfold jonesTwoStrandSolomon
    calc qInv ^ 8 * (q + qInv) * traceSigmaFourth (q - qInv) z
        = qInv ^ 11 * (q ^ 2 * (q ^ 2 + 1) * traceSigmaFourth (q - qInv) z) := by
          rw [hfac]; ring
      _ = qInv ^ 11 * (q ^ 8 + q ^ 4 - q ^ 2 + 1) := by rw [htr]
      _ = qInv ^ 3 * (q * qInv) ^ 8 + qInv ^ 7 * (q * qInv) ^ 4 -
            qInv ^ 9 * (q * qInv) ^ 2 + qInv ^ 11 := by ring
      _ = qInv ^ 3 + qInv ^ 7 - qInv ^ 9 + qInv ^ 11 := by rw [hinv]; ring
  have hclr : q ^ 11 * jonesTwoStrandSolomon q qInv z = q ^ 8 + q ^ 4 - q ^ 2 + 1 := by
    rw [hj]
    calc q ^ 11 * (qInv ^ 3 + qInv ^ 7 - qInv ^ 9 + qInv ^ 11)
        = q ^ 8 * (q * qInv) ^ 3 + q ^ 4 * (q * qInv) ^ 7 -
            q ^ 2 * (q * qInv) ^ 9 + (q * qInv) ^ 11 := by ring
      _ = q ^ 8 + q ^ 4 - q ^ 2 + 1 := by rw [hinv]; ring
  have hneg := negative_stabilisation_factor_eq_one q qInv z hinv hD
  have hstab : jonesThreeStrandMuonStab q qInv z = jonesTwoStrandSolomon q qInv z := by
    unfold jonesThreeStrandMuonStab jonesTwoStrandSolomon
    calc qInv ^ 6 * (q + qInv) ^ 2 * ((z - (q - qInv)) * traceSigmaFourth (q - qInv) z)
        = ((q * qInv) ^ 2 * qInv ^ 6) * (q + qInv) ^ 2 *
            ((z - (q - qInv)) * traceSigmaFourth (q - qInv) z) := by rw [hinv]; ring
      _ = (q ^ 2 * (q + qInv) * (z - (q - qInv))) *
            (qInv ^ 8 * (q + qInv) * traceSigmaFourth (q - qInv) z) := by ring
      _ = 1 * (qInv ^ 8 * (q + qInv) * traceSigmaFourth (q - qInv) z) := by rw [hneg]
      _ = qInv ^ 8 * (q + qInv) * traceSigmaFourth (q - qInv) z := by ring
  have h1 : jonesTwoStrandSolomon (1 : R) 1 z = 2 := by
    unfold jonesTwoStrandSolomon traceSigmaFourth
    ring
  exact ⟨hj, hclr, hstab, h1⟩

end QOU.QBeta.SolomonLinkWorkedMiniature
