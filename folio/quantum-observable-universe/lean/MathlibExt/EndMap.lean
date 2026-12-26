/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import MathlibExt.EndEntries
import Mathlib.LinearAlgebra.Matrix.ToLin
import Mathlib.LinearAlgebra.Determinant

set_option autoImplicit false

/-!
# Endomorphisms of `Rⁿ` along a ring homomorphism

A homomorphism `φ : R → R'` of commutative rings gives a ring homomorphism from the endomorphisms of `Rⁿ` to those of `R'ⁿ`
(`mapEnd`). It commutes with the determinant, and reflects invertibility when `φ` does (`isUnit_of_mapEnd`).
-/

namespace Module.End

variable {R R' R'' : Type*} [CommRing R] [CommRing R'] [CommRing R''] {n : ℕ}

/-- The endomorphism of `R'ⁿ` with the images under `φ : R → R'` of the entries of an endomorphism of `Rⁿ`. -/
def mapEnd (φ : R →+* R') : Module.End R (Fin n → R) →+* Module.End R' (Fin n → R') where
  toFun M := ofEntries fun i j => φ (entry M i j)
  map_one' := ext_entry fun i j => by
    rw [entry_ofEntries]; change φ ((Pi.single j 1 : Fin n → R) i) = (Pi.single j 1 : Fin n → R') i
    by_cases h : i = j
    · subst h; simp
    · simp [h]
  map_mul' M N := ext_entry fun i j => by simp only [entry_ofEntries, entry_mul, map_sum, map_mul]
  map_zero' := ext_entry fun i j => by rw [entry_ofEntries]; exact map_zero φ
  map_add' M N := LinearMap.ext fun v => funext fun i => by
    change ∑ j, φ (entry M i j + entry N i j) * v j = ∑ j, φ (entry M i j) * v j + ∑ j, φ (entry N i j) * v j
    rw [← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun j _ => by rw [map_add, add_mul]

theorem entry_mapEnd (φ : R →+* R') (M : Module.End R (Fin n → R)) (i j : Fin n) : entry (mapEnd φ M) i j = φ (entry M i j) := entry_ofEntries _ i j

theorem mapEnd_mapEnd (ψ : R' →+* R'') (φ : R →+* R') (M : Module.End R (Fin n → R)) : mapEnd ψ (mapEnd φ M) = mapEnd (ψ.comp φ) M :=
  ext_entry fun i j => by simp only [entry_mapEnd, RingHom.comp_apply]

theorem mapEnd_congr {φ ψ : R →+* R'} (h : ∀ a, φ a = ψ a) (M : Module.End R (Fin n → R)) : mapEnd φ M = mapEnd ψ M :=
  ext_entry fun i j => by simp only [entry_mapEnd, h]

theorem mapEnd_id (M : Module.End R (Fin n → R)) : mapEnd (RingHom.id R) M = M := ext_entry fun i j => by rw [entry_mapEnd]; rfl

theorem det_mapEnd (φ : R →+* R') (M : Module.End R (Fin n → R)) : LinearMap.det (mapEnd φ M) = φ (LinearMap.det M) := by
  rw [← LinearMap.det_toMatrix', ← LinearMap.det_toMatrix', RingHom.map_det]
  congr 1
  ext i j
  exact entry_mapEnd φ M i j

/-- If `φ` reflects units, so does the map on endomorphisms. -/
theorem isUnit_of_mapEnd {φ : R →+* R'} (h : ∀ a, IsUnit (φ a) → IsUnit a) {M : Module.End R (Fin n → R)} (hM : IsUnit (mapEnd φ M)) : IsUnit M :=
  (LinearMap.isUnit_iff_isUnit_det M).2 (h _ (by rw [← det_mapEnd]; exact (LinearMap.isUnit_iff_isUnit_det _).1 hM))

end Module.End
