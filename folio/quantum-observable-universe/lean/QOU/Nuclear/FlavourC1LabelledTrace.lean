import QOU.MassTheory.LabelledMassTrace

/-!
# Flavour C1 and the labelled (colour ⊠ weak) trace

Physics-gap front G (Dec 4 2026): can conjecture C1 (`DecayFunctionalIsWeightTrace`, the flavour
split `ε_n − ε_p`) come from the labelled trace of named choice N30
(`MassTheory.LabelledMassTrace`)? Owner card "Lean the 3 results, adopt nothing" (Dec 4 2026).
Nothing here is an `instance`, nothing is wired, and `def:mass-identity` is unchanged.

## Human-readable statement of the results

1. **No-go for the unrefined labelled trace.** The proton and neutron weight spaces `W_p`, `W_n`
   are intertwined by the corpus matrix `P` on `V³` and on every positive braid word. So every
   functional invariant under conjugation (a trace, any characteristic-polynomial coefficient,
   any categorical trace with a `U_q`-insertion) takes the same value on the proton and the
   neutron (`similarityInvariant_V3_p_eq_n`, `similarityInvariant_word_p_eq_n`). The N30 colour
   factor is a function of labels and word, which agree for p and n (`colourFactor_p_eq_n`).
   Hence any labelled mass `F · Φ` is equal on p and n (`labelledMass_p_eq_n`).
2. **C1 on the Hecke side.** `v = (1, q, q²)` spans the trivial (`(3)`-block) line of `W_p`:
   `σ₁ v = q v`, `σ₂ v = q v`, so `V³ v = v`. With `χ₂₁(V³) := tr_{W_p}(V³) − 1` (the trace on
   the quotient by that line, the `(2,1)` block),
   `ε_n − ε_p = −h·(1 + χ₂₁)/[2]³` on `V³`, `h = q − q⁻¹` (`epsFlavourV3_eq_blocks`), with
   `q⁶·χ₂₁ = −(q⁴ − q² + 1)(q⁸ − 2q⁶ − 2q² + 1)` (`chi21_V3_eq`). So C1 is the trace on `H₃`
   with equal block weights `(−h, −h)/[2]³`: the character of the q-permutation module
   `M^{(2,1)}`, times the `K`-weight difference `q⁻¹ − q`.
3. **C1 from the Cartan-refined labelled trace.** Refine each strand's weak label from `V` to its
   weight line `u` (`K = q`) or `d` (`K = q⁻¹`). The refined labelled mass of a sector is
   `F · K-weight · tr / [2]³`. Its `n − p` difference satisfies the C1 equation
   (`refinedDecay_eq_C1`, a theorem, not an instance). The four sector weights of the
   identity sum to `1` (`refined_sectors_identity_sum`), so `[2]³` is forced; and on `V³` the
   colour factor under N30 is `1` (`proton_colour_factor_one`), so the difference is the C1 value (`refinedDecay_V3_with_colour`).
4. **The full `2T₃` insertion is not C1.** Including the `uuu`, `ddd` sectors (on which `V³`
   acts by `1`) adds `3(q³ − q⁻³)/[2]³`, non-zero unless `q⁶ = 1`
   (`full_derivative_minus_C1`, `full_derivative_ne_C1`).

Inputs isolated, none adopted: (i) Cartan refinement of weak labels; (ii) decay functional =
refined labelled mass of n minus that of p (this would extend `def:mass-identity`, so it needs
the owner's own card).

**Base ring (§7c).** Everything is over a commutative ring `R` with `q` a unit: `qi` is its
inverse (`q * qi = 1`), and `d` stands for `[2]⁻³` where a normaliser is needed. The matrices
are the corpus weight-space matrices of `NucleonWeightSpaceTraces` / `NucleonWeightSpaceTwoTerm`
(`A₁`, `A₂⁻¹`, `B₁`, `B₂⁻¹`, `P`) with `q⁻¹` written `qi`, entry for entry; `epsP'`, `epsN'` are
`FlavourWeightSplit.epsP`, `epsN` with `1/[2]³` written `d`. So the C1 equation here is the
defining equation of `DecayConjectures.DecayFunctionalIsWeightTrace`, read over `R`.
Polynomial identities are closed by `ring` or by `linear_combination c * hq` with explicit
certificates `c` (computed by sympy Gröbner reduction). No numerical value enters. No `sorry`,
no axiom, no `ℝ`, no `field_simp`.

-- Ref: [leitner2026] docs/audits/2026-12-04-flavour-c1-labelled-trace.md
-- Ref: [leitner2026] docs/audits/2026-12-04-gg-gap-flavour-c1.md
-- Ref: [dipper-james1986] R. Dipper, G. James, Representations of Hecke algebras of general
--   linear groups, Proc. LMS 52 (1986) (q-permutation modules M^μ, Kostka multiplicities)
-- Ref: [jimbo1986] Lett. Math. Phys. 11 (1986) 247 (U_q(gl(N)) and Hecke duality)
-/

namespace QOU.QBeta.FlavourC1LabelledTrace

open Matrix
open QOU.MassTheory.LabelledMassTrace

variable {R : Type*} [CommRing R]

/-! ## Weight-space matrices over a commutative ring (`qi = q⁻¹`) -/

/-- `σ₁` on the proton-type weight space `W_p` (corpus `A₁`). -/
def Ap1 (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![q, 0, 0; 0, 0, 1; 0, 1, q - qi]
/-- `σ₂⁻¹` on `W_p` (corpus `A₂Inv`). -/
def Ap2Inv (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![-(q - qi), 1, 0; 1, 0, 0; 0, 0, qi]
/-- `σ₁` on the neutron-type weight space `W_n` (corpus `B₁`). -/
def Bn1 (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![0, 1, 0; 1, q - qi, 0; 0, 0, q]
/-- `σ₂⁻¹` on `W_n` (corpus `B₂Inv`). -/
def Bn2Inv (q qi : R) : Matrix (Fin 3) (Fin 3) R := !![qi, 0, 0; 0, -(q - qi), 1; 0, 1, 0]
/-- The intertwiner `W_p → W_n` (corpus `P`). -/
def Pint (qi : R) : Matrix (Fin 3) (Fin 3) R := !![qi ^ 2, qi, 0; qi, 0, qi; 0, qi, 1]

/-- `V = σ₁σ₂⁻¹` and `V³` on `W_p` and on `W_n`. -/
def VA (q qi : R) : Matrix (Fin 3) (Fin 3) R := Ap1 q qi * Ap2Inv q qi
def VB (q qi : R) : Matrix (Fin 3) (Fin 3) R := Bn1 q qi * Bn2Inv q qi
def V3A (q qi : R) : Matrix (Fin 3) (Fin 3) R := VA q qi * VA q qi * VA q qi
def V3B (q qi : R) : Matrix (Fin 3) (Fin 3) R := VB q qi * VB q qi * VB q qi

/-! ## 1. No-go: the unrefined labelled trace is flavour-blind -/

theorem intertwine₁ (q qi : R) (hq : q * qi = 1) :
    Pint qi * Ap1 q qi = Bn1 q qi * Pint qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Pint, Ap1, Bn1, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination hq | linear_combination -hq | linear_combination qi * hq)

theorem intertwine₂Inv (q qi : R) (hq : q * qi = 1) :
    Pint qi * Ap2Inv q qi = Bn2Inv q qi * Pint qi := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [Pint, Ap2Inv, Bn2Inv, Matrix.mul_apply, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination hq | linear_combination -hq | linear_combination qi * hq | linear_combination -qi * hq)

theorem intertwine_V (q qi : R) (hq : q * qi = 1) :
    Pint qi * VA q qi = VB q qi * Pint qi := by
  unfold VA VB
  rw [← mul_assoc, intertwine₁ q qi hq, mul_assoc, intertwine₂Inv q qi hq, mul_assoc]

theorem intertwine_V3 (q qi : R) (hq : q * qi = 1) :
    Pint qi * V3A q qi = V3B q qi * Pint qi := by
  unfold V3A V3B
  simp only [← mul_assoc]
  rw [intertwine_V q qi hq, mul_assoc (VB q qi), intertwine_V q qi hq, ← mul_assoc,
    mul_assoc (VB q qi * VB q qi), intertwine_V q qi hq, ← mul_assoc]

/-- `det P = −qi²(1 + qi²)`, a unit exactly when `1 + q⁻²` is (i.e. `q² + 1` is). -/
theorem det_Pint (qi : R) : (Pint qi).det = -(qi ^ 2 * (1 + qi ^ 2)) := by
  simp [Pint, Matrix.det_fin_three]; ring

theorem isUnit_det_Pint (q qi : R) (hq : q * qi = 1) (h2 : IsUnit (1 + qi ^ 2)) :
    IsUnit (Pint qi).det := by
  rw [det_Pint]
  have hqi : IsUnit qi := IsUnit.of_mul_eq_one (a := qi) q (by rw [mul_comm]; exact hq)
  exact ((hqi.pow 2).mul h2).neg

/-- A functional on weight-space matrices invariant under conjugation by matrices with unit
determinant (traces, determinants, characteristic-polynomial coefficients, ...). -/
def SimilarityInvariant (Φ : Matrix (Fin 3) (Fin 3) R → R) : Prop :=
  ∀ (M S : Matrix (Fin 3) (Fin 3) R), IsUnit S.det → Φ (S * M * S⁻¹) = Φ M

theorem trace_similarityInvariant :
    SimilarityInvariant (fun M : Matrix (Fin 3) (Fin 3) R => trace M) := by
  intro M S hS
  simp only
  rw [Matrix.trace_mul_cycle, Matrix.nonsing_inv_mul _ hS, one_mul]

/-- **No similarity-invariant functional separates the proton from the neutron on `V³`.** -/
theorem similarityInvariant_V3_p_eq_n (q qi : R) (hq : q * qi = 1) (h2 : IsUnit (1 + qi ^ 2))
    (Φ : Matrix (Fin 3) (Fin 3) R → R) (hΦ : SimilarityInvariant Φ) :
    Φ (V3B q qi) = Φ (V3A q qi) := by
  have hdet := isUnit_det_Pint q qi hq h2
  have key : V3B q qi = Pint qi * V3A q qi * (Pint qi)⁻¹ := by
    rw [intertwine_V3 q qi hq, mul_assoc, Matrix.mul_nonsing_inv _ hdet, mul_one]
  rw [key, hΦ _ _ hdet]

/-- A braid word in `σ₁, σ₂⁻¹` (`true` = `σ₁`), evaluated on a pair of matrices. -/
def word (X Y : Matrix (Fin 3) (Fin 3) R) : List Bool → Matrix (Fin 3) (Fin 3) R
  | [] => 1
  | b :: w => (if b then X else Y) * word X Y w

theorem intertwine_word (q qi : R) (hq : q * qi = 1) (w : List Bool) :
    Pint qi * word (Ap1 q qi) (Ap2Inv q qi) w = word (Bn1 q qi) (Bn2Inv q qi) w * Pint qi := by
  induction w with
  | nil => simp [word]
  | cons b w ih =>
    cases b
    · simp only [word, Bool.false_eq_true, if_false]
      rw [← mul_assoc, intertwine₂Inv q qi hq, mul_assoc, ih, mul_assoc]
    · simp only [word, if_true]
      rw [← mul_assoc, intertwine₁ q qi hq, mul_assoc, ih, mul_assoc]

/-- **The same on every word in `σ₁` and `σ₂⁻¹`.** -/
theorem similarityInvariant_word_p_eq_n (q qi : R) (hq : q * qi = 1) (h2 : IsUnit (1 + qi ^ 2))
    (Φ : Matrix (Fin 3) (Fin 3) R → R) (hΦ : SimilarityInvariant Φ) (w : List Bool) :
    Φ (word (Bn1 q qi) (Bn2Inv q qi) w) = Φ (word (Ap1 q qi) (Ap2Inv q qi) w) := by
  have hdet := isUnit_det_Pint q qi hq h2
  have key : word (Bn1 q qi) (Bn2Inv q qi) w =
      Pint qi * word (Ap1 q qi) (Ap2Inv q qi) w * (Pint qi)⁻¹ := by
    rw [intertwine_word q qi hq w, mul_assoc, Matrix.mul_nonsing_inv _ hdet, mul_one]
  rw [key, hΦ _ _ hdet]

/-- Proton and neutron carry the same N30 labels: three quark strands. -/
def protonLabels : List StrandLabel := [quark, quark, quark]
def neutronLabels : List StrandLabel := [quark, quark, quark]

/-- **The colour factor cannot separate p from n**: same labels, same word. -/
theorem colourFactor_p_eq_n {K : Type*} (F : List StrandLabel → List Letter → K)
    (w : List Letter) : F protonLabels w = F neutronLabels w := rfl

/-- **No-go.** Any labelled mass `F · Φ` (colour factor times a similarity-invariant weak
functional) is equal on the proton (`V³` on `W_p`) and the neutron (`V³` on `W_n`). -/
theorem labelledMass_p_eq_n (q qi : R) (hq : q * qi = 1) (h2 : IsUnit (1 + qi ^ 2))
    (F : List StrandLabel → List Letter → R) (Φ : Matrix (Fin 3) (Fin 3) R → R)
    (hΦ : SimilarityInvariant Φ) :
    F neutronLabels borromean * Φ (V3B q qi) = F protonLabels borromean * Φ (V3A q qi) := by
  rw [colourFactor_p_eq_n F borromean, similarityInvariant_V3_p_eq_n q qi hq h2 Φ hΦ]

/-! ## 2. C1 on the Hecke side: block weights `(−h, −h)` -/

/-- The trivial-block vector of `W_p`. -/
def trivVec (q : R) : Fin 3 → R := ![1, q, q ^ 2]

theorem Ap1_trivVec (q qi : R) (hq : q * qi = 1) : Ap1 q qi *ᵥ trivVec q = q • trivVec q := by
  ext i; fin_cases i <;>
    simp [Ap1, trivVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination hq | linear_combination -hq | linear_combination q * hq | linear_combination -q * hq)

theorem Ap2Inv_trivVec (q qi : R) (hq : q * qi = 1) :
    Ap2Inv q qi *ᵥ trivVec q = qi • trivVec q := by
  ext i; fin_cases i <;>
    simp [Ap2Inv, trivVec, Matrix.mulVec, dotProduct, Fin.sum_univ_three] <;>
    (first | ring1 | linear_combination hq | linear_combination -hq)

/-- `V` fixes the trivial line, so the `(3)`-block character of `V³` is `1`. -/
theorem VA_trivVec (q qi : R) (hq : q * qi = 1) : VA q qi *ᵥ trivVec q = trivVec q := by
  rw [VA, ← Matrix.mulVec_mulVec, Ap2Inv_trivVec q qi hq, Matrix.mulVec_smul,
    Ap1_trivVec q qi hq, smul_smul, mul_comm, hq, one_smul]

theorem V3A_trivVec (q qi : R) (hq : q * qi = 1) : V3A q qi *ᵥ trivVec q = trivVec q := by
  simp only [V3A, ← Matrix.mulVec_mulVec, VA_trivVec q qi hq]

/-- `tr_{W_p}(V³)` as a polynomial in `q`, `qi`. -/
theorem trace_V3A_eq (q qi : R) :
    trace (V3A q qi) = -q^6 + 3*q^5*qi - 3*q^4*qi^2 + 2*q^3*qi^3 - 3*q^2*qi^4 + 3*q*qi^5 + 3*q*qi - qi^6 := by
  simp [V3A, VA, Ap1, Ap2Inv, Matrix.trace_fin_three]
  ring

/-- `tr_{W_n}(V³)` as a polynomial in `q`, `qi`. -/
theorem trace_V3B_eq (q qi : R) :
    trace (V3B q qi) = -q^6 + 6*q^5*qi - 15*q^4*qi^2 - 3*q^4 + 20*q^3*qi^3 + 12*q^3*qi - 15*q^2*qi^4 - 18*q^2*qi^2 + 6*q*qi^5 + 12*q*qi^3 + 3*q*qi - qi^6 - 3*qi^4 := by
  simp [V3B, VB, Bn1, Bn2Inv, Matrix.trace_fin_three]
  ring

/-- The `(2,1)`-block character of `V³`: the trace on `W_p` modulo the trivial line. -/
def chi21 (q qi : R) : R := trace (V3A q qi) - 1

/-- `q⁶·χ₍₂,₁₎(V³) = −(q⁴ − q² + 1)(q⁸ − 2q⁶ − 2q² + 1)`. -/
theorem chi21_V3_eq (q qi : R) (hq : q * qi = 1) :
    q ^ 6 * chi21 q qi = -(q ^ 4 - q ^ 2 + 1) * (q ^ 8 - 2 * q ^ 6 - 2 * q ^ 2 + 1) := by
  rw [chi21, trace_V3A_eq q qi]
  linear_combination (3*q^10 - 3*q^9*qi + 2*q^8*qi^2 - 3*q^8 - 3*q^7*qi^3 + 2*q^7*qi + 3*q^6*qi^4 - 3*q^6*qi^2 + 5*q^6 - q^5*qi^5 + 3*q^5*qi^3 - 3*q^5*qi - q^4*qi^4 + 3*q^4*qi^2 - 3*q^4 - q^3*qi^3 + 3*q^3*qi - q^2*qi^2 + 3*q^2 - q*qi - 1) * hq

/-- The flavour components over `R`: corpus `epsP`, `epsN` with `1/[2]³` written `d`. -/
def epsP' (q d : R) (M : Matrix (Fin 3) (Fin 3) R) : R := q * trace M * d
def epsN' (qi d : R) (M : Matrix (Fin 3) (Fin 3) R) : R := qi * trace M * d

theorem trace_V3B_eq_V3A (q qi : R) (hq : q * qi = 1) :
    trace (V3B q qi) = trace (V3A q qi) := by
  rw [trace_V3B_eq, trace_V3A_eq]
  linear_combination (3*q^4 - 12*q^3*qi + 18*q^2*qi^2 - 12*q*qi^3 + 3*qi^4) * hq

/-- **C1 is the trace with equal block weights `(−h, −h)·d`** on `V³`:
`ε_n − ε_p = −(q − qi)·(χ₍₃₎ + χ₍₂,₁₎)·d` with `χ₍₃₎(V³) = 1`. -/
theorem epsFlavourV3_eq_blocks (q qi d : R) (hq : q * qi = 1) :
    epsN' qi d (V3B q qi) - epsP' q d (V3A q qi) = -(q - qi) * (1 + chi21 q qi) * d := by
  unfold epsN' epsP' chi21
  rw [trace_V3B_eq_V3A q qi hq]
  ring

/-! ## 3. C1 from the Cartan-refined labelled trace (a theorem, not an instance) -/

/-- Refined weak sectors on three strands, by their `u`/`d` content. -/
inductive Sector
  | uuu | uud | udd | ddd
  deriving DecidableEq

/-- The pivotal `K^{⊗3}` weight of a refined sector. -/
def sectorWeight (q qi : R) : Sector → R
  | .uuu => q ^ 3
  | .uud => q
  | .udd => qi
  | .ddd => qi ^ 3

/-- **The refined sectors of the identity sum to `1`**: `(q³ + 3q + 3qi + qi³)·d = 1` when
`d·[2]³ = 1`, so the normalisation `[2]³` of the refined trace is forced by the unrefined one. -/
theorem refined_sectors_identity_sum (q qi d : R) (hq : q * qi = 1)
    (hd : d * (q + qi) ^ 3 = 1) :
    (1 * sectorWeight q qi .uuu + 3 * sectorWeight q qi .uud + 3 * sectorWeight q qi .udd +
      1 * sectorWeight q qi .ddd) * d = 1 := by
  simp only [sectorWeight]
  linear_combination hd - 3 * d * (q + qi) * hq

/-- Refined labelled mass of a sector: colour factor × pivotal sector weight × trace × `d`. -/
def refinedLabelledMass (q qi d F : R) (s : Sector) (M : Matrix (Fin 3) (Fin 3) R) : R :=
  F * (sectorWeight q qi s * trace M) * d

/-- The decay functional read as refined labelled mass of n (sector `udd`) minus that of p
(sector `uud`), colour factor `1`. -/
def refinedDecay (q qi d : R) (Mp Mn : Matrix (Fin 3) (Fin 3) R) : R :=
  refinedLabelledMass q qi d 1 .udd Mn - refinedLabelledMass q qi d 1 .uud Mp

/-- **The refined labelled trace satisfies the C1 equation** `ε(M_p, M_n) = ε_n(M_n) − ε_p(M_p)`
for every pair (stated as a theorem; nothing downstream picks it up). -/
theorem refinedDecay_eq_C1 (q qi d : R) (Mp Mn : Matrix (Fin 3) (Fin 3) R) :
    refinedDecay q qi d Mp Mn = epsN' qi d Mn - epsP' q d Mp := by
  simp only [refinedDecay, refinedLabelledMass, sectorWeight, epsN', epsP']
  ring

/-- **With a colour factor `F`** that is `1` on the Borromean baryon (N30's
`proton_colour_factor_one`), the refined labelled masses of n and p on `V³` differ by the C1
value `−h·(1 + χ₍₂,₁₎)·d`. -/
theorem refinedDecay_V3_with_colour (q qi d : R) (hq : q * qi = 1)
    (F : List StrandLabel → List Letter → R) (hF : F protonLabels borromean = 1) :
    refinedLabelledMass q qi d (F neutronLabels borromean) .udd (V3B q qi) -
        refinedLabelledMass q qi d (F protonLabels borromean) .uud (V3A q qi) =
      -(q - qi) * (1 + chi21 q qi) * d := by
  rw [← colourFactor_p_eq_n F borromean, hF, ← epsFlavourV3_eq_blocks q qi d hq]
  simp only [refinedLabelledMass, sectorWeight, epsN', epsP']
  ring

/-! ## 4. The full `2T₃` insertion is not C1 -/

/-- The `2T₃`-inserted pivotal trace of `V³` over all four sectors, sign as in C1 (`n` minus
`p`): `uuu`, `ddd` are one-dimensional with `V³ = 1`, and `2T₃ = 3, 1, −1, −3`. -/
def fullDerivative (q qi d : R) : R :=
  -(3 * q ^ 3 * 1 + q * trace (V3A q qi) - qi * trace (V3B q qi) - 3 * qi ^ 3 * 1) * d

theorem full_derivative_minus_C1 (q qi d : R) :
    fullDerivative q qi d - (epsN' qi d (V3B q qi) - epsP' q d (V3A q qi)) =
      -3 * (q ^ 3 - qi ^ 3) * d := by
  unfold fullDerivative epsN' epsP'
  ring

/-- **The full derivative trace differs from C1** whenever `3·(q³ − q⁻³)·d ≠ 0`
(over a field: `q⁶ ≠ 1`, characteristic `≠ 3`). -/
theorem full_derivative_ne_C1 (q qi d : R) (hne : 3 * (q ^ 3 - qi ^ 3) * d ≠ 0) :
    fullDerivative q qi d ≠ epsN' qi d (V3B q qi) - epsP' q d (V3A q qi) := by
  intro h
  have e := full_derivative_minus_C1 q qi d
  rw [h, sub_self] at e
  exact hne (by linear_combination e)

/-! ## 5. The named class, and why the vertex is Cartan (`[E,F]`)

**Named choice (no instance, not wired).** `CartanRefinedLabelledDecay` says the decay functional
is the refined labelled mass of the neutron sector minus that of the proton sector. It packages
inputs (i) Cartan refinement of weak labels and (ii) decay = difference of labelled masses.
Input (ii) extends `def:mass-identity`, so an instance needs the owner's own card.

**Why `[E,F]`.** The earlier audit (`2026-12-04-gg-gap-flavour-c1.md`) left open why C1 has
*equal* coefficients on the two isotypic blocks of `H₃`, unlike e.g. an `FE` insertion
(`[3]` on the isospin-3/2 block, `0` on the 1/2 block). Here: any functional built from
Cartan-refined sector traces, whatever its sector coefficients, has equal block weights on `V³`
(`refined_equal_blocks`), because both nucleon sectors carry the character
`χ₍₃₎ + χ₍₂,₁₎` of the q-permutation module. And the coefficients themselves come from the labels,
which are p/n-blind (`colourFactor_p_eq_n`), so the functional is `F · C1`
(`cartanRefined_eq_colour_C1`). `[E,F] = (K − K⁻¹)/(q − q⁻¹)` is the Cartan element that the
`{EF, FE}` span contains; so the equal-block shape of C1 is forced once the insertion is
Cartan. What is not derived is input (ii).
-/

/-- **Named choice: the decay functional is the Cartan-refined labelled mass difference.**
Conjecture class, no instance. `F` is the colour factor, `w` the baryon word. -/
class CartanRefinedLabelledDecay (q qi d : R) (F : List StrandLabel → List Letter → R)
    (w : List Letter) (ε : Matrix (Fin 3) (Fin 3) R → Matrix (Fin 3) (Fin 3) R → R) : Prop where
  eq_refined : ∀ Mp Mn, ε Mp Mn =
    refinedLabelledMass q qi d (F neutronLabels w) .udd Mn -
      refinedLabelledMass q qi d (F protonLabels w) .uud Mp

/-- Under the named class, the decay functional is the colour factor times the C1 functional. -/
theorem cartanRefined_eq_colour_C1 (q qi d : R) (F : List StrandLabel → List Letter → R)
    (w : List Letter) (ε : Matrix (Fin 3) (Fin 3) R → Matrix (Fin 3) (Fin 3) R → R)
    [CartanRefinedLabelledDecay q qi d F w ε] (Mp Mn : Matrix (Fin 3) (Fin 3) R) :
    ε Mp Mn = F protonLabels w * (epsN' qi d Mn - epsP' q d Mp) := by
  rw [CartanRefinedLabelledDecay.eq_refined (q := q) (qi := qi) (d := d) (F := F) (w := w)
    (ε := ε) Mp Mn, ← colourFactor_p_eq_n F w]
  simp only [refinedLabelledMass, sectorWeight, epsN', epsP']
  ring

/-- With colour factor `1` on the word (N30 on the Borromean baryon), the named class gives
exactly the C1 equation. -/
theorem cartanRefined_C1 (q qi d : R) (F : List StrandLabel → List Letter → R)
    (w : List Letter) (hF : F protonLabels w = 1)
    (ε : Matrix (Fin 3) (Fin 3) R → Matrix (Fin 3) (Fin 3) R → R)
    [CartanRefinedLabelledDecay q qi d F w ε] (Mp Mn : Matrix (Fin 3) (Fin 3) R) :
    ε Mp Mn = epsN' qi d Mn - epsP' q d Mp := by
  rw [cartanRefined_eq_colour_C1 q qi d F w ε Mp Mn, hF, one_mul]

/-- **Every Cartan-refined functional has equal isotypic block weights on `V³`.** For any
sector coefficients `cp`, `cn`, the functional `cn·qi·tr_{W_n} − cp·q·tr_{W_p}` on `V³` is
`(cn·qi − cp·q)·(χ₍₃₎ + χ₍₂,₁₎)`, with `χ₍₃₎(V³) = 1`. -/
theorem refined_equal_blocks (q qi cp cn : R) (hq : q * qi = 1) :
    cn * (qi * trace (V3B q qi)) - cp * (q * trace (V3A q qi)) =
      (cn * qi - cp * q) * (1 + chi21 q qi) := by
  rw [trace_V3B_eq_V3A q qi hq, chi21]
  ring

/-! ## 6. C2 transport: the weight-space traces of `V^k` are `1 + χ_std(V^k)` for every `k`

C2 (`NucleonElementsAreGammaGammaBase`) needs the reading-3 selection, proved on the Hoefsmit
`H₃` blocks (`GammaGammaSelectionAllK.frobeniusSelected_all_eq_borromean`: the selected word is
`vertexPow 3`), transported to the weight-space matrices. The selection criterion reads only the
sign of the standard-block character `χ_std(V^k)`, the trace of `V^k` in any 2-dimensional
representation where `V` has trace `t = −1 − h²` and determinant `1` (`2 cos θ = −1 − h²` in the
corpus). Here: on both weight spaces, `V` satisfies `(V − 1)(V² − tV + 1) = 0`
(`VA_cubic`, `VB_cubic`), hence `tr V^k = 1 + C_k(t)` for **every** `k`, with `C_k` the
Chebyshev-type sequence `C₀ = 2`, `C₁ = t`, `C_(k+2) = t·C_(k+1) − C_k` (`trace_VA_pow`,
`trace_VB_pow`). So the feasibility predicate `0 ≤ χ_std(V^k)` is the same predicate as
`1 ≤ tr_{W_p}(V^k)` and as `1 ≤ tr_{W_n}(V^k)`, with no bound on `k`, and the selected element on
each weight space is `V³` (`V3A`, `V3B`). What C2 still needs beyond this is the reading that the
nucleon element *is* the selected word (ruled, reading 3), not a transport step.
-/

/-- The standard-block character of `V^k`: `C₀ = 2`, `C₁ = t`, `C_(k+2) = t·C_(k+1) − C_k`. -/
def chebC (t : R) : ℕ → R
  | 0 => 2
  | 1 => t
  | k + 2 => t * chebC t (k + 1) - chebC t k

/-- `V` on `W_p` satisfies `(V − 1)(V² − tV + 1) = 0`, `t = −1 − (q − qi)²`. -/
theorem VA_cubic (q qi : R) (hq : q * qi = 1) :
    VA q qi * VA q qi * VA q qi =
      ((-1 - (q - qi) ^ 2) + 1) • (VA q qi * VA q qi) - ((-1 - (q - qi) ^ 2) + 1) • VA q qi + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [VA, Ap1, Ap2Inv, Matrix.mul_apply, Fin.sum_univ_three, Matrix.add_apply,
      Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply]
  all_goals (first | ring1 | linear_combination (1) * hq | linear_combination (q^2 - 2*q*qi + qi^2) * hq | linear_combination (q^3 - 2*q^2*qi + q*qi^2) * hq | linear_combination (q^2*qi - 2*q*qi^2 + qi^3) * hq | linear_combination (q^3*qi - 3*q^2*qi^2 + 3*q*qi^3 - qi^4 + 1) * hq | linear_combination (-q^4 + 3*q^3*qi - 3*q^2*qi^2 + q*qi^3 + 1) * hq | linear_combination (-(1)) * hq | linear_combination (-(q^2 - 2*q*qi + qi^2)) * hq | linear_combination (-(q^3 - 2*q^2*qi + q*qi^2)) * hq | linear_combination (-(q^2*qi - 2*q*qi^2 + qi^3)) * hq | linear_combination (-(q^3*qi - 3*q^2*qi^2 + 3*q*qi^3 - qi^4 + 1)) * hq | linear_combination (-(-q^4 + 3*q^3*qi - 3*q^2*qi^2 + q*qi^3 + 1)) * hq)

/-- `V` on `W_n` satisfies the same cubic. -/
theorem VB_cubic (q qi : R) (hq : q * qi = 1) :
    VB q qi * VB q qi * VB q qi =
      ((-1 - (q - qi) ^ 2) + 1) • (VB q qi * VB q qi) - ((-1 - (q - qi) ^ 2) + 1) • VB q qi + 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [VB, Bn1, Bn2Inv, Matrix.mul_apply, Fin.sum_univ_three, Matrix.add_apply,
      Matrix.sub_apply, Matrix.smul_apply, Matrix.one_apply]
  all_goals (first | ring1 | linear_combination (1) * hq | linear_combination (-(1)) * hq)

/-- A matrix satisfying the cubic has traces `1 + C_k(t)` once they match for `k = 0, 1, 2`. -/
theorem trace_pow_of_cubic (t : R) (X : Matrix (Fin 3) (Fin 3) R)
    (hX : X * X * X = (t + 1) • (X * X) - (t + 1) • X + 1)
    (h0 : trace (1 : Matrix (Fin 3) (Fin 3) R) = 1 + chebC t 0)
    (h1 : trace X = 1 + chebC t 1) (h2 : trace (X * X) = 1 + chebC t 2) (k : ℕ) :
    trace (X ^ k) = 1 + chebC t k := by
  induction k using Nat.strong_induction_on with
  | _ k ih =>
    match k with
    | 0 => simpa using h0
    | 1 => simpa using h1
    | 2 => simpa [pow_two] using h2
    | k + 3 =>
      have hrec : X ^ (k + 3) = (t + 1) • X ^ (k + 2) - (t + 1) • X ^ (k + 1) + X ^ k := by
        have e3 : X ^ (k + 3) = X ^ k * (X * X * X) := by
          rw [pow_add, pow_succ, pow_two, mul_assoc]
        have e2 : X ^ (k + 2) = X ^ k * (X * X) := by rw [pow_add, pow_two]
        have e1 : X ^ (k + 1) = X ^ k * X := pow_succ X k
        rw [e3, e2, e1, hX, Matrix.mul_add, Matrix.mul_sub, Matrix.mul_smul, Matrix.mul_smul,
          mul_one]
      rw [hrec, Matrix.trace_add, Matrix.trace_sub, Matrix.trace_smul, Matrix.trace_smul,
        ih (k + 2) (by omega), ih (k + 1) (by omega), ih k (by omega)]
      simp only [chebC, smul_eq_mul]
      ring

/-- **`tr_{W_p}(V^k) = 1 + χ_std(V^k)` for every `k`.** -/
theorem trace_VA_pow (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    trace (VA q qi ^ k) = 1 + chebC (-1 - (q - qi) ^ 2) k := by
  apply trace_pow_of_cubic _ _ (VA_cubic q qi hq)
  · simp [chebC]; ring
  · simp [chebC, VA, Ap1, Ap2Inv, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
    (first | ring1 | linear_combination hq | linear_combination -hq | linear_combination 2 * hq | linear_combination -2 * hq)
  · simp [chebC, VA, Ap1, Ap2Inv, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
    (first | ring1 | linear_combination (2*q^2 - 4*q*qi + 2*qi^2) * hq | linear_combination (-(2*q^2 - 4*q*qi + 2*qi^2)) * hq)

/-- **`tr_{W_n}(V^k) = 1 + χ_std(V^k)` for every `k`.** -/
theorem trace_VB_pow (q qi : R) (hq : q * qi = 1) (k : ℕ) :
    trace (VB q qi ^ k) = 1 + chebC (-1 - (q - qi) ^ 2) k := by
  apply trace_pow_of_cubic _ _ (VB_cubic q qi hq)
  · simp [chebC]; ring
  · simp [chebC, VB, Bn1, Bn2Inv, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
    (first | ring1 | linear_combination hq | linear_combination -hq | linear_combination 2 * hq | linear_combination -2 * hq)
  · simp [chebC, VB, Bn1, Bn2Inv, Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
    (first | ring1 | linear_combination (0) * hq | linear_combination (-(0)) * hq)

/-- The selected element `vertexPow 3` evaluates to `V³` on each weight space. -/
theorem V3A_eq_pow (q qi : R) : V3A q qi = VA q qi ^ 3 := by
  simp [V3A, pow_succ, mul_assoc]

theorem V3B_eq_pow (q qi : R) : V3B q qi = VB q qi ^ 3 := by
  simp [V3B, pow_succ, mul_assoc]

end QOU.QBeta.FlavourC1LabelledTrace
