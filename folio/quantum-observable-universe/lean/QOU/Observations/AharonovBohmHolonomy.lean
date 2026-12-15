import Mathlib.Algebra.Group.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Tactic.FinCases

/-!
# QOU.Observations.AharonovBohmHolonomy — the phase difference of two paths is a holonomy

No ring, no measured value: phases live in any commutative group `G` (for the U(1) twist,
the unit phases).  A twist is an edge phase `U a b` on a graph, with `U b a = (U a b)⁻¹`.
Transport along a path is the product of its edge phases.

* `transport_gauge`: under a gauge change `U' a b = g a · U a b · (g b)⁻¹`, transport along a
  path from `a` to `z` becomes `g a · T · (g z)⁻¹`.
* `phase_difference_gauge_invariant`: for two paths with the same ends, `T₁ T₂⁻¹` does not
  change under any gauge change.  It is the holonomy of the closed loop `γ₁ γ₂⁻¹`.
* `square_holonomy`: on the four-cycle `0 → 1 → 2`, `0 → 3 → 2` with the phase `h` on the edge
  `0 → 1` and `1` elsewhere, `T₁ T₂⁻¹ = h`.  The four-cycle has no face, so no curvature is
  defined on it, yet the phase difference is any `h`: the Aharonov–Bohm effect.  With a face
  filled in, `QOU.Observations.TwistedCellDirac.plaquette_flat_iff` shows that zero curvature on
  the face forces `h = 1`.
-/

namespace QOU.Observations.AharonovBohmHolonomy

variable {V G : Type*} [CommGroup G]

/-- Transport from `a` along the remaining vertices `l`. -/
def transport (U : V → V → G) : V → List V → G
  | _, [] => 1
  | a, b :: l => U a b * transport U b l

/-- The last vertex of the path `a :: l`. -/
def lastVertex : V → List V → V
  | a, [] => a
  | _, b :: l => lastVertex b l

/-- **Gauge covariance of transport.** -/
theorem transport_gauge (U : V → V → G) (g : V → G) (a : V) (l : List V) :
    transport (fun x y => g x * U x y * (g y)⁻¹) a l
      = g a * transport U a l * (g (lastVertex a l))⁻¹ := by
  induction l generalizing a with
  | nil => simp [transport, lastVertex]
  | cons b l ih =>
    simp only [transport, lastVertex, ih]
    simp only [mul_assoc, inv_mul_cancel_left]

/-- **The phase difference is gauge invariant.** -/
theorem phase_difference_gauge_invariant (U : V → V → G) (g : V → G) (a : V) (l₁ l₂ : List V)
    (hend : lastVertex a l₁ = lastVertex a l₂) :
    transport (fun x y => g x * U x y * (g y)⁻¹) a l₁
        * (transport (fun x y => g x * U x y * (g y)⁻¹) a l₂)⁻¹
      = transport U a l₁ * (transport U a l₂)⁻¹ := by
  rw [transport_gauge, transport_gauge, hend]
  simp only [mul_inv_rev, inv_inv]
  rw [show g a * transport U a l₁ * (g (lastVertex a l₂))⁻¹
        * (g (lastVertex a l₂) * ((transport U a l₂)⁻¹ * (g a)⁻¹))
      = (g a * (g a)⁻¹) * (transport U a l₁ * (transport U a l₂)⁻¹)
        * ((g (lastVertex a l₂))⁻¹ * g (lastVertex a l₂)) by
        simp only [mul_assoc, mul_comm, mul_left_comm]]
  simp

/-- The twist on the four-cycle: phase `h` on the edge `0 → 1`, `h⁻¹` back, `1` elsewhere. -/
def squareTwist (h : G) (x y : Fin 4) : G :=
  if x = 0 ∧ y = 1 then h else if x = 1 ∧ y = 0 then h⁻¹ else 1

/-- **Aharonov–Bohm on the four-cycle.**  The two paths `0 → 1 → 2` and `0 → 3 → 2` have the
same ends and phase difference `h`, in every gauge. -/
theorem square_holonomy (h : G) (g : Fin 4 → G) :
    lastVertex (0 : Fin 4) [1, 2] = lastVertex (0 : Fin 4) [3, 2]
      ∧ transport (fun x y => g x * squareTwist h x y * (g y)⁻¹) 0 [1, 2]
          * (transport (fun x y => g x * squareTwist h x y * (g y)⁻¹) 0 [3, 2])⁻¹ = h := by
  have hend : lastVertex (0 : Fin 4) [1, 2] = lastVertex (0 : Fin 4) [3, 2] := rfl
  refine ⟨hend, ?_⟩
  rw [phase_difference_gauge_invariant _ g 0 [1, 2] [3, 2] hend]
  simp [transport, squareTwist]

/-- **Statement of `prop:double-slit-aharonov-bohm`.**  Gauge covariance of transport, gauge
invariance of the phase difference of two paths with the same ends, and the four-cycle with
phase difference `h`. -/
theorem aharonov_bohm_statement (h : G) (gs : Fin 4 → G) :
    (∀ (U : V → V → G) (g : V → G) (a : V) (l : List V),
        transport (fun x y => g x * U x y * (g y)⁻¹) a l
          = g a * transport U a l * (g (lastVertex a l))⁻¹)
      ∧ (∀ (U : V → V → G) (g : V → G) (a : V) (l₁ l₂ : List V),
          lastVertex a l₁ = lastVertex a l₂ →
          transport (fun x y => g x * U x y * (g y)⁻¹) a l₁
              * (transport (fun x y => g x * U x y * (g y)⁻¹) a l₂)⁻¹
            = transport U a l₁ * (transport U a l₂)⁻¹)
      ∧ (lastVertex (0 : Fin 4) [1, 2] = lastVertex (0 : Fin 4) [3, 2]
          ∧ transport (fun x y => gs x * squareTwist h x y * (gs y)⁻¹) 0 [1, 2]
              * (transport (fun x y => gs x * squareTwist h x y * (gs y)⁻¹) 0 [3, 2])⁻¹ = h) :=
  ⟨transport_gauge, phase_difference_gauge_invariant, square_holonomy h gs⟩

end QOU.Observations.AharonovBohmHolonomy
