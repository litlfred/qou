import QOU.Core.ExtendedBlochRing

/-!
# The turn of a flattened tetrahedron

An ideal tetrahedron has three shape parameters, `z`, `1/(1 − z)` and `1 − 1/z`, one for each pair of
opposite edges. A turn replaces the first by the second. On logarithms it is
`(log z, log (1 − z)) ↦ (−log (1 − z), log z − log (1 − z))`, and it needs a logarithm to be read up to
sign, because `1 − 1/(1 − z) = −z/(1 − z)`.

* `Flat.turn`: the turn of a flattening, over every commutative ring.
* `dehn_turn`: **the extended Dehn invariant does not see a turn.** So a turn of one tetrahedron keeps a
  class in the extended Bloch group (`add_turn_mem`).

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace QOU.Core.ExtendedBlochRing

open QOU.Core.AlternatingSquare (wedge wedge_self antisymm_of_alternating)

noncomputable section

variable {R E : Type*} [CommRing R] [AddCommGroup E] {D : LogData R E}

/-- A logarithm of `z` is a logarithm of `−z` when signs are not seen. -/
theorem LogData.IsLog.neg_right (hs : (-1 : Rˣ) ∈ D.sgn) {e : E} {z : R} (h : D.IsLog e z) :
    D.IsLog e (-z) := by
  obtain ⟨s, h1, rfl⟩ := h
  exact ⟨-1 * s, mul_mem hs h1, by rw [mul_assoc, Units.val_mul]; simp⟩

/-- **The turn** `[z; e, f] ↦ [1/(1 − z); −f, e − f]`. -/
def Flat.turn (hs : (-1 : Rˣ) ∈ D.sgn) (t : Flat D) : Flat D where
  z := Ring.inverse (1 - t.z)
  e := -t.f
  f := t.e - t.f
  he := t.hf.neg
  hf := ((t.he.sub t.hf).neg_right hs).congr (by
    linear_combination Ring.mul_inverse_cancel _ t.hf.isUnit)

/-- **The extended Dehn invariant does not see a turn.** -/
theorem dehn_turn {A : Type*} [AddCommGroup A] (β : E →+ E →+ A) (hβ : ∀ a, β a a = 0)
    (hs : (-1 : Rˣ) ∈ D.sgn) (t : Flat D) :
    dehn β (antisymm_of_alternating hβ) (ExtPre.of (t.turn hs)) =
      dehn β (antisymm_of_alternating hβ) (ExtPre.of t) := by
  rw [dehn_of, dehn_of]
  change β (-t.f) (t.e - t.f) = β t.e t.f
  rw [map_sub, map_neg, AddMonoidHom.neg_apply, AddMonoidHom.neg_apply, hβ,
    antisymm_of_alternating hβ t.e t.f]
  abel

/-- A turn of one tetrahedron keeps a class in the extended Bloch group. -/
theorem add_turn_mem (hs : (-1 : Rˣ) ∈ D.sgn) {p : ExtPre D} (t : Flat D)
    (h : p + ExtPre.of t ∈ ExtBloch D) : p + ExtPre.of (t.turn hs) ∈ ExtBloch D := by
  rw [ExtBloch, AddMonoidHom.mem_ker, map_add] at h ⊢
  rwa [dehn_turn wedge wedge_self]

end

end QOU.Core.ExtendedBlochRing
