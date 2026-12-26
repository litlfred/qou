import Mathlib.Tactic.LinearCombination
import QOU.Confinement.FlavourRoundTrip
import QOU.MassTheory.NeutronFourStrand
import Mathlib.LinearAlgebra.Matrix.Trace

/-!
# Can label B be derived as the Q_β decay channel?

Bean `qou-8t9i` (blind `y₃`), `qou-99qc` (ε ruled, not derived; stays open).
Preregistration: `/mnt/project-files/y3-routes/label-b-preregistration.md`, written before this
file. Audit: `docs/audits/2026-12-03-y3-label-b-decay-channel.md`.

Label B reads `y₃` as the `J₄`-eigenline round trip of the `(3,1)` representation of `H₄(q)`,
`cJ/2 = (q²+1)²(q⁴+1)/(q⁴+q²+1)²` (`FlavourRoundTrip.roundTrip_B`). Deriving it needs three
things. This file settles the two that are statements about `H₄(q)` and leaves the third as a
named class.

## O2: independence of the vertex (fails for the weak vertex)

The round trip is the same through `σ₃`, `σ₃⁻¹` and the strand-4 `γγ` vertex (corpus). Through the
weak vertex `weakAt σ₃ = σ₃ − h·P_L(σ₃)` it is `4(q⁴+1)/(q⁴+q²+1)²` (`roundTrip_B_weak`), a factor
`4/(q²+1)²` smaller. So the label-B value depends on which strand-4 letter carries the decay.

## O3: the J₄ flip is not the n ↔ p flip (proved inside the lepton-strand model)

On the six-dimensional `T³ = 0` block of `V^{⊗4}` of `NeutronFourStrand` (choice C-lep: the fourth
strand is the lepton, `N = n⊗ν`, `P = p⊗e`), `n ↔ p` is the block label `N`/`P`, and `σ₃` is the
only letter that changes it. There:

* `J4_NP_block`, `PN_J4_not_comm`: `J₄` has a non-zero `N → P` block, so the `N`/`P` projector does
  not commute with `J₄` (for `q² ≠ 1`). The `J₄` eigenlines are not the `n`, `p` lines.
* `npRoundTrip_sym`: restricted to the totally symmetric `(3)` sector of the three quarks, the
  `n → p → n` round trip through `σ₃` is `(q²+1)/(q⁴+q²+1)`. This is the share of the symmetric
  neutron state whose third quark is `d`. It is not `cJ/2` (`npRoundTrip_sym_ne_cJ`).
* `npRoundTrip_sym_inv`: the same value returning through `σ₃⁻¹` (the off-diagonal blocks of `σ₃`
  and `σ₃⁻¹` agree).

So the `n ↔ p` round trip that the model actually has gives a different number from label B.

## O1: that ε IS a round trip (class, not proved)

`LabelBDecayChannel q y₃` carries the identification as a hypothesis; `y3_of_labelB` derives the
value from it. Nothing here asserts the class.

Scope: model statements about `H₄(q)` over a generic field. No measured number appears.
No `sorry`, no axiom, no `native_decide`.

-- Ref: [humphreys1990] §7.4 (Hecke algebra, generic q)
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

noncomputable section

namespace QOU.QuarkState.QBetaLabelBDecayChannel

open Matrix QOU.QuarkState.FlavourDoubletFour QOU.QuarkState.FlavourRoundTrip

/-- Entrywise check of a `3 × 3` matrix identity over a field. -/
local macro "mat3" : tactic =>
  `(tactic| ((try simp only [Matrix.mul_fin_three, Matrix.one_fin_three, Matrix.smul_of,
      Matrix.smul_vec3, Matrix.of_sub_of, Matrix.of_add_of]) <;> ext i j <;>
    fin_cases i <;> fin_cases j <;> (try simp) <;> (try field_simp) <;> (try ring) <;> (try simp)))

variable {K : Type*} [Field K]

/-! ## O2: the weak vertex at site 3 -/

section Weak

variable {q : K} (hq : q ≠ 0) (hn : q ^ 2 + 1 ≠ 0) (hD : q ^ 4 + q ^ 2 + 1 ≠ 0)
include hq hn hD

/-- The label-B round trip through the weak vertex of `σ₃` is `4(q⁴+1)/(q⁴+q²+1)²`. -/
theorem weakAt_s3 : weakAt q (s3 q) = !![q⁻¹, 0, 0; 0, -q⁻¹, 0; 0, 0, q⁻¹] := by
  have h2 : q + q⁻¹ ≠ 0 := by
    intro h
    apply hn
    have : q * (q + q⁻¹) = q ^ 2 + 1 := by linear_combination mul_inv_cancel₀ hq
    rw [← this, h, mul_zero]
  unfold weakAt letterPL s3
  ext i j
  have eS := mul_inv_cancel₀ h2
  fin_cases i <;> fin_cases j <;> simp
  all_goals first
    | linear_combination (-(q - q⁻¹)) * eS

/-- The label-B round trip through the weak vertex of `σ₃` is `4(q⁴+1)/(q⁴+q²+1)²`. -/
theorem roundTrip_B_weak :
    roundTrip (Ja q) (weakAt q (s3 q)) (Jb q) (weakAt q (s3 q)) =
      4 * (q ^ 4 + 1) / (q ^ 4 + q ^ 2 + 1) ^ 2 := by
  rw [weakAt_s3 hq hn hD]
  unfold roundTrip Ja Jb
  simp [Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  all_goals try have e := mul_inv_cancel₀ hq
  all_goals try have en := mul_inv_cancel₀ hn
  all_goals try have eD := mul_inv_cancel₀ hD
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at *
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at *
  all_goals try generalize (q ^ 4 + q ^ 2 + 1)⁻¹ = D at *
  · linear_combination (4*D^2*(q^4 + 1)*(q*q⁻¹ + 1)) * e

/-- It is the bare-letter value times `(2/(q²+1))²`. -/
theorem roundTrip_B_weak_ratio :
    roundTrip (Ja q) (weakAt q (s3 q)) (Jb q) (weakAt q (s3 q)) =
      (2 / (q ^ 2 + 1)) ^ 2 * roundTrip (Ja q) (s3 q) (Jb q) (s3 q) := by
  rw [roundTrip_B_weak hq hn hD, roundTrip_B hq hn hD]
  all_goals try have e := mul_inv_cancel₀ hq
  all_goals try have en := mul_inv_cancel₀ hn
  all_goals try have eD := mul_inv_cancel₀ hD
  all_goals try simp only [div_eq_mul_inv, mul_inv, ← inv_pow, inv_inv]
  all_goals try generalize (q + q⁻¹)⁻¹ = S at *
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at *
  all_goals try generalize (q ^ 4 + q ^ 2 + 1)⁻¹ = D at *
  · linear_combination (-4*D^2*(q^4 + 1)*(q^2*T + T + 1)) * en

end Weak

/-! ## O3: the lepton-strand block -/

section Block

open QOU.MassTheory QOU.BraidsAndKnots.NucleonWeightSpaceTraces

/-- Projector on the `N = n⊗ν` sector. -/
def PN : Matrix NeutronFourStrand.Ix NeutronFourStrand.Ix K := fromBlocks 1 0 0 0
/-- Projector on the `P = p⊗e` sector. -/
def PP : Matrix NeutronFourStrand.Ix NeutronFourStrand.Ix K := fromBlocks 0 0 0 1

/-- `J₄ = σ₃σ₂σ₁²σ₂σ₃` on the block. -/
def J4blk (q : K) : Matrix NeutronFourStrand.Ix NeutronFourStrand.Ix K := NeutronFourStrand.s3 q * NeutronFourStrand.s2 q * NeutronFourStrand.s1 q * NeutronFourStrand.s1 q * NeutronFourStrand.s2 q * NeutronFourStrand.s3 q

/-- The `N → P` block of `J₄`. -/
def J4NP (q : K) : Matrix (Fin 3) (Fin 3) K :=
  !![q ^ 2 - 1, q ^ 3 - q, 0; q ^ 3 - q, 0, q ^ 3 - q; 0, q ^ 3 - q, q ^ 4 - q ^ 2]

/-- `v vᵀ` with `v = (1, q, q²)` on `(uddu, dudu, dduu)`. -/
def MN (q : K) : Matrix (Fin 3) (Fin 3) K :=
  !![1, q, q ^ 2; q, q ^ 2, q ^ 3; q ^ 2, q ^ 3, q ^ 4]

/-- The `(3)`-isotypic projector of `H₃` on the neutron weight space, `v vᵀ/(q⁴+q²+1)`. -/
def eN (q : K) : Matrix (Fin 3) (Fin 3) K := (q ^ 4 + q ^ 2 + 1)⁻¹ • MN q

theorem J4_NP_block (q : K) (hq : q ≠ 0) : toBlocks₁₂ (J4blk q) = J4NP q := by
  simp only [J4blk, NeutronFourStrand.s1, NeutronFourStrand.s2, NeutronFourStrand.s3, fromBlocks_multiply, toBlocks_fromBlocks₁₂, Matrix.zero_mul,
    Matrix.mul_zero, add_zero, zero_add]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [J4NP, NeutronFourStrand.E, NeutronFourStrand.Et, B₁, B₂, A₁, A₂, Matrix.mul_apply, Fin.sum_univ_three] <;>
    first | done | ring1 | skip
  all_goals try have e := mul_inv_cancel₀ hq
  · linear_combination (-1) * e
  · linear_combination (-q) * e
  · linear_combination (-q) * e
  · linear_combination (-q) * e
  · linear_combination (-q) * e
  · linear_combination (-q^2) * e

/-- The `N`/`P` label does not commute with `J₄` (for `q² ≠ 1`): the `J₄` eigenlines are not the
`n`, `p` lines. -/
theorem PN_J4_not_comm (q : K) (hq : q ≠ 0) (h1 : q ^ 2 ≠ 1) :
    (PN : Matrix NeutronFourStrand.Ix NeutronFourStrand.Ix K) * J4blk q ≠ J4blk q * PN := by
  intro h
  have hb := congrArg toBlocks₁₂ h
  have e1 : toBlocks₁₂ ((PN : Matrix NeutronFourStrand.Ix NeutronFourStrand.Ix K) * J4blk q) = toBlocks₁₂ (J4blk q) := by
    rw [← fromBlocks_toBlocks (J4blk q)]
    simp [PN, fromBlocks_multiply]
  have e2 : toBlocks₁₂ (J4blk q * (PN : Matrix NeutronFourStrand.Ix NeutronFourStrand.Ix K)) = 0 := by
    rw [← fromBlocks_toBlocks (J4blk q)]
    simp [PN, fromBlocks_multiply]
  rw [e1, e2, J4_NP_block q hq] at hb
  have := congrFun (congrFun hb 0) 0
  simp [J4NP] at this
  exact h1 (by linear_combination this)

theorem trace_fromBlocks' {A B C D : Matrix (Fin 3) (Fin 3) K} :
    trace (fromBlocks A B C D) = trace A + trace D := by
  simp [Matrix.trace, Fintype.sum_sum_type]

theorem MN_sq (q : K) : MN q * MN q = (q ^ 4 + q ^ 2 + 1) • MN q := by
  unfold MN; mat3

theorem B1_MN (q : K) (hq : q ≠ 0) : B₁ q * MN q = q • MN q := by
  unfold MN B₁; mat3

theorem B2_MN (q : K) (hq : q ≠ 0) : B₂ q * MN q = q • MN q := by
  unfold MN B₂; mat3

theorem MN_EEt (q : K) : trace (MN q * NeutronFourStrand.E * NeutronFourStrand.Et) = q ^ 2 + 1 := by
  unfold MN NeutronFourStrand.E NeutronFourStrand.Et
  simp [Matrix.trace_fin_three, Matrix.mul_apply, Fin.sum_univ_three]
  ring

theorem MN_trace (q : K) : trace (MN q) = q ^ 4 + q ^ 2 + 1 := by
  unfold MN; simp [Matrix.trace_fin_three]; ring

variable {q : K} (hq : q ≠ 0) (hD : q ^ 4 + q ^ 2 + 1 ≠ 0)
include hD

/-- `eN` is idempotent. -/
theorem eN_idem : eN q * eN q = eN q := by
  unfold eN
  rw [Matrix.smul_mul, Matrix.mul_smul, MN_sq, smul_smul, smul_smul]
  congr 1
  all_goals try have eD := mul_inv_cancel₀ hD
  all_goals try generalize (q + q⁻¹)⁻¹ = S at *
  all_goals try generalize (q ^ 2 + 1)⁻¹ = T at *
  all_goals try generalize (q ^ 4 + q ^ 2 + 1)⁻¹ = D at *
  · linear_combination (D) * eD

/-- `eN` has trace `1` (rank one). -/
theorem eN_trace : trace (eN q) = 1 := by
  unfold eN
  rw [Matrix.trace_smul, MN_trace, smul_eq_mul, inv_mul_cancel₀ hD]

omit hD in
include hq in
/-- `σ₁` acts on `eN` by `q` (the `(3)` sector). -/
theorem B1_eN : B₁ q * eN q = q • eN q := by
  unfold eN
  rw [Matrix.mul_smul, B1_MN q hq, smul_comm]

omit hD in
include hq in
/-- `σ₂` acts on `eN` by `q`. -/
theorem B2_eN : B₂ q * eN q = q • eN q := by
  unfold eN
  rw [Matrix.mul_smul, B2_MN q hq, smul_comm]

/-- The `n → p → n` round trip through `σ₃`, restricted to the symmetric `(3)` sector of the
neutron: `(q²+1)/(q⁴+q²+1)`. -/
theorem npRoundTrip_sym :
    trace (fromBlocks (eN q) 0 0 0 * NeutronFourStrand.s3 q * PP * NeutronFourStrand.s3 q) =
      (q ^ 2 + 1) / (q ^ 4 + q ^ 2 + 1) := by
  have h : fromBlocks (eN q) 0 0 0 * NeutronFourStrand.s3 q * PP * NeutronFourStrand.s3 q =
      fromBlocks (eN q * NeutronFourStrand.E * NeutronFourStrand.Et) (eN q * NeutronFourStrand.E * !![q, 0, 0; 0, 0, 0; 0, 0, 0]) 0 0 := by
    simp [PP, NeutronFourStrand.s3, fromBlocks_multiply]
  rw [h]
  rw [trace_fromBlocks', Matrix.trace_zero, add_zero]
  unfold eN
  rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.trace_smul, MN_EEt, smul_eq_mul, div_eq_inv_mul]

/-- The same round trip returning through `σ₃⁻¹`. -/
theorem npRoundTrip_sym_inv :
    trace (fromBlocks (eN q) 0 0 0 * NeutronFourStrand.s3 q * PP * NeutronFourStrand.s3Inv q) =
      (q ^ 2 + 1) / (q ^ 4 + q ^ 2 + 1) := by
  have h : fromBlocks (eN q) 0 0 0 * NeutronFourStrand.s3 q * PP * NeutronFourStrand.s3Inv q =
      fromBlocks (eN q * NeutronFourStrand.E * NeutronFourStrand.Et) (eN q * NeutronFourStrand.E * !![q⁻¹, 0, 0; 0, -(q - q⁻¹), 0; 0, 0, -(q - q⁻¹)]) 0 0 := by
    simp [PP, NeutronFourStrand.s3, NeutronFourStrand.s3Inv, fromBlocks_multiply]
  rw [h]
  rw [trace_fromBlocks', Matrix.trace_zero, add_zero]
  unfold eN
  rw [Matrix.smul_mul, Matrix.smul_mul, Matrix.trace_smul, MN_EEt, smul_eq_mul, div_eq_inv_mul]

end Block

/-- The symmetric-sector `n ↔ p` round trip is not `cJ/2`: at `q = 2`, `5/21` against `425/441`. -/
theorem npRoundTrip_sym_ne_cJ :
    ((2 : ℚ) ^ 2 + 1) / ((2 : ℚ) ^ 4 + (2 : ℚ) ^ 2 + 1) ≠
      ((2 : ℚ) ^ 2 + 1) ^ 2 * ((2 : ℚ) ^ 4 + 1) / ((2 : ℚ) ^ 4 + (2 : ℚ) ^ 2 + 1) ^ 2 := by
  norm_num

/-! ## O1: the identification, as a class -/

/-- Conjecture (label B as the decay channel): the `y₃` of the decay functional is the `J₄`
round trip through the bare strand-4 letter `σ₃`. Open; no instance is given. -/
class LabelBDecayChannel (q y₃ : K) : Prop where
  is_roundTrip : y₃ = roundTrip (Ja q) (s3 q) (Jb q) (s3 q)

/-- Conditional on `LabelBDecayChannel`, `y₃ = cJ/2`. -/
theorem y3_of_labelB {q y₃ : K} [LabelBDecayChannel q y₃] (hq : q ≠ 0) (hn : q ^ 2 + 1 ≠ 0)
    (hD : q ^ 4 + q ^ 2 + 1 ≠ 0) :
    y₃ = (q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) / (q ^ 4 + q ^ 2 + 1) ^ 2 := by
  have h : y₃ = roundTrip (Ja q) (s3 q) (Jb q) (s3 q) := LabelBDecayChannel.is_roundTrip
  rw [h, roundTrip_B hq hn hD]

end QOU.QuarkState.QBetaLabelBDecayChannel
