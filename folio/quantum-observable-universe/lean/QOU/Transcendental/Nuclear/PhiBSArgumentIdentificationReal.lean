/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.PhiBSArgumentIdentification
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Sqrt
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral
import QOU.Transcendental.QCalculus.FaddeevPhiBRealIntegral.PhiBMulConj

/-!
# Archimedean Fibre `b`-Map and Faddeev `Φ_b` Phase Readout (`PhiBSArgumentIdentificationReal`)

Transcendental / analytic companion to `QOU.Nuclear.PhiBSArgumentIdentification`
(owner ruling 2026-11-27, bean `qou-dk7p`, Strangulation Batch `W2b`), isolating the
`Real.sqrt`, `Real.log`, `Real.pi`, `Complex.exp`, `ContinuousOn`, and Faddeev integral
`phiB` constructions inside `QOU/Transcendental/` while keeping the same namespace and
declaration names:

* `fibreB`, `fibreB_pos`, `fibreB_sq`, `fibreQParam_fibreB` — real fibre branch
  `b(q₀) = √(ln q₀ / 2π)` and unimodular modular parameter `q_b = e^{i · ln q₀ / 2}`;
* `SArgumentIdentification`, `readout_phiB` — Faddeev `Φ_b` phase readout on `q₀ > 1`;
* `exists_zero_crossing`, `exists_pure_bar_even`, `phase_eq_im_deformed_volume`,
  `phiB_eq_cs_phase`, `exists_cs_vanishing` — intermediate-value sign-flip consequences
  and composition with `SDeformedVolumeChannel`.

-- Ref: [leitner2026] conj:algebraic-geometric-dilog-equivalence; conj:binding-qbeta-complex-volume
-- Ref: [faddeev1995] L. D. Faddeev, Lett. Math. Phys. 34 (1995), 249–254.
-/

set_option autoImplicit false

namespace QOU.QBeta.PhiBSArgumentIdentification

open QOU.MathlibExt.FaddeevPhiBRealIntegral

/-- The **fibre `b`-map** `b(q₀) = √(ln q₀ / 2π)` on the real-`b` unimodular branch. -/
noncomputable def fibreB (q₀ : ℝ) : ℝ :=
  Real.sqrt (Real.log q₀ / (2 * Real.pi))

/-- The fibre `b`-map is positive on `q₀ > 1`. -/
theorem fibreB_pos {q₀ : ℝ} (h : 1 < q₀) : 0 < fibreB q₀ :=
  Real.sqrt_pos.mpr (div_pos (Real.log_pos h) (by positivity))

/-- `b(q₀)² = ln q₀ / (2π)` on `q₀ ≥ 1`. -/
theorem fibreB_sq {q₀ : ℝ} (h : 1 ≤ q₀) :
    fibreB q₀ ^ 2 = Real.log q₀ / (2 * Real.pi) :=
  Real.sq_sqrt (div_nonneg (Real.log_nonneg h) (by positivity))

/-- **The fibre modular parameter at the substrate is the pure phase `e^{i · ln q₀ / 2}`.** -/
theorem fibreQParam_fibreB {q₀ : ℝ} (h : 1 ≤ q₀) :
    fibreQParam (fibreB q₀)
      = Complex.exp (Complex.ofReal (Real.log q₀ / 2) * Complex.I) := by
  unfold fibreQParam
  rw [fibreB_sq h]
  have hπ : Real.pi * (Real.log q₀ / (2 * Real.pi)) = Real.log q₀ / 2 := by
    field_simp
  rw [hπ]

/-- **Faddeev `Φ_b` phase readout (`§3b` primary class, zero instances):**
parametrizes the structural argument map `zArg` realizing `phase (fibreB q₀) (zArg q₀) = S q₀`
together with continuity of `S` on `(1, ∞)`. -/
class SArgumentIdentification (zArg S : ℝ → ℝ) : Prop where
  /-- Continuity of `S` on `q₀ > 1`. -/
  S_continuousOn : ContinuousOn S (Set.Ioi 1)
  /-- Faddeev `Φ_b` phase at `zArg q₀` reproduces `S q₀`. -/
  readout : ∀ q₀ : ℝ, 1 < q₀ → phase (fibreB q₀) (zArg q₀) = S q₀

/-- Every `SArgumentIdentification` induces the algebraic `SArgumentExponentMatch` schema. -/
theorem to_exponentMatch (zArg S : ℝ → ℝ) [h : SArgumentIdentification zArg S] :
    SArgumentExponentMatch (fun q₀ z => phase (fibreB q₀) z) zArg S :=
  ⟨h.readout⟩

/-- **Unimodular readout form:** `phiB (fibreB q₀) (zArg q₀) = e^{i S(q₀)}`. -/
theorem readout_phiB {zArg S : ℝ → ℝ} [h : SArgumentIdentification zArg S]
    {q₀ : ℝ} (hq : 1 < q₀) :
    phiB (fibreB q₀) (zArg q₀)
      = Complex.exp (Complex.ofReal (S q₀) * Complex.I) := by
  unfold phiB
  rw [h.readout q₀ hq]

/-- **Intermediate-value zero crossing** for a continuous leak map `S` on `(1, ∞)`
taking opposite signs at `1 < a ≤ c`. -/
theorem exists_zero_crossing {S : ℝ → ℝ} (hS : ContinuousOn S (Set.Ioi 1))
    {a c : ℝ} (ha : 1 < a) (hac : a ≤ c) (hSa : 0 < S a) (hSc : S c < 0) :
    ∃ q ∈ Set.Icc a c, S q = 0 := by
  have hsub : Set.Icc a c ⊆ Set.Ioi 1 := fun x hx => lt_of_lt_of_le ha hx.1
  have hmem : (0 : ℝ) ∈ Set.Icc (S c) (S a) := ⟨hSc.le, hSa.le⟩
  obtain ⟨q, hq, hq0⟩ := intermediate_value_Icc' hac (hS.mono hsub) hmem
  exact ⟨q, hq, hq0⟩

/-- **Pure bar-even point** derived from `SArgumentIdentification` and sign flip. -/
theorem exists_pure_bar_even (zArg S : ℝ → ℝ)
    [h : SArgumentIdentification zArg S]
    {a c : ℝ} (ha : 1 < a) (hac : a ≤ c) (hSa : 0 < S a) (hSc : S c < 0) :
    ∃ q ∈ Set.Icc a c,
      phase (fibreB q) (zArg q) = 0 ∧ phiB (fibreB q) (zArg q) = 1 := by
  obtain ⟨q, hq, hq0⟩ := exists_zero_crossing h.S_continuousOn ha hac hSa hSc
  have hq1 : 1 < q := lt_of_lt_of_le ha hq.1
  have hphase : phase (fibreB q) (zArg q) = 0 := by
    rw [h.readout q hq1, hq0]
  refine ⟨q, hq, hphase, ?_⟩
  unfold phiB
  rw [hphase]
  simp

/-- **Two-conjecture composition:** `phase (fibreB q₀) (zArg q₀) = A_ω * Im V(u(q₀))`. -/
theorem phase_eq_im_deformed_volume (zArg S : ℝ → ℝ)
    [h : SArgumentIdentification zArg S] [ch : SDeformedVolumeChannel S]
    {q₀ : ℝ} (hq : 1 < q₀) :
    phase (fibreB q₀) (zArg q₀) = ch.A_ω * (ch.V (ch.u q₀)).im := by
  rw [h.readout q₀ hq, ch.S_eq q₀ hq]

/-- **Unimodular Chern–Simons phase readout:**
`phiB (fibreB q₀) (zArg q₀) = e^{i · A_ω · Im V(u(q₀))}`. -/
theorem phiB_eq_cs_phase (zArg S : ℝ → ℝ)
    [SArgumentIdentification zArg S] [ch : SDeformedVolumeChannel S]
    {q₀ : ℝ} (hq : 1 < q₀) :
    phiB (fibreB q₀) (zArg q₀)
      = Complex.exp (Complex.ofReal (ch.A_ω * (ch.V (ch.u q₀)).im) * Complex.I) := by
  rw [readout_phiB (zArg := zArg) (S := S) hq, ch.S_eq q₀ hq]

/-- **Vanishing Chern–Simons point** at an IVT zero crossing when `A_ω ≠ 0`. -/
theorem exists_cs_vanishing (zArg S : ℝ → ℝ)
    [h : SArgumentIdentification zArg S] [ch : SDeformedVolumeChannel S]
    {a c : ℝ} (ha : 1 < a) (hac : a ≤ c) (hSa : 0 < S a) (hSc : S c < 0)
    (hA : ch.A_ω ≠ 0) :
    ∃ q ∈ Set.Icc a c, (ch.V (ch.u q)).im = 0 := by
  obtain ⟨q, hq, hq0⟩ := exists_zero_crossing h.S_continuousOn ha hac hSa hSc
  have hq1 : 1 < q := lt_of_lt_of_le ha hq.1
  exact ⟨q, hq, cs_im_eq_zero_of_S_eq_zero hq1 hq0 hA⟩

end QOU.QBeta.PhiBSArgumentIdentification
