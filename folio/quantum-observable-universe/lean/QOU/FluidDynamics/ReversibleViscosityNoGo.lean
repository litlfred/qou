import Mathlib.Algebra.Module.LinearMap.Defs
import Mathlib.LinearAlgebra.Prod

/-!
# A closed time-reversible flow carries no viscous term

Bean `qou-0nqs`; owner card 2026-12-31 ("a b c", step 1: "a short Lean proof
that reversible real-time flow can't give this viscosity by itself").

Setting, over any commutative ring `R`, with no analysis:

* `M` is the module of states, `G` the additive group of times.
* `θ : M →ₗ[R] M` is the reversal of a state (for the Madelung fluid
  `(ρ, v) ↦ (ρ, -v)`), an involution.
* `D` is a time derivative on trajectories `G → M`. The only property used
  is how it meets reversal: the derivative of the reversed trajectory
  `t ↦ θ (x (-t))` at `t` is `-θ (D x (-t))`.
* The equation of motion is `D x = F x + ν • L x`, with an inviscid part `F`
  that is odd under reversal (`F (θ m) = -θ (F m)`) and a viscous part `L`
  that commutes with it (`L (θ m) = θ (L m)`).

**Theorem** (`viscous_term_vanishes`). If `M` has no `2`-torsion and both a
trajectory and its reversal solve the equation, then `ν • L (x t) = 0` at
every time. Contrapositive (`reversal_not_solution`): wherever the viscous
term is nonzero, the reversed trajectory is not a solution.

`madelung_reversal_odd` and `laplacian_reversal_even` check the two parity
hypotheses for the Madelung shape: a continuity term linear in `v`, an
advection term bilinear in `v`, a pressure term depending on `ρ` only, and a
viscous term `(0, Δ v)` with `Δ` linear.

**Scope.** The statement is about one closed equation set whose solutions
are closed under reversal. It does not exclude a viscosity that arises in an
open system, from a bath, from coarse-graining or in an averaged equation:
there the reversed trajectory is not required to solve the same equation,
which is the hypothesis `hxr` below.
-/

namespace QOU.FluidDynamics.ReversibleViscosityNoGo

variable {R M G : Type*} [CommRing R] [AddCommGroup M] [Module R M] [AddCommGroup G]

/-- The reversal of a trajectory: run time backwards and reverse the state. -/
def reverse (θ : M →ₗ[R] M) (x : G → M) : G → M := fun t => θ (x (-t))

/-- **No-go.** A trajectory whose reversal solves the same equation carries
no viscous term, if the module of states has no `2`-torsion. -/
theorem viscous_term_vanishes
    (θ : M →ₗ[R] M) (hθ : ∀ m, θ (θ m) = m)
    (D : (G → M) → G → M)
    (hD : ∀ x t, D (reverse θ x) t = -θ (D x (-t)))
    (F L : M → M) (ν : R)
    (hF : ∀ m, F (θ m) = -θ (F m))
    (hL : ∀ m, L (θ m) = θ (L m))
    (h2 : ∀ m : M, m + m = 0 → m = 0)
    (x : G → M)
    (hx : ∀ t, D x t = F (x t) + ν • L (x t))
    (hxr : ∀ t, D (reverse θ x) t
        = F (reverse θ x t) + ν • L (reverse θ x t)) :
    ∀ t, ν • L (x t) = 0 := by
  intro t
  have h := hxr (-t)
  rw [hD, neg_neg, hx] at h
  simp only [reverse, neg_neg, hF, hL, map_add, map_smul] at h
  -- h : -(θ (F (x t)) + ν • θ (L (x t))) = -θ (F (x t)) + ν • θ (L (x t))
  have hθ0 : θ (ν • L (x t) + ν • L (x t)) = 0 := by
    rw [map_add, map_smul]
    have : ν • θ (L (x t)) + ν • θ (L (x t)) = 0 := by
      have h' := congrArg (fun y => -y) h
      simp only [neg_neg, neg_add, neg_neg] at h'
      -- h' : θ (F (x t)) + ν • θ (L (x t)) = θ (F (x t)) + -(ν • θ (L (x t)))
      have h'' := add_left_cancel h'
      exact eq_neg_iff_add_eq_zero.mp h''
    exact this
  apply h2
  have := congrArg θ hθ0
  rwa [hθ, map_zero] at this

/-- **Contrapositive.** Where the viscous term of a solution is nonzero, its
reversal does not solve the same equation. -/
theorem reversal_not_solution
    (θ : M →ₗ[R] M) (hθ : ∀ m, θ (θ m) = m)
    (D : (G → M) → G → M)
    (hD : ∀ x t, D (reverse θ x) t = -θ (D x (-t)))
    (F L : M → M) (ν : R)
    (hF : ∀ m, F (θ m) = -θ (F m))
    (hL : ∀ m, L (θ m) = θ (L m))
    (h2 : ∀ m : M, m + m = 0 → m = 0)
    (x : G → M)
    (hx : ∀ t, D x t = F (x t) + ν • L (x t))
    (t₀ : G) (hne : ν • L (x t₀) ≠ 0) :
    ¬ ∀ t, D (reverse θ x) t = F (reverse θ x t) + ν • L (reverse θ x t) :=
  fun hxr => hne (viscous_term_vanishes θ hθ D hD F L ν hF hL h2 x hx hxr t₀)

section Madelung

variable {P V : Type*} [AddCommGroup P] [Module R P] [AddCommGroup V] [Module R V]

/-- Reversal of a Madelung state `(ρ, v) ↦ (ρ, -v)`. -/
def madelungReversal : (P × V) →ₗ[R] (P × V) :=
  LinearMap.prod (LinearMap.fst R P V) (-(LinearMap.snd R P V))

omit [AddCommGroup G] in
theorem madelungReversal_involutive (m : P × V) :
    madelungReversal (R := R) (madelungReversal (R := R) m) = m := by
  simp [madelungReversal]

/-- The inviscid Madelung vector field: continuity `-B ρ v` (linear in `v`),
advection `-A v v` (bilinear in `v`) and the pressure and potential force
`-Q ρ` (depending on `ρ` only). -/
def madelungField (B : P → V →ₗ[R] P) (A : V →ₗ[R] V →ₗ[R] V) (Q : P → V) :
    P × V → P × V :=
  fun m => (-(B m.1 m.2), -(A m.2 m.2) - Q m.1)

omit [AddCommGroup G] in
/-- The inviscid Madelung field is odd under reversal. -/
theorem madelung_reversal_odd (B : P → V →ₗ[R] P) (A : V →ₗ[R] V →ₗ[R] V)
    (Q : P → V) (m : P × V) :
    madelungField B A Q (madelungReversal (R := R) m)
      = -madelungReversal (R := R) (madelungField B A Q m) := by
  obtain ⟨ρ, v⟩ := m
  simp [madelungField, madelungReversal, map_neg, LinearMap.neg_apply, sub_eq_add_neg]

/-- The viscous term `(0, Δ v)`. -/
def viscousField (Δ : V →ₗ[R] V) : P × V → P × V := fun m => (0, Δ m.2)

omit [AddCommGroup G] in
/-- The viscous term commutes with reversal. -/
theorem laplacian_reversal_even (Δ : V →ₗ[R] V) (m : P × V) :
    viscousField (P := P) Δ (madelungReversal (R := R) m)
      = madelungReversal (R := R) (viscousField (P := P) Δ m) := by
  obtain ⟨ρ, v⟩ := m
  simp [viscousField, madelungReversal]

end Madelung

end QOU.FluidDynamics.ReversibleViscosityNoGo
