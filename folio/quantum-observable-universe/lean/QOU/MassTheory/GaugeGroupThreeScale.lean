/-
# The three-scale gauge law of the α_EM B2 Schur scalar — Lean core of K1

Machine-verified K1 core of the merged canonical-scale-ratio probe
(`computations/alpha_em/alpha_em_b2_canonical_scale_ratio_probe.py`, 8/8;
audit `docs/audits/2026-07-25-alpha-em-b2-canonical-scale-ratio.md`).
The Schur scalar `c` of the τ-identification's proportionality
`Pᵀ * G_M * P = c • G_H`
(`TauS5EquivarianceReduction.tauImage_proportional_hodge`, scalar commutant
via `SchurInvariantFormProportional` / `MatrixSchurCommutant`) transforms
under the **three**-scale gauge group

    G_M ↦ λ • G_M,    G_H ↦ μ • G_H,    P ↦ s • P

by `c ↦ (λ·s²/μ)·c` in the transported-form orientation proved here
(`three_scale_gauge_law`), equivalently `c ↦ (λ/(μ·s²))·c` in the probe's
orientation where the intertwiner pulls the *Hodge* Gram back
(`three_scale_gauge_law_probe_orientation` — the literal K1 assertion, the
probe's transform check passing at deviation 5e-60). The three legs:

* `invariantForm_markov_rescale` — **Markov leg**: rescaling the Markov Gram
  `M ↦ λ • M` rescales `c` by `λ`.
* `invariantForm_hodge_rescale` — **Hodge leg**: rescaling the Hodge Gram
  `G ↦ μ • G` (μ ≠ 0) rescales `c` by `μ⁻¹`.
* `three_scale_gauge_law` — the composite with the proved `s²` intertwiner
  covariance (`InvariantFormTransport.invariantForm_pullback_smul`).
* `gauge_ratio_invariant` (over `ℝ`) — the degree-0 corollary the probe's
  route-C I1 rests on: the **ratio** of two Schur scalars under the *same*
  gauge action is gauge-invariant — only ratio-spectrum shapes are intrinsic.

**Honest scope** (STRICT, 2026-07-19 owner ruling respected): the gauge law
*constrains conventions* — two canonical Gram pins can never make the
magnitude of `c` convention-free, because the intertwiner gauge `s²` is a
third independent scale (the audit's O2). It does **not** fix the τ-scale:
that third scale *is* the τ-scale gate, which remains OPEN. Nothing here
constructs the intertwiner, evaluates `c`, or registers a `TauRhoHodgeLift`
instance for physical weights; `1/(8π)` stays a phase-4 identification;
nothing is wired.

-- Ref: [leitner2026] prop:em-coupling-bring-zero-mode
-- Ref: [serre1977] Linear Representations of Finite Groups (Schur's lemma)
-/
import Mathlib.LinearAlgebra.BilinearForm.Basic
import Mathlib.Data.Real.Basic
import Mathlib.Tactic.Ring
import QOU.MassTheory.InvariantFormTransport

namespace QOU.Archimedean.GaugeGroupThreeScale

open LinearMap (BilinForm)

section MarkovLeg

variable {k : Type*} [CommRing k] {V : Type*} [AddCommGroup V] [Module k V]

/-- **Markov leg of the three-scale gauge law.** If the transported Markov
Gram is proportional to the Hodge Gram, `M.compl₁₂ P P = c • G`, then rescaling
the Markov Gram `M ↦ λ • M` rescales the Schur scalar by `λ`:
`(λ • M).compl₁₂ P P = (λ * c) • G`. Purely algebraic — stated over a generic
commutative ring per the base-ring convention (§7c). -/
theorem invariantForm_markov_rescale {P : Module.End k V} {M G : BilinForm k V} {c : k}
    (lam : k) (h : M.compl₁₂ P P = c • G) :
    (lam • M).compl₁₂ P P = (lam * c) • G := by
  have hsmul : (lam • M).compl₁₂ P P = lam • M.compl₁₂ P P := by
    ext v w
    simp [LinearMap.compl₁₂_apply]
  rw [hsmul, h, smul_smul]

/-- **Hodge leg of the three-scale gauge law.** If `M.compl₁₂ P P = c • G` and
`μ : kˣ`, then relative to the rescaled Hodge Gram `(μ : k) • G` the same
transported form has Schur scalar `c * ↑μ⁻¹`:
`M.compl₁₂ P P = (c * ↑μ⁻¹) • ((μ : k) • G)`. Rescaling the Hodge side rescales `c` by
`μ⁻¹`. -/
theorem invariantForm_hodge_rescale {P : Module.End k V} {M G : BilinForm k V} {c : k}
    (mu : kˣ) (h : M.compl₁₂ P P = c • G) :
    M.compl₁₂ P P = (c * (↑mu⁻¹ : k)) • ((mu : k) • G) := by
  rw [smul_smul, mul_assoc, mu.inv_mul, mul_one]
  exact h

/-- **The composite three-scale gauge law (K1, transported-form
orientation).** Combining the Markov leg, the Hodge leg, and the proved
intertwiner covariance `invariantForm_pullback_smul`: under the full gauge
action `(M, G, P) ↦ (λ • M, μ • G, s • P)` with unit `μ : kˣ`,

    (λ • M).compl₁₂ (s • P) (s • P) = (λ * s² * ↑μ⁻¹ * c) • ((μ : k) • G),

i.e. the Schur scalar transforms as `c ↦ (λ·s²·μ⁻¹)·c`. -/
theorem three_scale_gauge_law {P : Module.End k V} {M G : BilinForm k V} {c : k}
    (lam : k) (mu : kˣ) (s : k) (h : M.compl₁₂ P P = c • G) :
    (lam • M).compl₁₂ (s • P) (s • P) =
      (lam * s ^ 2 * (↑mu⁻¹ : k) * c) • ((mu : k) • G) := by
  rw [InvariantFormTransport.invariantForm_pullback_smul,
    invariantForm_markov_rescale lam h, smul_smul, smul_smul]
  congr 1
  calc s ^ 2 * (lam * c)
      = lam * s ^ 2 * ((↑mu⁻¹ : k) * (mu : k)) * c := by rw [mu.inv_mul, mul_one]; ring
    _ = lam * s ^ 2 * (↑mu⁻¹ : k) * c * (mu : k) := by ring

/-- **The composite three-scale gauge law in the probe's orientation
(K1, literal form).** With `G_M = c • (G_H.compl₁₂ P P)` and units `μ, s : kˣ`,
the gauge action `(G_M, G_H, P) ↦ (λ • G_M, μ • G_H, s • P)` transforms the
scalar as `c ↦ (λ·μ⁻¹·(s⁻¹)²)·c`. -/
theorem three_scale_gauge_law_probe_orientation {P : Module.End k V}
    {GH GM : BilinForm k V} {c : k} (lam : k) (mu s : kˣ)
    (h : GM = c • GH.compl₁₂ P P) :
    lam • GM =
      (lam * (↑mu⁻¹ : k) * (↑s⁻¹ : k) ^ 2 * c) •
        (((mu : k) • GH).compl₁₂ ((s : k) • P) ((s : k) • P)) := by
  have hsmul : ((mu : k) • GH).compl₁₂ P P = (mu : k) • GH.compl₁₂ P P := by
    ext v w
    simp [LinearMap.compl₁₂_apply]
  rw [InvariantFormTransport.invariantForm_pullback_smul, hsmul, h]
  simp only [smul_smul]
  congr 1
  have hs2 : (↑s⁻¹ : k) ^ 2 * (s : k) ^ 2 = 1 := by
    calc (↑s⁻¹ : k) ^ 2 * (s : k) ^ 2 = ((↑s⁻¹ : k) * (s : k)) ^ 2 := by ring
      _ = 1 := by rw [s.inv_mul, one_pow]
  calc lam * c
      = lam * ((↑mu⁻¹ : k) * (mu : k)) * ((↑s⁻¹ : k) ^ 2 * (s : k) ^ 2) * c := by
          rw [mu.inv_mul, hs2, mul_one, mul_one]
    _ = lam * (↑mu⁻¹ : k) * (↑s⁻¹ : k) ^ 2 * c * ((s : k) ^ 2 * (mu : k)) := by ring

end MarkovLeg

/-- **Gauge invariance of Schur-scalar ratios (route C I1, over `ℝ`).**
Two Schur scalars `c₁, c₂` transported under the *same* three-scale gauge
action pick up the same factor `λ/(μ·s²)`, so their ratio is unchanged:
the ratio is a degree-0 (gauge-invariant) observable. This is the Lean
footing for the probe's route-C I1 reading that only ratio-spectrum shapes
are intrinsic — magnitudes of individual scalars are convention-carrying.
(For an admissible gauge — `λ, μ, s` all nonzero — the common factor is
nonzero and cancels; no `c₂ ≠ 0` hypothesis is needed, since with Mathlib's
division convention the identity also holds degenerately. The probe's
route-C instance has `c₂ ≠ 0`.) -/
theorem gauge_ratio_invariant {lam mu s c₁ c₂ : ℝ}
    (hlam : lam ≠ 0) (hmu : mu ≠ 0) (hs : s ≠ 0) :
    (lam / (mu * s ^ 2) * c₁) / (lam / (mu * s ^ 2) * c₂) = c₁ / c₂ := by
  have hg : lam / (mu * s ^ 2) ≠ 0 :=
    div_ne_zero hlam (mul_ne_zero hmu (pow_ne_zero 2 hs))
  rw [mul_div_mul_left c₁ c₂ hg]

end QOU.Archimedean.GaugeGroupThreeScale
