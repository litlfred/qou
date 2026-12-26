import QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

/-!
# The FCC discrete Poisson Coulomb reading of the ³He–³H split (Conditional)

PR #10883, reworked as Conditional (owner card 2026-12-07, "Rework it as Conditional").
Audit `docs/audits/2026-12-07-fcc-discrete-poisson-coulomb-conditional.md`.

**The lattice facts are not conjectures.** `FccLatticeGreen` (in
`QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice`) carries the Watson normalisation, the octahedral
symmetry on the twelve nearest neighbours and the discrete Poisson equation at the origin of the
FCC lattice Green function (Watson 1939; Inoue 1974; Mano 1974; Joyce 1998). In the random-walk
normalisation `G_avg = 12 · G_comb`, the Poisson equation reads `G_avg(0) − G_avg(1,1,0) = 1`.

**The conjecture.** `FccDiscretePoissonCoulombClass` (no instance) says the ³He–³H Coulomb
difference is one nearest-neighbour pair charge on the FCC grid, measured by the lattice Green
function with no smearing factor: `e_3he = scale · G_avg(1,1,0)`. The `scale` is a free symbol here
(in the probe it is `(2π/3) · α ħc / a` with coordinate unit `a = 3 λ̄_π / (2√2)`, the unit at which
the nearest neighbour lies at `(3/2) λ̄_π`; `QOU.Nuclear.LatticeStepLength.step_of_spacing`); no number enters a proof.

Results (all over any commutative ring, sorry-free):

* `e3he_eq_scale_mul_origin_sub_one`: under the class, `e_3he = scale · (G_avg(0) − 1)`; the
  nearest-neighbour value is eliminated by the Poisson equation, leaving the origin value
  (Watson's constant) as the only lattice input.
* `watson_blob_vs_poisson`: if the Watson–FCC Thomson-blob class and this class hold on the same
  Green function, the two predictions differ only by their scales:
  `3 · scale · e_W = scale_W · q⁻² · e_P`. The two readings are one lattice fact at two lengths.
* `fccDiscretePoissonCoulomb_trivialModel`: a non-degenerate rational model (consistency).

Not claimed: that the Coulomb energy of a nucleus is a lattice Green function sum, or that the
nearest-neighbour spacing is `(3/2) λ̄_π`. Both are the conjecture.
-/

namespace QOU.Nuclear.FccDiscretePoissonCoulomb

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

/-- **Conjecture class (no instance): FCC discrete Poisson Coulomb.** The ³He–³H Coulomb difference
`e_3he` is the energy of one nearest-neighbour proton pair, measured by the random-walk normalised
FCC lattice Green function `12 · G_comb` at `(1,1,0)`, times a length scale `scale`. Item one
(the lattice facts) is `FccLatticeGreen`; only `poisson_3he_nn_pair` is conjectural. -/
class FccDiscretePoissonCoulombClass {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R) (scale e_3he : R) : Prop
    extends FccLatticeGreen G_comb I_fcc where
  poisson_3he_nn_pair : e_3he = scale * (12 * G_comb ![1, 1, 0])

/-- **Under the class, only the origin value of the Green function enters.** With
`G_avg = 12 · G_comb`, `e_3he = scale · (G_avg(0) − 1)`. -/
theorem e3he_eq_scale_mul_origin_sub_one {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R) (scale e_3he : R)
    [H : FccDiscretePoissonCoulombClass G_comb I_fcc scale e_3he] :
    e_3he = scale * (12 * G_comb 0 - 1) := by
  have hwc := watson_cserti_harmonic_nn_identity G_comb I_fcc
    H.fcc_oh_nn_symm H.fcc_origin_poisson H.watson_comb_four_norm
  rw [H.poisson_3he_nn_pair]
  linear_combination (-scale) * hwc.1

/-- **The Watson-blob and the discrete-Poisson readings share the lattice fact.** On one Green
function, `3 · scale · e_W = scale_W · q⁻² · e_P`: the readings differ only in their scale. -/
theorem watson_blob_vs_poisson {R : Type*} [CommRing R]
    (G_comb I_fcc : (Fin 3 → ℤ) → R) (q_inv_sq scale_W e_W e_dd scale e_P : R)
    [HW : WatsonFccThomsonBlobCoulombClass G_comb I_fcc q_inv_sq scale_W e_W e_dd]
    [HP : FccDiscretePoissonCoulombClass G_comb I_fcc scale e_P] :
    3 * scale * e_W = scale_W * q_inv_sq * e_P := by
  rw [HW.thomson_3he_nn_pair, HP.poisson_3he_nn_pair, HW.watson_comb_four_norm]
  ring

/-- **Consistency witness over `ℚ`.** `G_comb 0 = 5/12`, `G_comb e = 1/3` off the origin,
`scale = 1`, `e_3he = 4 ≠ 0` (the same rational Green function as
`watsonFccThomsonBlobCoulomb_trivialModel`). -/
theorem fccDiscretePoissonCoulomb_trivialModel :
    ∃ (G_comb I_fcc : (Fin 3 → ℤ) → ℚ) (scale e_3he : ℚ),
      e_3he ≠ 0 ∧ FccDiscretePoissonCoulombClass G_comb I_fcc scale e_3he := by
  let G_comb : (Fin 3 → ℤ) → ℚ := fun v => if v = 0 then 5 / 12 else 1 / 3
  let I_fcc : (Fin 3 → ℤ) → ℚ := fun v => 4 * G_comb v
  have h110_ne : (![1, 1, 0] : Fin 3 → ℤ) ≠ 0 := by
    intro h
    have h0 : (![1, 1, 0] : Fin 3 → ℤ) 0 = 0 := by rw [h]; rfl
    norm_num at h0
  have hnn : ∀ e ∈ fccNearestNeighbors, G_comb e = (1 / 3 : ℚ) := by
    intro e he
    have he0 : e ≠ 0 := by
      intro h0
      subst h0
      have hnorm := fccNearestNeighbors_norm_sq_eq_two 0 he
      norm_num at hnorm
    simp [G_comb, he0]
  refine ⟨G_comb, I_fcc, 1, 4, by norm_num, ?_⟩
  refine
    { watson_comb_four_norm := fun _ => rfl
      fcc_oh_nn_symm := ?_
      fcc_origin_poisson := ?_
      poisson_3he_nn_pair := ?_ }
  · intro e he
    rw [hnn e he]
    simp [G_comb, h110_ne]
  · rw [Finset.sum_congr rfl hnn, Finset.sum_const, fccNearestNeighbors_card]
    simp [G_comb]
    norm_num
  · simp [G_comb, h110_ne]
    norm_num

end QOU.Nuclear.FccDiscretePoissonCoulomb
