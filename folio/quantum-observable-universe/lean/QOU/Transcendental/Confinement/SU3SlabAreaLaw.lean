import QOU.Transcendental.Confinement.CompactGaugeSlabAreaLaw
import QOU.Transcendental.Confinement.SU3WilsonAreaLaw

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The area law for `SU(3)` at every coupling, on a lattice of fixed width

Wilson weight `exp ((β / 3) Re tr U)` with any `β ≥ 0`, on the lattice `(ℤ × ℤ) × T` in any
dimension, where the plaquettes parallel to the Wilson loop sit at heights in a finite set `S`. For
example `T` is a finite torus and `S` is all of it. The Wilson loop of the `Rt × Rx` rectangle is at
most `3 (1 - e^(-3β #S / 2)) ^ (Rt Rx)`.

The base is less than `1` for every `β` and every width, so the potential grows linearly at every
coupling. It tends to `1` as the width grows. Nothing is claimed for the lattice that is infinite in
all four directions, or for the continuum limit.

Archimedean step: T3 `su3_slab_area_law`
-/

namespace QOU.Transcendental.Confinement.SU3SlabAreaLaw

open Finset
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.SU3WilsonAreaLaw

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

/-- **Area law for `SU(3)` at every coupling `β ≥ 0`**, on a lattice of fixed width `#S`. -/
theorem su3_slab_area_law (h3 : Module.finrank ℂ V = 3) {T D : Type*} [AddCommGroup T]
    [DecidableEq T] [Fintype D] [LinearOrder D] (ε : D → T) {Λ : Finset (Plaq T D)} {S : Finset T}
    (hS : ∀ x t, Plaq.par x t ∈ Λ → t ∈ S) (Rt Rx : ℕ) {β : ℝ} (h0 : 0 ≤ β) :
    |linkIntegral (Edge T D) (SU V) ((∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) *
        ofHol (reTr V) (rword T D Rt Rx))| ≤
      3 * (1 - Real.exp (-(3 * β / 2)) ^ S.card) ^ (Rt * Rx) *
        linkIntegral (Edge T D) (SU V) (∏ q : Λ, ofHol (wilson V β) (pword ε q.1)) := by
  have hb (g : SU V) : -(3 / 2) ≤ reTr V g ∧ |reTr V g| ≤ 3 :=
    SU3TraceBound.re_trace_bounds h3 (op g) g.1.2 g.2
  refine CompactGaugeSlabAreaLaw.slab_area_law (centre h3).1 ε hS Rt Rx (wilson V β) (reTr V)
    (Real.exp_pos _).le (Real.exp_le_one_iff.2 (by linarith)) (fun g => (Real.exp_pos _).le)
    (fun v v' g => ?_) (fun g => (hb g).2) (centre h3).2
  change Real.exp _ * Real.exp _ ≤ Real.exp _
  rw [← Real.exp_add]
  refine Real.exp_le_exp.2 ?_
  nlinarith [(hb ((centre h3).1.φ v' * g)).1, (abs_le.1 (hb ((centre h3).1.φ v * g)).2).2]

end QOU.Transcendental.Confinement.SU3SlabAreaLaw
