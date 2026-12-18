import QOU.BraidsAndKnots.NucleonWeightSpaceQTrace
import QOU.Nuclear.FlavourWeightSplit

/-!
# The ring-coloured trace of the Borromean nucleon `V³`

Bean `qou-99qc`. Owner question 2026-11-21: *"Why are you not doing a trace on the Borromean
ring with the strands?"* Pre-registered in
`computations/probes/borromean_ring_coloured_trace/PREREGISTRATION.md`.

## Setting

`V = K²`, basis `u = e₁` (`K u = q u`) and `d = e₂`; level-2 Jimbo braiding (matrices of
`NucleonWeightSpaceTraces`). The nucleon element `V³ = (σ₁σ₂⁻¹)³` is a pure braid, so its closure
is the Borromean rings with one component per strand. A colouring `c : Fin 3 → {u, d}` gives the
rank-one projector `P_c = P_{c₀} ⊗ P_{c₁} ⊗ P_{c₂}`, and

  `τ_c(b) = Tr(K^{⊗3} P_c ρ(b)) / [2]_q³ = q^{2T³(c)} ⟨c|ρ(b)|c⟩ / [2]_q³`.

On the proton-type space `W_p` (basis `uud, udu, duu`) this is `tauP`, on the neutron-type space
`W_n` (basis `udd, dud, ddu`) it is `tauN` (`tauP_eq_trace_proj`). The normalisation `[2]_q³` is
the corpus's (whole-space trace = convention-D Markov trace, `qtrace_crossing_eq_zD`); it is also
the Reshetikhin–Turaev normalisation with quantum dimension `[2]_q` on each component.

## What is proved

1. **The six colourings** (`borromeanV3A_diag_*`, `borromeanV3B_diag_*`): closed forms of the
   diagonal entries. They are not constant on a class: `⟨udu|V³|udu⟩ = 1` while
   `⟨uud|V³|uud⟩ = 1 − (q−1)³(q+1)³` (`borromeanV3A_diag_zero_sub_one`).
2. **Not a link invariant** (`conj_s1sq_V3A_diag_one`, `conj_s2sq_V3B_diag_one`,
   `tauP_not_conj_invariant`): conjugating `V³` by the pure braid `σ₁²` (or `σ₂²`) does not change
   the closure but changes the `udu` (resp. `dud`) entry by `∓(q−1)³(q+1)³(q⁴+1)(q⁴−q²+1)/q⁸`.
   So "the flavour of a ring" is not a well-defined label on the closed Borromean rings: it is a
   boundary condition on the open braid. Scope (b), invariant: the strand-tracked crossing
   `P·Ř = R₀ + h·E` (`strand_crossing_pos`, `strand_crossing_neg`) has a flavour-changing part, so
   flavour is not conserved along a component. Colouring by representations (Habiro's coloured
   Jones of the Borromean rings, `library/1172-3`) is invariant; `u` and `d` are weights of the one
   representation `V`, not representations.
3. **Two invariant versions, and both give `τ_p = q² τ_n`.**
   * Class sums (`sum_tauP_eq_epsP`, `sum_tauN_eq_epsN`): the sum over one class is the
     already-scored `ε_p`, `ε_n` of `FlavourWeightSplit`; `epsP_V3_eq_qsq_mul_epsN_V3`.
   * W-free strict colouring (`strictAmp_V3`): keeping only `R₀` (each component keeps its
     flavour) the amplitude is `Π q^{±[c_a = c_b]}`, and it is `1` for every colouring because
     every pair of strands crosses once with each sign (`track_v3`, Borromean pairwise linking
     number `0`). So `τ^{strict}_c = kWeight c / [2]_q³` and the braid drops out
     (`tauStrict_V3`, `strict_class_diff`).
4. **Flip** (`flip_diag`): `⟨flip c|V³|flip c⟩(q) = ⟨c|(σ₁⁻¹σ₂)³|c⟩(q⁻¹)`, the `u ↔ d` flip is
   mirror plus bar.
5. **Two-term insertions per colouring** (`allPairsP_diag`, `allPairsN_connected_diag`,
   `adjacentP_diag`, `adjacentN_diag`): the covariant all-pairs insertion is a scalar on each
   class (`0` on `W_p`, `−1/3` on `W_n`), so its connected part vanishes colouring by colouring;
   the adjacent insertion (non-covariant, labelled comparison) weights the three colourings by
   `(2,−4,2)/9` and `(−1,−4,−1)/9`.

No numerical value enters. Generic `[CommRing R]`: inverses are `Ring.inverse`, nonvanishing
hypotheses are `IsUnit` (over a field, `x⁻¹` and `x ≠ 0`). Only the field forms of the diagonal
entries used by `NucleonSplitV3Diagonal` sit in the final `[Field R]` section.
-/

noncomputable section

namespace QOU.BraidsAndKnots.BorromeanRingColouredTrace

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm
open QOU.BraidsAndKnots.NucleonWeightSpaceQTrace
open QOU.QBeta.FlavourWeightSplit

variable {R : Type*} [CommRing R]

/-! ## 1. Definition -/

/-- Ring-coloured trace on the proton-type space `W_p` (colourings `uud, udu, duu`). -/
def tauP (q : R) (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) : R :=
  q * M i i * Ring.inverse (qd2 q ^ 3)

/-- Ring-coloured trace on the neutron-type space `W_n` (colourings `udd, dud, ddu`). -/
def tauN (q : R) (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) : R :=
  Ring.inverse q * M i i * Ring.inverse (qd2 q ^ 3)

/-- `P_c` restricted to a weight space is the diagonal unit `Pi.single i 1`; the coloured trace is
the `K`-weighted trace of `P_c ρ(b)`. -/
theorem tauP_eq_trace_proj (q : R) (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) :
    tauP q M i = trace (Kp q * (diagonal (Pi.single i 1) * M)) * Ring.inverse (qd2 q ^ 3) := by
  unfold tauP Kp
  rw [Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, smul_eq_mul]
  congr 2
  fin_cases i <;> simp [Matrix.trace, Matrix.diagonal_mul, Pi.single_apply]

theorem tauN_eq_trace_proj (q : R) (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) :
    tauN q M i = trace (Kn q * (diagonal (Pi.single i 1) * M)) * Ring.inverse (qd2 q ^ 3) := by
  unfold tauN Kn
  rw [Matrix.smul_mul, Matrix.one_mul, Matrix.trace_smul, smul_eq_mul]
  congr 2
  fin_cases i <;> simp [Matrix.trace, Matrix.diagonal_mul, Pi.single_apply]

/-! ## 2. The six colourings of `V³` -/

theorem borromeanV3A_diag_zero (q : R) (hq : IsUnit q) :
    borromeanV3A q 0 0 = -(q ^ 2 - 2) * (q ^ 4 - q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  simp [borromeanV3A, borromeanVA, A₁, A₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (3*q^4 - 3*q^3*Ring.inverse q + q^2*Ring.inverse q^2 - 3*q^2
      + q*Ring.inverse q + 2) * e

theorem borromeanV3A_diag_one (q : R) (hq : IsUnit q) : borromeanV3A q 1 1 = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [borromeanV3A, borromeanVA, A₁, A₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (1) * e

theorem borromeanV3A_diag_two (q : R) (hq : IsUnit q) :
    borromeanV3A q 2 2 = (2 * q ^ 2 - 1) * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 6 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [borromeanV3A, borromeanVA, A₁, A₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (-q*Ring.inverse q*(2*q^4*Ring.inverse q^4
      + 2*q^3*Ring.inverse q^3 - 3*q^2*Ring.inverse q^4
      + 2*q^2*Ring.inverse q^2 - 3*q*Ring.inverse q^3 + q*Ring.inverse q + 3*Ring.inverse q^4
      + 1)) * e

theorem borromeanV3B_diag_zero (q : R) (hq : IsUnit q) :
    borromeanV3B q 0 0 = (q ^ 6 - 2 * q ^ 4 + 3 * q ^ 2 - 1) * Ring.inverse q ^ 4 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [borromeanV3B, borromeanVB, B₁, B₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (-q*Ring.inverse q*(q^4*Ring.inverse q^2
      + q^3*Ring.inverse q - 2*q^2*Ring.inverse q^2 + q^2 - 2*q*Ring.inverse q
      + 3*Ring.inverse q^2 + 1)) * e

theorem borromeanV3B_diag_one (q : R) (hq : IsUnit q) :
    borromeanV3B q 1 1 =
      -(q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) *
        Ring.inverse q ^ 6 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [borromeanV3B, borromeanVB, B₁, B₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (q^11*Ring.inverse q^5 + q^10*Ring.inverse q^4 - 4*q^9*Ring.inverse q^5
      + q^9*Ring.inverse q^3 - 4*q^8*Ring.inverse q^4 + q^8*Ring.inverse q^2
      + 7*q^7*Ring.inverse q^5 - 4*q^7*Ring.inverse q^3 + q^7*Ring.inverse q
      + 7*q^6*Ring.inverse q^4 - 4*q^6*Ring.inverse q^2 + q^6 - 9*q^5*Ring.inverse q^5
      + 7*q^5*Ring.inverse q^3 - 4*q^5*Ring.inverse q - 9*q^4*Ring.inverse q^4
      + 7*q^4*Ring.inverse q^2 + 2*q^4
      + 7*q^3*Ring.inverse q^5 - 9*q^3*Ring.inverse q^3 - 8*q^3*Ring.inverse q
      + 7*q^2*Ring.inverse q^4
      + 11*q^2*Ring.inverse q^2 - 4*q*Ring.inverse q^5 - 8*q*Ring.inverse q^3 - q*Ring.inverse q
      + 2*Ring.inverse q^4) * e

theorem borromeanV3B_diag_two (q : R) (hq : IsUnit q) :
    borromeanV3B q 2 2 = -(q ^ 6 - 3 * q ^ 4 + 2 * q ^ 2 - 1) * Ring.inverse q ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  simp [borromeanV3B, borromeanVB, B₁, B₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (q^5*Ring.inverse q + q^4 - 3*q^3*Ring.inverse q - q*Ring.inverse q
      + Ring.inverse q^2) * e

/-- The `uud` colouring is not the `udu` one: the W-exchange part starts at `h³`. -/
theorem borromeanV3A_diag_zero_sub_one (q : R) (hq : IsUnit q) :
    borromeanV3A q 0 0 - 1 = -(q - 1) ^ 3 * (q + 1) ^ 3 := by
  rw [borromeanV3A_diag_zero q hq]; ring

theorem borromeanV3A_diag_two_sub_one (q : R) (hq : IsUnit q) :
    borromeanV3A q 2 2 - 1 = (q - 1) ^ 3 * (q + 1) ^ 3 * Ring.inverse q ^ 6 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [borromeanV3A_diag_two q hq]
  · linear_combination ((q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2 - q*Ring.inverse q
      + 1)*(q^2*Ring.inverse q^2 + q*Ring.inverse q + 1)) * e

theorem borromeanV3B_diag_one_sub_one (q : R) (hq : IsUnit q) :
    borromeanV3B q 1 1 - 1 =
      -(q - 1) ^ 4 * (q + 1) ^ 4 * (q ^ 4 + 1) * Ring.inverse q ^ 6 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [borromeanV3B_diag_one q hq]
  · linear_combination ((q*Ring.inverse q + 1)*(q^2*Ring.inverse q^2 - q*Ring.inverse q
      + 1)*(q^2*Ring.inverse q^2 + q*Ring.inverse q + 1)) * e

/-! ## 3. Not a link invariant -/

/-- Explicit `V³` on `W_p`. -/
theorem borromeanV3A_eq (q : R) (hq : IsUnit q) :
    borromeanV3A q = !![-(q ^ 2 - 2) * (q ^ 4 - q ^ 2 + 1), q * (q - 1) ^ 2 * (q + 1) ^ 2,
        -(q - 1) ^ 2 * (q + 1) ^ 2 * Ring.inverse q ^ 2;
      -(q - 1) ^ 2 * (q + 1) ^ 2 * Ring.inverse q ^ 3, 1,
        (q - 1) ^ 2 * (q + 1) ^ 2 * Ring.inverse q ^ 5;
      (q - 1) ^ 2 * (q + 1) ^ 2 * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 4,
        -(q - 1) ^ 2 * (q + 1) ^ 2 * Ring.inverse q,
        (2 * q ^ 2 - 1) * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 6] := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [borromeanV3A, borromeanVA, A₁, A₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (3*q^4 - 3*q^3*Ring.inverse q + q^2*Ring.inverse q^2 - 3*q^2
      + q*Ring.inverse q + 2) * e
  · linear_combination (-q*(2*q^2 - q*Ring.inverse q - 1)) * e
  · linear_combination (Ring.inverse q*(q^3 - Ring.inverse q)) * e
  · linear_combination (q*Ring.inverse q*(q^2*Ring.inverse q + q - 2*Ring.inverse q)) * e
  · linear_combination (1) * e
  · linear_combination (-q*Ring.inverse q^3*(q^2*Ring.inverse q + q - 2*Ring.inverse q)) * e
  · linear_combination (-q*(q^6*Ring.inverse q^3 + q^5*Ring.inverse q^2 - 3*q^4*Ring.inverse q^3
      + q^4*Ring.inverse q - 3*q^3*Ring.inverse q^2 + q^3
      + 4*q^2*Ring.inverse q^3 - 3*q^2*Ring.inverse q
      + 4*q*Ring.inverse q^2 - 3*Ring.inverse q^3)) * e
  · linear_combination (q^3 - Ring.inverse q) * e
  · linear_combination (-q*Ring.inverse q*(2*q^4*Ring.inverse q^4
      + 2*q^3*Ring.inverse q^3 - 3*q^2*Ring.inverse q^4
      + 2*q^2*Ring.inverse q^2 - 3*q*Ring.inverse q^3 + q*Ring.inverse q + 3*Ring.inverse q^4
      + 1)) * e

/-- Explicit `V³` on `W_n`. -/
theorem borromeanV3B_eq (q : R) (hq : IsUnit q) :
    borromeanV3B q = !![(q ^ 6 - 2 * q ^ 4 + 3 * q ^ 2 - 1) * Ring.inverse q ^ 4,
        -(q - 1) ^ 2 * (q + 1) ^ 2 * (q ^ 3 - q ^ 2 + 1) * (q ^ 3 + q ^ 2 - 1) *
          Ring.inverse q ^ 5,
        (q - 1) ^ 2 * (q + 1) ^ 2 * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 4;
      (q - 1) ^ 2 * (q + 1) ^ 2 * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 5,
        -(q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) *
          Ring.inverse q ^ 6,
        (q - 1) ^ 2 * (q + 1) ^ 2 * (q ^ 3 - q - 1) * (q ^ 3 - q + 1) * Ring.inverse q ^ 5;
      -(q - 1) ^ 2 * (q + 1) ^ 2 * Ring.inverse q ^ 2,
        (q - 1) ^ 2 * (q + 1) ^ 2 * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 3,
        -(q ^ 6 - 3 * q ^ 4 + 2 * q ^ 2 - 1) * Ring.inverse q ^ 2] := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [borromeanV3B, borromeanVB, B₁, B₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (-q*Ring.inverse q*(q^4*Ring.inverse q^2
      + q^3*Ring.inverse q - 2*q^2*Ring.inverse q^2 + q^2 - 2*q*Ring.inverse q
      + 3*Ring.inverse q^2 + 1)) * e
  · linear_combination (q^9*Ring.inverse q^4 + q^8*Ring.inverse q^3 - 3*q^7*Ring.inverse q^4
      + q^7*Ring.inverse q^2 - 3*q^6*Ring.inverse q^3 + q^6*Ring.inverse q
      + 5*q^5*Ring.inverse q^4 - 3*q^5*Ring.inverse q^2 + q^5
      + 5*q^4*Ring.inverse q^3 - 3*q^4*Ring.inverse q - 6*q^3*Ring.inverse q^4
      + 5*q^3*Ring.inverse q^2 + 2*q^3 - 6*q^2*Ring.inverse q^3 - 5*q^2*Ring.inverse q
      + 4*q*Ring.inverse q^4 + 4*q*Ring.inverse q^2 - Ring.inverse q^3) * e
  · linear_combination (-q^7*Ring.inverse q^3 - q^6*Ring.inverse q^2
      + 3*q^5*Ring.inverse q^3 - q^5*Ring.inverse q
      + 3*q^4*Ring.inverse q^2 - q^4 - 4*q^3*Ring.inverse q^3
      + 3*q^3*Ring.inverse q - 4*q^2*Ring.inverse q^2 - q^2 + 3*q*Ring.inverse q^3
      + 2*q*Ring.inverse q - Ring.inverse q^2) * e
  · linear_combination (-Ring.inverse q*(q^7*Ring.inverse q^3
      + q^6*Ring.inverse q^2 - 3*q^5*Ring.inverse q^3
      + q^5*Ring.inverse q - 3*q^4*Ring.inverse q^2 + q^4
      + 4*q^3*Ring.inverse q^3 - 3*q^3*Ring.inverse q + 4*q^2*Ring.inverse q^2
      + q^2 - 3*q*Ring.inverse q^3 - 2*q*Ring.inverse q + Ring.inverse q^2)) * e
  · linear_combination (q^11*Ring.inverse q^5 + q^10*Ring.inverse q^4 - 4*q^9*Ring.inverse q^5
      + q^9*Ring.inverse q^3 - 4*q^8*Ring.inverse q^4 + q^8*Ring.inverse q^2
      + 7*q^7*Ring.inverse q^5 - 4*q^7*Ring.inverse q^3 + q^7*Ring.inverse q
      + 7*q^6*Ring.inverse q^4 - 4*q^6*Ring.inverse q^2 + q^6 - 9*q^5*Ring.inverse q^5
      + 7*q^5*Ring.inverse q^3 - 4*q^5*Ring.inverse q - 9*q^4*Ring.inverse q^4
      + 7*q^4*Ring.inverse q^2 + 2*q^4
      + 7*q^3*Ring.inverse q^5 - 9*q^3*Ring.inverse q^3 - 8*q^3*Ring.inverse q
      + 7*q^2*Ring.inverse q^4
      + 11*q^2*Ring.inverse q^2 - 4*q*Ring.inverse q^5 - 8*q*Ring.inverse q^3 - q*Ring.inverse q
      + 2*Ring.inverse q^4) * e
  · linear_combination (-q^9*Ring.inverse q^4 - q^8*Ring.inverse q^3
      + 4*q^7*Ring.inverse q^4 - q^7*Ring.inverse q^2
      + 4*q^6*Ring.inverse q^3 - q^6*Ring.inverse q - 6*q^5*Ring.inverse q^4
      + 4*q^5*Ring.inverse q^2 - q^5 - 6*q^4*Ring.inverse q^3 + 4*q^4*Ring.inverse q
      + 5*q^3*Ring.inverse q^4 - 6*q^3*Ring.inverse q^2 - q^3 + 5*q^2*Ring.inverse q^3
      + 4*q^2*Ring.inverse q - 3*q*Ring.inverse q^4 - 5*q*Ring.inverse q^2 + 2*Ring.inverse q^3) * e
  · linear_combination (Ring.inverse q*(q^3 - Ring.inverse q)) * e
  · linear_combination (-q^7*Ring.inverse q^2 - q^6*Ring.inverse q + 3*q^5*Ring.inverse q^2 - q^5
      + 3*q^4*Ring.inverse q - 4*q^3*Ring.inverse q^2 - q^3
      + 2*q^2*Ring.inverse q - q*Ring.inverse q^2 + Ring.inverse q^3) * e
  · linear_combination (q^5*Ring.inverse q + q^4 - 3*q^3*Ring.inverse q - q*Ring.inverse q
      + Ring.inverse q^2) * e

/-- Conjugation by the pure braid `σ₁²` changes the `udu` colouring of `V³`. -/
theorem conj_s1sq_V3A_diag_one (q : R) (hq : IsUnit q) :
    (A₁ q * A₁ q * borromeanV3A q * (A₁Inv q * A₁Inv q)) 1 1 - borromeanV3A q 1 1 =
      -(q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 8 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [borromeanV3A_eq q hq]
  simp [A₁, A₁Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (q^13*Ring.inverse q^7 + q^12*Ring.inverse q^6 - 4*q^11*Ring.inverse q^7
      + q^11*Ring.inverse q^5 - 4*q^10*Ring.inverse q^6 + q^10*Ring.inverse q^4
      + 8*q^9*Ring.inverse q^7 - 4*q^9*Ring.inverse q^5 + q^9*Ring.inverse q^3
      + 8*q^8*Ring.inverse q^6 - 4*q^8*Ring.inverse q^4
      + q^8*Ring.inverse q^2 - 11*q^7*Ring.inverse q^7
      + 6*q^7*Ring.inverse q^5 - 4*q^7*Ring.inverse q^3
      + q^7*Ring.inverse q - 7*q^6*Ring.inverse q^6
      + 6*q^6*Ring.inverse q^4 - 4*q^6*Ring.inverse q^2
      + 9*q^5*Ring.inverse q^7 - 4*q^5*Ring.inverse q^5
      + 6*q^5*Ring.inverse q^3 - q^5*Ring.inverse q
      + 3*q^4*Ring.inverse q^6 - 5*q^4*Ring.inverse q^4
      + 3*q^4*Ring.inverse q^2 - 5*q^3*Ring.inverse q^7
      + q^3*Ring.inverse q^5 - 4*q^3*Ring.inverse q^3 - 2*q^3*Ring.inverse q
      + q^2*Ring.inverse q^6 + 3*q^2*Ring.inverse q^4 + 2*q^2*Ring.inverse q^2 - q^2
      + q*Ring.inverse q^7 + q*Ring.inverse q^3
      + 3*q*Ring.inverse q - Ring.inverse q^6 - Ring.inverse q^4 - 2*Ring.inverse q^2) * e

/-- Conjugation by the pure braid `σ₂²` changes the `dud` colouring of `V³`. -/
theorem conj_s2sq_V3B_diag_one (q : R) (hq : IsUnit q) :
    (B₂ q * B₂ q * borromeanV3B q * (B₂Inv q * B₂Inv q)) 1 1 - borromeanV3B q 1 1 =
      (q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 - q ^ 2 + 1) * Ring.inverse q ^ 8 := by
  have e := Ring.mul_inverse_cancel q hq
  rw [borromeanV3B_eq q hq]
  simp [B₂, B₂Inv, Matrix.mul_apply, Fin.sum_univ_three]
  · linear_combination (-Ring.inverse q^2*(q^13*Ring.inverse q^5
      + q^13*Ring.inverse q^3 - q^12*Ring.inverse q^4
      + q^12*Ring.inverse q^2 - 3*q^11*Ring.inverse q^5 - 5*q^11*Ring.inverse q^3
      + q^11*Ring.inverse q + 5*q^10*Ring.inverse q^4 - 4*q^10*Ring.inverse q^2
      + 4*q^9*Ring.inverse q^5
      + 11*q^9*Ring.inverse q^3 - q^9*Ring.inverse q - 10*q^8*Ring.inverse q^4
      + 4*q^8*Ring.inverse q^2
      + q^8 - 4*q^7*Ring.inverse q^5 - 14*q^7*Ring.inverse q^3 - 4*q^7*Ring.inverse q
      + 14*q^6*Ring.inverse q^4 + q^6*Ring.inverse q^2 - 3*q^6 + 2*q^5*Ring.inverse q^5
      + 12*q^5*Ring.inverse q^3
      + 9*q^5*Ring.inverse q - 12*q^4*Ring.inverse q^4 - 5*q^4*Ring.inverse q^2
      + 2*q^4 - q^3*Ring.inverse q^5 - 7*q^3*Ring.inverse q^3 - 7*q^3*Ring.inverse q
      + 7*q^2*Ring.inverse q^4 + 5*q^2*Ring.inverse q^2 - q^2 + 2*q*Ring.inverse q^3
      + 3*q*Ring.inverse q - 2*Ring.inverse q^4 - 2*Ring.inverse q^2)) * e

/-- `A₁Inv` is a two-sided inverse of `A₁`. -/
theorem A₁Inv_mul_A₁ (q : R) (hq : IsUnit q) : A₁Inv q * A₁ q = 1 :=
  Matrix.mul_eq_one_comm.mp (A₁_mul_A₁Inv q hq)

/-- The class sum (the trace) IS invariant under the same conjugation. -/
theorem trace_conj_s1sq_V3A (q : R) (hq : IsUnit q) :
    trace (A₁ q * A₁ q * borromeanV3A q * (A₁Inv q * A₁Inv q)) = trace (borromeanV3A q) := by
  have hinv : (A₁Inv q * A₁Inv q) * (A₁ q * A₁ q) = 1 := by
    rw [mul_assoc, ← mul_assoc (A₁Inv q) (A₁ q), A₁Inv_mul_A₁ q hq, one_mul,
      A₁Inv_mul_A₁ q hq]
  rw [Matrix.trace_mul_comm, ← mul_assoc, hinv, one_mul]

/-- `[2]_q = q + q⁻¹` is a unit whenever `q` and `q² + 1` are. -/
theorem qd2_isUnit (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) : IsUnit (qd2 q) := by
  have e := Ring.mul_inverse_cancel q hq
  rw [qd2, show q + Ring.inverse q = Ring.inverse q * (q ^ 2 + 1) by
    linear_combination (-q) * e]
  exact (isUnit_ringInverse.2 hq).mul hq2

/-- `[2]_q⁻¹ = q / (q² + 1)`. -/
theorem inverse_qd2 (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    Ring.inverse (qd2 q) = q * Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hq2
  have et := Ring.mul_inverse_cancel _ (qd2_isUnit q hq hq2)
  rw [qd2] at et ⊢
  linear_combination (-Ring.inverse (q + Ring.inverse q)) * es +
    (-Ring.inverse (q + Ring.inverse q) * Ring.inverse (q ^ 2 + 1)) * e +
    (q * Ring.inverse (q ^ 2 + 1)) * et

/-- `(q⁻¹)⁻¹ = q` for a unit `q`. -/
theorem inverse_inverse_of_isUnit (q : R) (hq : IsUnit q) : Ring.inverse (Ring.inverse q) = q := by
  have e := Ring.mul_inverse_cancel q hq
  have et := Ring.mul_inverse_cancel _ (isUnit_ringInverse.2 hq)
  linear_combination (-Ring.inverse (Ring.inverse q)) * e + q * et

/-- **The single-colouring trace is not a link invariant.** For `q` with `q`, `q - 1`, `q + 1`,
`q⁴ + 1`, `q⁴ − q² + 1`, `q² + 1` units in a nontrivial ring, the coloured trace `τ_{udu}` takes
different values on `V³` and on its conjugate by `σ₁²`, which have the same closure. -/
theorem tauP_not_conj_invariant [Nontrivial R] (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1))
    (hm : IsUnit (q - 1)) (hp : IsUnit (q + 1)) (h4 : IsUnit (q ^ 4 + 1))
    (h6 : IsUnit (q ^ 4 - q ^ 2 + 1)) :
    tauP q (A₁ q * A₁ q * borromeanV3A q * (A₁Inv q * A₁Inv q)) 1 ≠ tauP q (borromeanV3A q) 1 := by
  intro h
  have hd : IsUnit (Ring.inverse (qd2 q ^ 3)) :=
    isUnit_ringInverse.2 ((qd2_isUnit q hq hq2).pow 3)
  unfold tauP at h
  rw [hd.mul_left_inj, hq.mul_right_inj] at h
  have key := conj_s1sq_V3A_diag_one q hq
  rw [h, sub_self] at key
  have hu : IsUnit (-(q - 1) ^ 3 * (q + 1) ^ 3 * (q ^ 4 + 1) * (q ^ 4 - q ^ 2 + 1) *
      Ring.inverse q ^ 8) :=
    (((((hm.pow 3).neg).mul (hp.pow 3)).mul h4).mul h6).mul ((isUnit_ringInverse.2 hq).pow 8)
  exact hu.ne_zero key.symm

/-! ## 5. The W-free strict colouring -/

/-- The letters of `V³ = (σ₁σ₂⁻¹)³`: position of the crossing and its sign (`true` = positive). -/
def v3Letters : List (Fin 2 × Bool) :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- Strand tracking. `pos p` is the strand at position `p`; a letter at position `i` crosses the
strands at positions `i` and `i + 1` and swaps them. Output: `(strand, strand, sign)`. -/
def track : List (Fin 2 × Bool) → (Fin 3 → Fin 3) → List (Fin 3 × Fin 3 × Bool)
  | [], _ => []
  | (i, s) :: w, pos =>
      (pos i.castSucc, pos i.succ, s) :: track w (pos ∘ Equiv.swap i.castSucc i.succ)

/-- Final position map. -/
def trackPos : List (Fin 2 × Bool) → (Fin 3 → Fin 3) → (Fin 3 → Fin 3)
  | [], pos => pos
  | (i, _) :: w, pos => trackPos w (pos ∘ Equiv.swap i.castSucc i.succ)

/-- `V³` is a pure braid. -/
theorem trackPos_v3 : trackPos v3Letters id = id := by decide

/-- The six crossings of `V³`, by strand: each pair of strands crosses once with each sign
(pairwise linking number `0`). -/
theorem track_v3 :
    track v3Letters id =
      [(0, 1, true), (0, 2, false), (1, 2, true), (1, 0, false), (2, 0, true), (2, 1, false)] := by
  decide

/-- Weight of one crossing in the flavour-preserving part `R₀`: `q^{±1}` if the two strands have
the same flavour, `1` otherwise (`strand_crossing_pos`, `strand_crossing_neg`). -/
def crossWeight (q : R) (c : Fin 3 → Bool) : Fin 3 × Fin 3 × Bool → R
  | (a, b, s) => if c a = c b then (if s then q else Ring.inverse q) else 1

/-- Amplitude of the W-free history: each component keeps its flavour all the way round. -/
def strictAmp (q : R) (c : Fin 3 → Bool) : R := ((track v3Letters id).map (crossWeight q c)).prod

/-- **The W-free amplitude of `V³` is `1` for every colouring.** -/
theorem strictAmp_V3 (q : R) (hq : IsUnit q) (c : Fin 3 → Bool) : strictAmp q c = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  have e' := Ring.inverse_mul_cancel q hq
  unfold strictAmp
  rw [track_v3]
  cases h0 : c 0 <;> cases h1 : c 1 <;> cases h2 : c 2 <;>
    simp [crossWeight, h0, h1, h2, e, e']

/-- The `K^{⊗3}` weight of a colouring (`true` = `u`). -/
def kWeight (q : R) (c : Fin 3 → Bool) : R := ∏ i, (if c i then q else Ring.inverse q)

/-- Strict (W-free) ring-coloured trace. -/
def tauStrict (q : R) (c : Fin 3 → Bool) : R :=
  kWeight q c * strictAmp q c * Ring.inverse (qd2 q ^ 3)

theorem tauStrict_V3 (q : R) (hq : IsUnit q) (c : Fin 3 → Bool) :
    tauStrict q c = kWeight q c * Ring.inverse (qd2 q ^ 3) := by
  rw [tauStrict, strictAmp_V3 q hq, mul_one]

/-- Strict class difference: (one-`u` class) − (two-`u` class) `= 3(q⁻¹ − q)/[2]³`. -/
theorem strict_class_diff (q : R) (hq : IsUnit q) (hq2 : IsUnit (q ^ 2 + 1)) :
    (tauStrict q ![true, false, false] + tauStrict q ![false, true, false] +
        tauStrict q ![false, false, true]) -
      (tauStrict q ![true, true, false] + tauStrict q ![true, false, true] +
        tauStrict q ![false, true, true]) =
      -3 * q ^ 2 * (q - 1) * (q + 1) * Ring.inverse ((q ^ 2 + 1) ^ 3) := by
  have e := Ring.mul_inverse_cancel q hq
  have es := Ring.mul_inverse_cancel _ hq2
  simp only [tauStrict_V3 q hq, kWeight, Fin.prod_univ_three, ← Ring.inverse_pow,
    inverse_qd2 q hq hq2]
  simp
  · linear_combination (-3*q^2*Ring.inverse (q ^ 2 + 1)^3*(q^2 - q*Ring.inverse q - 1)) * e

/-! ## 6. Class sums: the already-scored components, and `ε_p = q² ε_n` -/

theorem sum_tauP_eq_epsP (q : R) (M : Matrix (Fin 3) (Fin 3) R) :
    tauP q M 0 + tauP q M 1 + tauP q M 2 = epsP q M := by
  unfold tauP epsP; rw [Matrix.trace, Fin.sum_univ_three]; simp; ring

theorem sum_tauN_eq_epsN (q : R) (M : Matrix (Fin 3) (Fin 3) R) :
    tauN q M 0 + tauN q M 1 + tauN q M 2 = epsN q M := by
  unfold tauN epsN; rw [Matrix.trace, Fin.sum_univ_three]; simp; ring

theorem epsP_V3_eq_qsq_mul_epsN_V3 (q : R) (hq : IsUnit q) :
    epsP q (borromeanV3A q) = q ^ 2 * epsN q (borromeanV3B q) := by
  have e := Ring.mul_inverse_cancel q hq
  unfold epsP epsN
  rw [trace_borromeanV3A q hq, trace_borromeanV3B q hq]
  · linear_combination (q*Ring.inverse q^6*Ring.inverse (qd2 q ^ 3)*(q^12 - 3*q^10
      + 3*q^8 - 5*q^6 + 3*q^4 - 3*q^2 + 1)) * e

/-! ## 7. Flip `u ↔ d` = mirror + bar -/

/-- The mirror word `(σ₁⁻¹σ₂)³` on `W_p`. -/
def mirrorV3A (q : R) : Matrix (Fin 3) (Fin 3) R :=
  (A₁Inv q * A₂ q) * (A₁Inv q * A₂ q) * (A₁Inv q * A₂ q)

/-- `⟨flip c|V³|flip c⟩(q) = ⟨c|(σ₁⁻¹σ₂)³|c⟩(q⁻¹)`; `flip` sends `udd, dud, ddu` to
`duu, udu, uud`, i.e. reverses the index. -/
theorem flip_diag (q : R) (hq : IsUnit q) (i : Fin 3) :
    borromeanV3B q i i = mirrorV3A (Ring.inverse q) i.rev i.rev := by
  have e := Ring.mul_inverse_cancel q hq
  fin_cases i <;>
    simp [borromeanV3B, borromeanVB, B₁, B₂Inv, mirrorV3A, A₁Inv, A₂, Matrix.mul_apply,
        Fin.sum_univ_three, Fin.rev, inverse_inverse_of_isUnit q hq]
  · ring
  · ring
  · ring

/-! ## 8. Two-term insertions, colouring by colouring -/

/-- Covariant all-pairs on `W_p`: zero on every colouring. -/
theorem allPairsP_diag (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) :
    ((Q12p + Q23p + Q13p : Matrix (Fin 3) (Fin 3) R) * M) i i = 0 := by
  rw [QPairP_eq_sum, QPairP, Matrix.zero_mul]; rfl

/-- Covariant all-pairs on `W_n`, connected: zero on every colouring (ninth-units of
`NucleonWeightSpaceTwoTerm` §8, so the static part is `3·M i i`). -/
theorem allPairsN_connected_diag (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) :
    ((Q12n + Q23n + Q13n : Matrix (Fin 3) (Fin 3) R) * M) i i + 3 * M i i = 0 := by
  rw [QPairN_eq_sum, QPairN, Matrix.smul_mul, Matrix.one_mul, Matrix.smul_apply,
    smul_eq_mul]
  ring

/-- Adjacent insertion on `W_p` (non-covariant, labelled comparison). -/
theorem adjacentP_diag (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) :
    ((Q12p + Q23p : Matrix (Fin 3) (Fin 3) R) * M) i i = ![2, -4, 2] i * M i i := by
  fin_cases i <;> simp [Q12p, Q23p, Matrix.mul_apply, Fin.sum_univ_three] <;> (try left) <;> ring

/-- Adjacent insertion on `W_n` (non-covariant, labelled comparison). -/
theorem adjacentN_diag (M : Matrix (Fin 3) (Fin 3) R) (i : Fin 3) :
    ((Q12n + Q23n : Matrix (Fin 3) (Fin 3) R) * M) i i = ![-1, -4, -1] i * M i i := by
  fin_cases i <;> simp [Q12n, Q23n, Matrix.mul_apply, Fin.sum_univ_three] <;> (try left) <;> ring

/-! ## 9. The strand-tracked Jimbo crossing: a flavour-preserving part and a W-exchange part -/

/-- The position swap on `C² ⊗ C²` (basis `uu, ud, du, dd`). -/
def swap4 : Matrix (Fin 4) (Fin 4) R := !![1, 0, 0, 0; 0, 0, 1, 0; 0, 1, 0, 0; 0, 0, 0, 1]

/-- Unit matrix at row `1` (`ud`), column `2` (`du`): raise the left strand `d → u`. -/
def eUD : Matrix (Fin 4) (Fin 4) R := !![0, 0, 0, 0; 0, 0, 1, 0; 0, 0, 0, 0; 0, 0, 0, 0]

/-- Unit matrix at row `2` (`du`), column `1` (`ud`): lower the left strand `u → d`. -/
def eDU : Matrix (Fin 4) (Fin 4) R := !![0, 0, 0, 0; 0, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 0]

/-- Inverse Jimbo crossing. -/
noncomputable def crossingRInv (q : R) : Matrix (Fin 4) (Fin 4) R :=
  !![Ring.inverse q, 0, 0, 0; 0, -(q - Ring.inverse q), 1, 0; 0, 1, 0, 0; 0, 0, 0, Ring.inverse q]

theorem crossingR_mul_inv (q : R) (hq : IsUnit q) : crossingR q * crossingRInv q = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [crossingR, crossingRInv, Matrix.mul_apply, Fin.sum_univ_four]
  · linear_combination (1) * e
  · linear_combination (1) * e

/-- Positive crossing, labelled by strand: `R₀ = diag(q,1,1,q)` plus `h` times a W exchange. -/
theorem strand_crossing_pos (q : R) :
    swap4 * crossingR q = diagonal ![q, 1, 1, q] + (q - Ring.inverse q) • eUD := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [swap4, crossingR, eUD, Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal]

/-- Negative crossing, labelled by strand: `R₀' = diag(q⁻¹,1,1,q⁻¹)` minus `h` times the opposite
exchange. -/
theorem strand_crossing_neg (q : R) :
    swap4 * crossingRInv q =
      diagonal ![Ring.inverse q, 1, 1, Ring.inverse q] - (q - Ring.inverse q) • eDU := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [swap4, crossingRInv, eDU, Matrix.mul_apply, Fin.sum_univ_four, Matrix.diagonal]

/-! ## 10. Over a field: the field forms of the diagonal entries used by `NucleonSplitV3Diagonal` -/

section FieldForms

variable {R : Type*} [Field R]

/-! ### Field forms of the diagonal entries (`x⁻¹ = 1/x`) -/

theorem borromeanV3A_diag_two_field (q : R) (hq : q ≠ 0) :
    borromeanV3A q 2 2 = (2 * q ^ 2 - 1) * (q ^ 4 - q ^ 2 + 1) / q ^ 6 := by
  rw [borromeanV3A_diag_two q hq.isUnit, Ring.inverse_eq_inv', div_eq_mul_inv, inv_pow]

theorem borromeanV3B_diag_zero_field (q : R) (hq : q ≠ 0) :
    borromeanV3B q 0 0 = (q ^ 6 - 2 * q ^ 4 + 3 * q ^ 2 - 1) / q ^ 4 := by
  rw [borromeanV3B_diag_zero q hq.isUnit, Ring.inverse_eq_inv', div_eq_mul_inv, inv_pow]

theorem borromeanV3B_diag_one_field (q : R) (hq : q ≠ 0) :
    borromeanV3B q 1 1 =
      -(q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1) / q ^ 6 := by
  rw [borromeanV3B_diag_one q hq.isUnit, Ring.inverse_eq_inv', div_eq_mul_inv, inv_pow]

theorem borromeanV3B_diag_two_field (q : R) (hq : q ≠ 0) :
    borromeanV3B q 2 2 = -(q ^ 6 - 3 * q ^ 4 + 2 * q ^ 2 - 1) / q ^ 2 := by
  rw [borromeanV3B_diag_two q hq.isUnit, Ring.inverse_eq_inv', div_eq_mul_inv, inv_pow]

end FieldForms

end QOU.BraidsAndKnots.BorromeanRingColouredTrace
