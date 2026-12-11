/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Nuclear.QBetaSixStrandHaarCatalanSynthesis

/-!
# The 9-strand `n → p e⁻ ν̄ₑ` amplitude: KMS release with labelled conjectures

Issue #10846. Owner, 2026-12-02: *"promote 9 strand w/ conjectures if needed. work conjectures"*.

The transition is read on nine strands: the three-strand nucleon core tensored with the
six-strand γγ lepton sector, `n ⊗ Ω⁽⁶⁾ → p ⊗ (e⁻ ⊔ ν̄ₑ ⊔ 0₁)` (owner rulings 2026-11-21, six-strand
γγ lepton pair). Energies of the connected saddle are KMS free energies `F = −Λ·L(Z)`
(the log law, owner 2026-11-25). `QOU.QBeta.OneSidedNonlinearMaps.monotone_excluded` rules out
every energy that is a function of one product trace; this file uses the escape that file names:
a threshold additive over split components together with a release evaluated on the connected
saddle.

## What is proved here (generic commutative ring, no division, no `Field`)

* `kmsEnergy_split`: the KMS energy is additive over split unions (`Z(a ⊔ b) = Z a · Z b`).
* `epsPc_eq_sq_mul_epsNc`: the proton weight is `q²` times the neutron weight, for every common
  spectator `s`; from the equal traces of `wpV3A` and `wnV3B`
  (`borromean_two_photon_and_trace_commRing`).
* `lepton_minimal_words_equal_trace`: the three cost-minimal six-strand γγ lepton words
  `V₀²V₁`, `V₀V₁V₀`, `V₁V₀²` have one and the same `W_L` trace, so the lepton sector cancels
  between any two of them.
* `nine_strand_release`: on a saddle that factorises as quark · lepton · common coupling `κ`,
  the KMS release is `2Λ·L(q)`, independent of `κ` and of the lepton trace.
* `qbeta_eq_release` (conditional): under the conjecture classes below, `Q_β = 2Λ·L(q)` and
  `m_n − m_p = m_e + 2Λ·L(q)`.

## The conjectures (labelled; nothing below is assumed in a proof above)

* **C9-F (saddle factorisation).** The connected 9-strand saddle trace is
  `Z_quark · Z_lepton · κ` with the same coupling `κ` before and after, and both lepton words are
  cost-minimal γγ words. Class `NineStrandSaddleFactorises`.
* **C9-H (Hopf quantum carried through).** The electron's Hopf-link quantum `σ₀σ₁σ₀` rides
  through the transition: its rest energy `m_e` is present before (inside the down strand) and
  after (as the asymptotic electron), so the only energy released is the KMS drop of the colour
  core. Equivalently `m_n − m_p = m_e + ΔF_core`. This is the step that makes the release
  `Q_β` and not `m_n − m_p`. Class `NineStrandHopfQuantum`.
* **C9-Λ (scale).** The KMS temperature of the core transition is `Λ = m_e·Vol(𝓑₃) = 8G·m_e`.
  Stated in `QOU.Transcendental.Nuclear.NineStrandBetaAmplitudeReal`; it is a choice among
  corpus scales, not a derivation, and the ruled binding `E₀` gives a different value.

Scope: (a). The conditional theorems prove the implications only.
-/

namespace QOU.Nuclear.NineStrandBetaAmplitude

open QOU.Nuclear.QBetaSixStrandHaarCatalanSynthesis

/-! ## §1 A logarithm on the unit group and the KMS energy -/

section KMS

variable {R K : Type*} [CommRing R] [CommRing K]

/-- A logarithm on the units of `R`: it turns products into sums. Over `ℝ>0` it is `Real.log`
restricted to positive reals; nothing archimedean is used in this file. -/
structure UnitLog (R K : Type*) [CommRing R] [CommRing K] where
  /-- The underlying map. -/
  toFun : Rˣ → K
  /-- Products go to sums. -/
  map_mul' : ∀ x y : Rˣ, toFun (x * y) = toFun x + toFun y

instance : CoeFun (UnitLog R K) (fun _ => Rˣ → K) := ⟨UnitLog.toFun⟩

theorem UnitLog.map_mul (L : UnitLog R K) (x y : Rˣ) : L (x * y) = L x + L y :=
  L.map_mul' x y

theorem UnitLog.map_one (L : UnitLog R K) : L 1 = 0 := by
  have h := L.map_mul 1 1
  rw [mul_one] at h
  linear_combination -h

theorem UnitLog.map_pow (L : UnitLog R K) (x : Rˣ) (n : ℕ) : L (x ^ n) = (n : K) * L x := by
  induction n with
  | zero => simp [L.map_one]
  | succ n ih => rw [pow_succ, L.map_mul, ih]; push_cast; ring

/-- KMS free energy `F = −Λ·L(Z)` of a state with weight `Z`. -/
def kmsEnergy (L : UnitLog R K) (Λ : K) (Z : Rˣ) : K := -(Λ * L Z)

/-- **Threshold additivity.** The KMS energy of a split union is the sum of the energies. -/
theorem kmsEnergy_split (L : UnitLog R K) (Λ : K) (Z₁ Z₂ : Rˣ) :
    kmsEnergy L Λ (Z₁ * Z₂) = kmsEnergy L Λ Z₁ + kmsEnergy L Λ Z₂ := by
  unfold kmsEnergy; rw [L.map_mul]; ring

/-- **The 9-strand release.** If the saddle factorises as quark · lepton · `κ` with `Z_p = q²·Z_n`
and equal lepton weights, the KMS energy released is `2Λ·L(q)`, whatever `κ` and the lepton
weight are. -/
theorem nine_strand_release (L : UnitLog R K) (Λ : K) (q κ Zn ZΩ Zp ZL : Rˣ)
    (hp : Zp = q ^ 2 * Zn) (hl : ZL = ZΩ) :
    kmsEnergy L Λ (Zn * ZΩ * κ) - kmsEnergy L Λ (Zp * ZL * κ) = 2 * Λ * L q := by
  subst hp hl
  unfold kmsEnergy
  simp only [L.map_mul, L.map_pow]
  push_cast
  ring

/-- The release is the free-energy drop of the colour core alone: the lepton sector and the
coupling cancel. -/
theorem nine_strand_release_eq_core (L : UnitLog R K) (Λ : K) (q κ Zn ZΩ Zp ZL : Rˣ)
    (hp : Zp = q ^ 2 * Zn) (hl : ZL = ZΩ) :
    kmsEnergy L Λ (Zn * ZΩ * κ) - kmsEnergy L Λ (Zp * ZL * κ) =
      kmsEnergy L Λ Zn - kmsEnergy L Λ Zp := by
  rw [nine_strand_release L Λ q κ Zn ZΩ Zp ZL hp hl]
  subst hp
  unfold kmsEnergy
  simp only [L.map_mul, L.map_pow]
  push_cast
  ring

end KMS

/-! ## §2 The quark core: `ε_p = q²·ε_n` for every spectator -/

section QuarkCore

variable {R : Type*} [CommRing R]

/-- Proton core weight: `K`-weight `q`, the `V³` trace, a common spectator `s`. -/
def epsPc (q : Rˣ) (s : R) : R := (q : R) * (wpV3A q).trace * s

/-- Neutron core weight: `K`-weight `q⁻¹`, the `V³` trace, the same spectator `s`. -/
def epsNc (q : Rˣ) (s : R) : R := (((q⁻¹ : Rˣ) : R)) * (wnV3B q).trace * s

/-- **`ε_p = q²·ε_n`** for every spectator `s`, from the equal traces of the two Borromean words. -/
theorem epsPc_eq_sq_mul_epsNc (q : Rˣ) (s : R) : epsPc q s = (q : R) ^ 2 * epsNc q s := by
  obtain ⟨_, _, htr, _⟩ := borromean_two_photon_and_trace_commRing (R := R) q
  have hq : (q : R) * (((q⁻¹ : Rˣ) : R)) = 1 := Units.mul_inv q
  unfold epsPc epsNc
  rw [htr]
  linear_combination (-(q : R) * (wnV3B q).trace * s) * hq

end QuarkCore

/-! ## §3 The lepton sector: the cost-minimal γγ words have one trace -/

section LeptonSector

variable {R : Type*} [CommRing R]

/-- **The three cost-minimal six-strand γγ lepton words on the first embedding have one `W_L`
trace.** So an initial γγ state and a final `e⁻ ⊔ ν̄ ⊔ 0₁` state, both cost-minimal, cancel in the
release. -/
theorem lepton_minimal_words_equal_trace (q : Rˣ) :
    trWL6MinWord q (fun u => q2V0Down3 u * q2V0Down3 u * q2V1Down3 u)
        (fun u => q2V0Down2 u * q2V0Down2 u * q2V1Down2 u) =
      trWL6MinWord q (fun u => q2V0Down3 u * q2V1Down3 u * q2V0Down3 u)
        (fun u => q2V0Down2 u * q2V1Down2 u * q2V0Down2 u) ∧
    trWL6MinWord q (fun u => q2V0Down3 u * q2V1Down3 u * q2V0Down3 u)
        (fun u => q2V0Down2 u * q2V1Down2 u * q2V0Down2 u) =
      trWL6MinWord q (fun u => q2V1Down3 u * q2V0Down3 u * q2V0Down3 u)
        (fun u => q2V1Down2 u * q2V0Down2 u * q2V0Down2 u) := by
  obtain ⟨h1, h2, h3, _⟩ := six_strand_min_lepton_trace_commRing (R := R) q
  exact ⟨h1.trans h2.symm, h2.trans h3.symm⟩

end LeptonSector

/-! ## §4 The conjectures, and what follows from them -/

section Conjectures

variable {R K : Type*} [CommRing R] [CommRing K]

/-- The K-weight `q^(2u)·q^(−n)` of a sector with `u` up strands out of `n`. -/
def kWeight (q : Rˣ) (u n : ℕ) : Rˣ := q ^ (2 * u) * q⁻¹ ^ n

theorem kWeight_p_eq_sq_mul_n (q : Rˣ) : kWeight q 2 3 = q ^ 2 * kWeight q 1 3 := by
  unfold kWeight
  rw [show 2 * 2 = 2 + 2 * 1 by rfl, pow_add, mul_assoc]

/-- **The pinned release.** The KMS free-energy drop from the neutron core sector (1 up strand of
3) to the proton core sector (2 up of 3) is `2Λ·L(q)`. -/
theorem pinned_release (L : UnitLog R K) (Λ : K) (q : Rˣ) :
    kmsEnergy L Λ (kWeight q 1 3) - kmsEnergy L Λ (kWeight q 2 3) = 2 * Λ * L q := by
  unfold kmsEnergy
  rw [kWeight_p_eq_sq_mul_n]
  simp only [L.map_mul, L.map_pow]
  push_cast
  ring

/-- **Conjecture C9-F (saddle factorisation, weights pinned).** Owner card 2026-12-04 (16:40Z),
*"Pin saddle weights in C9-F"*. The nine-strand release `ΔF` is the KMS free-energy drop of the
saddle whose weights are pinned: the quark weights are the fixed core sectors, `kWeight q 1 3`
(neutron, 1 up of 3) before and `kWeight q 2 3` (proton, 2 up of 3) after; the common core trace
`t_c` and coupling `κ` are normalised to `1` (they cancel, `nine_strand_release`); and the lepton
sector is graded by charge, so the neutral six-strand vacuum before and the neutral `e⁻ν̄` pair
after both have weight `1` (`neutral_lepton_pair_kms_weight_eq_one`). The previous form
quantified over all weights, and `BetaDecayConjectureAudit.saddleFactorises_iff` showed it said
nothing beyond `ΔF = 2Λ·L(q)`. Pinned, the content is visible: it is the choice of grading. Under
uniform K-weighting of every sector the same saddle releases the lepton trace ratio instead
(`uniform_release_eq_lepton_ratio`). -/
class NineStrandSaddleFactorises (L : UnitLog R K) (Λ : K) (q : Rˣ) (ΔF : K) : Prop where
  factorises : ΔF = kmsEnergy L Λ (kWeight q 1 3) - kmsEnergy L Λ (kWeight q 2 3)

/-- **Conjecture C9-H (the release is the Q-value).** Restated 2026-12-04 (owner card, with the
C9-F pin): `Q_β = ΔF`, i.e. `m_n − m_p = m_e + ΔF` (`BetaDecayConjectureAudit.hopfQuantum_iff`).
Reading: the electron's Hopf-link quantum is present before the transition (in the down strand)
and after it (as the asymptotic electron). Without it, the log law reads the nucleon-only release as `m_n − m_p`
(owner ruling 2026-11-28). -/
class NineStrandHopfQuantum (mn mp me ΔF : K) : Prop where
  carried : mn - mp = me + ΔF

/-- The kinematic `Q`-value: initial rest energy minus the split threshold `m_p + m_e + 0`
(the antineutrino is the unknot strand, rest energy `0`, owner rulings 2026-11-20/21). This is a
definition, not a conjecture. -/
def qValue (mn mp me : K) : K := mn - (mp + me + 0)

/-- **Conditional: under C9-F and C9-H, `Q_β = 2Λ·L(q)`.** -/
theorem qbeta_eq_release (L : UnitLog R K) (Λ : K) (q : Rˣ) (mn mp me ΔF : K)
    [hF : NineStrandSaddleFactorises L Λ q ΔF] [hH : NineStrandHopfQuantum mn mp me ΔF] :
    qValue mn mp me = 2 * Λ * L q := by
  have hΔ := hF.factorises
  have hrel := pinned_release L Λ q
  have hc := hH.carried
  unfold qValue
  linear_combination hc + hΔ + hrel

/-- **Conditional: under C9-F and C9-H, `m_n − m_p = m_e + 2Λ·L(q)`.** -/
theorem mass_difference_eq (L : UnitLog R K) (Λ : K) (q : Rˣ) (mn mp me ΔF : K)
    [hF : NineStrandSaddleFactorises L Λ q ΔF] [hH : NineStrandHopfQuantum mn mp me ΔF] :
    mn - mp = me + 2 * Λ * L q := by
  have h := qbeta_eq_release L Λ q mn mp me ΔF
  unfold qValue at h
  linear_combination h

/-- **Without C9-H the same release is `m_n − m_p`.** If the whole nucleon difference is the
core release (the log-law reading of owner ruling 2026-11-28), then `Q_β = 2Λ·L(q) − m_e`.
The two readings differ by exactly `m_e`; C9-H is what decides between them. -/
theorem qbeta_without_hopf (L : UnitLog R K) (Λ : K) (q : Rˣ) (mn mp me ΔF : K)
    [hF : NineStrandSaddleFactorises L Λ q ΔF] (hlog : mn - mp = ΔF) :
    qValue mn mp me = 2 * Λ * L q - me := by
  have hΔ := hF.factorises
  have hrel := pinned_release L Λ q
  unfold qValue
  linear_combination hlog + hΔ + hrel

end Conjectures

/-! ## §5 Uniform K-weighting cancels the quark `q²`

Issue #10846, working C9-F. Write each sector's weight as its K-weight `q^(2u−n)` (`u` up strands
out of `n`) times its trace. The K-weight is multiplicative over a split union, and both the up
count (charge) and the strand count are conserved across `n ⊗ Ω → p ⊗ L` (`1 + 3 = 2 + 2` ups,
`3 + 6` strands). So if every sector is K-weighted, the K-weights cancel and the release is the
trace ratio alone; in particular the quark `q²` of `epsPc_eq_sq_mul_epsNc` drops out. C9-F's
`Z_L = Z_Ω` then needs `t_L = q²·t_Ω`. -/

section UniformKWeight

variable {R K : Type*} [CommRing R] [CommRing K]

theorem kWeight_mul (q : Rˣ) (u₁ n₁ u₂ n₂ : ℕ) :
    kWeight q u₁ n₁ * kWeight q u₂ n₂ = kWeight q (u₁ + u₂) (n₁ + n₂) := by
  unfold kWeight
  rw [mul_add, pow_add, pow_add]
  exact mul_mul_mul_comm _ _ _ _

/-- **Uniformly K-weighted release.** With every sector K-weighted, and the up count and strand
count conserved, the release is `Λ·(L(t_p·t_L) − L(t_n·t_Ω))`: no power of `q` survives. -/
theorem uniform_release (L : UnitLog R K) (Λ : K) (q κ tn tΩ tp tL : Rˣ)
    (un nn uΩ nΩ up np uL nL : ℕ) (hu : un + uΩ = up + uL) (hn : nn + nΩ = np + nL) :
    kmsEnergy L Λ ((kWeight q un nn * tn) * (kWeight q uΩ nΩ * tΩ) * κ) -
        kmsEnergy L Λ ((kWeight q up np * tp) * (kWeight q uL nL * tL) * κ) =
      Λ * (L (tp * tL) - L (tn * tΩ)) := by
  have hw : kWeight q un nn * kWeight q uΩ nΩ = kWeight q up np * kWeight q uL nL := by
    rw [kWeight_mul, kWeight_mul, hu, hn]
  have e1 : (kWeight q un nn * tn) * (kWeight q uΩ nΩ * tΩ) * κ =
      (kWeight q un nn * kWeight q uΩ nΩ) * (tn * tΩ) * κ := by
    rw [mul_mul_mul_comm]
  have e2 : (kWeight q up np * tp) * (kWeight q uL nL * tL) * κ =
      (kWeight q up np * kWeight q uL nL) * (tp * tL) * κ := by
    rw [mul_mul_mul_comm]
  rw [e1, e2, hw]
  unfold kmsEnergy
  simp only [L.map_mul]
  ring

/-- **With equal core traces the release is the lepton trace ratio.** The colour-core traces of
`W_p` and `W_n` are equal (`borromean_two_photon_and_trace_commRing`), so under uniform
K-weighting the release is `Λ·(L t_L − L t_Ω)`, and the quark sector contributes nothing. -/
theorem uniform_release_eq_lepton_ratio (L : UnitLog R K) (Λ : K) (q κ tc tΩ tL : Rˣ)
    (un nn uΩ nΩ up np uL nL : ℕ) (hu : un + uΩ = up + uL) (hn : nn + nΩ = np + nL) :
    kmsEnergy L Λ ((kWeight q un nn * tc) * (kWeight q uΩ nΩ * tΩ) * κ) -
        kmsEnergy L Λ ((kWeight q up np * tc) * (kWeight q uL nL * tL) * κ) =
      Λ * (L tL - L tΩ) := by
  rw [uniform_release L Λ q κ tc tΩ tc tL un nn uΩ nΩ up np uL nL hu hn]
  simp only [L.map_mul]
  ring

end UniformKWeight

/-! ## §6 The extra rule, stated exactly

Owner, 2026-12-02: "work the extra rule". Keep the core in its fixed weight sector
(`n`: 1 up of 3, `p`: 2 up of 3) and let the lepton factors `Z_Ω`, `Z_L` be arbitrary. Then the
release is `Λ·(2·L q + L Z_L − L Z_Ω)`. So the `2Λ·L(q)` release holds **iff** the two lepton
factors have equal log-weight, and a lepton weight that carries the conserved K-charge
(`Z_L = q⁻²·t_L`, `Z_Ω = t_Ω`) shifts it by `Λ·(L t_L − L t_Ω) − 2Λ·L q`. -/

section ExtraRule

variable {R K : Type*} [CommRing R] [CommRing K]

/-- **Release decomposition.** Fixed-sector core, arbitrary lepton factors. -/
theorem release_decomposition (L : UnitLog R K) (Λ : K) (q κ tc ZΩ ZL : Rˣ) :
    kmsEnergy L Λ ((kWeight q 1 3 * tc) * ZΩ * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * ZL * κ) =
      Λ * (2 * L q + L ZL - L ZΩ) := by
  rw [kWeight_p_eq_sq_mul_n]
  unfold kmsEnergy
  simp only [L.map_mul, L.map_pow]
  push_cast
  ring

/-- **The extra rule is exactly equal lepton log-weights.** -/
theorem release_eq_two_log_iff (L : UnitLog R K) (Λ : K) (hΛ : IsUnit Λ) (q κ tc ZΩ ZL : Rˣ) :
    kmsEnergy L Λ ((kWeight q 1 3 * tc) * ZΩ * κ) -
        kmsEnergy L Λ ((kWeight q 2 3 * tc) * ZL * κ) = 2 * Λ * L q ↔ L ZL = L ZΩ := by
  rw [release_decomposition]
  constructor
  · intro h
    have h' : Λ * (L ZL - L ZΩ) = Λ * 0 := by linear_combination h
    have := hΛ.mul_left_cancel h'
    linear_combination this
  · intro h
    rw [h]; ring

end ExtraRule

end QOU.Nuclear.NineStrandBetaAmplitude
