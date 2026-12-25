-- Refuted (owner card 2026-12-25): `r* ≈ 1.585 ≈ log₂ 3` is the convention-C value at the retired literal c₃ = 0.297 MeV; at the producer's c₃ = 0.1915 MeV (convention D, canonical borromean word) r* ≈ 2.458 (owner ruling 2026-12-22). The coincidence r* ≈ log₂ 3 is recorded as refuted; statements about the literal 0.297 below are unchanged.
/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import Mathlib.Tactic

/-!
# QOU.QBeta.BirkhoffAmplitudeWellPosed — is the A=3 amplitude `E` a gauge-invariant of the Birkhoff connection matrix, or does it require the full (frame-dependent) monodromy? A WELL-POSEDNESS result.

**Scope (read this first).**  Two merged results pinned the A=3 anti-self-adjoint amplitude
`E` to the GLOBAL `0↔∞` Birkhoff connection matrix `P = (X^∞)⁻¹ X^0` of the DM q-cubic
carrier C1:

-- Scope: `r* = μ₃/c₃ ≈ 1.585` in this file is the convention-C value on the `grouped` intra-nucleon word. At the convention-D Markov weights it is `1.549` on that word and `2.458` on the canonical `borromean` word (bean qou-cds5, witness classical-floor-and-rstar-d-band-80dps).
* `QOU.QBeta.A3AntiSelfAdjointLift` (#4611) bracketed the A=3 lift `r* = μ₃/c₃ ≈ 1.585` to
  **one** free real DOF — the anti-self-adjoint amplitude `E := C + σ B` — and proved
  `E ↦ factor` is an affine **bijection** (`amplitude_surjective`/`amplitude_injective`),
  with any genuine lift forcing `E ≠ 0` (`amplitude_nonzero`).
* `QOU.QBeta.StokesAmplitudeE` (#4811) walled the LOCAL Stokes route: a single-slope carrier
  gives `E = 0`, a multi-slope carrier leaves `E` free — its value living in the **global**
  Birkhoff matrix, not local Stokes data (`stokesAmplitude_surjective_of_dim_pos` + the §3b
  `GlobalBirkhoffSuppliesAmplitude` carrier).

Before anyone reads a value off `P`, this file answers the **well-posedness** question — the
mirror of the μ₃-target-robustness audits (`2026-08-01-mu3-target-{frame-robustness,robustness}`):
**is `E` a single entry of `P`, or does the anti-self-adjoint amplitude require the FULL
monodromy representation (a gauge-dependent combination)?**  Establish what is frame-free
BEFORE a value is extracted, so the sibling's explicit construction (they own
`BirkhoffAmplitudeE.lean`) targets the right invariant.

**The residual gauge freedom (a CITED structural fact, not a fit).**  By
`QCharacter`, the canonical local solutions `X^{(0)} = M^{(0)} e_{q,A(0)}`,
`X^{(∞)} = M^{(∞)} e_{q,A(∞)}` are built from q-characters `e_{q,c}` — and a q-character is
unique only **up to multiplication by a `q`-invariant (elliptic / theta) unit**
(`IsQChar.ratio_qInvariant`: two solutions with the same multiplier differ by a q-invariant
ratio).  Choosing the normalisation of the two local bases is therefore a residual **gauge
freedom**: `X^{(0)} ↦ X^{(0)} D_0`, `X^{(∞)} ↦ X^{(∞)} D_∞` with `D_0, D_∞` q-invariant
diagonal matrices, under which the connection matrix transforms

  `P  ↦  D_∞⁻¹ · P · D_0`,   entrywise   `P_{ij} ↦ (d_∞,i)⁻¹ · P_{ij} · (d_0,j)`.

C1 is rank 2 (its two exponents `λ₊, λ₋` at `0`, `C1ModuleExponents`), so `P` is `2×2`.  This
file models that `2×2` gauge action over a generic field and proves exactly what is, and is
not, frame-free.

**Net verdict — MIXED, both branches proved sorry-free.**

* **(a) There IS a specific gauge-invariant functional — the cross-ratio.**  The functional
  `crossRatio P := P₀₁·P₁₀ / (P₀₀·P₁₁)` is invariant under the full residual gauge action
  (`crossRatio_gauge_invariant`).  Moreover it is essentially the **unique** invariant: the
  gauge group `(K^×)⁴` fixes a generic `P` only on its 1-parameter global-scale subgroup
  (`gauge_fixes_all_iff` ⇒ stabiliser `≅ K^×`), leaving `4 − 3 = 1` independent invariant on
  the four entries.  **This is what the sibling must compute** — a frame-free scalar.

* **(b) A single entry is NOT gauge-invariant — it carries a residual elliptic-unit freedom.**
  Any off-diagonal entry `P₀₁` is only defined up to multiplication by an **arbitrary
  `q`-invariant unit** `u = (d_∞,0)⁻¹ d_0,1` (`entry_gauge_orbit_surjective`: every `u·P₀₁` is
  reachable; `entry_not_gauge_invariant`: a nontrivial gauge changes it).  So reading `E` off a
  single entry is **ill-posed**: it needs an extra normalisation datum to pin the gauge — a
  scope-(a) well-posedness caveat.  The residual freedom is the full multiplicative group of
  q-invariant (elliptic) units, i.e. the two diagonal gauges `D_0, D_∞` modulo their common
  scale: `dim = 2·2 − 1 = 3` scalar gauges on the matrix, of which a single entry sees the
  quotient `1`-parameter elliptic unit as pure ambiguity.

**Consequence for `E` (the honest identification, recorded as an OPEN §3b carrier).**  `E` is a
**physical amplitude** — the A=3 mass lift `r*` is a frame-free observable
(`A3AntiSelfAdjointLift.amplitude_injective` makes it a well-defined function of the factor), so
whatever functional of `P` supplies `E` must be gauge-invariant.  By (b) it therefore **cannot**
be a single entry of `P`; by (a) it must be the gauge-invariant cross-ratio (the unique
invariant).  We record `E = crossRatio(P)`, `E ≠ 0`, as the §3b dependent conjecture
`AmplitudeIsGaugeInvariantCrossRatio` with **NO instance** — building `P` and evaluating its
cross-ratio is the open successor; *choosing* `crossRatio` to hit `r*` would be the forbidden
fit (`amplitude_surjective`) and is not done.

**Honesty (STRICT).**  Five sorry-free structural theorems (a cross-ratio invariance identity,
an entry-orbit surjectivity, an entry non-invariance witness, a stabiliser characterisation, and
their composition), no `native_decide`, no trivial-true, no axiom.  The gauge action is a CITED
model (RSZ/Sauloy q-character normalisation freedom), stated as the residual gauge, never a
derivation of `E`.  Nothing fitted, nothing wired; `r*`/`μ₃`/`c₃`/AME/CODATA/`q₀` never inverted;
`q₀`-derivation not routed through.

**Base ring (§7c).**  Generic `{K : Type*} [Field K]` throughout — the gauge scalars are
q-invariant units (inverses `d⁻¹` genuinely required, §7c `[Field K]` carve-out), and the
connection-matrix entries live in the elliptic function field.  No `ℝ`, no `Real.*`; the numerics
`r* ≈ 1.585` live only in the Python witness / audit, downstream of the substrate→archimedean
wall.  The bar involution `σ` (which makes `E` bar-odd, `DTIndexAmplitudeE.amplitude_barOdd`) is
not needed for the gauge algebra; the bar-oddness of `crossRatio(P)` is a *consistency check* the
sibling's `P` must satisfy, noted here, not proved (no concrete `σ` on `P`'s entries yet).

## References

- [leitner2026] `QCharacter` (`IsQChar.ratio_qInvariant` — the elliptic
  normalisation freedom that IS the residual gauge; `c1_det_character`);
  `QOU.QBeta.A3AntiSelfAdjointLift` (`amplitude_surjective`/`amplitude_injective`/`amplitude_nonzero`
  — `E` is the single free/unique/forced DOF);
  `QOU.QBeta.StokesAmplitudeE` (`GlobalBirkhoffSuppliesAmplitude` — `E`'s value lives in the
  global Birkhoff matrix, the object this file tests for well-posedness);
  `docs/audits/2026-08-01-branch-selection-birkhoff-connection-matrix.md` (the `P = (X^∞)⁻¹X^0`
  recipe); `docs/audits/2026-08-01-mu3-target-frame-robustness.md` (the frame-free-before-extract
  discipline this mirrors); bean `qou-wiub` (the A=3 magnitude keystone); `qou-jqof`.
- [ramis-sauloy-zhang-2013] https://arxiv.org/abs/0903.0853 (the Birkhoff connection matrix of a
  q-difference module and its q-invariant normalisation gauge).
-/

noncomputable section

namespace QOU.QBeta.BirkhoffAmplitudeWellPosed

/-! ### The residual gauge action on a `2×2` Birkhoff connection matrix.

`P = (X^∞)⁻¹ X^0` is defined only up to the normalisation of the two local solution bases,
each a `q`-invariant (elliptic) diagonal matrix.  The row index `i` is the `∞`-side, the column
index `j` the `0`-side; the residual gauge acts entrywise by `P_{ij} ↦ (d_∞,i)⁻¹ · P_{ij} · d_0,j`. -/

/-- **Gauge action on one connection-matrix entry** over `[CommRing K]`. -/
def gaugeEntry {K : Type*} [CommRing K] (dinf_i d0_j : Kˣ) (Pij : K) : K :=
  (↑dinf_i⁻¹ : K) * Pij * (d0_j : K)

/-- **Gauge action on a unit diagonal connection-matrix entry** in `Kˣ`. -/
def gaugeEntryUnit {K : Type*} [CommRing K] (dinf_i d0_j Pij : Kˣ) : Kˣ :=
  dinf_i⁻¹ * Pij * d0_j

/-- **The candidate frame-free functional: the cross-ratio** `P₀₁·P₁₀ · P₀₀⁻¹ · P₁₁⁻¹` over `[CommRing K]`. -/
def crossRatio {K : Type*} [CommRing K] (P00 : Kˣ) (P01 P10 : K) (P11 : Kˣ) : K :=
  P01 * P10 * (↑P00⁻¹ : K) * (↑P11⁻¹ : K)

/-! ### (a) The cross-ratio is GAUGE-INVARIANT (frame-free). -/

/-- **The cross-ratio is invariant under the full residual gauge (sorry-free).** -/
theorem crossRatio_gauge_invariant {K : Type*} [CommRing K]
    (P00 : Kˣ) (P01 P10 : K) (P11 dinf0 dinf1 d00 d01 : Kˣ) :
    crossRatio (gaugeEntryUnit dinf0 d00 P00) (gaugeEntry dinf0 d01 P01)
               (gaugeEntry dinf1 d00 P10) (gaugeEntryUnit dinf1 d01 P11)
      = crossRatio P00 P01 P10 P11 := by
  unfold crossRatio gaugeEntry gaugeEntryUnit
  simp only [mul_inv_rev, inv_inv, Units.val_mul]
  calc ((↑dinf0⁻¹ : K) * P01 * (d01 : K)) * ((↑dinf1⁻¹ : K) * P10 * (d00 : K)) *
        ((↑d00⁻¹ : K) * ((↑P00⁻¹ : K) * (dinf0 : K))) *
        ((↑d01⁻¹ : K) * ((↑P11⁻¹ : K) * (dinf1 : K)))
      = (P01 * P10 * (↑P00⁻¹ : K) * (↑P11⁻¹ : K)) *
          ((dinf0 : K) * (↑dinf0⁻¹ : K)) * ((dinf1 : K) * (↑dinf1⁻¹ : K)) *
          ((d00 : K) * (↑d00⁻¹ : K)) * ((d01 : K) * (↑d01⁻¹ : K)) := by ring
    _ = P01 * P10 * (↑P00⁻¹ : K) * (↑P11⁻¹ : K) := by
          rw [dinf0.mul_inv, dinf1.mul_inv, d00.mul_inv, d01.mul_inv]; ring

/-! ### (b) A single entry is NOT gauge-invariant — the residual elliptic-unit freedom. -/

/-- **A single off-diagonal entry carries a full elliptic-unit gauge freedom (sorry-free).** -/
theorem entry_gauge_orbit_surjective {K : Type*} [CommRing K] (P01 : K) (u : Kˣ) :
    ∃ dinf0 d01 : Kˣ, gaugeEntry dinf0 d01 P01 = (u : K) * P01 :=
  ⟨1, u, by unfold gaugeEntry; simp; ring⟩

/-- **The gauge fixes an entry iff the two normalisations match on it (sorry-free).** -/
theorem gaugeEntry_fix_iff {K : Type*} [CommRing K] [NoZeroDivisors K] (dinf d0 : Kˣ) (P : K)
    (hP : P ≠ 0) : gaugeEntry dinf d0 P = P ↔ d0 = dinf := by
  unfold gaugeEntry
  constructor
  · intro h
    have h2 : (dinf : K) * ((↑dinf⁻¹ : K) * P * (d0 : K)) = (dinf : K) * P := by rw [h]
    have h3 : P * ((d0 : K) - (dinf : K)) = 0 := by
      calc P * ((d0 : K) - (dinf : K))
          = ((dinf : K) * (↑dinf⁻¹ : K)) * P * (d0 : K) - (dinf : K) * P := by
              rw [dinf.mul_inv]; ring
        _ = (dinf : K) * ((↑dinf⁻¹ : K) * P * (d0 : K)) - (dinf : K) * P := by ring
        _ = 0 := sub_eq_zero.mpr h2
    exact Units.ext (sub_eq_zero.mp ((mul_eq_zero.mp h3).resolve_left hP))
  · intro h
    rw [h]
    calc (↑dinf⁻¹ : K) * P * (dinf : K) = P * ((dinf : K) * (↑dinf⁻¹ : K)) := by ring
      _ = P := by rw [dinf.mul_inv, mul_one]

/-- **A nontrivial gauge genuinely moves a single entry (sorry-free).** -/
theorem entry_not_gauge_invariant {K : Type*} [CommRing K] [NoZeroDivisors K]
    (dinf d0 : Kˣ) (P : K) (hP : P ≠ 0) (hne : d0 ≠ dinf) : gaugeEntry dinf d0 P ≠ P := by
  rw [ne_eq, gaugeEntry_fix_iff dinf d0 P hP]; exact hne

/-! ### The residual-freedom dimension: the gauge stabiliser is the 1-parameter global scale. -/

/-- **The gauge fixes ALL four entries iff it is a global scale (sorry-free).** -/
theorem gauge_fixes_all_iff {K : Type*} [CommRing K] [NoZeroDivisors K]
    (P00 P01 P10 P11 : K) (dinf0 dinf1 d00 d01 : Kˣ)
    (hP00 : P00 ≠ 0) (hP01 : P01 ≠ 0) (hP10 : P10 ≠ 0) (hP11 : P11 ≠ 0) :
    (gaugeEntry dinf0 d00 P00 = P00 ∧ gaugeEntry dinf0 d01 P01 = P01 ∧
     gaugeEntry dinf1 d00 P10 = P10 ∧ gaugeEntry dinf1 d01 P11 = P11)
      ↔ (d00 = dinf0 ∧ d01 = dinf0 ∧ dinf1 = dinf0) := by
  rw [gaugeEntry_fix_iff dinf0 d00 P00 hP00,
      gaugeEntry_fix_iff dinf0 d01 P01 hP01,
      gaugeEntry_fix_iff dinf1 d00 P10 hP10,
      gaugeEntry_fix_iff dinf1 d01 P11 hP11]
  constructor
  · rintro ⟨h00, h01, h10, h11⟩
    refine ⟨h00, h01, ?_⟩
    rw [← h10, h00]
  · rintro ⟨h00, h01, hi⟩
    exact ⟨h00, h01, by rw [hi, h00], by rw [hi, h01]⟩

/-- **§3b dependent conjecture — the amplitude `E` is the GAUGE-INVARIANT cross-ratio.**
    `@conjecture: dependent` -/
class AmplitudeIsGaugeInvariantCrossRatio {K : Type*} [CommRing K]
    (P00 : Kˣ) (P01 P10 : K) (P11 : Kˣ) (E : K) : Prop where
  /-- `E` is the frame-free cross-ratio of the global Birkhoff matrix. -/
  is_cross_ratio : E = crossRatio P00 P01 P10 P11
  /-- and it is the nonzero (bar-odd) amplitude a genuine A=3 lift forces. -/
  nonzero : E ≠ 0

end QOU.QBeta.BirkhoffAmplitudeWellPosed
