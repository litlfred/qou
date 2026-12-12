/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.LinearAlgebra.Trace
import QOU.Core.BraidWordIntertwine

set_option autoImplicit false

/-!
# Equal traces of intertwined braid words, basis-free

On a free finite module `M` over a commutative ring `R`, if a unit `p` of `Module.End R M`
intertwines `X, Y` with `X', Y'`, then every braid word has the same trace for both pairs.
No basis, no field, no rank: only `LinearMap.trace` and associativity.
(Matrix-to-End strangler, `skills/local/matrix-to-end.md`, case 2.)
-/

namespace QOU.Core.BraidWordTrace

open QOU.Core.BraidWordIntertwine

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]
  [Module.Free R M] [Module.Finite R M]

theorem trace_wordM_eq {p : Module.End R M} (hp : IsUnit p) {X Y X' Y' : Module.End R M}
    (hX : p * X = X' * p) (hY : p * Y = Y' * p) (w : List Bool) :
    LinearMap.trace R M (wordM X Y w) = LinearMap.trace R M (wordM X' Y' w) := by
  obtain ⟨u, rfl⟩ := hp
  have h := intertwine_wordM hX hY w
  have key : wordM X' Y' w = (u : Module.End R M) * wordM X Y w * ↑u⁻¹ := by
    rw [h, mul_assoc, Units.mul_inv, mul_one]
  rw [key, LinearMap.trace_mul_comm, ← mul_assoc, Units.inv_mul, one_mul]

/-- The same for any monoid `A` acting on `M` through a monoid hom `φ : A →* End R M`
(for instance matrices acting on `ι → R`): only the intertwining is needed in `A`. -/
theorem trace_map_wordM_eq {A : Type*} [Monoid A] (φ : A →* Module.End R M) {p : A}
    (hp : IsUnit p) {X Y X' Y' : A} (hX : p * X = X' * p) (hY : p * Y = Y' * p)
    (w : List Bool) :
    LinearMap.trace R M (φ (wordM X Y w)) = LinearMap.trace R M (φ (wordM X' Y' w)) := by
  have hφ : ∀ (X Y : A) (w : List Bool), φ (wordM X Y w) = wordM (φ X) (φ Y) w := by
    intro X Y w; induction w with
    | nil => simp [wordM]
    | cons b w ih => cases b <;> simp [wordM, ih]
  rw [hφ, hφ]
  exact trace_wordM_eq (hp.map φ) (by rw [← map_mul, ← map_mul, hX])
    (by rw [← map_mul, ← map_mul, hY]) w

end QOU.Core.BraidWordTrace
