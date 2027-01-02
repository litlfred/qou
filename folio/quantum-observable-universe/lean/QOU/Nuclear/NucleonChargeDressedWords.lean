import QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

/-!
# Distinct proton and neutron words: the crossing-local charge dressing (C2 replaced)

Beans `qou-2skq` (this item), `qou-myts` (compute-accuracy epic), item C1 route 2. Owner, 2026-11-27: *"Build different
proton and neutron elements. Use uud and udd words under the three-colour working assumption.
This changes C2"*.

## Why a new element is needed

`QOU.QBeta.NucleonSplitSingleElement` (PR #9453) proves that one braid-algebra element used for
both nucleons has equal plain traces on `W_p` (`uud, udu, duu`) and `W_n` (`udd, dud, ddu`); only
the Cartan weight `K` separates them. The three-colour working assumption (2026-11-22) does not
change this: the colour singlet `ε_q` is one-dimensional and shared by `p` and `n`, and on it the
strand braid is `−q⁻¹` times the flavour braid (`JimboGl3Singlet.singlet_unique`,
`ColourSingletDownstream.trace_word_smul`). So colour multiplies both nucleons by the same factor,
and a word-dependent split has to carry flavour inside the word.

## The construction

A strand carries a flavour, and at a crossing `σ_k` the two strands that meet are strands `k` and
`k+1`. Dress each letter with the product of their charges:

    σ_k^{±1}  ↦  σ_k^{±1} · (1 + c · Q_k Q_{k+1}),     Q = diag(a, b)  (u ↦ a, d ↦ b).

`Q_k Q_{k+1}` is diagonal in the flavour basis and symmetric in the two strands, so it commutes
with the Jimbo crossing on those strands (`chP12_comm`, …): the dressing does not depend on whether
it is put before or after the crossing. It is **not** in the image of the braid algebra, so the
single-element theorem does not apply to it. On the weight spaces it is the diagonal matrix of the
charge products of the strands at the crossing positions:

| basis | `Q₁Q₂` | `Q₂Q₃` |
|---|---|---|
| `uud, udu, duu` | `a², ab, ab` | `ab, ab, a²` |
| `udd, dud, ddu` | `ab, ab, b²` | `b², ab, ab` |

The proton and neutron elements are the dressed `V³ = (σ₁σ₂⁻¹)³` on `W_p` and on `W_n`:
`Mp = (σ₁ D₁₂ σ₂⁻¹ D₂₃)³` read with the `uud` labels, `Mn` the same word read with the `udd` labels.

## What is proved (generic field, no number enters)

* `chP12_comm`, `chP23_comm`, `chN12_comm`, `chN23_comm`: the dressing commutes with its crossing.
* `Lp_eq`, `Ln_eq`: closed forms of one period `σ₁D₁₂σ₂⁻¹D₂₃` on each weight space.
* `trace_dressed_split`: `tr Mn − tr Mp = c·(a − b)·(1 + abc)³·G(q,a,b,c)/q⁶`, with `G` explicit.
* `trace_dressed_split_zero_of_c` (undressed: back to `tr_n = tr_p`, consistent with PR #9453),
  `trace_dressed_split_zero_of_charge_eq` (equal charges: no split).
* `trace_dressed_split_ne_zero`: the split is non-zero whenever `c ≠ 0`, `a ≠ b`, `1 + abc ≠ 0`
  and `G ≠ 0`. So with distinct quark charges, the dressed `uud` and `udd` words are distinct
  elements whose traces differ, and the difference depends on the word through `G`.
* `firstOrder_eq`: the coefficient of `c` in the split is `3(a − b)·(a·G₁(q) + b·G₂(q))/q⁶`.
* §5, charges in the ruled photon's weights: `ac_eq_zero_of_photon_factorisation` (the dressed
  `V³` equals the ruled photon pair with the dressed vertex only if `a·c = 0`, away from listed
  degenerate loci) and `trace_photonPair_split` (the dressed photon pair splits at order `(q²−1)⁴`).

`NucleonElementsAreChargeDressed` states the replacement for conjecture C2 as a `Prop` class with
no instance. Nothing here assigns a value to the coupling `c`; it is the same undetermined coupling
as the two-term `c_em`, and route 1 of the nucleon split (the Gibbs map) is the thread deriving it.
The charges are left generic; the quark charges `2/3, −1/3` are one instance. No measured value
enters this file. Numbers at the proton `q₀` are in
`computations/probes/nucleon_charge_dressed_words_probe.py`.

-- Ref: [leitner2026] docs/audits/2026-11-27-nucleon-charge-dressed-words.md
-- Ref: [leitner2026] docs/audits/2026-11-27-nucleon-split-single-element-theorem.md
-- Ref: [leitner2026] docs/audits/2026-11-22-strand-colour-downstream-impact.md
-/

noncomputable section

namespace QOU.QBeta.NucleonChargeDressedWords

open Matrix
open QOU.BraidsAndKnots.NucleonWeightSpaceTraces
open QOU.BraidsAndKnots.NucleonWeightSpaceTwoTerm

variable {R : Type*} [CommRing R]

local notation "ri" => Ring.inverse

/-! ## 1. The charge products at the two crossing positions -/

/-- `Q₁Q₂` on `W_p` (basis `uud, udu, duu`). -/
def chP12 (a b : R) : Matrix (Fin 3) (Fin 3) R := !![a * a, 0, 0; 0, a * b, 0; 0, 0, a * b]
/-- `Q₂Q₃` on `W_p`. -/
def chP23 (a b : R) : Matrix (Fin 3) (Fin 3) R := !![a * b, 0, 0; 0, a * b, 0; 0, 0, a * a]
/-- `Q₁Q₂` on `W_n` (basis `udd, dud, ddu`). -/
def chN12 (a b : R) : Matrix (Fin 3) (Fin 3) R := !![a * b, 0, 0; 0, a * b, 0; 0, 0, b * b]
/-- `Q₂Q₃` on `W_n`. -/
def chN23 (a b : R) : Matrix (Fin 3) (Fin 3) R := !![b * b, 0, 0; 0, a * b, 0; 0, 0, a * b]

theorem chP12_comm (q a b : R) : A₁ q * chP12 a b = chP12 a b * A₁ q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [A₁, chP12, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem chP23_comm (q a b : R) : A₂ q * chP23 a b = chP23 a b * A₂ q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [A₂, chP23, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem chN12_comm (q a b : R) : B₁ q * chN12 a b = chN12 a b * B₁ q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [B₁, chN12, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem chN23_comm (q a b : R) : B₂ q * chN23 a b = chN23 a b * B₂ q := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [B₂, chN23, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

/-! ## 2. The dressed words -/

/-- The dressing `1 + c·Q₁Q₂` on `W_p`, written out. -/
def dP12 (c a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1 + c * (a * a), 0, 0; 0, 1 + c * (a * b), 0; 0, 0, 1 + c * (a * b)]
/-- `1 + c·Q₂Q₃` on `W_p`. -/
def dP23 (c a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1 + c * (a * b), 0, 0; 0, 1 + c * (a * b), 0; 0, 0, 1 + c * (a * a)]
/-- `1 + c·Q₁Q₂` on `W_n`. -/
def dN12 (c a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1 + c * (a * b), 0, 0; 0, 1 + c * (a * b), 0; 0, 0, 1 + c * (b * b)]
/-- `1 + c·Q₂Q₃` on `W_n`. -/
def dN23 (c a b : R) : Matrix (Fin 3) (Fin 3) R :=
  !![1 + c * (b * b), 0, 0; 0, 1 + c * (a * b), 0; 0, 0, 1 + c * (a * b)]

theorem dP12_eq (c a b : R) : dP12 c a b = 1 + c • chP12 a b := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dP12, chP12, Matrix.one_apply]
theorem dP23_eq (c a b : R) : dP23 c a b = 1 + c • chP23 a b := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dP23, chP23, Matrix.one_apply]
theorem dN12_eq (c a b : R) : dN12 c a b = 1 + c • chN12 a b := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dN12, chN12, Matrix.one_apply]
theorem dN23_eq (c a b : R) : dN23 c a b = 1 + c • chN23 a b := by
  ext i j; fin_cases i <;> fin_cases j <;> simp [dN23, chN23, Matrix.one_apply]

/-- One period `σ₁ (1 + c Q₁Q₂) σ₂⁻¹ (1 + c Q₂Q₃)` on `W_p`. -/
def Lp (q c a b : R) : Matrix (Fin 3) (Fin 3) R :=
  A₁ q * dP12 c a b * A₂Inv q * dP23 c a b

/-- The same period on `W_n`. -/
def Ln (q c a b : R) : Matrix (Fin 3) (Fin 3) R :=
  B₁ q * dN12 c a b * B₂Inv q * dN23 c a b

/-- The dressed proton element: the `uud` reading of the dressed `V³`. -/
def Mp (q c a b : R) : Matrix (Fin 3) (Fin 3) R := Lp q c a b ^ 3

/-- The dressed neutron element: the `udd` reading of the dressed `V³`. -/
def Mn (q c a b : R) : Matrix (Fin 3) (Fin 3) R := Ln q c a b ^ 3

theorem Lp_eq (q c a b : R) :
    Lp q c a b =
      !![-(q - ri q) * q * (1 + a * a * c) * (1 + a * b * c),
          q * (1 + a * a * c) * (1 + a * b * c), 0;
        0, 0, ri q * (1 + a * a * c) * (1 + a * b * c);
        (1 + a * b * c) ^ 2, 0, (q - ri q) * ri q * (1 + a * a * c) * (1 + a * b * c)] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Lp, A₁, A₂Inv, dP12, dP23, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

theorem Ln_eq (q c a b : R) :
    Ln q c a b =
      !![0, -(q - ri q) * (1 + a * b * c) ^ 2, (1 + a * b * c) ^ 2;
        ri q * (1 + b * b * c) * (1 + a * b * c), -(q - ri q) ^ 2 * (1 + a * b * c) ^ 2,
          (q - ri q) * (1 + a * b * c) ^ 2;
        0, q * (1 + b * b * c) * (1 + a * b * c), 0] := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Ln, B₁, B₂Inv, dN12, dN23, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

/-- `trace (L³) = Σ L_ij L_jk L_ki` for a `3 × 3` matrix. -/
theorem trace_pow_three (L : Matrix (Fin 3) (Fin 3) R) :
    trace (L ^ 3) = ∑ i, ∑ j, ∑ k, L i j * L j k * L k i := by
  simp only [pow_succ, pow_zero, one_mul, trace, diag, Matrix.mul_apply, Finset.sum_mul]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [Finset.sum_comm]

/-- Coefficient of `c⁰` in the cofactor `G`. -/
def Gc0 (q a b : R) : R :=
  3 * (a * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 4 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1)
    + b * (q ^ 10 - 4 * q ^ 8 + 4 * q ^ 6 - 4 * q ^ 4 + q ^ 2))
/-- Coefficient of `c¹` in `G`. -/
def Gc1 (q a b : R) : R :=
  3 * (a ^ 3 * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 3 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1)
    + a ^ 2 * b * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1)
    + a * b ^ 2 * (2 * q ^ 10 - 8 * q ^ 8 + 9 * q ^ 6 - 8 * q ^ 4 + 2 * q ^ 2) - b ^ 3 * q ^ 6)
/-- Coefficient of `c²` in `G`. -/
def Gc2 (q a b : R) : R :=
  a * (a ^ 4 * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 2 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1)
    + a ^ 3 * b * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1)
    + a ^ 2 * b ^ 2 * (q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1)
    + a * b ^ 3 * (3 * q ^ 10 - 12 * q ^ 8 + 15 * q ^ 6 - 12 * q ^ 4 + 3 * q ^ 2) - 3 * b ^ 4 * q ^ 6)

/-- The cofactor `G(q,a,b,c)` of the split (times `q⁶`, a polynomial, quadratic in `c`). -/
def G (q a b c : R) : R := Gc0 q a b + c * Gc1 q a b + c ^ 2 * Gc2 q a b

/-! ## 3. The split -/

/-- **The dressed `uud` and `udd` words have different traces.**
`tr Mn − tr Mp = c·(a − b)·(1 + abc)³·G/q⁶`. -/
theorem trace_dressed_split (q c a b : R) (hq : IsUnit q) :
    trace (Mn q c a b) - trace (Mp q c a b) =
      c * (a - b) * (1 + a * b * c) ^ 3 * G q a b c * ri (q ^ 6) := by
  have hclear : (trace (Mn q c a b) - trace (Mp q c a b)) * q ^ 6 =
      c * (a - b) * (1 + a * b * c) ^ 3 * G q a b c := by
    rw [Mn, Mp, trace_pow_three, trace_pow_three, Ln_eq q c a b, Lp_eq q c a b]
    simp only [Fin.sum_univ_three, G, Gc0, Gc1, Gc2]
    simp [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one]
    have e := Ring.mul_inverse_cancel q hq
    linear_combination (-(a*b*c + 1)^3*(3*q^10*a^6*c^3
      + 9*q^10*a^4*c^2 - 6*q^10*a^3*b^3*c^3 - 18*q^10*a^2*b^2*c^2
      + 9*q^10*a^2*c - 18*q^10*a*b*c - 3*q^10 - 3*q^9*a^6*c^3*ri q - 9*q^9*a^4*c^2*ri q
      + 15*q^9*a^3*b^3*c^3*ri q + 45*q^9*a^2*b^2*c^2*ri q - 9*q^9*a^2*c*ri q + 45*q^9*a*b*c*ri q
      + 12*q^9*ri q + 2*q^8*a^6*c^3*ri q^2 - 3*q^8*a^6*c^3
      + 6*q^8*a^4*c^2*ri q^2 - 9*q^8*a^4*c^2 - 20*q^8*a^3*b^3*c^3*ri q^2
      + 15*q^8*a^3*b^3*c^3 - 12*q^8*a^2*b^4*c^3 - 60*q^8*a^2*b^2*c^2*ri q^2 + 33*q^8*a^2*b^2*c^2
      + 6*q^8*a^2*c*ri q^2 - 9*q^8*a^2*c - 24*q^8*a*b^3*c^2 - 60*q^8*a*b*c*ri q^2
      + 21*q^8*a*b*c - 12*q^8*b^2*c - 18*q^8*ri q^2 - 3*q^7*a^6*c^3*ri q^3
      + 2*q^7*a^6*c^3*ri q - 9*q^7*a^4*c^2*ri q^3 + 6*q^7*a^4*c^2*ri q
      + 15*q^7*a^3*b^3*c^3*ri q^3 - 20*q^7*a^3*b^3*c^3*ri q + 18*q^7*a^2*b^4*c^3*ri q
      + 45*q^7*a^2*b^2*c^2*ri q^3 - 42*q^7*a^2*b^2*c^2*ri q - 9*q^7*a^2*c*ri q^3 + 6*q^7*a^2*c*ri q
      + 36*q^7*a*b^3*c^2*ri q + 45*q^7*a*b*c*ri q^3 - 24*q^7*a*b*c*ri q + 18*q^7*b^2*c*ri q
      + 12*q^7*ri q^3 + 3*q^6*a^6*c^3*ri q^4 - 3*q^6*a^6*c^3*ri q^2 + 2*q^6*a^6*c^3
      + 3*q^6*a^5*b*c^3 + 9*q^6*a^4*c^2*ri q^4 - 9*q^6*a^4*c^2*ri q^2
      + 9*q^6*a^4*c^2 - 6*q^6*a^3*b^3*c^3*ri q^4 + 15*q^6*a^3*b^3*c^3*ri q^2 - 20*q^6*a^3*b^3*c^3
      + 6*q^6*a^3*b*c^2 - 12*q^6*a^2*b^4*c^3*ri q^2
      + 18*q^6*a^2*b^4*c^3 - 18*q^6*a^2*b^2*c^2*ri q^4
      + 33*q^6*a^2*b^2*c^2*ri q^2 - 42*q^6*a^2*b^2*c^2 + 9*q^6*a^2*c*ri q^4 - 9*q^6*a^2*c*ri q^2
      + 12*q^6*a^2*c - 3*q^6*a*b^5*c^3 - 24*q^6*a*b^3*c^2*ri q^2
      + 30*q^6*a*b^3*c^2 - 18*q^6*a*b*c*ri q^4
      + 21*q^6*a*b*c*ri q^2 - 24*q^6*a*b*c - 3*q^6*b^4*c^2 - 12*q^6*b^2*c*ri q^2
      + 12*q^6*b^2*c - 3*q^6*ri q^4 - q^5*a^6*c^3*ri q^5
      + 3*q^5*a^6*c^3*ri q^3 - 3*q^5*a^6*c^3*ri q - 3*q^5*a^4*c^2*ri q^5
      + 9*q^5*a^4*c^2*ri q^3 - 9*q^5*a^4*c^2*ri q + q^5*a^3*b^3*c^3*ri q^5 - 6*q^5*a^3*b^3*c^3*ri q^3
      + 15*q^5*a^3*b^3*c^3*ri q + 3*q^5*a^2*b^4*c^3*ri q^3 - 12*q^5*a^2*b^4*c^3*ri q
      + 3*q^5*a^2*b^2*c^2*ri q^5 - 15*q^5*a^2*b^2*c^2*ri q^3
      + 33*q^5*a^2*b^2*c^2*ri q - 3*q^5*a^2*c*ri q^5 + 9*q^5*a^2*c*ri q^3 - 9*q^5*a^2*c*ri q
      + 6*q^5*a*b^3*c^2*ri q^3 - 24*q^5*a*b^3*c^2*ri q + 3*q^5*a*b*c*ri q^5 - 12*q^5*a*b*c*ri q^3
      + 21*q^5*a*b*c*ri q + 3*q^5*b^2*c*ri q^3 - 12*q^5*b^2*c*ri q - q^4*a^6*c^3*ri q^4
      + 3*q^4*a^6*c^3*ri q^2 - 3*q^4*a^6*c^3 - 3*q^4*a^4*c^2*ri q^4
      + 9*q^4*a^4*c^2*ri q^2 - 9*q^4*a^4*c^2 + q^4*a^3*b^3*c^3*ri q^4 - 6*q^4*a^3*b^3*c^3*ri q^2
      + 15*q^4*a^3*b^3*c^3 + 3*q^4*a^2*b^4*c^3*ri q^2 - 12*q^4*a^2*b^4*c^3
      + 3*q^4*a^2*b^2*c^2*ri q^4 - 15*q^4*a^2*b^2*c^2*ri q^2
      + 33*q^4*a^2*b^2*c^2 - 3*q^4*a^2*c*ri q^4 + 9*q^4*a^2*c*ri q^2 - 9*q^4*a^2*c
      + 6*q^4*a*b^3*c^2*ri q^2 - 24*q^4*a*b^3*c^2 + 3*q^4*a*b*c*ri q^4 - 12*q^4*a*b*c*ri q^2
      + 21*q^4*a*b*c + 3*q^4*b^2*c*ri q^2 - 12*q^4*b^2*c - q^3*a^6*c^3*ri q^3
      + 3*q^3*a^6*c^3*ri q - 3*q^3*a^4*c^2*ri q^3 + 9*q^3*a^4*c^2*ri q
      + q^3*a^3*b^3*c^3*ri q^3 - 6*q^3*a^3*b^3*c^3*ri q + 3*q^3*a^2*b^4*c^3*ri q
      + 3*q^3*a^2*b^2*c^2*ri q^3 - 15*q^3*a^2*b^2*c^2*ri q - 3*q^3*a^2*c*ri q^3 + 9*q^3*a^2*c*ri q
      + 6*q^3*a*b^3*c^2*ri q + 3*q^3*a*b*c*ri q^3 - 12*q^3*a*b*c*ri q
      + 3*q^3*b^2*c*ri q - q^2*a^6*c^3*ri q^2 + 3*q^2*a^6*c^3 - 3*q^2*a^4*c^2*ri q^2 + 9*q^2*a^4*c^2
      + q^2*a^3*b^3*c^3*ri q^2 - 6*q^2*a^3*b^3*c^3 + 3*q^2*a^2*b^4*c^3
      + 3*q^2*a^2*b^2*c^2*ri q^2 - 15*q^2*a^2*b^2*c^2 - 3*q^2*a^2*c*ri q^2 + 9*q^2*a^2*c
      + 6*q^2*a*b^3*c^2 + 3*q^2*a*b*c*ri q^2 - 12*q^2*a*b*c
      + 3*q^2*b^2*c - q*a^6*c^3*ri q - 3*q*a^4*c^2*ri q + q*a^3*b^3*c^3*ri q
      + 3*q*a^2*b^2*c^2*ri q - 3*q*a^2*c*ri q + 3*q*a*b*c*ri q - a^6*c^3 - 3*a^4*c^2 + a^3*b^3*c^3
      + 3*a^2*b^2*c^2 - 3*a^2*c + 3*a*b*c)) * e
  have e6 := Ring.mul_inverse_cancel (q ^ 6) (hq.pow 6)
  linear_combination ri (q ^ 6) * hclear - (trace (Mn q c a b) - trace (Mp q c a b)) * e6

/-- Undressed (`c = 0`): the traces agree, as PR #9453 proves for every single element. -/
theorem trace_dressed_split_zero_of_c (q a b : R) (hq : IsUnit q) :
    trace (Mn q 0 a b) = trace (Mp q 0 a b) := by
  have h := trace_dressed_split q 0 a b hq
  simp at h
  exact sub_eq_zero.mp h

/-- Equal charges: the dressing is a scalar on each weight space and the split vanishes. -/
theorem trace_dressed_split_zero_of_charge_eq (q c a : R) (hq : IsUnit q) :
    trace (Mn q c a a) = trace (Mp q c a a) := by
  have h := trace_dressed_split q c a a hq
  simp at h
  exact sub_eq_zero.mp h

/-- With distinct charges, a non-zero coupling, `1 + abc ≠ 0` and `G ≠ 0`, the dressed proton
and neutron elements have different traces. -/
theorem trace_dressed_split_ne_zero [IsDomain R] (q c a b : R) (hq : IsUnit q) (hc : c ≠ 0)
    (hab : a ≠ b) (habc : 1 + a * b * c ≠ 0) (hG : G q a b c ≠ 0) :
    trace (Mn q c a b) ≠ trace (Mp q c a b) := by
  intro h
  have h2 := trace_dressed_split q c a b hq
  rw [h, sub_self] at h2
  have hri : ri (q ^ 6) ≠ 0 := (hq.pow 6).ringInverse.ne_zero
  have : c * (a - b) * (1 + a * b * c) ^ 3 * G q a b c * ri (q ^ 6) ≠ 0 :=
    mul_ne_zero
      (mul_ne_zero (mul_ne_zero (mul_ne_zero hc (sub_ne_zero.mpr hab)) (pow_ne_zero _ habc)) hG)
      hri
  exact this h2.symm

/-- `G₁`, `G₂`: the two `q`-polynomials of the first-order coefficient. -/
def G₁ (q : R) : R := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 4 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1
def G₂ (q : R) : R := q ^ 10 - 4 * q ^ 8 + 4 * q ^ 6 - 4 * q ^ 4 + q ^ 2

/-- **First order in the coupling.** `G` at `c = 0` is `3(a·G₁ + b·G₂)`, so the coefficient of
`c` in the split is `3(a − b)(a·G₁(q) + b·G₂(q))/q⁶`. -/
theorem firstOrder_eq (q a b : R) : G q a b 0 = 3 * (a * G₁ q + b * G₂ q) := by
  simp only [G, Gc0, G₁, G₂]; ring

/-- At `q = 1`: `G₁(1) = −2`, `G₂(1) = −2`. -/
theorem G₁_one : G₁ (1 : R) = -2 := by simp [G₁]; norm_num
theorem G₂_one : G₂ (1 : R) = -2 := by simp [G₂]; norm_num

/-! ## 5. Charges in the ruled photon's weights: the factorisation forces `c = 0`

The Borromean core factors through the ruled photon `γ(φ₀,φ₁,φ₀₁) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁σ₀σ₁⁻¹`:
`V³ = γ(0,0,qh)·γ(0,0,−ri qh)` (`borromeanV3A_eq_switched_photon_product`), and the 2026-11-25
linking-neutrality ruling derives the weights `qh, −ri qh` from that identity. Expanded,
`γ(0,0,qh)·γ(0,0,−ri qh) = 1 + h²·W − h²·W²` with `W = σ₀σ₁⁻¹`. Putting the charge dressing into the
photon's vertex replaces `W` by the dressed period `L`. The question is whether the ruled photon
then still produces the dressed `V³`, i.e. whether `L³ = 1 + h²L − h²L²`.

`photonFactorisationDefect_one_zero` computes one entry of `L³ − (1 + h²L − h²L²)` on `W_p`, and
`ac_eq_zero_of_photon_factorisation` reads off that, away from the listed degenerate loci, the
identity forces `a·c = 0`: with a non-zero up-quark charge, `c = 0`. (The exact probe checks that
with the quark charges `2/3, −1/3` the only common root of all nine entries, for generic `q`, is
`c = 0` on both weight spaces.) So the ruled photon does **not** fix a non-zero coupling; it
forbids one. The dressed photon pair itself, `Γ(L)`, still splits `p` from `n`
(`trace_photonPair_split`), but only at order `(q² − 1)⁴`.
-/

/-- The ruled photon pair `γ(0,0,qh)·γ(0,0,−ri qh)` with its vertex `σ₀σ₁⁻¹` replaced by `L`. -/
def photonPair (q : R) (L : Matrix (Fin 3) (Fin 3) R) : Matrix (Fin 3) (Fin 3) R :=
  1 + (q - ri q) ^ 2 • L - (q - ri q) ^ 2 • (L * L)

theorem photonFactorisationDefect_one_zero (q c a b : R) (hq : IsUnit q) :
    (Lp q c a b ^ 3 - photonPair q (Lp q c a b)) 1 0 =
      -(a * c) * (q ^ 2 - 1) ^ 2 * (1 + a * a * c) * (1 + a * b * c) ^ 3
        * (a * a * b * c + a + b) * ri (q ^ 3) := by
  rw [Lp_eq q c a b, ← Ring.inverse_pow]
  simp [photonPair, pow_succ, Matrix.sub_apply, Matrix.add_apply]
  have e := Ring.mul_inverse_cancel q hq
  linear_combination (q * a * c * ri q * (a ^ 2 * c + 1) * (a * c * b + 1) ^ 3
    * (q ^ 2 * ri q + q - 2 * ri q) * (a ^ 2 * c * b + a + b)) * e

/-- **The ruled photon factorisation forces `a·c = 0`** (away from the degenerate loci). -/
theorem ac_eq_zero_of_photon_factorisation [IsDomain R] (q c a b : R) (hq : IsUnit q)
    (hq1 : q ^ 2 - 1 ≠ 0) (h1 : 1 + a * a * c ≠ 0) (h2 : 1 + a * b * c ≠ 0)
    (h3 : a * a * b * c + a + b ≠ 0)
    (hfac : Lp q c a b ^ 3 = photonPair q (Lp q c a b)) : a * c = 0 := by
  have hd := photonFactorisationDefect_one_zero q c a b hq
  rw [hfac, sub_self] at hd
  simp only [Matrix.zero_apply] at hd
  have hri : ri (q ^ 3) ≠ 0 := (hq.pow 3).ringInverse.ne_zero
  have hprod : -(a * c) * (q ^ 2 - 1) ^ 2 * (1 + a * a * c) * (1 + a * b * c) ^ 3
      * (a * a * b * c + a + b) = 0 :=
    (mul_eq_zero.mp hd.symm).resolve_right hri
  rcases mul_eq_zero.mp hprod with h | h
  · rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · rcases mul_eq_zero.mp h with h | h
        · exact neg_eq_zero.mp h
        · exact absurd (pow_eq_zero_iff (n := 2) (by norm_num) |>.mp h) hq1
      · exact absurd h h1
    · exact absurd (pow_eq_zero_iff (n := 3) (by norm_num) |>.mp h) h2
  · exact absurd h h3

/-- The `q`-cofactor of the photon-pair split. -/
def H (q a b c : R) : R :=
  a ^ 4 * b * c ^ 2 * (q ^ 4 + 1) + a ^ 3 * b ^ 2 * c ^ 2 * (q ^ 4 + 1) + a ^ 3 * c * (q ^ 4 + 1)
  + 2 * a ^ 2 * b ^ 3 * c ^ 2 * q ^ 2 + 3 * a ^ 2 * b * c * (q ^ 4 + 1) + 4 * a * b ^ 2 * c * q ^ 2
  + a * (2 * q ^ 4 + q ^ 2 + 2) + 2 * b * q ^ 2

/-- **The dressed photon pair splits `p` from `n` at order `(q² − 1)⁴`.** -/
theorem trace_photonPair_split (q c a b : R) (hq : IsUnit q) :
    trace (photonPair q (Ln q c a b)) - trace (photonPair q (Lp q c a b)) =
      c * (a - b) * (q ^ 2 - 1) ^ 4 * (1 + a * b * c) * H q a b c * ri (q ^ 6) := by
  have hclear : (trace (photonPair q (Ln q c a b)) - trace (photonPair q (Lp q c a b))) * q ^ 6 =
      c * (a - b) * (q ^ 2 - 1) ^ 4 * (1 + a * b * c) * H q a b c := by
    rw [Ln_eq q c a b, Lp_eq q c a b]
    simp [photonPair, H, trace, Matrix.mul_apply, Matrix.sub_apply, Matrix.add_apply,
      Matrix.one_apply, Fin.sum_univ_three]
    have e := Ring.mul_inverse_cancel q hq
    linear_combination (-(a*b*c + 1)*(4*q^10*a^5*b*c^3 + 4*q^10*a^4*c^2 - 6*q^10*a^3*b^3*c^3
      + 8*q^10*a^3*b*c^2 - 18*q^10*a^2*b^2*c^2
      + 8*q^10*a^2*c - 14*q^10*a*b*c - 2*q^10 - 7*q^9*a^5*b*c^3*ri q - 7*q^9*a^4*c^2*ri q
      + 15*q^9*a^3*b^3*c^3*ri q - 14*q^9*a^3*b*c^2*ri q + 45*q^9*a^2*b^2*c^2*ri q - 14*q^9*a^2*c*ri q
      + 38*q^9*a*b*c*ri q + 8*q^9*ri q + 8*q^8*a^5*b*c^3*ri q^2 - 7*q^8*a^5*b*c^3
      + 8*q^8*a^4*c^2*ri q^2 - 7*q^8*a^4*c^2 - 20*q^8*a^3*b^3*c^3*ri q^2 + 15*q^8*a^3*b^3*c^3
      + 16*q^8*a^3*b*c^2*ri q^2 - 14*q^8*a^3*b*c^2 - 8*q^8*a^2*b^4*c^3 - 60*q^8*a^2*b^2*c^2*ri q^2
      + 37*q^8*a^2*b^2*c^2
      + 16*q^8*a^2*c*ri q^2 - 10*q^8*a^2*c - 16*q^8*a*b^3*c^2 - 52*q^8*a*b*c*ri q^2
      + 18*q^8*a*b*c - 8*q^8*b^2*c - 12*q^8*ri q^2 - 7*q^7*a^5*b*c^3*ri q^3
      + 8*q^7*a^5*b*c^3*ri q - 7*q^7*a^4*c^2*ri q^3 + 8*q^7*a^4*c^2*ri q
      + 15*q^7*a^3*b^3*c^3*ri q^3 - 20*q^7*a^3*b^3*c^3*ri q - 14*q^7*a^3*b*c^2*ri q^3
      + 16*q^7*a^3*b*c^2*ri q + 12*q^7*a^2*b^4*c^3*ri q
      + 45*q^7*a^2*b^2*c^2*ri q^3 - 48*q^7*a^2*b^2*c^2*ri q - 14*q^7*a^2*c*ri q^3 + 10*q^7*a^2*c*ri q
      + 24*q^7*a*b^3*c^2*ri q + 38*q^7*a*b*c*ri q^3 - 22*q^7*a*b*c*ri q + 12*q^7*b^2*c*ri q
      + 8*q^7*ri q^3 + 4*q^6*a^5*b*c^3*ri q^4 - 7*q^6*a^5*b*c^3*ri q^2 + 8*q^6*a^5*b*c^3
      + 4*q^6*a^4*c^2*ri q^4 - 7*q^6*a^4*c^2*ri q^2 + 8*q^6*a^4*c^2 - 6*q^6*a^3*b^3*c^3*ri q^4
      + 15*q^6*a^3*b^3*c^3*ri q^2 - 20*q^6*a^3*b^3*c^3
      + 8*q^6*a^3*b*c^2*ri q^4 - 14*q^6*a^3*b*c^2*ri q^2
      + 16*q^6*a^3*b*c^2 - 8*q^6*a^2*b^4*c^3*ri q^2
      + 12*q^6*a^2*b^4*c^3 - 18*q^6*a^2*b^2*c^2*ri q^4
      + 37*q^6*a^2*b^2*c^2*ri q^2 - 48*q^6*a^2*b^2*c^2 + 8*q^6*a^2*c*ri q^4 - 10*q^6*a^2*c*ri q^2
      + 10*q^6*a^2*c - 16*q^6*a*b^3*c^2*ri q^2 + 24*q^6*a*b^3*c^2 - 14*q^6*a*b*c*ri q^4
      + 18*q^6*a*b*c*ri q^2 - 22*q^6*a*b*c - 8*q^6*b^2*c*ri q^2
      + 12*q^6*b^2*c - 2*q^6*ri q^4 - q^5*a^5*b*c^3*ri q^5
      + 4*q^5*a^5*b*c^3*ri q^3 - 7*q^5*a^5*b*c^3*ri q - q^5*a^4*c^2*ri q^5
      + 4*q^5*a^4*c^2*ri q^3 - 7*q^5*a^4*c^2*ri q + q^5*a^3*b^3*c^3*ri q^5 - 6*q^5*a^3*b^3*c^3*ri q^3
      + 15*q^5*a^3*b^3*c^3*ri q - 2*q^5*a^3*b*c^2*ri q^5
      + 8*q^5*a^3*b*c^2*ri q^3 - 14*q^5*a^3*b*c^2*ri q
      + 2*q^5*a^2*b^4*c^3*ri q^3 - 8*q^5*a^2*b^4*c^3*ri q
      + 3*q^5*a^2*b^2*c^2*ri q^5 - 16*q^5*a^2*b^2*c^2*ri q^3
      + 37*q^5*a^2*b^2*c^2*ri q - 2*q^5*a^2*c*ri q^5 + 7*q^5*a^2*c*ri q^3 - 10*q^5*a^2*c*ri q
      + 4*q^5*a*b^3*c^2*ri q^3 - 16*q^5*a*b^3*c^2*ri q + 2*q^5*a*b*c*ri q^5 - 9*q^5*a*b*c*ri q^3
      + 18*q^5*a*b*c*ri q + 2*q^5*b^2*c*ri q^3 - 8*q^5*b^2*c*ri q - q^4*a^5*b*c^3*ri q^4
      + 4*q^4*a^5*b*c^3*ri q^2 - 7*q^4*a^5*b*c^3 - q^4*a^4*c^2*ri q^4
      + 4*q^4*a^4*c^2*ri q^2 - 7*q^4*a^4*c^2 + q^4*a^3*b^3*c^3*ri q^4 - 6*q^4*a^3*b^3*c^3*ri q^2
      + 15*q^4*a^3*b^3*c^3 - 2*q^4*a^3*b*c^2*ri q^4 + 8*q^4*a^3*b*c^2*ri q^2 - 14*q^4*a^3*b*c^2
      + 2*q^4*a^2*b^4*c^3*ri q^2 - 8*q^4*a^2*b^4*c^3
      + 3*q^4*a^2*b^2*c^2*ri q^4 - 16*q^4*a^2*b^2*c^2*ri q^2
      + 37*q^4*a^2*b^2*c^2 - 2*q^4*a^2*c*ri q^4 + 7*q^4*a^2*c*ri q^2 - 10*q^4*a^2*c
      + 4*q^4*a*b^3*c^2*ri q^2 - 16*q^4*a*b^3*c^2 + 2*q^4*a*b*c*ri q^4 - 9*q^4*a*b*c*ri q^2
      + 18*q^4*a*b*c + 2*q^4*b^2*c*ri q^2 - 8*q^4*b^2*c - q^3*a^5*b*c^3*ri q^3
      + 4*q^3*a^5*b*c^3*ri q - q^3*a^4*c^2*ri q^3 + 4*q^3*a^4*c^2*ri q
      + q^3*a^3*b^3*c^3*ri q^3 - 6*q^3*a^3*b^3*c^3*ri q - 2*q^3*a^3*b*c^2*ri q^3
      + 8*q^3*a^3*b*c^2*ri q + 2*q^3*a^2*b^4*c^3*ri q
      + 3*q^3*a^2*b^2*c^2*ri q^3 - 16*q^3*a^2*b^2*c^2*ri q - 2*q^3*a^2*c*ri q^3 + 7*q^3*a^2*c*ri q
      + 4*q^3*a*b^3*c^2*ri q + 2*q^3*a*b*c*ri q^3 - 9*q^3*a*b*c*ri q
      + 2*q^3*b^2*c*ri q - q^2*a^5*b*c^3*ri q^2 + 4*q^2*a^5*b*c^3 - q^2*a^4*c^2*ri q^2
      + 4*q^2*a^4*c^2 + q^2*a^3*b^3*c^3*ri q^2 - 6*q^2*a^3*b^3*c^3 - 2*q^2*a^3*b*c^2*ri q^2
      + 8*q^2*a^3*b*c^2 + 2*q^2*a^2*b^4*c^3
      + 3*q^2*a^2*b^2*c^2*ri q^2 - 16*q^2*a^2*b^2*c^2 - 2*q^2*a^2*c*ri q^2 + 7*q^2*a^2*c
      + 4*q^2*a*b^3*c^2 + 2*q^2*a*b*c*ri q^2 - 9*q^2*a*b*c
      + 2*q^2*b^2*c - q*a^5*b*c^3*ri q - q*a^4*c^2*ri q + q*a^3*b^3*c^3*ri q - 2*q*a^3*b*c^2*ri q
      + 3*q*a^2*b^2*c^2*ri q - 2*q*a^2*c*ri q + 2*q*a*b*c*ri q - a^5*b*c^3 - a^4*c^2
      + a^3*b^3*c^3 - 2*a^3*b*c^2 + 3*a^2*b^2*c^2 - 2*a^2*c + 2*a*b*c)) * e
  have e6 := Ring.mul_inverse_cancel (q ^ 6) (hq.pow 6)
  linear_combination ri (q ^ 6) * hclear -
    (trace (photonPair q (Ln q c a b)) - trace (photonPair q (Lp q c a b))) * e6

/-! ## 4. Conjecture C2′ (replacement for C2), stated, not asserted -/

/-- **Conjecture C2′.** The proton and neutron elements are the charge-dressed `V³` read with the
`uud` and the `udd` labels, for some coupling `c` and charges `a, b`. No instance is given:
the coupling is not derived here. -/
class NucleonElementsAreChargeDressed (q : R) (Mp' Mn' : Matrix (Fin 3) (Fin 3) R) : Prop where
  exists_coupling : ∃ c a b : R, Mp' = Mp q c a b ∧ Mn' = Mn q c a b

end QOU.QBeta.NucleonChargeDressedWords
