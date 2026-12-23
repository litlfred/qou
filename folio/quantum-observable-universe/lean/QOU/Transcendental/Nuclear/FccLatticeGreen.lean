import QOU.Transcendental.MathlibExt.LatticeGreen
import QOU.Transcendental.MathlibExt.LatticeGreen.Symmetry
import QOU.Nuclear.FccOctahedralMoves

/-!
# The Green function of the face-centred cubic lattice

`FccLatticeGreen` lists three facts about the FCC lattice Green function: Watson's normalisation, one
value on the twelve nearest neighbours, and the discrete Poisson equation at the origin. This module
proves them for the actual Green function, the Fourier integral `LatticeGreen.green` with the twelve
neighbours as steps of weight `1`. By `LatticeGreen.existsUnique_green` it is the only function on
`ℤ³` that vanishes at infinity and solves the Poisson equation. The conjectures that extend the class
are not touched. Bean qou-pddf.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccLatticeGreen

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice QOU.Nuclear.FccOctahedralMoves

/-- **The FCC lattice facts hold for the actual Green function.** -/
noncomputable instance fccLatticeGreen : FccLatticeGreen
    (LatticeGreen.green fccNearestNeighbors fun _ => 1)
    (fun v => 4 * LatticeGreen.green fccNearestNeighbors (fun _ => 1) v) where
  watson_comb_four_norm _ := rfl
  fcc_oh_nn_symm e he := by
    obtain ⟨h1, h2⟩ := fccMove_spec e he
    conv_lhs => rw [← h1]
    exact LatticeGreen.green_map (fccMove_injective he) (fun e' he' => ⟨h2 e' he', rfl⟩) _
  fcc_origin_poisson := by
    have h := LatticeGreen.green_poisson (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
      (fun _ _ => zero_le_one) fccFrame_linearIndependent (fun i => ⟨fccFrame_mem i, one_pos⟩)
      (fun e he => ⟨fcc_neg e he, rfl⟩) 0
    simpa [Finset.sum_sub_distrib, fccNearestNeighbors_card] using h

end QOU.Transcendental.Nuclear.FccLatticeGreen
