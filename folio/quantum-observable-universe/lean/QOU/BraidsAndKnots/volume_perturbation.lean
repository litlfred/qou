import Mathlib.Tactic
import HeckeTemperleyLieb.QIntegerCanonical

/-!
# QOU.BraidKnot.volume_perturbation

Canonical Lean for content block
[`rem:volume-perturbation-formula`](quantum-observable-universe/mass-habiro-plancherel/volume-perturbation-formula.md).

**Proposition.** The vertex volume perturbation on going from `H_k` to
`H_{k+1}` is
`δΦ_k = z² · Vol(4_1) · [k − 3]_q`, where `z = 1/(√q + 1/√q)` is the
Markov parameter and `Vol(4_1) ≈ 2.030` is the figure-eight volume.

## Disposition (integrity)

The previous revision carried the perturbation identity as a class field
`claim_perturbation_formula` and handed it back by projection
(`def := ctx.claim_perturbation_formula`) — the self-assuming projection
forbidden by AGENTS.md §3b-cond item 5.  This is corrected:

- The class `VolumePerturbationContext` carries **genuine data**
  — the substrate parameter `q`, the Markov parameter `z`, the volume
  `Vol(4_1)`, the vertex-volume-perturbation sequence `δΦ`, and the
  Markov-reduced strand amplitude `strandAmplitude` — together with
  the *definitional* Markov-parameter link `z = 1/(√q + 1/√q)` and the
  two separated structural reductions (`markov_peel_factor` and
  `strand_amplitude_eq`).  It does **not** carry the full perturbation
  identity as a single projection field.
- `qIntSym` is the concrete balanced `q`-integer and `qIntSym_zero`
  proves `[0]_q = 0` (the unperturbed level `k = 3` carries no
  perturbation) — genuine, sorry-free algebra.
- `volume_perturbation` derives the manuscript identity over the
  concrete `q`-integer from the two structural reductions without `sorry`,
  and `canonicalVolumePerturbationContext` witnesses non-vacuity.
-/

namespace QOU.BraidKnot

/-! Base ring (§7c): every statement holds over any commutative ring `K`
(the quotient `1/(t + 1/t)` is stated with its denominator cleared); the real value of
`Vol(4₁)` is one realisation, behind the cut. No `ℝ`. -/

variable {K : Type*} [CommRing K]

/-- The balanced (symmetric) `q`-integer
    `[m]_q = (q^m − q^{−m}) / (q − q^{−1})`. -/
noncomputable abbrev qIntSym (q : K) (m : ℤ) : K :=
  QOU.QInteger.qIntBalZ q m

/-- **`[0]_q = 0`** — the unperturbed Hecke level (`k = 3`, i.e. `[k−3]_q`
    at `k = 3`) carries no volume perturbation.  Sorry-free. -/
theorem qIntSym_zero (q : K) : qIntSym q 0 = 0 := by
  simp [qIntSym]

/-- Data of the `volume_perturbation` claim.  All fields are *inputs*
    (the substrate/geometry data, the vertex-volume-perturbation sequence,
    and the separated Markov-peel and strand-amplitude reductions). -/
class VolumePerturbationContext (K : Type*) [CommRing K] where
  /-- Substrate parameter `q : K`. -/
  q : K
  /-- Markov parameter `z = 1 / (√q + 1/√q)`. -/
  z : K
  /-- The figure-eight hyperbolic volume `Vol(4_1) ≈ 2.030`. -/
  Vol_41 : K
  /-- The actual vertex volume perturbation at level `k`: `δΦ_k`
      (the categorical quantity, to be compared with the closed form). -/
  δΦ : ℕ → K
  /-- The Markov-reduced strand amplitude at level `k` after peeling `z²`. -/
  strandAmplitude : ℕ → K
  /-- The square root of `q` as a symbol, `t² = q` (bean `qou-dk7p`). -/
  t : K
  t_sq : t ^ 2 = q
  /-- Definitional link: the Markov parameter `z = 1 / (t + 1/t) = t / (t² + 1)`,
      `t = √q`, stated as `z · (t² + 1) = t`. -/
  z_def : z * (t ^ 2 + 1) = t
  /-- Reduction 1 (Markov stabilization peel), **assumed, not derived**: going from
      `H_k` to `H_{k+1}` contributes a factor `z²` times the Markov-reduced strand
      amplitude. -/
  markov_peel_factor : ∀ k : ℕ, 4 ≤ k →
    δΦ k = z ^ 2 * strandAmplitude k
  /-- Reduction 2 (figure-eight strand amplitude), **assumed, not derived**: the
      Markov-reduced strand amplitude equals `Vol(4_1) · [k − 3]_q` for `k ≥ 4`. -/
  strand_amplitude_eq : ∀ k : ℕ, 4 ≤ k →
    strandAmplitude k = Vol_41 * QOU.QInteger.qIntBalZ q ((k : ℤ) - 3)

/-- **Volume perturbation formula** ([`rem:volume-perturbation-formula`]).
    Derived by combining the Markov stabilization peel (`markov_peel_factor`)
    with the figure-eight strand amplitude (`strand_amplitude_eq`). -/
-- Ref: [leitner2026] quantum-observable-universe/mass-habiro-plancherel/volume-perturbation-formula.md
theorem volume_perturbation [ctx : VolumePerturbationContext K] :
    ∀ k : ℕ, 4 ≤ k →
      ctx.δΦ k = ctx.z ^ 2 * ctx.Vol_41 * qIntSym ctx.q ((k : ℤ) - 3) := by
  intro k hk
  rw [ctx.markov_peel_factor k hk, ctx.strand_amplitude_eq k hk]
  simp only [qIntSym, mul_assoc]

/-- Canonical concrete instance of `VolumePerturbationContext` for any
    square-root symbol `t₀` (so `q = t₀²`), Markov parameter `z₀` with
    `z₀ (t₀² + 1) = t₀`, and volume `Vol₀`. -/
noncomputable def canonicalVolumePerturbationContext (t₀ z₀ Vol₀ : K)
    (hz : z₀ * (t₀ ^ 2 + 1) = t₀) : VolumePerturbationContext K where
  q := t₀ ^ 2
  z := z₀
  Vol_41 := Vol₀
  δΦ := fun k =>
    z₀ ^ 2 *
      (Vol₀ * QOU.QInteger.qIntBalZ (t₀ ^ 2) ((k : ℤ) - 3))
  strandAmplitude := fun k =>
    Vol₀ * QOU.QInteger.qIntBalZ (t₀ ^ 2) ((k : ℤ) - 3)
  t := t₀
  t_sq := rfl
  z_def := hz
  markov_peel_factor := fun _ _ => rfl
  strand_amplitude_eq := fun _ _ => rfl

/-- `VolumePerturbationContext` is non-vacuously inhabitable. -/
theorem nonempty_volumePerturbationContext : Nonempty (VolumePerturbationContext K) :=
  ⟨canonicalVolumePerturbationContext 0 0 1 (by ring)⟩

/-! ## What the formula says about its two assumptions

`markov_peel_factor` and `strand_amplitude_eq` cannot be derived from the other data, because
nothing else in the context restricts `δΦ` and `strandAmplitude` (`reductions_independent`).

Two natural geometric readings of `δΦ` do not supply them either:

* If `δΦ 4` is a difference of volumes, it does not depend on `q`. Then the formula at two values
  of `q` forces `Vol(4₁) = 0`, unless the two values agree up to inversion
  (`volume_mul_eq_zero_of_independent_of_q`).
* If `δΦ 4` is a value of the Markov trace, it lies in the subring that holds `q`, `q⁻¹` and the
  values of the trace. Then the formula puts `Vol(4₁)` in the same subring (`volume_mem_of_mem`).
  For rational `q` and rational trace values this says that `Vol(4₁)` is rational, and whether it
  is rational is an open question ([`conj:single-volume-irrationality`]).
-/

/-- `[1]_q = 1`, when `q - q⁻¹` is invertible. -/
theorem qIntSym_one {q : K} (hq : IsUnit (q - Ring.inverse q)) : qIntSym q 1 = 1 := by
  have h : QOU.QInteger.qIntBalZ q 1 = (q - Ring.inverse q) * Ring.inverse (q - Ring.inverse q) := by
    simp [QOU.QInteger.qIntBalZ, QOU.QInteger.ringZpow]
  rw [qIntSym, h, Ring.mul_inverse_cancel _ hq]

/-- The formula at the first level `k = 4`, with the denominator of `z²` cleared. -/
theorem clear_denominator [ctx : VolumePerturbationContext K]
    (hq : IsUnit (ctx.q - Ring.inverse ctx.q)) :
    (ctx.t ^ 2 + 1) ^ 2 * ctx.δΦ 4 = ctx.t ^ 2 * ctx.Vol_41 := by
  have h := volume_perturbation (K := K) 4 le_rfl
  rw [show ((4 : ℕ) : ℤ) - 3 = 1 by norm_num, qIntSym_one hq, mul_one] at h
  rw [h]
  linear_combination (ctx.z * (ctx.t ^ 2 + 1) + ctx.t) * ctx.Vol_41 * ctx.z_def

/-- **A perturbation that does not depend on `q` forces the volume to vanish.** If the formula holds
with the same `δΦ 4` and the same volume at `t₁² = q₁` and `t₂² = q₂`, then
`(q₁ - q₂) (1 - q₁ q₂) Vol(4₁) = 0`. -/
theorem volume_mul_eq_zero_of_independent_of_q (c₁ c₂ : VolumePerturbationContext K)
    (h₁ : IsUnit (c₁.q - Ring.inverse c₁.q)) (h₂ : IsUnit (c₂.q - Ring.inverse c₂.q))
    (hV : c₁.Vol_41 = c₂.Vol_41) (hδ : c₁.δΦ 4 = c₂.δΦ 4) :
    (c₁.q - c₂.q) * (1 - c₁.q * c₂.q) * c₁.Vol_41 = 0 := by
  have e₁ := clear_denominator (ctx := c₁) h₁
  have e₂ := clear_denominator (ctx := c₂) h₂
  rw [← hV, ← hδ] at e₂
  rw [← c₁.t_sq, ← c₂.t_sq]
  linear_combination (c₁.t ^ 2 + 1) ^ 2 * e₂ - (c₂.t ^ 2 + 1) ^ 2 * e₁

/-- **The volume lies in every subring that contains `q`, `q⁻¹` and `δΦ 4`**, since
`Vol(4₁) = q⁻¹ (q + 1)² δΦ 4`. -/
theorem volume_mem_of_mem [ctx : VolumePerturbationContext K]
    (hq : IsUnit (ctx.q - Ring.inverse ctx.q)) (A : Subring K) {r : K} (hr : r * ctx.q = 1)
    (hrA : r ∈ A) (hqA : ctx.q ∈ A) (hA : ctx.δΦ 4 ∈ A) : ctx.Vol_41 ∈ A := by
  have h := clear_denominator hq
  rw [ctx.t_sq] at h
  have e : ctx.Vol_41 = r * ((ctx.q + 1) ^ 2 * ctx.δΦ 4) := by
    linear_combination -r * h - ctx.Vol_41 * hr
  rw [e]
  exact mul_mem hrA (mul_mem (pow_mem (add_mem hqA (one_mem A)) 2) hA)

/-- **Neither assumption follows from the other.** For all `z`, `V`, `q` with `z² V ≠ 0` there are
sequences for which the first holds and the formula fails, and sequences for which the second holds
and the formula fails. -/
theorem reductions_independent {q : K} (z V : K) (hq : IsUnit (q - Ring.inverse q))
    (h : z ^ 2 * V ≠ 0) :
    (∃ δ s : ℕ → K, (∀ k, 4 ≤ k → δ k = z ^ 2 * s k) ∧ δ 4 ≠ z ^ 2 * V * qIntSym q 1) ∧
      ∃ δ s : ℕ → K, (∀ k : ℕ, 4 ≤ k → s k = V * qIntSym q ((k : ℤ) - 3)) ∧
        δ 4 ≠ z ^ 2 * V * qIntSym q 1 := by
  have h1 : z ^ 2 * V * qIntSym q 1 ≠ 0 := by
    rwa [qIntSym_one hq, mul_one]
  exact ⟨⟨0, 0, fun _ _ => by simp, h1.symm⟩,
    ⟨0, fun k => V * qIntSym q ((k : ℤ) - 3), fun _ _ => rfl, h1.symm⟩⟩

end QOU.BraidKnot

