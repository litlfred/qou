/-
# The β-decay as a γγ process on four strands, and what energy conservation forces

Bean `qou-99qc`. Owner (Carl), 2026-11-20: *"Q_β must be DERIVED, not chosen"* and *"We should be
able to algebraically derive the formula for Q_β from the γγ production."* Pre-registered in
`computations/probes/qbeta_derivation_r4_r1/PREREGISTRATION.md` before anything here was computed.

Photon throughout: `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` (ruled; `QOU/Photon.lean`).

## Setting

The explicit `(3,1)` representation of `H₄(q)` of `FlavourDoubletFourStrands.lean`. The `H₃` letters
`σ₀, σ₁` of the photon are the `H₄` letters `σ₁, σ₂` there (`s1`, `s2`), so the chiral vertex is
`V = s1·s2⁻¹`. The flavour doublet sits on the left line of `s1`, with two labels: **A**, the `σ₃`
lines `Lu, Ld`; **B**, the `J₄` lines `Ja, Jb`.

## R1 — the transition amplitude d → u of the γγ pair (proved)

* `flip_word_*`: on label A, the d → u sandwich `Lu·w·Ld` of the six normal-form words of `H₃` is
  `0, 0, eS, q·eS, q·eS, q²·eS` for `1, σ₀, σ₁, L₋ = σ₁σ₀, L₊ = σ₀σ₁, e⁻ = σ₀σ₁σ₀`.
  So the flip functional is `λ_A(w) = q^{(number of σ₀)}` on words containing `σ₁`, and `0` otherwise.
* `flip_pair`: for the γγ pair `Γ = γ(φ)γ(ψ)`,
  `Lu·Γ·Ld = (c_{σ₁} + q(c_{L₋} + c_{L₊}) + q²·c_{e⁻})·eS`, where `c_w` are the normal-form
  coordinates of `Γ` (`nf2 … nf5`, equal to `pairNFChiral`'s, `nf_eq_pairNFChiral`).
* `pair_eq_V3`, `flip_V3`, `flip_V3_back`: at the only derived colour weights
  `φ = (0, 0, qh)`, `ψ = (0, 0, −q⁻¹h)` the pair is `V³`, and its flip amplitude is
  `q²h³·eS` (and `q²h³·fS` back). **The Borromean γγ base flips flavour only at order `h³`.**
* `nf5_derived`: at those weights the `e⁻` coordinate `φ₀₁ψ₀ + φ₁ψ₀₁` is `0`. An `e⁻`-channel
  amplitude needs `φ₀` or `φ₁ ≠ 0`, and those weights are not derived in the corpus.
* `roundTrip_V3`: `tr(Lu·V³·Ld·V³) = (q²h³)²·(q⁴+1)/(q²+1)²`, i.e. `(q²h³)²` times the ruled
  convention-D weight `y₃` (`FlavourRoundTrip.roundTrip_A`).
* Label B: `Ja_photon`: `Ja·γ(φ) = t(φ)·Ja` with `t(φ) = 1 + qφ₀ + qφ₁ + φ₀₁`, the trivial
  character. Hence `pair_no_flip_B` (an `H₃` pair alone never flips the `J₄` label) and
  `pair_flip_B`: through the strand-4 vertex `V₄ = σ₂σ₃⁻¹`,
  `Ja·Γ·V₄·Jb = t(φ)t(ψ)q·eJ`. With the derived weights `t = 1` (`t_derived`).
* `weak_left`: the weak vertex of `σ₀` (`weakVertex − σ = −h·P_L`, `WeakVertexLeftProjector`) acts
  on either flavour line by `q⁻¹` instead of `q`: `Lu·(s1 − h·PL) = q⁻¹·Lu`.

## R4 — energy conservation in the mass channel (proved, ordered field)

`m_N = 2(m_μ·F_N − 6m_e)`, `F_N = |τ_N(β)|·[3]!/q³`, so `m_n − m_p = S·(|τ_n| − |τ_p|)` with
`S = 2m_μ[3]!/q³`. The plain traces of every element of `H₃(q)` on the two `T³ = ±½` weight spaces are
equal (positive words: `NucleonWeightSpaceTraces.trace_word_eq`; every element:
`HeckeWeightSpaceSymmetry.trace_ρn_eq_trace_ρp`, PR #8616, conjugation by the half-twist), so the `K`-weighted sectors are `q·t/[2]³` and
`q⁻¹·t/[2]³` with one `t`. Then:

* `sector_ratio`: `τ_n = q⁻²·τ_p` for every element: a relative difference `q⁻² − 1`, independent
  of the element.
* `qbeta_sector_neg`: for `q > 1`, `S > 0`, `m_e > 0`, `Q_β = S(|τ_n| − |τ_p|) − m_e < 0`. The
  neutron is lighter. Scope (b) for this normalisation; the invariant is the equal plain traces.
* `sector_dimnorm_eq`: normalised by each sector's own quantum dimension (`3q`, `3q⁻¹`) the two
  are equal, so `Q_β = −m_e`.
* `full_flip_eq`: the full trace is unchanged by `u ↔ d` (it swaps `q·t ↔ q⁻¹·t` and
  `q³ ↔ q⁻³`), so with the pinned proton `m_n = m_p` and `Q_β = −m_e`.

## What is NOT proved

That the decay's energy IS any of these round trips, which label is `n ↔ p`, or the MeV scale.
Base ring (§7c): generic `[CommRing K]` with `q⁻¹ = Ring.inverse q` and unit hypotheses (over a
field: nonzero); an ordered commutative ring only for `qbeta_sector_neg`. No `ℝ`,
no `sorry`, no axiom, no class.

-- Ref: [humphreys1990] §7.4 (Hecke algebra, generic q)
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/
import QOU.Confinement.FlavourDoubletFourStrands
import QOU.Confinement.PhotonPairNormalForm
import Mathlib.Algebra.Order.Field.Basic
import QOU.Core.QStep

namespace QOU.QuarkState.DecayGammaGammaFourStrand

set_option linter.unusedSimpArgs false

open QOU.QuarkState.FlavourDoubletFour.KernelKit

namespace F
export QOU.QuarkState.FlavourDoubletFour (s1 s2 s3 s1i s2i s3i Lu Ld PL eS fS Ja Jb eJ eS_eq fS_eq D_ne' D_ne'' J4_gg_vertex)
end F

set_option hygiene false in
/-- Entrywise check of a `3 × 3` matrix identity over a commutative ring: the inverse relations
of the unit hypotheses `hq`, `hn`, `hD` go into the context and `grind` closes each entry. -/
local macro "mat3" : tactic =>
  `(tactic| ((try have := Ring.mul_inverse_cancel _ hq) <;>
    (try have := Ring.mul_inverse_cancel _ hn) <;> (try have := Ring.mul_inverse_cancel _ hD) <;>
    (refine ext_ent fun i j => ?_) <;>
    fin_cases i <;> fin_cases j <;>
    (try simp [ent_mul, ent_kop, ent_add, ent_sub, ent_smul, ent_neg, ent_one, ent_zero, Fin.sum_univ_three]) <;> grind))

section Generic

variable {K : Type*} [CommRing K]

/-- `h = q − q⁻¹`. -/
noncomputable def hh (q : K) : K := QStep.stepTwo q (Ring.inverse q)
/-- The photon `γ(φ) = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹` in the `(3,1)` of `H₄`
(`σ₀ ↦ F.s1`, `σ₁ ↦ F.s2`). -/
noncomputable def photonM (q a0 a1 a2 : K) : Module.End K (Fin 3 → K) :=
  1 + a0 • F.s1 q + a1 • F.s2 q + a2 • (F.s1 q * F.s2i q)

/-- The chiral vertex `V = σ₀σ₁⁻¹`. -/
noncomputable def V (q : K) : Module.End K (Fin 3 → K) := F.s1 q * F.s2i q

/-- Normal-form coordinates of `γ(a)γ(b)` on `σ₁, L₋, L₊, e⁻` (the canonical-chart
pair product, `pairNFChiral_eq`, at `h = q − q⁻¹`). -/
noncomputable def nf2 (q a0 a1 a2 b0 b1 b2 : K) : K := a1 + b1 + hh q * a1 * b1 + a0 * b2 - hh q * (a2 * b2)
noncomputable def nf3 (q a0 a1 a2 b0 b1 b2 : K) : K := a1 * b0 + a2 * b2 - hh q * (a1 * b2)
noncomputable def nf4 (q a0 a1 a2 b0 b1 b2 : K) : K :=
  a2 + b2 + a0 * b1 + hh q * (a0 * b2) - hh q ^ 2 * (a2 * b2)
def nf5 (q a0 a1 a2 b0 b1 b2 : K) : K := a2 * b0 + a1 * b2

/-- The coordinates are those of the canonical γγ normal form. -/
theorem nf_eq_pairNFChiral (q a0 a1 a2 b0 b1 b2 : K) :
    pairNFChiral (q - Ring.inverse q) a0 a1 a2 b0 b1 b2 2 = nf2 q a0 a1 a2 b0 b1 b2 ∧
    pairNFChiral (q - Ring.inverse q) a0 a1 a2 b0 b1 b2 3 = nf3 q a0 a1 a2 b0 b1 b2 ∧
    pairNFChiral (q - Ring.inverse q) a0 a1 a2 b0 b1 b2 4 = nf4 q a0 a1 a2 b0 b1 b2 ∧
    pairNFChiral (q - Ring.inverse q) a0 a1 a2 b0 b1 b2 5 = nf5 q a0 a1 a2 b0 b1 b2 := by
  rw [pairNFChiral_eq]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [nf2, nf3, nf4, nf5, hh]

/-- The label-A flip coefficient of the γγ pair. -/
noncomputable def flipCoeff (q a0 a1 a2 b0 b1 b2 : K) : K :=
  nf2 q a0 a1 a2 b0 b1 b2 + q * (nf3 q a0 a1 a2 b0 b1 b2 + nf4 q a0 a1 a2 b0 b1 b2)
    + q ^ 2 * nf5 q a0 a1 a2 b0 b1 b2

/-- The trivial character of the photon: `σ₀, σ₁ ↦ q`, `σ₀σ₁⁻¹ ↦ 1`. -/
def triv (q a0 a1 a2 : K) : K := 1 + q * a0 + q * a1 + a2

/-- At the derived colour weights both trivial characters multiply to `1`. -/
theorem t_derived {q : K} (hq : IsUnit q) :
    triv q 0 0 (q * hh q) * triv q 0 0 (-(Ring.inverse q * hh q)) = 1 := by
  have e := Ring.mul_inverse_cancel q hq
  unfold triv hh
  simp only [QStep.stepTwo]
  grind
variable {q : K} (hq : IsUnit q) (hn : IsUnit (q ^ 2 + 1))
include hq hn

/-! ### Label A: the six normal-form words -/

theorem flip_word_one : F.Lu * (1 : Module.End K (Fin 3 → K)) * F.Ld = 0 := by
  unfold F.Lu F.Ld; mat3

theorem flip_word_s0 : F.Lu * F.s1 q * F.Ld = 0 := by unfold F.Lu F.Ld F.s1; mat3

theorem flip_word_s1 : F.Lu * F.s2 q * F.Ld = F.eS q := rfl

theorem flip_word_Lm : F.Lu * (F.s2 q * F.s1 q) * F.Ld = q • F.eS q := by
  rw [F.eS_eq hq hn]; unfold F.Lu F.Ld F.s1 F.s2; mat3

theorem flip_word_Lp : F.Lu * (F.s1 q * F.s2 q) * F.Ld = q • F.eS q := by
  rw [F.eS_eq hq hn]; unfold F.Lu F.Ld F.s1 F.s2; mat3

theorem flip_word_em : F.Lu * (F.s1 q * F.s2 q * F.s1 q) * F.Ld = q ^ 2 • F.eS q := by
  rw [F.eS_eq hq hn]; unfold F.Lu F.Ld F.s1 F.s2; mat3

/-- **The γγ pair's d → u amplitude, label A.** -/
theorem flip_pair (a0 a1 a2 b0 b1 b2 : K) :
    F.Lu * (photonM q a0 a1 a2 * photonM q b0 b1 b2) * F.Ld =
      flipCoeff q a0 a1 a2 b0 b1 b2 • F.eS q := by
  rw [F.eS_eq hq hn]; unfold F.Lu F.Ld photonM F.s1 F.s2 F.s2i flipCoeff nf2 nf3 nf4 nf5 hh; mat3

set_option maxHeartbeats 2000000 in
/-- At the derived colour weights the pair is `V³` (`borromeanV3A_eq_switched_photon_product`,
here in the `(3,1)` of `H₄`). -/
theorem pair_eq_V3 :
    photonM q 0 0 (q * hh q) * photonM q 0 0 (-(Ring.inverse q * hh q)) = V q * V q * V q := by
  unfold photonM V F.s1 F.s2i hh; mat3

omit hq hn in
/-- At the derived colour weights the `e⁻` coordinate vanishes. -/
theorem nf5_derived : nf5 q 0 0 (q * hh q) 0 0 (-(Ring.inverse q * hh q)) = 0 := by
  simp [nf5]

/-- At the derived colour weights the flip coefficient is `q²h³`. -/
theorem flipCoeff_derived :
    flipCoeff q 0 0 (q * hh q) 0 0 (-(Ring.inverse q * hh q)) = q ^ 2 * hh q ^ 3 := by
  have e := Ring.mul_inverse_cancel q hq
  unfold flipCoeff nf2 nf3 nf4 nf5 hh
  simp only [QStep.stepTwo]
  grind
/-- **The Borromean base flips flavour at order `h³`.** -/
theorem flip_V3 : F.Lu * (V q * V q * V q) * F.Ld = (q ^ 2 * hh q ^ 3) • F.eS q := by
  rw [← pair_eq_V3 hq hn, flip_pair hq hn, flipCoeff_derived hq hn]

/-- … and back. -/
theorem flip_V3_back : F.Ld * (V q * V q * V q) * F.Lu = (q ^ 2 * hh q ^ 3) • F.fS q := by
  rw [F.fS_eq hq hn]; unfold F.Lu F.Ld V F.s1 F.s2i hh; mat3

/-- **The round trip through the γγ base**: `(q²h³)²` times the convention-D weight. -/
theorem roundTrip_V3 :
    trace (F.Lu * (V q * V q * V q) * F.Ld * (V q * V q * V q)) =
      (q ^ 2 * hh q ^ 3) ^ 2 * ((q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2) := by
  have hLu : (F.Lu : Module.End K (Fin 3 → K)) * F.Lu = F.Lu := by unfold F.Lu; mat3
  have hLd : (F.Ld : Module.End K (Fin 3 → K)) * F.Ld = F.Ld := by unfold F.Ld; mat3
  set W := V q * V q * V q
  have hc : trace (F.Lu * W * F.Ld * W) =
      trace ((F.Lu * W * F.Ld) * (F.Ld * W * F.Lu)) := by
    calc trace (F.Lu * W * F.Ld * W)
        = trace ((F.Lu * F.Lu) * W * (F.Ld * F.Ld) * W) := by rw [hLu, hLd]
      _ = trace (F.Lu * (F.Lu * W * F.Ld * F.Ld * W)) := by simp only [mul_assoc]
      _ = trace ((F.Lu * W * F.Ld * F.Ld * W) * F.Lu) := trace_mul_comm _ _
      _ = trace ((F.Lu * W * F.Ld) * (F.Ld * W * F.Lu)) := by simp only [mul_assoc]
  rw [hc, flip_V3 hq hn, flip_V3_back hq hn, smul_mul_smul_comm, trace_smul,
    F.eS_eq hq hn, F.fS_eq hq hn]
  have e := Ring.mul_inverse_cancel q hq
  have en := Ring.mul_inverse_cancel _ hn
  simp [trace_fin_three, ent_mul, ent_kop, ent_add, ent_sub, ent_smul, ent_neg, ent_one, ent_zero, Fin.sum_univ_three, hh]
  grind

/-! ### The weak vertex on the left line -/

/-- The weak vertex of `σ₀` acts on each flavour line by `q⁻¹`. -/
theorem weak_left : F.Lu * (F.s1 q - (q - Ring.inverse q) • F.PL) = Ring.inverse q • F.Lu := by
  unfold F.Lu F.s1 F.PL; mat3

end Generic

/-! ### Label B -/

section LabelB

variable {K : Type*} [CommRing K] {q : K} (hq : IsUnit q) (hn : IsUnit (q ^ 2 + 1))
  (hD : IsUnit (q ^ 4 + q ^ 2 + 1))
include hq hn hD

set_option maxHeartbeats 2000000 in
/-- On the `J₄`-line `Ja` (the `H₃` trivial sector) a photon acts by its trivial character. -/
theorem Ja_photon (a0 a1 a2 : K) : F.Ja q * photonM q a0 a1 a2 = triv q a0 a1 a2 • F.Ja q := by
  unfold F.Ja photonM triv F.s1 F.s2 F.s2i; mat3

/-- An `H₃` γγ pair alone never flips the `J₄` label. -/
theorem pair_no_flip_B (a0 a1 a2 b0 b1 b2 : K) :
    F.Ja q * (photonM q a0 a1 a2 * photonM q b0 b1 b2) * F.Jb q = 0 := by
  have h : F.Ja q * F.Jb q = 0 := by unfold F.Ja F.Jb; mat3
  rw [← mul_assoc, Ja_photon hq hn hD, smul_mul_assoc, Ja_photon hq hn hD, smul_smul, smul_mul_assoc, h, smul_zero]

/-- **The γγ pair through the strand-4 vertex `V₄ = σ₂σ₃⁻¹`, label B.** -/
theorem pair_flip_B (a0 a1 a2 b0 b1 b2 : K) :
    F.Ja q * (photonM q a0 a1 a2 * photonM q b0 b1 b2 * (F.s2 q * F.s3i q)) * F.Jb q =
      (triv q a0 a1 a2 * triv q b0 b1 b2 * q) • F.eJ q := by
  have h1 : F.Ja q * photonM q a0 a1 a2 * photonM q b0 b1 b2 =
      (triv q a0 a1 a2 * triv q b0 b1 b2) • F.Ja q := by
    rw [Ja_photon hq hn hD, smul_mul_assoc, Ja_photon hq hn hD, smul_smul]
  calc F.Ja q * (photonM q a0 a1 a2 * photonM q b0 b1 b2 * (F.s2 q * F.s3i q)) * F.Jb q
      = (F.Ja q * photonM q a0 a1 a2 * photonM q b0 b1 b2) * (F.s2 q * F.s3i q) * F.Jb q := by
        simp only [mul_assoc]
    _ = (triv q a0 a1 a2 * triv q b0 b1 b2) • (F.Ja q * (F.s2 q * F.s3i q) * F.Jb q) := by
        rw [h1]; simp only [smul_mul_assoc]
    _ = _ := by rw [F.J4_gg_vertex hq hn hD, smul_smul]

end LabelB

/-! ### R4: energy conservation in the mass channel -/

section R4

variable {K : Type*} [CommRing K]

/-! Here `/ D` is multiplication by `Ring.inverse D` (division over a field,
`Ring.inverse_eq_inv'`); `D` need not be a unit. -/

/-- The `T³ = −½` sector is `q⁻²` times the `T³ = +½` sector, for every element. -/
theorem sector_ratio (q t D : K) (hq : IsUnit q) :
    Ring.inverse q * t * Ring.inverse D = Ring.inverse q ^ 2 * (q * t * Ring.inverse D) := by
  have e := Ring.mul_inverse_cancel q hq
  grind

/-- Normalised by their own quantum dimensions (`3q`, `3q⁻¹`) the sectors agree. -/
theorem sector_dimnorm_eq (q t : K) (hq : IsUnit q) (h3 : IsUnit (3 : K)) :
    q * t * Ring.inverse (3 * q) = Ring.inverse q * t * Ring.inverse (3 * Ring.inverse q) := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ (h3.mul hq)
  have e2 := Ring.mul_inverse_cancel _ (h3.mul hq.ringInverse)
  grind

/-- The full `K`-weighted trace is unchanged by `u ↔ d`. -/
theorem full_flip_eq (q t D : K) :
    (q ^ 3 + q * t + Ring.inverse q * t + Ring.inverse q ^ 3) * Ring.inverse D =
      (Ring.inverse q ^ 3 + Ring.inverse q * t + q * t + q ^ 3) * Ring.inverse D := by
  ring

variable [LinearOrder K] [IsStrictOrderedRing K]

omit [IsStrictOrderedRing K] in
/-- The ring inverse of a positive element is non-negative (positive if it is a unit, `0`
otherwise). -/
private theorem inverse_nonneg_of_pos [IsStrictOrderedRing K] {x : K} (hx : 0 < x) :
    0 ≤ Ring.inverse x := by
  by_cases hu : IsUnit x
  · by_contra hneg
    push_neg at hneg
    have h := mul_neg_of_pos_of_neg hx hneg
    rw [Ring.mul_inverse_cancel _ hu] at h
    exact absurd h (not_lt.mpr zero_le_one)
  · rw [Ring.inverse_non_unit _ hu]

/-- **Energy conservation with the `T³` sectors as the two nucleons gives `Q_β < 0`.** -/
theorem qbeta_sector_neg (q t D S me : K) (hq : 1 < q) (hD : 0 < D) (hS : 0 < S)
    (hme : 0 < me) :
    S * (|Ring.inverse q * t * Ring.inverse D| - |q * t * Ring.inverse D|) - me < 0 := by
  have hq0 : 0 < q := by linarith
  have ha0 : 0 ≤ Ring.inverse q := inverse_nonneg_of_pos hq0
  have hb0 : 0 ≤ Ring.inverse D := inverse_nonneg_of_pos hD
  have hinv : Ring.inverse q ≤ q := by
    by_cases hu : IsUnit q
    · have e := Ring.mul_inverse_cancel q hu
      nlinarith
    · rw [Ring.inverse_non_unit _ hu]; exact hq0.le
  rw [abs_mul, abs_mul, abs_mul, abs_mul, abs_of_nonneg ha0, abs_of_pos hq0, abs_of_nonneg hb0]
  have hle : Ring.inverse q * |t| * Ring.inverse D ≤ q * |t| * Ring.inverse D :=
    mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hinv (abs_nonneg t)) hb0
  nlinarith [mul_le_mul_of_nonneg_left (sub_nonpos.2 hle) hS.le]


end R4

section ClosedForm

variable {K : Type*} [CommRing K]

/-! ### The closed form these readings share

With `Q_β = |τ(Δ_S)|·E₀`, `τ(Δ_S) = −(h[2]/2)·y₃` (`QBetaChiralityReduction.tau_deltaS_eq_tau_J`) and the
order-zero `E₀ = m_e/(q(q−1))` (posited), every reading is `Q_β/m_e = (q+1)(q²+1)/(2q³)·y₃`.
All of the open content is in `y₃`. Form A is `y₃ = |q²−2q−1|/(q²+1)`. -/

/-- The common prefactor: `(h[2]/2)/(q(q−1)) = (q+1)(q²+1)/(2q³)`, with the inverses ring
inverses (`2` need not be a unit: both sides carry the factor `2⁻¹`). -/
theorem prefactor_eq (q : K) (hq : IsUnit q) (h1 : IsUnit (q - 1)) :
    (q - Ring.inverse q) * (q + Ring.inverse q) * Ring.inverse 2 * Ring.inverse q *
        Ring.inverse (q - 1) =
      (q + 1) * (q ^ 2 + 1) * Ring.inverse 2 * Ring.inverse q ^ 3 := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  grind

/-- Label B through the strand-4 vertex (`y₃ = cJ/2`): the closed form. -/
theorem closedForm_B (q : K) (hq : IsUnit q) (h1 : IsUnit (q - 1))
    (hD : IsUnit (q ^ 4 + q ^ 2 + 1)) :
    (q - Ring.inverse q) * (q + Ring.inverse q) * Ring.inverse 2 * Ring.inverse q *
          Ring.inverse (q - 1) *
        ((q ^ 2 + 1) ^ 2 * (q ^ 4 + 1) * Ring.inverse (q ^ 4 + q ^ 2 + 1) ^ 2) =
      (q + 1) * (q ^ 2 + 1) ^ 3 * (q ^ 4 + 1) * Ring.inverse 2 * Ring.inverse q ^ 3 *
        Ring.inverse (q ^ 4 + q ^ 2 + 1) ^ 2 := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  grind

/-- Label A through the γγ base `V³` (`y₃ = (q²h³)²·y_D`): the closed form. -/
theorem closedForm_A_V3 (q : K) (hq : IsUnit q) (h1 : IsUnit (q - 1))
    (hn : IsUnit (q ^ 2 + 1)) :
    (q - Ring.inverse q) * (q + Ring.inverse q) * Ring.inverse 2 * Ring.inverse q *
          Ring.inverse (q - 1) *
        ((q ^ 2 * (q - Ring.inverse q) ^ 3) ^ 2 * ((q ^ 4 + 1) * Ring.inverse (q ^ 2 + 1) ^ 2)) =
      (q + 1) * (q ^ 2 - 1) ^ 6 * (q ^ 4 + 1) * Ring.inverse 2 * Ring.inverse q ^ 5 *
        Ring.inverse (q ^ 2 + 1) := by
  have e := Ring.mul_inverse_cancel q hq
  have e1 := Ring.mul_inverse_cancel _ h1
  have en := Ring.mul_inverse_cancel _ hn
  grind
end ClosedForm

end QOU.QuarkState.DecayGammaGammaFourStrand
