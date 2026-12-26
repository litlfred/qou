import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw
import QOU.BringsSurface.BringUTContactResidue

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.SegmentCollisionDatum`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.SegmentCollisionDatum`
unchanged, in the same namespace, so every downstream name still resolves.

Part B (the two fundamental channels) and Part G's two residue facts followed in a later
shard. Part B was stated over a field with `q⁻¹` and `/ (q² + 1)`; it is restated here over a
commutative ring, with `qi` an inverse of `q` and `u` an inverse of `q² + 1` (`qou-lean-rules`
§7c). Over a field, `qi = q⁻¹` and `u = (q² + 1)⁻¹` give back the old statements.
-/

namespace QOU.MassTheory.SegmentCollision

section PartA

open QOU.MathlibExt.OcneanuTrace QOU.MathlibExt.DisjointBlockTrace

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable (T : MarkovTrace R A)

/-- **The bridge sees the free product.** Particle `a` below the bridge, particle `b`
above it: their unbridged composite has trace `tr a * tr b`. -/
theorem bridge_free (hD : DisjointBlockMultiplicative T) (n : ℕ)
    (a : A) (ha : a ∈ T.H n) (b : A) (hb : b ∈ shifted T (n + 1)) :
    T.tr (a * b) = T.tr a * T.tr b :=
  hD (n + 1) a (T.H_mono (Nat.le_succ n) ha) b hb

/-- **The bridge crossing sees only `z` times the free product.** -/
theorem bridge_crossing (hD : DisjointBlockMultiplicative T) (n : ℕ)
    (a : A) (ha : a ∈ T.H n) (b : A) (hb : b ∈ shifted T (n + 1)) :
    T.tr (a * T.g n * b) = T.z * (T.tr a * T.tr b) := by
  have hag : a * T.g n ∈ T.H (n + 1) :=
    (T.H (n + 1)).mul_mem (T.H_mono (Nat.le_succ n) ha) (T.g_mem n)
  rw [hD (n + 1) (a * T.g n) hag b hb, T.markov n a ha]
  ring

/-- **The inverse bridge crossing sees only `z⁻` times the free product.** -/
theorem bridge_crossing_inv (hD : DisjointBlockMultiplicative T) (n : ℕ)
    (a : A) (ha : a ∈ T.H n) (b : A) (hb : b ∈ shifted T (n + 1)) :
    T.tr (a * T.ginv n * b) = T.zinv * (T.tr a * T.tr b) := by
  have hag : a * T.ginv n ∈ T.H (n + 1) :=
    (T.H (n + 1)).mul_mem (T.H_mono (Nat.le_succ n) ha) (T.ginv_mem n)
  rw [hD (n + 1) (a * T.ginv n) hag b hb, T.markov_inv n a ha]
  ring

/-- **Universality of the single-segment marginal.** For every letter
`c = α + β g + γ g⁻¹` on the bridge, the collision functional is the universal
Markov value of `c` times `tr a * tr b`. Neither particle's history enters except
through its trace. -/
theorem bridge_local_state (hD : DisjointBlockMultiplicative T) (n : ℕ)
    (a : A) (ha : a ∈ T.H n) (b : A) (hb : b ∈ shifted T (n + 1)) (α β γ : R) :
    T.tr (a * (algebraMap R A α + β • T.g n + γ • T.ginv n) * b)
      = (α + β * T.z + γ * T.zinv) * (T.tr a * T.tr b) := by
  have e : a * (algebraMap R A α + β • T.g n + γ • T.ginv n) * b
      = α • (a * b) + β • (a * T.g n * b) + γ • (a * T.ginv n * b) := by
    simp only [mul_add, add_mul, Algebra.algebraMap_eq_smul_one, mul_smul_comm,
      smul_mul_assoc, mul_one]
  rw [e, map_add, map_add, map_smul, map_smul, map_smul,
    bridge_free T hD n a ha b hb, bridge_crossing T hD n a ha b hb,
    bridge_crossing_inv T hD n a ha b hb, smul_eq_mul, smul_eq_mul, smul_eq_mul]
  ring

/-- **Two particles with the same trace are indistinguishable to a single-segment
collision**, whatever their histories. -/
theorem bridge_cannot_separate (hD : DisjointBlockMultiplicative T) (n : ℕ)
    (a a' : A) (ha : a ∈ T.H n) (ha' : a' ∈ T.H n) (htr : T.tr a = T.tr a')
    (b : A) (hb : b ∈ shifted T (n + 1)) (α β γ : R) :
    T.tr (a * (algebraMap R A α + β • T.g n + γ • T.ginv n) * b)
      = T.tr (a' * (algebraMap R A α + β • T.g n + γ • T.ginv n) * b) := by
  rw [bridge_local_state T hD n a ha b hb, bridge_local_state T hD n a' ha' b hb, htr]

/-! ### Part E — a k-segment window is blind until it reaches a bond

A particle word factors as `a = L * N`: everything up to and including its top inter-nucleon
bond (`L ∈ H m`) times its top nucleon block (`N ∈ shifted m`). A collision window that
stays above the bond (`x ∈ shifted m`) sees `a` only through `tr L` and the top block. So
two particles with the same top block are separated by no window that stops short of the
bond. For the production `A = 3` chains the top block is 3 strands, so the window must be
at least 4 segments deep on that side (`segment_collision_probe.py`, part Q4). -/
/-- **Window factorisation.** -/
theorem window_factor (hD : DisjointBlockMultiplicative T) (m : ℕ)
    (L : A) (hL : L ∈ T.H m) (N : A) (hN : N ∈ shifted T m) (x : A) (hx : x ∈ shifted T m) :
    T.tr (L * N * x) = T.tr L * T.tr (N * x) := by
  rw [mul_assoc]
  exact hD m L hL (N * x) ((shifted T m).mul_mem hN hx)

/-- **Same top block ⇒ same window state.** Stated without division:
`tr(a x)·tr(a') = tr(a' x)·tr(a)` for `a = L N`, `a' = L' N`. -/
theorem window_cannot_separate (hD : DisjointBlockMultiplicative T) (m : ℕ)
    (L L' : A) (hL : L ∈ T.H m) (hL' : L' ∈ T.H m) (N : A) (hN : N ∈ shifted T m)
    (x : A) (hx : x ∈ shifted T m) :
    T.tr (L * N * x) * T.tr (L' * N) = T.tr (L' * N * x) * T.tr (L * N) := by
  have h1 := window_factor T hD m L hL N hN x hx
  have h2 := window_factor T hD m L' hL' N hN x hx
  have h3 := window_factor T hD m L hL N hN 1 (shifted T m).one_mem
  have h4 := window_factor T hD m L' hL' N hN 1 (shifted T m).one_mem
  simp only [mul_one] at h3 h4
  rw [h1, h2, h3, h4]
  ring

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
/-- A single-crossing bond letter at generator `n`. -/
def bondLetter (n : ℕ) (α β γ : R) : A := algebraMap R A α + β • T.g n + γ • T.ginv n

/-- **Three solved pieces, two single-crossing bonds**: the composite trace is the product
of the pieces' traces and the two bonds' Markov values. -/
theorem chain3_trace (hD : DisjointBlockMultiplicative T) (n m : ℕ) (hnm : n + 1 ≤ m)
    (a : A) (ha : a ∈ T.H n) (b : A) (hb : b ∈ shifted T (n + 1)) (hbm : b ∈ T.H m)
    (c : A) (hc : c ∈ shifted T (m + 1)) (α₁ β₁ γ₁ α₂ β₂ γ₂ : R) :
    T.tr (a * bondLetter T n α₁ β₁ γ₁ * b * bondLetter T m α₂ β₂ γ₂ * c)
      = (α₁ + β₁ * T.z + γ₁ * T.zinv) * (α₂ + β₂ * T.z + γ₂ * T.zinv)
          * (T.tr a * T.tr b * T.tr c) := by
  have hl : bondLetter T n α₁ β₁ γ₁ ∈ T.H m := by
    have hle : T.H (n + 1) ≤ T.H m := T.H_mono hnm
    refine (T.H m).add_mem ((T.H m).add_mem ((T.H m).algebraMap_mem α₁) ?_) ?_
    · exact (T.H m).smul_mem (hle (T.g_mem n)) β₁
    · exact (T.H m).smul_mem (hle (T.ginv_mem n)) γ₁
  have hab : a * bondLetter T n α₁ β₁ γ₁ * b ∈ T.H m :=
    (T.H m).mul_mem ((T.H m).mul_mem (T.H_mono (by omega) ha) hl) hbm
  have h2 := bridge_local_state T hD m _ hab c hc α₂ β₂ γ₂
  have h1 := bridge_local_state T hD n a ha b hb α₁ β₁ γ₁
  unfold bondLetter at *
  rw [h2, h1]
  ring

end PartA

/-! ## Part B — the two fundamental channels, ring-first -/
section PartB

variable {R : Type*} [CommRing R]

/-- **Channel weights from a state on `span {1, g}`.** With `g = q·P_S − q⁻¹·P_A`,
`P_S + P_A = 1`, a state of total `t` and `g`-value `z t` puts weight `t (z q + 1)/(q² + 1)`
on Sym and `t q (q − z)/(q² + 1)` on Alt. Here `qi` is an inverse of `q` and `u` an
inverse of `q² + 1`. -/
theorem channel_weights (q qi z t wS wA u : R) (hq : q * qi = 1) (hu : (q ^ 2 + 1) * u = 1)
    (h1 : wS + wA = t) (h2 : q * wS - qi * wA = z * t) :
    wS = t * (z * q + 1) * u ∧ wA = t * q * (q - z) * u := by
  have hS : wS * (q ^ 2 + 1) = t * (z * q + 1) := by
    linear_combination q * h2 + wA * hq + h1
  constructor
  · linear_combination u * hS - wS * hu
  · linear_combination h1 - u * hS + wS * hu - t * hu

/-- **Convention D channel weights.** At `z = q³/(q² + 1)` (here `q³ u`) the Sym and Alt
weights are `t (q⁴ + q² + 1)/(q² + 1)²` and `t q²/(q² + 1)²`. -/
theorem channel_weights_conventionD (q qi t wS wA u : R) (hq : q * qi = 1)
    (hu : (q ^ 2 + 1) * u = 1) (h1 : wS + wA = t) (h2 : q * wS - qi * wA = q ^ 3 * u * t) :
    wS = t * (q ^ 4 + q ^ 2 + 1) * u ^ 2 ∧ wA = t * q ^ 2 * u ^ 2 := by
  obtain ⟨hS, hA⟩ := channel_weights q qi (q ^ 3 * u) t wS wA u hq hu h1 h2
  constructor
  · rw [hS]; linear_combination (-(t * u)) * hu
  · rw [hA]; linear_combination (-(t * q ^ 2 * u)) * hu

/-- **Both channels are live under convention D** (`t ≠ 0`): the Alt weight
`t q²/(q² + 1)²` does not vanish, so the two-box bridge is not annihilated. -/
theorem alt_weight_ne_zero_conventionD (q qi t u : R) (hq : q * qi = 1)
    (hu : (q ^ 2 + 1) * u = 1) (ht : t ≠ 0) : t * q ^ 2 * u ^ 2 ≠ 0 := by
  intro h
  apply ht
  linear_combination qi ^ 2 * (q ^ 2 + 1) ^ 2 * h
    - t * ((q * qi + 1) * ((q ^ 2 + 1) * u) ^ 2 * hq + ((q ^ 2 + 1) * u + 1) * hu)

end PartB

/-! ## Part C — the local O'Hara cross term is chirality-blind -/
section PartC

end PartC

/-! ## Part D — the datum: a primary conjecture class, no instance -/
section PartD

end PartD

/-! ## Part G — chirality wired in (owner ruling 2026-10-12: strands follow the fibre Reeb flow)

Part D derived `θ* = π/2` from an ACHIRAL Bring term. Under the fibre ruling
(`BringUTContactChirality` §6, orientation superseded by §9: the canonical orientation is the
geodesic one) the ambient `UT(Σ₄)` carries a chiral invariant, the fibre linking residue, canonically
`ℓ = −1/6 ∈ ℚ/ℤ` (`canonicalResidue`; `+1/6` in the superseded fibre orientation). Its
orientation-reverse is `−ℓ`, and `ℓ ≢ −ℓ` in either orientation.

A local Bring energy on the oriented manifold is a function `E θ ℓ` of the crossing angle and the
residue. The mirror configuration (crossing sign flipped) lives in the orientation-reversed
manifold, so `E` is **covariant**: `E (π − θ) ℓ = E θ (−ℓ)`. Then:

* `mirror_symmetric_iff_residue_even`: `E` is reflection-symmetric at `ℓ` iff it is even in the
  residue at `ℓ`;
* `chiral_of_residue_odd`: if `E` sees the residue (`E θ ℓ ≠ E θ (−ℓ)` for some `θ`), it is not
  reflection-symmetric, Part D's achirality hypothesis is unavailable, and `θ*` is no longer forced
  to `π/2`;
* `bring_residue_not_self_mirror`: at the Bring residue `1/6`, `ℓ` and `−ℓ` are different points of
  `ℚ/ℤ`, so for an `E` that is periodic in `ℓ` the residue-evenness test is a genuine condition and
  not a tautology.

**Still not derived:** the residue dependence of the Bring energy itself, i.e. a formula for `E`.
What is derived is where chirality enters (through `ℓ` alone) and that it cannot cancel
(`ℓ ≠ −ℓ` mod 1). -/
section PartG
open QOU.Brings.UTContactChirality

/-- **The Bring residue is not its own mirror in `ℚ/ℤ`**: no integer shift takes `1/6` to `−1/6`. -/
theorem bring_residue_not_self_mirror :
    ∀ n : ℤ, -fibreLinkingResidue (-6) ≠ fibreLinkingResidue (-6) + n := by
  intro n h
  exact fibre_linking_residue_chiral ⟨-n, by push_cast; linarith⟩

/-- **The canonical residue is not its own mirror either** (geodesic ruling, `ℓ = −1/6`). -/
theorem canonical_residue_not_self_mirror :
    ∀ n : ℤ, -canonicalResidue ≠ canonicalResidue + n := by
  intro n h
  exact canonicalResidue_chiral ⟨-n, by push_cast; linarith⟩

end PartG

end QOU.MassTheory.SegmentCollision

