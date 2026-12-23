import QOU.Transcendental.MathlibExt.KZHolonomy.KZForm.KzFormOfApply
import Mathlib.Analysis.Calculus.Deriv.Pi

/-!
# Motions of points in clusters

Points `x : Fin N` are grouped into clusters `b x : Fin n`. A *mover* is a path of cluster centres `z t a` and
of positions inside the clusters `w t x`; point `x` sits at `z t (b x) + ε w t x` (`Mover.path`), where `ε` is the
size of the clusters.

Archimedean step: T3 `Mover.hasDerivAt_path`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric

variable {N n : ℕ}

/-- A motion of `N` points in `n` clusters: the centres move along `z`, the points inside the
clusters along `w`. The motion starts at the integers `b x` and the offsets `ζ`, and ends at the
permuted configuration. -/
structure Mover (b : Fin N → Fin n) (ζ : Fin N → ℝ) where
  /-- the permutation of the points -/
  perm : Equiv.Perm (Fin N)
  /-- the centres -/
  z : ℝ → Fin n → ℂ
  /-- the velocity of the centres -/
  z' : ℝ → Fin n → ℂ
  /-- the positions in the clusters -/
  w : ℝ → Fin N → ℂ
  /-- their velocity -/
  w' : ℝ → Fin N → ℂ
  hz : ∀ t, HasDerivAt z (z' t) t
  hw : ∀ t, HasDerivAt w (w' t) t
  cz' : Continuous z'
  cw' : Continuous w'
  z_zero : ∀ x, z 0 (b x) = (b x : ℕ)
  w_zero : ∀ x, w 0 x = ζ x
  z_one : ∀ x, z 1 (b x) = (b (perm x) : ℕ)
  w_one : ∀ x, w 1 x = ζ (perm x)
  z_sep : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x y, b x ≠ b y → z t (b x) ≠ z t (b y)
  w_sep : ∀ t ∈ Icc (0 : ℝ) 1, ∀ x y, b x = b y → x ≠ y → w t x ≠ w t y

namespace Mover

variable {b : Fin N → Fin n} {ζ : Fin N → ℝ} (μ : Mover b ζ)

/-- The positions of the points when the clusters have size `ε`. -/
def path (ε : ℂ) (t : ℝ) : Fin N → ℂ := fun x => μ.z t (b x) + ε * μ.w t x

/-- The velocities. -/
def path' (ε : ℂ) (t : ℝ) : Fin N → ℂ := fun x => μ.z' t (b x) + ε * μ.w' t x

/-- The velocity of the points. -/
theorem hasDerivAt_path (ε : ℂ) (t : ℝ) : HasDerivAt (μ.path ε) (μ.path' ε t) t :=
  hasDerivAt_pi.2 fun x => (hasDerivAt_pi.1 (μ.hz t) (b x)).add
    ((hasDerivAt_pi.1 (μ.hw t) x).const_mul ε)

end Mover

end KZHolonomy.Cabling
