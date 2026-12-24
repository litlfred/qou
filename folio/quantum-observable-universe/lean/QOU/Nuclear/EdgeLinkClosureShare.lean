import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Order.Monotone.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Edge share as a function of the closed fraction of the edge link (reading TF)

Issue qou#12610, PR 12667, audit `docs/audits/2026-12-07-edge-link-closure-share.md`.
Beans `qou-brng`, `qou-h1e0`.

In the FCC nearest-neighbour (tet-oct) honeycomb a bulk edge is surrounded by two tetrahedra
and two octahedra. Its *closed fraction* `φ ∈ [0, 1]` is the share of the full dihedral angle
filled by cells present in the nucleus (Turaev–Viro distinguish interior from boundary edges;
they give the class, not a value). Reading TF puts the edge share on the geometric line between
an open-link value and a closed-link value; in logarithmic form the log-share is affine in `φ`:
`L φ = a + φ · (b − a)`, where `a` is the log of the open-link share and `b` the log of the
closed-link share (in the probe, `log z_D` and `log (1/2)`).

`EdgeShareLogAffineInClosure` is a primary conjecture with **no instance**. Nothing in the corpus
derives either endpoint or the affine form; a scorecard row using it is Conditional on this
class and must not be labelled Derived. No measured value appears. Stated over an ordered
commutative ring, division-free, so the logarithms stay abstract.
-/

namespace QOU.Nuclear.EdgeLinkClosureShare

variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

/-- Primary conjecture (reading TF, no instance): the log edge share is affine in the closed
fraction `φ` of the edge link, from `a` (open link) to `b` (closed link). -/
class EdgeShareLogAffineInClosure (L : K → K) (a b : K) : Prop where
  log_affine : ∀ φ : K, L φ = a + φ * (b - a)

section Conditional

variable {L : K → K} {a b : K} [h : EdgeShareLogAffineInClosure L a b]
include h

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- An edge with no cell around it (open link) carries the open-link value. -/
theorem open_link : L 0 = a := by
  rw [h.log_affine 0]; ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- A bulk edge (closed link) carries the closed-link value. -/
theorem closed_link : L 1 = b := by
  rw [h.log_affine 1]; ring

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The rule is a convex combination of the two endpoint values. -/
theorem convex_form (φ : K) : L φ = (1 - φ) * a + φ * b := by
  rw [h.log_affine φ]; ring

/-- If the closed-link value is the smaller one (`b < a`, as `1/2 < z_D` in the probe),
the share falls strictly as the link closes. -/
theorem strictAnti_of_lt (hba : b < a) : StrictAnti L := by
  intro x y hxy
  rw [h.log_affine x, h.log_affine y]
  nlinarith

/-- For a closed fraction in `[0, 1]` the value lies between the endpoints. -/
theorem between_endpoints (hba : b ≤ a) {φ : K} (h0 : 0 ≤ φ) (h1 : φ ≤ 1) :
    b ≤ L φ ∧ L φ ≤ a := by
  rw [h.log_affine φ]
  constructor <;> nlinarith

omit [LinearOrder K] [IsStrictOrderedRing K] in
/-- The step rule TB (open → `a`, closed → `b`) and TF agree on both endpoints; they differ
only on partly closed links, which is where the 2548-nuclide scores separate them. -/
theorem agrees_with_step_on_endpoints (step : K → K) (hs0 : step 0 = a) (hs1 : step 1 = b) :
    L 0 = step 0 ∧ L 1 = step 1 := by
  exact ⟨by rw [open_link (h := h), hs0], by rw [closed_link (h := h), hs1]⟩

end Conditional

end QOU.Nuclear.EdgeLinkClosureShare
