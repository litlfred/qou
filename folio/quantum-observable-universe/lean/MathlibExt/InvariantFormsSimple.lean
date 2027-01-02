import Mathlib.Algebra.Lie.Basic
import Mathlib.LinearAlgebra.Prod
import Mathlib.LinearAlgebra.Span.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# When the adjoint module of a group is simple

The invariant one-forms of a group carry the coadjoint action. They form a simple module exactly
when the adjoint module does, that is, when the Lie algebra has no proper non-zero ideal.

* `sl2_coord_smul_mem`: for `sl₂` over a ring where `2` is a unit, a submodule stable under `ad e`
  and `ad f` contains every multiple, by a coordinate of one of its elements, of every vector.
* `sl2_simple`: so it is everything as soon as one of its elements has a unit coordinate. Over a
  field that says that every non-zero stable subspace is everything.
* `sl2_char_two_not_simple`: if `2 = 0`, the line through `h` is stable.
* `tangent_not_simple`: for every non-zero Lie algebra `L`, the Lie algebra `L ⋉ L` of the tangent
  group has the proper non-zero ideal `0 × L`.
-/

set_option autoImplicit false

namespace InvariantFormsSimple

section Sl2

variable {K : Type*}

/-- `[e, x h + y e + w f] = w h - 2 x e`, in the coordinates `(x, y, w)`. -/
def adE [CommRing K] (v : K × K × K) : K × K × K := (v.2.2, -2 * v.1, 0)

/-- `[f, x h + y e + w f] = -y h + 2 x f`. -/
def adF [CommRing K] (v : K × K × K) : K × K × K := (-v.2.1, 0, 2 * v.1)

/-- `[h, x h + y e + w f] = 2 y e - 2 w f`. -/
def adH [CommRing K] (v : K × K × K) : K × K × K := (0, 2 * v.2.1, -2 * v.2.2)

/-- The three maps satisfy `[ad e, ad f] = ad h`. -/
theorem adE_adF [CommRing K] (v : K × K × K) : adE (adF v) - adF (adE v) = adH v := by
  ext <;> simp [adE, adF, adH]

theorem sl2_coord_smul_mem [CommRing K] (h2 : IsUnit (2 : K)) {W : Submodule K (K × K × K)}
    (hE : ∀ v ∈ W, adE v ∈ W) (hF : ∀ v ∈ W, adF v ∈ W) {v : K × K × K} (hv : v ∈ W) :
    ∀ t : K × K × K, v.1 • t ∈ W ∧ v.2.1 • t ∈ W ∧ v.2.2 • t ∈ W := by
  obtain ⟨⟨p, p', hp, -⟩, rfl⟩ := h2
  obtain ⟨x, y, w⟩ := v
  have half : ∀ {t : K × K × K}, (2 : K) • t ∈ W → t ∈ W := fun {t} ht => by
    have := W.smul_mem p' ht
    rwa [smul_smul, mul_comm, hp, one_smul] at this
  have span : ∀ {c : K}, ((0, c, 0) : K × K × K) ∈ W → ∀ t : K × K × K, c • t ∈ W := by
    intro c he t
    have hh : ((c, 0, 0) : K × K × K) ∈ W := by simpa [adF] using W.neg_mem (hF _ he)
    have hf : ((0, 0, c) : K × K × K) ∈ W := half (by simpa [adF] using hF _ hh)
    have := W.add_mem (W.add_mem (W.smul_mem t.1 hh) (W.smul_mem t.2.1 he)) (W.smul_mem t.2.2 hf)
    have e : c • t = t.1 • (c, 0, 0) + t.2.1 • (0, c, 0) + t.2.2 • (0, 0, c) := by
      ext <;> simp [mul_comm]
    rw [e]; exact this
  have ew : ((0, w, 0) : K × K × K) ∈ W :=
    half (by simpa [adE] using W.neg_mem (hE _ (hE _ hv)))
  have ex : ((0, x, 0) : K × K × K) ∈ W := by
    have h1 := W.sub_mem (span ew (1, 0, 0)) (hE _ hv)
    exact half (by simpa [adE] using h1)
  have ey : ((0, y, 0) : K × K × K) ∈ W := by
    have h1 := W.sub_mem (W.sub_mem hv (span ex (1, 0, 0))) (span ew (0, 0, 1))
    simpa using h1
  exact fun t => ⟨span ex t, span ey t, span ew t⟩

theorem sl2_simple [CommRing K] (h2 : IsUnit (2 : K)) {W : Submodule K (K × K × K)}
    (hE : ∀ v ∈ W, adE v ∈ W) (hF : ∀ v ∈ W, adF v ∈ W) {v : K × K × K} (hv : v ∈ W)
    (hu : IsUnit v.1 ∨ IsUnit v.2.1 ∨ IsUnit v.2.2) : W = ⊤ := by
  rw [eq_top_iff]
  rintro t -
  obtain ⟨h1, h3, h4⟩ := sl2_coord_smul_mem h2 hE hF hv t
  rcases hu with hu | hu | hu
  · exact (W.smul_mem_iff_of_isUnit hu).mp h1
  · exact (W.smul_mem_iff_of_isUnit hu).mp h3
  · exact (W.smul_mem_iff_of_isUnit hu).mp h4

theorem sl2_char_two_not_simple [CommRing K] (h2 : (2 : K) = 0) (x : K) :
    adE (x, 0, 0) = 0 ∧ adF (x, 0, 0) = 0 ∧ adH (x, 0, 0) = 0 := by
  simp [adE, adF, adH, h2]

end Sl2

section Tangent

variable {R L : Type*} [CommRing R] [LieRing L] [LieAlgebra R L]

/-- The bracket of the Lie algebra of the tangent group: `[(x, a), (y, b)] = ([x, y], [x, b] + [a, y])`. -/
def tangentBracket (u v : L × L) : L × L := (⁅u.1, v.1⁆, ⁅u.1, v.2⁆ + ⁅u.2, v.1⁆)

variable (R L) in
/-- The fibre directions `0 × L`. -/
def fibre : Submodule R (L × L) := LinearMap.ker (LinearMap.fst R L L)

theorem tangent_not_simple [Nontrivial L] :
    (∀ u : L × L, ∀ v ∈ fibre R L, tangentBracket u v ∈ fibre R L) ∧
      fibre R L ≠ ⊥ ∧ fibre R L ≠ ⊤ := by
  obtain ⟨x, hx⟩ := exists_ne (0 : L)
  refine ⟨fun u v hv => ?_, fun h => ?_, fun h => ?_⟩
  · have h0 : v.1 = 0 := hv
    change ⁅u.1, v.1⁆ = 0
    rw [h0, lie_zero]
  · have : ((0, x) : L × L) ∈ fibre R L := (rfl : ((0, x) : L × L).1 = 0)
    rw [h, Submodule.mem_bot] at this
    exact hx (congrArg Prod.snd this)
  · have : ((x, 0) : L × L) ∈ fibre R L := h ▸ Submodule.mem_top
    exact hx this

end Tangent

end InvariantFormsSimple
