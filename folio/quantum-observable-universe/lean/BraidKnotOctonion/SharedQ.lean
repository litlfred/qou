import Mathlib.Tactic
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.LinearAlgebra.BilinearMap

/-!
# One `q` for two strands

The quark strand is the product of a strand `V` with crossing eigenvalues `v, -v⁻¹` and a strand `W`
with crossing eigenvalues `w, -w⁻¹`. Everything is over a commutative ring.

* `quark_one_phase_iff`: the crossing multiplies the antisymmetric pairs of quarks by one scalar
  exactly when `w² = v²`. The mirror value `w = v⁻¹` fails this, unless `v⁴ = 1`.
* `quark_scale_irrelevant`: a common factor in the crossing does not change this.
* `mixed_state_dies`: let three quarks be built from three `V` and three `W` so that the antisymmetric
  projectors of `V` and of `W` agree. If the two loop values have different squares, the states
  of mixed symmetry are killed by the difference.
* `one_channel_iff`: with charges, one pair of factors for `V` and `W` gives `v² = w²`.
* `charge_line_needed`, `charge_line_fixes`: without a charge line one channel forces `q = 1`.
  With charges 3 and 2 it forces `l ^ 30 = q`.
* `tiles_assoc`, `tiles_V`, `tiles_W`: a surface law with a central scalar for `V` tiles and another
  for `W` tiles is consistent for every pair of units. So the surface law alone ties nothing.
-/

namespace BraidKnotOctonion.SharedQ

section Eigenvalues

variable {R : Type*} [CommRing R]

/-- `-(w v⁻¹)` and `-(w⁻¹ v)` are the crossing on the two kinds of antisymmetric quark pairs. -/
theorem quark_one_phase_iff {v v' w w' : R} (hv : v * v' = 1) (hw : w * w' = 1) :
    -(w * v') = -(w' * v) ↔ w ^ 2 = v ^ 2 := by
  constructor
  · intro h
    linear_combination (-(w * v)) * h - w ^ 2 * hv + v ^ 2 * hw
  · intro h
    linear_combination (-(w' * v')) * h + (w * v') * hw - (w' * v) * hv

/-- A common unit factor in the crossing does not matter. -/
theorem quark_scale_irrelevant {c c' x y : R} (hc : c * c' = 1) : c * x = c * y ↔ x = y := by
  constructor
  · intro h
    linear_combination c' * h - (x - y) * hc
  · intro h
    rw [h]

/-- The symmetric pairs have one phase exactly when `(w v)² = 1`. -/
theorem quark_symmetric_phase_iff {v v' w w' : R} (hv : v * v' = 1) (hw : w * w' = 1) :
    w * v = w' * v' ↔ (w * v) ^ 2 = 1 := by
  constructor
  · intro h
    linear_combination (w * v) * h + (w * w') * hv + hw
  · intro h
    linear_combination (w' * v') * h - (w * v) * (w * w') * hv - (w * v) * hw

/-- The mirror value `w = v⁻¹` gives one antisymmetric phase only when `v⁴ = 1`. -/
theorem mirror_excluded {v v' : R} (hv : v * v' = 1) :
    -(v' * v') = -(v * v) ↔ v ^ 4 = 1 := by
  constructor
  · intro h
    linear_combination (v ^ 2) * h + (v * v' + 1) * hv
  · intro h
    linear_combination (v' ^ 2) * h - (v ^ 2 * (v * v' + 1)) * hv

/-- Over a domain one antisymmetric phase leaves only a sign. -/
theorem one_phase_domain [IsDomain R] {v v' w w' : R} (hv : v * v' = 1) (hw : w * w' = 1)
    (h : -(w * v') = -(w' * v)) : w = v ∨ w = -v :=
  sq_eq_sq_iff_eq_or_eq_neg.mp ((quark_one_phase_iff hv hw).mp h)

/-- The loop values have equal squares exactly when `(w² - v²)(w² v² - 1) = 0`. -/
theorem loop_sq_iff {v v' w w' : R} (hv : v * v' = 1) (hw : w * w' = 1) :
    (w + w') ^ 2 = (v + v') ^ 2 ↔ (w ^ 2 - v ^ 2) * (w ^ 2 * v ^ 2 - 1) = 0 := by
  have hv2 : v ^ 2 * v' ^ 2 = 1 := by linear_combination (v * v' + 1) * hv
  have hw2 : w ^ 2 * w' ^ 2 = 1 := by linear_combination (w * w' + 1) * hw
  constructor
  · intro h
    linear_combination (w ^ 2 * v ^ 2) * h - v ^ 2 * hw2 + w ^ 2 * hv2
      - 2 * w ^ 2 * v ^ 2 * hw + 2 * w ^ 2 * v ^ 2 * hv
  · intro h
    linear_combination (w' ^ 2 * v' ^ 2) * h - (w ^ 2 * v ^ 2 * v' ^ 2 - v ^ 4 * v' ^ 2 - v' ^ 2) * hw2
      - (w ^ 2 - v ^ 2 + w' ^ 2) * hv2 + 2 * hw - 2 * hv

end Eigenvalues

section ThreeQuarks

variable {R X Y Z : Type*} [CommRing R] [AddCommGroup X] [Module R X] [AddCommGroup Y] [Module R Y]
  [AddCommGroup Z] [Module R Z]

/-- Three quarks. `p₁, p₂` act on three `V`, `r₁, r₂` on three `W`, and `f` identifies them.
With Temperley–Lieb constants `s` and `t`, the difference `s - t` kills the mixed states. -/
theorem mixed_state_dies (f : X →ₗ[R] Y →ₗ[R] Z) (p₁ p₂ : X →ₗ[R] X) (r₁ r₂ : Y →ₗ[R] Y) (s t : R)
    (h₁ : ∀ x y, f (p₁ x) y = f x (r₁ y)) (h₂ : ∀ x y, f (p₂ x) y = f x (r₂ y))
    (hp : ∀ x, p₁ (p₂ (p₁ x)) - p₂ (p₁ (p₂ x)) = s • (p₁ x - p₂ x))
    (hr : ∀ y, r₁ (r₂ (r₁ y)) - r₂ (r₁ (r₂ y)) = t • (r₁ y - r₂ y)) (x : X) (y : Y) :
    (s - t) • f (p₁ x - p₂ x) y = 0 := by
  have e₁ : f (p₁ (p₂ (p₁ x)) - p₂ (p₁ (p₂ x))) y = f x (r₁ (r₂ (r₁ y)) - r₂ (r₁ (r₂ y))) := by
    simp only [map_sub, LinearMap.sub_apply, h₁, h₂]
  have e₂ : f x (r₁ y - r₂ y) = f (p₁ x - p₂ x) y := by
    simp only [map_sub, LinearMap.sub_apply, h₁, h₂]
  rw [hp, hr, map_smul, LinearMap.smul_apply, map_smul, e₂] at e₁
  rw [sub_smul, e₁, sub_self]

/-- If `s - t` is a unit, every mixed state is zero. -/
theorem mixed_state_zero (f : X →ₗ[R] Y →ₗ[R] Z) (p₁ p₂ : X →ₗ[R] X) (r₁ r₂ : Y →ₗ[R] Y) (s t : R)
    (h₁ : ∀ x y, f (p₁ x) y = f x (r₁ y)) (h₂ : ∀ x y, f (p₂ x) y = f x (r₂ y))
    (hp : ∀ x, p₁ (p₂ (p₁ x)) - p₂ (p₁ (p₂ x)) = s • (p₁ x - p₂ x))
    (hr : ∀ y, r₁ (r₂ (r₁ y)) - r₂ (r₁ (r₂ y)) = t • (r₁ y - r₂ y)) (hu : IsUnit (s - t))
    (x : X) (y : Y) : f (p₁ x) y = f (p₂ x) y := by
  have h := mixed_state_dies f p₁ p₂ r₁ r₂ s t h₁ h₂ hp hr x y
  have h0 := (IsUnit.smul_eq_zero hu).mp h
  rw [map_sub, LinearMap.sub_apply] at h0
  exact sub_eq_zero.mp h0

/-- The complementary projectors satisfy the same law, so the antisymmetric case is covered too. -/
theorem complement_law (p₁ p₂ : X →ₗ[R] X) (s : R)
    (i₁ : ∀ x, p₁ (p₁ x) = p₁ x) (i₂ : ∀ x, p₂ (p₂ x) = p₂ x)
    (hp : ∀ x, p₁ (p₂ (p₁ x)) - p₂ (p₁ (p₂ x)) = s • (p₁ x - p₂ x)) (x : X) :
    (1 - p₁) ((1 - p₂) ((1 - p₁) x)) - (1 - p₂) ((1 - p₁) ((1 - p₂) x))
      = s • ((1 - p₁) x - (1 - p₂) x) := by
  have h := hp x
  simp only [LinearMap.sub_apply, Module.End.one_apply, map_sub, i₁, i₂, smul_sub] at h ⊢
  rw [sub_eq_iff_eq_add] at h
  rw [h]
  abel

end ThreeQuarks

section Channel

variable {R : Type*} [CommRing R]

/-- One channel for the charged strands: `V` has factors `a v, -a v⁻¹` and `W` has `b w, -b w⁻¹`.
If they are equal then `v² = w²`. -/
theorem one_channel {a a' b v v' w w' : R} (ha : a * a' = 1) (hv : v * v' = 1) (hw : w * w' = 1)
    (h₁ : a * v = b * w) (h₂ : a * v' = b * w') : v ^ 2 = w ^ 2 := by
  have h : a * v ^ 2 = a * w ^ 2 := by
    linear_combination (v * w * w') * h₁ - (v * w ^ 2) * h₂ + (a * w ^ 2) * hv
      - (a * v ^ 2) * hw
  linear_combination a' * h - (v ^ 2 - w ^ 2) * ha

/-- Without a charge line the two volume forms and one channel force `q = 1`. -/
theorem charge_line_needed {r q : R} (hV : r ^ 2 * q = 1) (hW : r ^ 3 * q = 1) : q = 1 := by
  have hr : r = 1 := by linear_combination hW - r * hV
  rw [hr] at hV
  linear_combination hV

/-- With charge 3 on `V` and 2 on `W`, `l` the factor of one crossing of unit charges, one channel
gives `l ^ 30 = q`. In terms of one full turn `l ^ 2` this is the fifteenth power. -/
theorem charge_line_fixes {l l' r s q : R} (hl : l * l' = 1)
    (hV : r ^ 2 * q = 1) (hW : s ^ 3 * q = 1)
    (h : l ^ 9 * r = l ^ 4 * s) : l ^ 30 = q := by
  have hl4 : l ^ 4 * l' ^ 4 = 1 := by rw [← mul_pow, hl, one_pow]
  have h5 : l ^ 5 * r = s := by
    linear_combination l' ^ 4 * h - (l ^ 5 * r - s) * hl4
  have h6 : l ^ 30 * r ^ 6 = s ^ 6 := by rw [← h5]; ring
  have hr6 : r ^ 6 * q ^ 3 = 1 := by
    calc r ^ 6 * q ^ 3 = (r ^ 2 * q) ^ 3 := by ring
      _ = 1 := by rw [hV, one_pow]
  have hs6 : s ^ 6 * q ^ 2 = 1 := by
    calc s ^ 6 * q ^ 2 = (s ^ 3 * q) ^ 2 := by ring
      _ = 1 := by rw [hW, one_pow]
  linear_combination q ^ 3 * h6 - l ^ 30 * hr6 + q * hs6

end Channel

section Tiles

variable {G : Type*} [CommGroup G]

/-- Tiles: two directions for `V`, two for `W`, and a central scalar. -/
structure Tile (G : Type*) where
  a : ℤ
  b : ℤ
  c : ℤ
  d : ℤ
  z : G

/-- Composition of tiles. Reordering `V` tiles costs powers of `v`, reordering `W` tiles powers of `w`. -/
def Tile.comp (v w : G) (x y : Tile G) : Tile G :=
  ⟨x.a + y.a, x.b + y.b, x.c + y.c, x.d + y.d, x.z * y.z * v ^ (x.a * y.b) * w ^ (x.c * y.d)⟩

/-- The surface law holds for every pair of units `v, w`. -/
theorem tiles_assoc (v w : G) (x y z : Tile G) :
    (x.comp v w y).comp v w z = x.comp v w (y.comp v w z) := by
  simp only [Tile.comp, Tile.mk.injEq, add_mul, mul_add, zpow_add, add_assoc, true_and]
  simp only [mul_assoc, mul_comm, mul_left_comm]

/-- Two `V` tiles exchanged: the scalar is `v`. -/
theorem tiles_V (v w : G) :
    ((⟨1, 0, 0, 0, 1⟩ : Tile G).comp v w ⟨0, 1, 0, 0, 1⟩).z
      = v * ((⟨0, 1, 0, 0, 1⟩ : Tile G).comp v w ⟨1, 0, 0, 0, 1⟩).z := by
  simp [Tile.comp]

/-- Two `W` tiles exchanged: the scalar is `w`. -/
theorem tiles_W (v w : G) :
    ((⟨0, 0, 1, 0, 1⟩ : Tile G).comp v w ⟨0, 0, 0, 1, 1⟩).z
      = w * ((⟨0, 0, 0, 1, 1⟩ : Tile G).comp v w ⟨0, 0, 1, 0, 1⟩).z := by
  simp [Tile.comp]

end Tiles

end BraidKnotOctonion.SharedQ
