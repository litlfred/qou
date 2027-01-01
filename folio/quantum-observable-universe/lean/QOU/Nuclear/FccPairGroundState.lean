import QOU.Nuclear.FccDiscretePoissonCoulomb

/-!
# One charge pair on the face-centred cubic lattice

Two unit charges at lattice distance `v` repel with the energy `G v`, where `G` solves the
twelve-neighbour Poisson equation with a unit source at the origin.

* `exists_lt_nearest`: a nearest-neighbour pair is never the state of least energy. Among the twelve
  neighbours of the site `e = (1,1,0)` one is the origin, whose value lies above `G e`. Since `G e` is
  the mean over the twelve, another one lies below `G e`. So on the whole lattice the charges move
  apart. A nearest-neighbour pair is a placement that the model chooses.
* `pair_energy_of_triangle`: on three mutually touching sites every pair is a nearest-neighbour pair, so all
  placements of two charges there have the energy `G e`.
* `pair_energies_eq_iff`: the pair energies `s₁ · 4 G e` and `s₂ · 12 G e` agree exactly when
  `s₁ = 3 s₂`. Two readings of one lattice value with different lengths exclude each other.

The statements hold over an ordered commutative ring. Beans qou-jzsq and qou-nkm8.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FccPairGroundState

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice

section Ordered

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **A nearest-neighbour pair is not the pair of least energy.** If `G` is constant on the twelve
neighbours and solves the Poisson equation at the origin and at `(1,1,0)`, some other separated pair of
lattice sites has strictly smaller energy. -/
theorem exists_lt_nearest (G : (Fin 3 → ℤ) → R)
    (h_symm : ∀ e ∈ fccNearestNeighbors, G e = G ![1, 1, 0])
    (h_origin : 12 * G 0 - ∑ e ∈ fccNearestNeighbors, G e = 1)
    (h_nearest : 12 * G ![1, 1, 0] - ∑ e ∈ fccNearestNeighbors, G (![1, 1, 0] + e) = 0) :
    ∃ v ∈ D3FccLattice, v ≠ 0 ∧ G v < G ![1, 1, 0] := by
  by_contra! h
  have h0 := (watson_cserti_harmonic_nn_identity G (fun v => 4 * G v) h_symm h_origin
    fun _ => rfl).1
  have hm : (![-1, -1, 0] : Fin 3 → ℤ) ∈ fccNearestNeighbors := by decide
  have hz : (![1, 1, 0] : Fin 3 → ℤ) + ![-1, -1, 0] = 0 := by decide
  have hle : ∑ _e ∈ fccNearestNeighbors.erase ![-1, -1, 0], G ![1, 1, 0]
      ≤ ∑ e ∈ fccNearestNeighbors.erase ![-1, -1, 0], G (![1, 1, 0] + e) := by
    refine Finset.sum_le_sum fun e he => h _ ?_ ?_
    · exact add_mem (fccNearestNeighbors_subset_d3 _ (by decide))
        (fccNearestNeighbors_subset_d3 _ (Finset.mem_of_mem_erase he))
    · revert e; decide
  rw [← Finset.add_sum_erase _ _ hm, hz] at h_nearest
  rw [Finset.sum_const, Finset.card_erase_of_mem hm, fccNearestNeighbors_card, nsmul_eq_mul] at hle
  rw [show 12 - 1 = 11 from rfl, Nat.cast_ofNat] at hle
  linarith

end Ordered

/-- **On three mutually touching sites every pair is a nearest-neighbour pair.** -/
theorem pair_energy_of_triangle {R : Type*} [CommRing R] (G : (Fin 3 → ℤ) → R)
    (h_symm : ∀ e ∈ fccNearestNeighbors, G e = G ![1, 1, 0]) (x : Fin 3 → Fin 3 → ℤ)
    (hx : ∀ i j, i ≠ j → x i - x j ∈ fccNearestNeighbors) (i j : Fin 3) (hij : i ≠ j) :
    G (x i - x j) = G ![1, 1, 0] :=
  h_symm _ (hx i j hij)

/-- **Two lengths for one lattice value.** The energies `s₁ · (4 g)` and `s₂ · (12 g)` agree if and only
if `s₁ = 3 s₂`, when `4 g` is not a zero divisor. -/
theorem pair_energies_eq_iff {R : Type*} [CommRing R] {g s₁ s₂ : R}
    (hg : IsRightRegular (4 * g)) : s₁ * (4 * g) = s₂ * (12 * g) ↔ s₁ = 3 * s₂ := by
  rw [show s₂ * (12 * g) = 3 * s₂ * (4 * g) by ring]
  exact hg.eq_iff

end QOU.Nuclear.FccPairGroundState
