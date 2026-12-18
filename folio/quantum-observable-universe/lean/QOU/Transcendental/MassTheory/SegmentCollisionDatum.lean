/-
# Segment collision datum — the owner's 2026-10-12 reformulation of `RelativeReebDatum`

Owner, 2026-10-12 (verbatim gist): two knot particles approach along a direction in
computational space-time; at the exceptional divisor it is not the whole knot that meets
the point `p` but **one braid segment from each**; the collision should take the incoming
angle that is a relative minimum of the rotational energy (O'Hara + Bring); the segment's
contribution lives on the fundamental weights; the unknown substrate phase is the
categorical trace of the γγ entanglement history, taken as a limit inside the two
light cones. This file states the three structural claims that picture rests on, and
proves what can be proved.

## Part A — the single-segment marginal is UNIVERSAL (generic `R`)

The bridge between the two particles is one generator `g n`, with particle `a` below it
(`a ∈ H n`) and particle `b` above it (`b ∈ shifted (n+1)`). Under the disjoint-block law
(`DisjointBlockMultiplicative`, conditional in the corpus on the classical `TowerSpan`),
the functional the bridge sees, `c ↦ tr (a * c * b)` on `span {1, g n}`, is

    tr (a * b)       = tr a * tr b,
    tr (a * g n * b) = z * (tr a * tr b),

so the state on the colliding pair is the universal Markov state `(1, z)` scaled by
`tr a * tr b`. **The whole history of each particle enters only through its total trace.**
That is the owner's "the unknown initial photonic state does not matter", and it is a
theorem here, conditional only on the disjoint-block law: the iterated conditional
expectation the owner describes already lands on the scalar.

The same fact is the negative half: a single-segment collision can see nothing of either
history except its trace, so it cannot tell two particles with the same trace apart. The
probe `segment_collision_probe.py` measures the dichotomy: one segment from each, the local
ratio is exactly `z` for every pair; two segments from either side, it is not.

## Part B — the two fundamental channels (generic field)

On `□ ⊗ □ = Sym ⊕ Alt`, `g` acts as `q` and `−q⁻¹`. A state with total `t` and
`g`-expectation `z t` puts weight `t (z q + 1)/(q² + 1)` on Sym and `t q (q − z)/(q² + 1)`
on Alt. At convention D, `z = q³/(q² + 1)`, these are `t (q⁴+q²+1)/(q²+1)²` and
`t q²/(q²+1)²`; both are nonzero, so both channels are live at the collision (the D
annihilation `y_(1³) = 0` is a three-row statement and does not reach a two-box bridge).

## Part C — the local O'Hara term is CHIRALITY-BLIND (archimedean, `ℝ`)

The cross term of the Möbius/O'Hara energy between two straight segments of half-length
`ℓ` through closest points at distance `d`, meeting at angle `θ`, is
`∫∫ ds dt / (d² + s² + t² − 2 s t cos θ)`. Reversing one segment (`θ ↦ π − θ`) is the
reflection `t ↦ −t`, so the energy is invariant. Reversing one strand's orientation with
over/under fixed flips the crossing sign, `σ ↔ σ⁻¹`; the energy also depends on `d`
only through `d²`, so it is blind to over/under as well. Consequence
(`minimiser_eq_pi_div_two`): if the total energy is reflection-symmetric and has a
unique minimiser on `(0, π)`, that minimiser is the perpendicular crossing `π/2`.
**Any selection of `σ` over `σ⁻¹` at the collision must come from a chiral term,
the Bring part or the light-cone data, never from O'Hara.** Scope (b), invariant:
the reflection.

## Part D — the datum itself: a primary conjecture class, no instance

`SegmentCollisionDatum d ℓ` carries the Bring part of the local energy and the selected
angle, with the two clauses that make the selection well posed (minimiser, unique).
§3b-cond: the consequence is stated as a theorem taking the class as hypothesis.

§7c: Parts A and B over generic `R` / field `K`; Parts C and D over `ℝ` because
`Real.cos`, the integral and the order on angles are archimedean.

-- Ref: [manuscript] rem:light-cone-affine; meridian-exceptional-divisor-note;
   lem:bring-cone-reeb-quaternionic-twist; bean qou-jfx8 (reformulation), qou-pzsi
   (route 1, flowed O'Hara link energy), qou-uh5f (Möbius constant)

Archimedean step: T3 `channel_weights`. The remaining 6 statement(s) of this file are one per module in the `SegmentCollisionDatum/` chain; import `QOU.Transcendental.MassTheory.SegmentCollisionDatum.ChiralOfResidueOdd` for all of them.

-/
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.Transcendental.BringsSurface.BringUTContactChirality
import QOU.Core.SegmentCollisionDatumAlgebra

namespace QOU.MassTheory.SegmentCollision

/-! ## Part A — the single-segment marginal is universal -/


section PartA


open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace


variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]

variable (T : MarkovTrace R A)


/-! ### Part E — a k-segment window is blind until it reaches a bond

A particle word factors as `a = L * N`: everything up to and including its top inter-nucleon
bond (`L ∈ H m`) times its top nucleon block (`N ∈ shifted m`). A collision window that
stays above the bond (`x ∈ shifted m`) sees `a` only through `tr L` and the top block. So
two particles with the same top block are separated by no window that stops short of the
bond. For the production `A = 3` chains the top block is 3 strands, so the window must be
at least 4 segments deep on that side (`segment_collision_probe.py`, part Q4). -/

/-! ### Part F — the computational tower: solved sub-collisions compose by traces

Owner, 2026-10-12 (bean `qou-a1hh`): composing collisions up a tower (nucleons → nuclei →
molecules, e.g. C + O → CO), the cost of "solving" sub-computations grows. Under the
disjoint-block law a chain of already-solved pieces joined by single-crossing letters
needs only each piece's trace and one Markov value per bond: the composite trace is
`μ₁ μ₂ · tr a · tr b · tr c`. The cost of a composite is the sum of its parts' costs plus
`O(#bonds)`; what grows up the tower is only what a deeper window (Part E) must see.

Prior art: the same law was MEASURED on the production chains,
`tr(atom)/tr(free) = ∏(z_D + d_kind)` to 1e-50 on D, T, ³He, ⁴He
(`docs/audits/2026-09-16-sdp-analysis-entangled-deviation-and-light-cone-recursion.md`).
`chain3_trace` derives it from the disjoint-block law, which the corpus holds conditional on
`TowerSpan`; it does not remove that condition. -/

end PartA


/-! ## Part B — the two fundamental channels -/


section PartB


variable {K : Type*} [Field K]


/-- **Channel weights from a state on `span {1, g}`.** With `g = q·P_S − q⁻¹·P_A`,
`P_S + P_A = 1`, a state of total `t` and `g`-value `z t` has these weights. -/
theorem channel_weights (q z t wS wA : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (h1 : wS + wA = t) (h2 : q * wS - q⁻¹ * wA = z * t) :
    wS = t * (z * q + 1) / (q ^ 2 + 1) ∧ wA = t * q * (q - z) / (q ^ 2 + 1) := by
  have hA : wA = t - wS := by linear_combination h1
  have hS : wS * (q ^ 2 + 1) = t * (z * q + 1) := by
    subst hA
    field_simp at h2
    linear_combination h2
  refine ⟨by field_simp; linear_combination hS, ?_⟩
  rw [hA]
  field_simp
  linear_combination -hS

section PartB
variable {K : Type*} [Field K]

/-- **Convention D channel weights.** At `z = q³/(q²+1)` the Sym and Alt weights are
`t (q⁴+q²+1)/(q²+1)²` and `t q²/(q²+1)²`. -/
theorem channel_weights_conventionD (q t wS wA : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (h1 : wS + wA = t) (h2 : q * wS - q⁻¹ * wA = q ^ 3 / (q ^ 2 + 1) * t) :
    wS = t * (q ^ 4 + q ^ 2 + 1) / (q ^ 2 + 1) ^ 2 ∧
      wA = t * q ^ 2 / (q ^ 2 + 1) ^ 2 := by
  obtain ⟨hS, hA⟩ := channel_weights q (q ^ 3 / (q ^ 2 + 1)) t wS wA hq hq2 h1 h2
  constructor
  · rw [hS]; field_simp; ring
  · rw [hA]; field_simp; ring


end PartB

section PartB
variable {K : Type*} [Field K]

/-- **Both channels are live under convention D** (`t ≠ 0`): the Alt weight
`t q²/(q²+1)²` does not vanish, so the two-box bridge is not annihilated. -/
theorem alt_weight_ne_zero_conventionD (q t : K) (hq : q ≠ 0) (hq2 : q ^ 2 + 1 ≠ 0)
    (ht : t ≠ 0) : t * q ^ 2 / (q ^ 2 + 1) ^ 2 ≠ 0 := by
  exact div_ne_zero (mul_ne_zero ht (pow_ne_zero 2 hq)) (pow_ne_zero 2 hq2)


end PartB

end PartB


/-! ## Part C — the local O'Hara cross term is chirality-blind -/


section PartC


open Real


/-- The O'Hara/Möbius cross-term kernel of two straight segments. -/
noncomputable def segKernel (d θ s t : ℝ) : ℝ :=
  1 / (d ^ 2 + s ^ 2 + t ^ 2 - 2 * s * t * Real.cos θ)

/-- The local cross-term energy of two segments of half-length `ℓ`. -/
noncomputable def segEnergy (d θ ℓ : ℝ) : ℝ :=
  ∫ s in (-ℓ)..ℓ, ∫ t in (-ℓ)..ℓ, segKernel d θ s t

section PartG
open Real QOU.Brings.UTContactChirality

/-- **The Bring residue is not its own mirror in `ℚ/ℤ`**: no integer shift takes `1/6` to `−1/6`. -/
theorem bring_residue_not_self_mirror :
    ∀ n : ℤ, -fibreLinkingResidue (-6) ≠ fibreLinkingResidue (-6) + n := by
  intro n h
  exact fibre_linking_residue_chiral ⟨-n, by push_cast; linarith⟩


end PartG

section PartG
open Real QOU.Brings.UTContactChirality

/-- **The canonical residue is not its own mirror either** (geodesic ruling, `ℓ = −1/6`). -/
theorem canonical_residue_not_self_mirror :
    ∀ n : ℤ, -canonicalResidue ≠ canonicalResidue + n := by
  intro n h
  exact canonicalResidue_chiral ⟨-n, by push_cast; linarith⟩


end PartG

end PartC

end QOU.MassTheory.SegmentCollision
