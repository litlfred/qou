import QOU.Core.ExtendedBlochRing

/-!
# The turn of a flattened tetrahedron, and the mirror image

An ideal tetrahedron has three shape parameters, `z`, `1/(1 − z)` and `1 − 1/z`, one for each pair of
opposite edges. A turn replaces the first by the second. On logarithms it is
`(log z, log (1 − z)) ↦ (−log (1 − z), log z − log (1 − z))`, and it needs a logarithm to be read up to
sign, because `1 − 1/(1 − z) = −z/(1 − z)`.

* `Flat.turn`: the turn of a flattening, over every commutative ring.
* `signs R`: the units with square one.
* `dehn_turn`: **the extended Dehn invariant does not see a turn.** So a turn of one tetrahedron keeps a
  class in the extended Bloch group (`add_turn_mem`).
* `mirrorOf χ`, `mirrorOf_parts`: the mirror image for an endomorphism `χ` of the logarithms, and the sign
  rule for the parts of an invariant.

-- Ref: [neumann2004] Neumann, Extended Bloch group and the Cheeger-Chern-Simons class, Geom. Topol. 8 (2004) 413-474, §2.
-/

set_option autoImplicit false

namespace QOU.Core.ExtendedBlochRing

open QOU.Core.AlternatingSquare (wedge wedge_self antisymm_of_alternating)

noncomputable section

variable {R E : Type*} [CommRing R] [AddCommGroup E] {D : LogData R E}

/-- The units with square one. -/
def signs (R : Type*) [CommRing R] : Subgroup Rˣ := (powMonoidHom 2 : Rˣ →* Rˣ).ker

theorem mem_signs {s : Rˣ} : s ∈ signs R ↔ s ^ 2 = 1 := MonoidHom.mem_ker

theorem neg_one_mem_signs : (-1 : Rˣ) ∈ signs R := mem_signs.2 neg_one_sq

/-- A homomorphism takes signs to signs. -/
theorem map_mem_signs {S : Type*} [CommRing S] (φ : R →+* S) {s : Rˣ} (hs : s ∈ signs R) :
    Units.map (φ : R →* S) s ∈ signs S := by
  rw [mem_signs, ← map_pow, mem_signs.1 hs, map_one]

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

/-- The image of a turn is the turn of the image. -/
theorem Hom.flat_turn {S E' : Type*} [CommRing S] [AddCommGroup E'] {D' : LogData S E'} (φ : Hom D D')
    (hs : (-1 : Rˣ) ∈ D.sgn) (hs' : (-1 : Sˣ) ∈ D'.sgn) (t : Flat D) :
    φ.flat (t.turn hs) = (φ.flat t).turn hs' :=
  Flat.ext ((QOU.Core.ExtendedBlochRing.map_ringInverse φ.ring t.hf.isUnit).trans
    (by rw [map_sub, map_one]; rfl)) (map_neg φ.log _) (map_sub φ.log _ _)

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

/-! ### The mirror image -/

/-- **The mirror image** for an endomorphism `χ` of a ring with logarithms, such as complex conjugation:
the image under `χ`, with the opposite orientation. -/
def mirrorOf (χ : Hom D D) : ExtPre D →+ ExtPre D := -map χ

/-- The mirror image keeps the extended Bloch group. -/
theorem mirrorOf_mem (χ : Hom D D) {p : ExtPre D} (hp : p ∈ ExtBloch D) : mirrorOf χ p ∈ ExtBloch D :=
  neg_mem (map_mem_extBloch χ hp)

/-- **The sign rule of the mirror.** Let `V` be an invariant with `V ∘ χ = c ∘ V`. A part of `V` that `c`
negates does not change in the mirror image, and a part that `c` keeps changes its sign. -/
theorem mirrorOf_parts {A B C : Type*} [AddCommGroup A] [AddCommGroup B] [AddCommGroup C] {χ : Hom D D}
    (V : ExtPre D →+ A) (c : A →+ A) (hV : ∀ p, V (map χ p) = c (V p)) (im : A →+ B) (re : A →+ C)
    (him : ∀ a, im (c a) = -im a) (hre : ∀ a, re (c a) = re a) (p : ExtPre D) :
    im (V (mirrorOf χ p)) = im (V p) ∧ re (V (mirrorOf χ p)) = -re (V p) := by
  rw [mirrorOf, AddMonoidHom.neg_apply, map_neg, map_neg, map_neg, hV, him, hre, neg_neg]
  exact ⟨rfl, rfl⟩

/-- **A class that is its own mirror image has no chirality**: twice the part that changes sign is zero. -/
theorem two_nsmul_eq_zero {C : Type*} [AddCommGroup C] {χ : Hom D D} (W : ExtPre D →+ C)
    {p : ExtPre D} (hW : W (mirrorOf χ p) = -W p) (h : mirrorOf χ p = p) : 2 • W p = 0 := by
  rw [h] at hW
  rw [two_nsmul]
  exact eq_neg_iff_add_eq_zero.1 hW

end

end QOU.Core.ExtendedBlochRing
