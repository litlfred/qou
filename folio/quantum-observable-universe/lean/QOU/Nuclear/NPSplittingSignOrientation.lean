import QOU.MassTheory.PairSkeinMassConventionD
import QOU.Nuclear.ChargedCurrentChiralitySelection
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.FinCases

/-!
# The sign of `m_n − m_p` is one labelling bit (mass-tower gap U-ud, beans `qou-q6pp`, `qou-ha6c`)

Mass-tower sibling M6 (Dec 4–5 2026). No measured value enters; nothing is adopted.

## Setting

Convention D's Markov trace is the pivotal trace `Tr(K^{⊗n} ·)/[2]ⁿ` with
`K = diag(q, q⁻¹)` (`FlavourWeightSplit`). Convention D fixes the *line*: with the Jimbo `Ř`
only `K = diag(q, q⁻¹)` makes the partial quantum trace scalar
(`OverStrandWeight.ptr_markov`, `ptr_other_not_scalar`). Call it the *`K = q` line* (`e₁`).
Convention D does not fix the *flavour* on that line. The corpus fixes it by the dictionary
`K = q^{2T³}` (`u`, `T³ = +½`, on `e₁`; `OverStrandWeight` reading, from an older over/under
wording of `def:down-quark`).
That label is the Boolean `o` below; `o = true` is the corpus convention
(`0 = u / ν` in `ChargedCurrentChiralitySelection`, `K = q` on `W_p` in `FlavourWeightSplit`).

## What is proved (all over a commutative ring, `q` a unit; order facts over an ordered ring)

1. `labelled_split_eq`: in the Cartan-refined labelled trace (weak label of each strand =
   its weight line), with equal weight-space traces `t` on the `p` and `n` sectors
   (`DecayConjectures.photonPair_trace_n_eq_p`, the `H₃`-isomorphism `W_p ≅ W_n`),
   `m_n − m_p = c·t·(w_d − w_u)`.
2. `pairSkein_pivotal_split`: the convention-D pair mass (`PairSkeinD.neutron_sub_proton`)
   with pivotal strand masses `μ_a = μ·w_a` gives `m_n − m_p = κ·μ·(w_d − w_u)`.
   **Both routes carry the same factor `w_d − w_u`**, so they agree on the sign for every `o`.
3. `splitFactor_flip`: relabelling (`o ↦ ¬o`) negates `w_d − w_u`; the mass-channel sums
   (`nucleonWeightSum`, `deltaWeightSum`) are relabelling-blind (`*_flip`). So the `n − p` sign
   is independent of every isospin-averaged quantity, `Δ − N` included, in this reading.
4. `betaMinus_swapped_pos`, `betaMinus_swapped_neg`: with the swapped label the `β⁻`
   projection keeps the positive-crossing exchange `h·(E⊗F)` and kills the negative one
   `−h·(F⊗E)` — the mirror of `betaMinusProj_pos_eq_zero` / `betaMinusProj_neg_eq` for the
   corpus label. So **the label bit is the crossing sign of the `β⁻` vertex**.
5. `split_pos_iff_swapped`: for `1 < q`, `c, t > 0`, the split is positive iff `o = false`.
   `trace_pos_of_polyP`: on `1 < q ≤ 23/20` the `V³` weight-space trace `t = −P(q)/q⁶` is
   positive (`P` negative there), so on the `γγ` base:

   **`m_n > m_p` ⟺ the `d`/`e⁻` lines carry `K = q` ⟺ the `β⁻` vertex is a positive crossing.**

6. `positive_betaMinus_forces_swapped`, `np_pos_of_positive_betaMinus`: the corpus's own
   `def:beta-decay-skein` inserts `T_{3,5} = (σ₁σ₂)⁵`, a **positive** braid, for `β⁻` (and the
   mirror for `β⁺`). If the `β⁻` lepton–quark exchange is a positive crossing, the label is
   forced to `o = false`, and then `m_n > m_p`. So the corpus label (`o = true`, which needs the
   negative crossing `C2_neg`) is inconsistent with `def:beta-decay-skein`; the definition, not
   any measured value, picks the sign. Resolving the inconsistency is the owner's card.

   With the corpus label the neutron is lighter (`fV3 < 0`, `epsFlavour_V3_neg`), and `β⁻` is a
   negative crossing. The two facts are one bit, not two.

## What is NOT claimed

* Which value the bit takes. Choosing it by the sign of the measured `m_n − m_p` would be
  choosing by the miss; it is the owner's card. It is a row of the C / isospin-order bit of
  epic `qou-pm7s` (`OneOrderingSignBits`), not a new bit.
* The size of the split, or `μ`: item 2 reduces `(μ_u, μ_d)` to one scale `μ` and the ratio
  `μ_d/μ_u = w_d/w_u = q^{∓2}` *in the pivotal strand-mass reading*, which is itself a reading
  (input 1 of the flavour-C1 note), not adopted.
-/

namespace QOU.Nuclear.NPSplittingSign

open Matrix

section CommRing

variable {R : Type*} [CommRing R]

/-- Pivotal weight of the `u` line. `o = true`: `u` on the `K = q` line (corpus). -/
def wUp (u : Rˣ) (o : Bool) : R := if o then (u : R) else ((u⁻¹ : Rˣ) : R)

/-- Pivotal weight of the `d` line. -/
def wDown (u : Rˣ) (o : Bool) : R := if o then ((u⁻¹ : Rˣ) : R) else (u : R)

theorem wUp_mul_wDown (u : Rˣ) (o : Bool) : wUp u o * wDown u o = 1 := by
  cases o <;> simp [wUp, wDown]

theorem wUp_not (u : Rˣ) (o : Bool) : wUp u (!o) = wDown u o := by
  cases o <;> simp [wUp, wDown]

theorem wDown_not (u : Rˣ) (o : Bool) : wDown u (!o) = wUp u o := by
  cases o <;> simp [wUp, wDown]

/-- `uud` sector weight = `w_u`. -/
theorem proton_weight (u : Rˣ) (o : Bool) : wUp u o * wUp u o * wDown u o = wUp u o := by
  have h := wUp_mul_wDown u o
  linear_combination (wUp u o) * h

/-- `udd` sector weight = `w_d`. -/
theorem neutron_weight (u : Rˣ) (o : Bool) : wUp u o * wDown u o * wDown u o = wDown u o := by
  have h := wUp_mul_wDown u o
  linear_combination (wDown u o) * h

/-- Labelled mass of a three-strand sector: normalisation `c`, sector pivotal weight
`w₁w₂w₃`, weight-space trace `t`. -/
def labelledMass (c t w₁ w₂ w₃ : R) : R := c * (w₁ * w₂ * w₃) * t

/-- The `n − p` sign factor `w_d − w_u`. -/
def splitFactor (u : Rˣ) (o : Bool) : R := wDown u o - wUp u o

/-- **Refined labelled trace:** `m_n − m_p = c·t·(w_d − w_u)` when the two weight spaces have
the same trace `t`. -/
theorem labelled_split_eq (u : Rˣ) (o : Bool) (c t : R) :
    labelledMass c t (wUp u o) (wDown u o) (wDown u o)
      - labelledMass c t (wUp u o) (wUp u o) (wDown u o) = c * t * splitFactor u o := by
  unfold labelledMass splitFactor
  rw [neutron_weight, proton_weight]
  ring

/-- **Pair-skein route with pivotal strand masses `μ_a = μ·w_a`:**
`m_n − m_p = κ·μ·(w_d − w_u)`. -/
theorem pairSkein_pivotal_split (q μ : R) (u : Rˣ) (o : Bool) :
    QOU.MassTheory.PairSkeinD.nucleonMassD q (μ * wUp u o) (μ * wDown u o) (μ * wDown u o)
      - QOU.MassTheory.PairSkeinD.nucleonMassD q (μ * wUp u o) (μ * wUp u o) (μ * wDown u o)
      = QOU.MassTheory.PairSkeinD.kappaD q * μ * splitFactor u o := by
  rw [QOU.MassTheory.PairSkeinD.neutron_sub_proton]
  unfold splitFactor
  ring

/-- In the pivotal strand-mass reading `μ_d = μ_u·w_d²`: one scale and the label bit. -/
theorem strandMass_down_eq (μ : R) (u : Rˣ) (o : Bool) :
    μ * wDown u o = (μ * wUp u o) * (wDown u o) ^ 2 := by
  have h := wUp_mul_wDown u o
  linear_combination (-(μ * wDown u o)) * h

/-- **Relabelling negates the `n − p` factor.** -/
theorem splitFactor_flip (u : Rˣ) (o : Bool) : splitFactor u (!o) = -splitFactor u o := by
  unfold splitFactor
  rw [wUp_not, wDown_not]
  ring

theorem splitFactor_corpus (u : Rˣ) : splitFactor u true = ((u⁻¹ : Rˣ) : R) - u := by
  simp [splitFactor, wUp, wDown]

theorem splitFactor_swapped (u : Rˣ) : splitFactor u false = (u : R) - ((u⁻¹ : Rˣ) : R) := by
  simp [splitFactor, wUp, wDown]

/-- Nucleon doublet weight sum (mass channel): relabelling-blind. -/
def nucleonWeightSum (u : Rˣ) (o : Bool) : R := wUp u o + wDown u o

/-- Sum of the four `Δ` sector weights (`uuu, uud, udd, ddd`): relabelling-blind. -/
def deltaWeightSum (u : Rˣ) (o : Bool) : R :=
  wUp u o ^ 3 + wUp u o ^ 2 * wDown u o + wUp u o * wDown u o ^ 2 + wDown u o ^ 3

theorem nucleonWeightSum_flip (u : Rˣ) (o : Bool) :
    nucleonWeightSum u (!o) = nucleonWeightSum u o := by
  unfold nucleonWeightSum; rw [wUp_not, wDown_not]; ring

theorem deltaWeightSum_flip (u : Rˣ) (o : Bool) :
    deltaWeightSum u (!o) = deltaWeightSum u o := by
  unfold deltaWeightSum; rw [wUp_not, wDown_not]; ring

/-! ### The `β⁻` vertex under the swapped label

Swapped label: line `1` = `ν / u`, line `0` = `e⁻ / d`. The `ν` projector on the left
(lepton) strand is `diag(0,0,1,1)`, the `u` projector on the right (quark) strand is
`diag(0,1,0,1)` (basis `00, 01, 10, 11`). -/

/-- Left `ν` projector, swapped label. -/
def projLeftNuSw : Matrix (Fin 4) (Fin 4) R :=
  !![0, 0, 0, 0; 0, 0, 0, 0; 0, 0, 1, 0; 0, 0, 0, 1]

/-- Right `u` projector, swapped label. -/
def projRightUpSw : Matrix (Fin 4) (Fin 4) R :=
  !![0, 0, 0, 0; 0, 1, 0, 0; 0, 0, 0, 0; 0, 0, 0, 1]

open QOU.QBeta.ChargedCurrentChiralitySelection in
/-- **Swapped label keeps the positive crossing:** the `β⁻` projection of the positive
crossing's exchange `h·(E⊗F)` (`strandTracked_pos`) is itself. -/
theorem betaMinus_swapped_pos (h : R) :
    (projRightUpSw : Matrix (Fin 4) (Fin 4) R) * (h • weakEF) * projLeftNuSw = h • weakEF := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [projRightUpSw, projLeftNuSw, weakEF, Matrix.mul_apply, Fin.sum_univ_four]

open QOU.QBeta.ChargedCurrentChiralitySelection in
/-- **Swapped label kills the negative crossing:** the `β⁻` projection of the negative
crossing's exchange `−h·(F⊗E)` (`strandTracked_neg`) vanishes. -/
theorem betaMinus_swapped_neg (h : R) :
    (projRightUpSw : Matrix (Fin 4) (Fin 4) R) * rightBetaX h * projLeftNuSw = 0 := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [projRightUpSw, projLeftNuSw, rightBetaX, weakFE, Matrix.mul_apply, Fin.sum_univ_four]


/-- Left `ν` projector for label `o` (`o = true`: corpus). -/
def projLeftNu (o : Bool) : Matrix (Fin 4) (Fin 4) R :=
  if o then QOU.QBeta.ChargedCurrentChiralitySelection.projLeftUp else projLeftNuSw

/-- Right `u` projector for label `o`. -/
def projRightU (o : Bool) : Matrix (Fin 4) (Fin 4) R :=
  if o then QOU.QBeta.ChargedCurrentChiralitySelection.projRightUp else projRightUpSw

open QOU.QBeta.ChargedCurrentChiralitySelection in
/-- The `β⁻` projection of the positive crossing's exchange `h·(E⊗F)` for either label:
zero for the corpus label, `h·(E⊗F)` for the swapped one. -/
theorem betaMinus_positive_exchange (o : Bool) (h : R) :
    (projRightU o : Matrix (Fin 4) (Fin 4) R) * (h • weakEF) * projLeftNu o =
      if o then 0 else h • weakEF := by
  cases o
  · simp only [projRightU, projLeftNu, if_false, Bool.false_eq_true]
    exact betaMinus_swapped_pos h
  · simp only [projRightU, projLeftNu, if_true]
    ext i j; fin_cases i <;> fin_cases j <;>
      simp [projRightUp, projLeftUp, weakEF, Matrix.mul_apply, Fin.sum_univ_four]

open QOU.QBeta.ChargedCurrentChiralitySelection in
/-- **A positive-crossing `β⁻` vertex forces the swapped label.** If the positive crossing's
exchange carries a non-zero `β⁻` amplitude, then `d`/`e⁻` sit on the `K = q` line. This is the
case for `def:beta-decay-skein`, whose `β⁻` insertion `T_{3,5} = (σ₁σ₂)⁵` is a positive braid
(and `β⁺` is its mirror). -/
theorem positive_betaMinus_forces_swapped (o : Bool) (h : R)
    (hβ : (projRightU o : Matrix (Fin 4) (Fin 4) R) * (h • weakEF) * projLeftNu o ≠ 0) :
    o = false := by
  rw [betaMinus_positive_exchange] at hβ
  cases o
  · rfl
  · simp at hβ

end CommRing

/-! ## Order: the sign -/

section Ordered

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

theorem inv_lt_one_lt (u : Kˣ) (hu : 1 < (u : K)) :
    ((u⁻¹ : Kˣ) : K) < 1 ∧ (0 : K) < ((u⁻¹ : Kˣ) : K) := by
  have e : (u : K) * ((u⁻¹ : Kˣ) : K) = 1 := Units.mul_inv u
  have hpos : (0 : K) < ((u⁻¹ : Kˣ) : K) := by
    by_contra hneg
    push_neg at hneg
    nlinarith
  refine ⟨?_, hpos⟩
  by_contra hge
  push_neg at hge
  nlinarith

theorem splitFactor_pos_iff (u : Kˣ) (hu : 1 < (u : K)) (o : Bool) :
    0 < splitFactor u o ↔ o = false := by
  obtain ⟨h1, _⟩ := inv_lt_one_lt u hu
  cases o
  · simp only [splitFactor_swapped, iff_true]; linarith
  · simp only [splitFactor_corpus]
    constructor
    · intro h; linarith
    · intro h; exact absurd h (by decide)

/-- **The `n − p` sign is the label bit.** For `1 < q` and positive normalisation and
weight-space trace, `m_n − m_p > 0` iff `d` sits on the `K = q` line. -/
theorem split_pos_iff_swapped (u : Kˣ) (hu : 1 < (u : K)) (o : Bool) {c t : K}
    (hc : 0 < c) (ht : 0 < t) :
    0 < labelledMass c t (wUp u o) (wDown u o) (wDown u o)
        - labelledMass c t (wUp u o) (wUp u o) (wDown u o) ↔ o = false := by
  rw [labelled_split_eq, ← splitFactor_pos_iff u hu o]
  constructor
  · intro h
    by_contra hn
    push_neg at hn
    nlinarith [mul_pos hc ht]
  · intro h; exact mul_pos (mul_pos hc ht) h

/-- The palindromic polynomial of `tr_{W_p}(V³) = −P(q)/q⁶`
(`FlavourWeightSplit.polyP`, restated without inverses). -/
def polyP (q : K) : K := q ^ 12 - 3 * q ^ 10 + 3 * q ^ 8 - 5 * q ^ 6 + 3 * q ^ 4 - 3 * q ^ 2 + 1

theorem polyP_neg {q : K} (hq1 : 1 < q) (hq2 : 20 * q ≤ 23) : polyP q < 0 := by
  set s := q ^ 2 - 1 with hs
  have hs0 : 0 < s := by nlinarith
  have hs1 : 2 * s ≤ 1 := by nlinarith
  have hP : polyP q = s ^ 6 + 3 * s ^ 5 + 3 * s ^ 4 - 3 * s ^ 3 - 9 * s ^ 2 - 9 * s - 3 := by
    unfold polyP
    have e : q ^ 2 = s + 1 := by rw [hs]; ring
    have e12 : q ^ 12 = (s + 1) ^ 6 := by rw [← e]; ring
    have e10 : q ^ 10 = (s + 1) ^ 5 := by rw [← e]; ring
    have e8 : q ^ 8 = (s + 1) ^ 4 := by rw [← e]; ring
    have e6 : q ^ 6 = (s + 1) ^ 3 := by rw [← e]; ring
    have e4 : q ^ 4 = (s + 1) ^ 2 := by rw [← e]; ring
    rw [e12, e10, e8, e6, e4, e]
    ring
  rw [hP]
  have h2 : 4 * s ^ 2 ≤ 1 := by nlinarith
  have h4 : 16 * s ^ 4 ≤ 1 := by nlinarith [sq_nonneg s]
  have hc : s ^ 2 + 3 * s + 3 ≤ 5 := by nlinarith
  have hb : s ^ 6 + 3 * s ^ 5 + 3 * s ^ 4 = s ^ 4 * (s ^ 2 + 3 * s + 3) := by ring
  have hs4 : 0 ≤ s ^ 4 := by positivity
  have hbound : s ^ 4 * (s ^ 2 + 3 * s + 3) ≤ 5 * s ^ 4 := by nlinarith
  nlinarith [pow_pos hs0 3, pow_pos hs0 2]

/-- **The `V³` weight-space trace is positive on the selection range.** If
`q⁶·t + P(q) = 0` (that is, `t = tr_{W_p}(V³)`, `NucleonWeightSpaceTwoTerm.trace_borromeanV3A`)
and `1 < q ≤ 23/20`, then `t > 0`. -/
theorem trace_pos_of_polyP {q t : K} (hq1 : 1 < q) (hq2 : 20 * q ≤ 23)
    (htr : q ^ 6 * t + polyP q = 0) : 0 < t := by
  have hP := polyP_neg hq1 hq2
  have hq6 : 0 < q ^ 6 := by positivity
  by_contra hn
  push_neg at hn
  nlinarith [mul_nonpos_iff.mpr (Or.inl ⟨hq6.le, hn⟩)]

/-- **Headline (γγ base).** On `1 < q ≤ 23/20`, with the `V³` trace and any positive
normalisation, `m_n > m_p` iff `d` (and, through the `β⁻` vertex, `e⁻`) sits on the `K = q`
line. -/
theorem np_sign_gammaGamma (u : Kˣ) (hu : 1 < (u : K)) (hu2 : 20 * (u : K) ≤ 23) (o : Bool)
    {c t : K} (hc : 0 < c) (htr : (u : K) ^ 6 * t + polyP (u : K) = 0) :
    0 < labelledMass c t (wUp u o) (wDown u o) (wDown u o)
        - labelledMass c t (wUp u o) (wUp u o) (wDown u o) ↔ o = false :=
  split_pos_iff_swapped u hu o hc (trace_pos_of_polyP hu hu2 htr)


open QOU.QBeta.ChargedCurrentChiralitySelection in
/-- **Headline 2.** If `β⁻` is carried by a positive crossing (as in `def:beta-decay-skein`),
then on `1 < q ≤ 23/20` the γγ-base labelled split is positive: `m_n > m_p`. -/
theorem np_pos_of_positive_betaMinus (u : Kˣ) (hu : 1 < (u : K)) (hu2 : 20 * (u : K) ≤ 23)
    (o : Bool) {c t h : K} (hc : 0 < c) (htr : (u : K) ^ 6 * t + polyP (u : K) = 0)
    (hβ : (projRightU o : Matrix (Fin 4) (Fin 4) K) * (h • weakEF) * projLeftNu o ≠ 0) :
    0 < labelledMass c t (wUp u o) (wDown u o) (wDown u o)
        - labelledMass c t (wUp u o) (wUp u o) (wDown u o) :=
  (np_sign_gammaGamma u hu hu2 o hc htr).mpr (positive_betaMinus_forces_swapped o h hβ)

end Ordered


/-! ## The classical (`q = 1`) value of the decay reading, and what can move it

At `q = 1` every γγ element is the identity (the photon weights vanish and `V³ ↦ (s₁s₂)³ = 1`),
so the weight-space trace is `dim W_p = 3`, whatever the element. With isotypic block weights
`c₃` (on `χ_(3)`, value `1` at `q = 1`) and `c₂₁` (on `χ_(2,1)`, value `2`), the slope of the
`n − p` functional at `q = 1` is `(K-jump 2)·(c₃ + 2c₂₁)/[2]³|₁`, and in a unit
`m_e/((q − 1)g)` the classical value is that divided by `g(1)`. C1 is `c₃ = c₂₁ = 1`, which gives
`2·3/8 = 3/4` at `g(1) = 1` (`qbeta_classical_value` of PR #11668). Stated without division. -/

/-- Classical numerator of the `n − p` decay functional: `[2]³|₁ · g(1) · value = 2(c₃ + 2c₂₁)`
(with `[2]³|₁ = 8`). -/
def classicalNum {R : Type*} [CommRing R] (c₃ c₂₁ : R) : R := 2 * (c₃ + 2 * c₂₁)

/-- C1 (`c₃ = c₂₁ = 1`): numerator `6`, i.e. value `6/8 = 3/4` at `g(1) = 1`. -/
theorem classicalNum_C1 {R : Type*} [CommRing R] : classicalNum (1 : R) 1 = 6 := by
  norm_num [classicalNum]

/-- **Projector-type block weights cannot raise the classical value.** For `c ≤ 1` on each block
(an isotypic projection, e.g. nucleon-only `c₃ = 0`), the numerator is at most C1's `6`. So the
classical gap (a factor `> 1`) is not in C1's block weights, nor in the element (C2: every γγ
element is `1` at `q = 1`). With the count and `[2]³` fixed (PR #11668), only the unit residue
`g(1)` or the reading step is left. -/
theorem classicalNum_le_C1 {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    {c₃ c₂₁ : K} (h3 : c₃ ≤ 1) (h21 : c₂₁ ≤ 1) : classicalNum c₃ c₂₁ ≤ 6 := by
  unfold classicalNum
  linarith

/-- **The labelled-mass reading and D1 differ by one `m_e`.** If the functional is `m_n − m_p`
with classical value `v` (`8v = 6`, C1), then `Q_β = v − 1` (in `m_e`) satisfies `8(v − 1) = −2`,
i.e. `Q_β = −1/4`: the free neutron would be stable. D1 reads the same `v` as `Q_β` itself. -/
theorem massReading_qbeta_classical {R : Type*} [CommRing R] {v : R} (hv : 8 * v = 6) :
    8 * (v - 1) = -2 := by
  linear_combination hv

/-! ## Owner ruling 2026-12-05: the label is `o = false`

Card `cmsg_01CLiYvjTLE97k3bqmy2GDQMQPb4t4Nn6xfPSXzLAiCUWc`, answer "Switch label to d, e− on K = q":
`d` and `e⁻` sit on the `K = q` line. Under it the `β⁻` vertex is the positive crossing and the
neutron is heavier on the γγ base. Lean names elsewhere (`W_p`, `epsP`, `projLeftUp`, …) keep
denoting the `(2,1)` weight space and line `0`; under this ruling that space is the neutron and
line `0` is `d`/`e⁻`, so the physical `m_n − m_p` is `−epsFlavourV3`. -/

/-- The ruled label: `d`/`e⁻` on the `K = q` line. -/
def rulingLabel : Bool := false

theorem splitFactor_ruling {R : Type*} [CommRing R] (u : Rˣ) :
    splitFactor u rulingLabel = (u : R) - ((u⁻¹ : Rˣ) : R) := splitFactor_swapped u

open QOU.QBeta.ChargedCurrentChiralitySelection in
/-- Under the ruling the `β⁻` projection of the positive crossing's exchange is non-zero. -/
theorem betaMinus_positive_under_ruling {R : Type*} [CommRing R] (h : R) :
    (projRightU rulingLabel : Matrix (Fin 4) (Fin 4) R) * (h • weakEF) * projLeftNu rulingLabel
      = h • weakEF := by
  rw [betaMinus_positive_exchange]; rfl

/-- **Under the ruling the neutron is heavier on the γγ base** (`1 < q ≤ 23/20`). -/
theorem np_pos_under_ruling {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (u : Kˣ) (hu : 1 < (u : K)) (hu2 : 20 * (u : K) ≤ 23) {c t : K} (hc : 0 < c)
    (htr : (u : K) ^ 6 * t + polyP (u : K) = 0) :
    0 < labelledMass c t (wUp u rulingLabel) (wDown u rulingLabel) (wDown u rulingLabel)
        - labelledMass c t (wUp u rulingLabel) (wUp u rulingLabel) (wDown u rulingLabel) :=
  (np_sign_gammaGamma u hu hu2 rulingLabel hc htr).mpr rfl

end QOU.Nuclear.NPSplittingSign
