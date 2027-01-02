import QOU.Transcendental.Nuclear.FccPairEnergy.Decay
import QOU.Transcendental.Nuclear.FccPairEnergy.Origin

/-!
# The energy of one charge pair on the face-centred cubic lattice

`fccG` is twelve times the Fourier integral `LatticeGreen.green` with the twelve neighbours as steps:
the random-walk normalised Green function of the face-centred cubic lattice. `fcc_pair_energy` says

* its value at the origin is Watson's constant `9 Γ(1/3)⁶ / (2^{14/3} π⁴)`, and its value on a nearest
  neighbour is that constant minus one;
* `|v| · fccG v → 3/(2π)` at infinity on the lattice, so the energy `(2π/3)(κ/a) · fccG v` of two
  charges at distance `a|v|` is Coulomb's `κ/r` far away;
* every pair of lattice sites has another separated pair of smaller energy, so two free charges on the
  lattice have no ground state. The argument is `FccPairGroundState.exists_lt_of_poisson`, over any
  ordered commutative ring.

No measured value enters. Beans qou-jzsq and qou-nkm8.

Archimedean step: T3 fcc_pair_energy
-/

set_option autoImplicit false

namespace QOU.Transcendental.Nuclear.FccPairEnergy

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice QOU.Nuclear.FccOctahedralMoves
open QOU.Nuclear.FccPairGroundState
open MeasureTheory Filter Topology Real LatticeWalk LatticeWalk.Decay

/-- **One charge pair on the face-centred cubic lattice.** The value of the normalised Green function at
the origin is Watson's constant and its value on a neighbour is one less; it falls off as
`3/(2π|v|)` on the lattice; and every pair has another separated pair with smaller energy. -/
theorem fcc_pair_energy :
    fccG 0 = 9 * Real.Gamma (1 / 3) ^ 6 / ((2 : ℝ) ^ ((14 : ℝ) / 3) * π ^ 4) ∧
    (∀ e ∈ fccNearestNeighbors, fccG e = fccG 0 - 1) ∧
    Tendsto (fun n => √((fccPos n 0 : ℝ) ^ 2 + fccPos n 1 ^ 2 + fccPos n 2 ^ 2) * fccG (fccPos n))
      cofinite (𝓝 (3 / (2 * π))) ∧
    ∀ v ∈ D3FccLattice, ∃ v' ∈ D3FccLattice, v' ≠ 0 ∧ fccG v' < fccG v := by
  have hg := FccLatticeGreen.fccLatticeGreen
  refine ⟨fccG_zero, fun e he => ?_, tendsto_fccG, fun v hv =>
    exists_lt_of_poisson fccG (c := 12) (by norm_num) poisson (fun u hu => ?_) (fun ε hε => ?_) hv⟩
  · have h := (watson_cserti_harmonic_nn_identity _ _ hg.fcc_oh_nn_symm hg.fcc_origin_poisson
      hg.watson_comb_four_norm).1
    simp only [fccG]
    rw [hg.fcc_oh_nn_symm e he]; linarith
  · -- far along every line the Green function is positive
    choose n hn using fun k : ℕ => exists_fccPos (add_nsmul_mem hu k)
    have hinj : Function.Injective n := fun a b hab => by
      have h1 := congrFun ((hn a).symm.trans ((congrArg fccPos hab).trans (hn b))) 0
      simpa using h1
    obtain ⟨k, hk⟩ := (hinj.tendsto_cofinite.eventually
      (tendsto_fccG.eventually_const_lt (show 0 < 3 / (2 * π) by positivity))).exists
    refine ⟨k, ?_⟩
    rw [hn] at hk
    by_contra hc
    exact absurd hk (not_lt.2 (mul_nonpos_of_nonneg_of_nonpos (sqrt_nonneg _) (not_lt.1 hc)))
  · -- it tends to zero
    have h := ((LatticeGreen.tendsto_green (S := fccNearestNeighbors) (w := fun _ => 1) (by simp)
      (fun _ _ => zero_le_one) fccFrame_linearIndependent
      (fun i => ⟨fccFrame_mem i, one_pos⟩)).const_mul 12).comp fccPos_injective.tendsto_cofinite
    rw [mul_zero] at h
    obtain ⟨n, h1, h2⟩ := ((h.eventually_lt_const hε).and
      (eventually_cofinite_ne (0 : Fin 3 → ℤ))).exists
    exact ⟨fccPos n, fccPos_mem n, fun h0 => h2 (fccPos_injective (h0.trans (by decide))), h1⟩

end QOU.Transcendental.Nuclear.FccPairEnergy
