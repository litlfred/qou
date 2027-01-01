import QOU.Transcendental.Nuclear.FccLatticeGreen

/-!
# The Poisson equation of the face-centred cubic Green function

Part of `QOU.Transcendental.Nuclear.FccPairEnergy`. Beans qou-jzsq and qou-nkm8.

Archimedean step: T3 poisson
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccPairEnergy

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice QOU.Nuclear.FccOctahedralMoves

/-- The random-walk normalised Green function of the face-centred cubic lattice. -/
noncomputable def fccG (v : Fin 3 → ℤ) : ℝ :=
  12 * LatticeGreen.green fccNearestNeighbors (fun _ => 1) v

/-- The Poisson equation at every site. -/
theorem poisson (v : Fin 3 → ℤ) :
    12 * fccG v - ∑ e ∈ fccNearestNeighbors, fccG (v + e) = if v = 0 then 12 else 0 := by
  have h := LatticeGreen.green_poisson (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
    (fun _ _ => zero_le_one) fccFrame_linearIndependent (fun i => ⟨fccFrame_mem i, one_pos⟩)
    (fun e he => ⟨fcc_neg e he, rfl⟩) v
  simp only [one_mul, Finset.sum_sub_distrib, Finset.sum_const, fccNearestNeighbors_card,
    nsmul_eq_mul] at h
  simp only [fccG, ← Finset.mul_sum]
  push_cast at h
  split_ifs at h ⊢ <;> linarith

end QOU.Transcendental.Nuclear.FccPairEnergy
