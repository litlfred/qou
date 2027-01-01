import Mathlib.Algebra.Group.Hom.Defs
import Mathlib.Tactic.Abel

/-!
# The n − p readout is bar-odd iff the bar-even parts of n and p agree

Setting: additive groups `V` (the fibre, e.g. a Hecke algebra) and `W` (the values, e.g.
rational functions of `q`), additive maps `σA : V → V` and `σR : W → W` (the bar
involution `q ↦ q⁻¹` on each side, acting on letters as `u ↔ d`, `ud` fixed), and an additive
readout `T : V → W` that intertwines them, `T (σA x) = σR (T x)`. The Markov trace at
`z_D = q³/(q² + 1)` is such a readout (`QOU.Mass.BarParitySplitGap.zD_bar_shift`).

* `readout_diff_anti_iff`: `T (n − p)` is bar-odd iff `T (n + σA n) = T (p + σA p)`: the
  neutron and proton have the same bar-even trace.
* `readout_diff_anti_of_mirror`: this holds when `σA n = p`, i.e. when the neutron is the
  isospin mirror of the proton (bar swaps `u ↔ d`).

This is the decay half of `rem:bar-parity-split-reading` reduced to one named condition on the
nucleon element. Whether the ruled nucleon element meets it is a computation, not part of this
file (it does not: the gluon pair `[u, u]` is not mirrored; see
`/mnt/project-files/complex-volume-conjecture-2026-12-11/`). No analytic value enters.
-/

namespace QOU.Core.IsospinMirrorParity

variable {V W : Type*} [AddCommGroup V] [AddCommGroup W]

/-- **The decay readout is bar-odd iff the bar-even traces of `n` and `p` agree.** -/
theorem readout_diff_anti_iff (σA : V →+ V) (σR : W →+ W) (T : V →+ W)
    (hT : ∀ x, T (σA x) = σR (T x)) (n p : V) :
    σR (T (n - p)) = - T (n - p) ↔ T (n + σA n) = T (p + σA p) := by
  rw [← hT]
  simp only [map_sub, map_add]
  constructor
  · intro h
    rw [← sub_eq_zero]
    have h' : T (σA n) - T (σA p) + (T n - T p) = 0 := by rw [h]; abel
    rw [← h']
    abel
  · intro h
    have h' : T n + T (σA n) - (T p + T (σA p)) = 0 := sub_eq_zero.mpr h
    rw [← sub_eq_zero, ← h']
    abel

/-- **An isospin-mirror neutron gives a bar-odd decay readout**: if `σA n = p` and `σA` is an
involution, `T (n − p)` is bar-odd. -/
theorem readout_diff_anti_of_mirror (σA : V →+ V) (σR : W →+ W) (T : V →+ W)
    (hT : ∀ x, T (σA x) = σR (T x)) (hσ : ∀ x, σA (σA x) = x) {n p : V} (h : σA n = p) :
    σR (T (n - p)) = - T (n - p) := by
  rw [readout_diff_anti_iff σA σR T hT, h, ← h, hσ, add_comm]

/-- **Named hypothesis (owner card 2026-12-11, "Name it as a hypothesis, adopt none"):** the
nucleon element is isospin-mirror covariant at the level of the readout, i.e. the neutron and
proton have equal bar-even traces. It is not asserted for the ruled nucleon words, which fail it
through their gluon pair; no word is adopted. -/
class IsospinMirrorNucleon (σA : V →+ V) (T : V →+ W) (n p : V) : Prop where
  evenTrace_eq : T (n + σA n) = T (p + σA p)

/-- Under the named hypothesis, the decay readout `T (n − p)` is bar-odd. -/
theorem readout_diff_anti (σA : V →+ V) (σR : W →+ W) (T : V →+ W)
    (hT : ∀ x, T (σA x) = σR (T x)) (n p : V) [h : IsospinMirrorNucleon σA T n p] :
    σR (T (n - p)) = - T (n - p) :=
  (readout_diff_anti_iff σA σR T hT n p).mpr h.evenTrace_eq

/-- The hypothesis is not vacuous in either direction: it holds for an isospin-mirror neutron. -/
theorem IsospinMirrorNucleon.of_mirror (σA : V →+ V) (T : V →+ W)
    (hσ : ∀ x, σA (σA x) = x) {n p : V} (h : σA n = p) : IsospinMirrorNucleon σA T n p :=
  ⟨by rw [h, ← h, hσ, add_comm]⟩

end QOU.Core.IsospinMirrorParity
