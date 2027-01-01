import QOU.Nuclear.FccDiscretePoissonCoulomb
import MathlibContrib.Order.LatticeWalkFrame

/-!
# One charge pair on the face-centred cubic lattice

Two unit charges at lattice distance `v` repel with the energy `G v`, where `G` solves the
twelve-neighbour Poisson equation with a unit source at the origin.

* `exists_lt_nearest`: a nearest-neighbour pair is never the state of least energy. Among the twelve
  neighbours of the site `e = (1,1,0)` one is the origin, whose value lies above `G e`. Since `G e` is
  the mean over the twelve, another one lies below `G e`. So on the whole lattice the charges move
  apart. A nearest-neighbour pair is a placement that the model chooses.
* `exists_lt_of_poisson`: no pair at all is of least energy, if `G` is positive far out along lines and
  becomes small.
* `pair_energy_of_triangle`: on three mutually touching sites every pair is a nearest-neighbour pair, so all
  placements of two charges there have the energy `G e`.
* `pair_energies_eq_iff`: the pair energies `s₁ · 4 G e` and `s₂ · 12 G e` agree exactly when
  `s₁ = 3 s₂`. Two readings of one lattice value with different lengths exclude each other.

The statements hold over an ordered commutative ring. Beans qou-jzsq and qou-nkm8.
-/

set_option autoImplicit false

namespace QOU.Nuclear.FccPairGroundState

open QOU.Nuclear.KashiwaraCrystalAndA3D3RootLattice LatticeWalk.Decay

theorem fccPos_injective : Function.Injective fccPos := fun m n h => by
  have h0 := congrFun h 0
  have h1 := congrFun h 1
  have h2 := congrFun h 2
  simp [fccPos] at h0 h1 h2
  ext i; fin_cases i <;> simp <;> omega

theorem exists_fccPos {v : Fin 3 → ℤ} (hv : v ∈ D3FccLattice) : ∃ n, fccPos n = v := by
  obtain ⟨k, hk⟩ : (2 : ℤ) ∣ v 0 + v 1 + v 2 := hv
  refine ⟨![k - v 0, k - v 1, k - v 2], ?_⟩
  ext i; fin_cases i <;> simp [fccPos] <;> omega

theorem fccPos_mem (n : Fin 3 → ℤ) : fccPos n ∈ D3FccLattice := by
  change (2 : ℤ) ∣ _
  exact ⟨n 0 + n 1 + n 2, by simp [fccPos]; ring⟩

theorem add_nsmul_mem {v : Fin 3 → ℤ} (hv : v ∈ D3FccLattice) (k : ℕ) :
    v + k • ![1, 1, 0] ∈ D3FccLattice :=
  add_mem hv (nsmul_mem (fccNearestNeighbors_subset_d3 _ (by decide)) k)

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

/-- **Two free charges on the lattice have no ground state.** Let `G` solve the Poisson equation with a
positive source `c` at the origin, be positive somewhere along every line in the direction `(1,1,0)`, and
take values below every positive bound away from the origin. Then every pair has another separated pair
with strictly smaller energy. -/
theorem exists_lt_of_poisson (G : (Fin 3 → ℤ) → R) {c : R} (hc : 0 < c)
    (h_poisson : ∀ v, 12 * G v - ∑ e ∈ fccNearestNeighbors, G (v + e) = if v = 0 then c else 0)
    (h_pos : ∀ v ∈ D3FccLattice, ∃ k : ℕ, 0 < G (v + k • ![1, 1, 0]))
    (h_small : ∀ ε : R, 0 < ε → ∃ v ∈ D3FccLattice, v ≠ 0 ∧ G v < ε)
    {v : Fin 3 → ℤ} (hv : v ∈ D3FccLattice) :
    ∃ v' ∈ D3FccLattice, v' ≠ 0 ∧ G v' < G v := by
  by_contra! h
  have hnn : ∀ e ∈ fccNearestNeighbors, e ∈ D3FccLattice := fccNearestNeighbors_subset_d3
  -- the origin is not lower than `v`, so `v` is a minimum over the whole lattice
  have hmin : ∀ u ∈ D3FccLattice, G v ≤ G u := by
    intro u hu
    rcases eq_or_ne u 0 with rfl | h0
    · have hp := h_poisson 0
      have hs : ∑ _e ∈ fccNearestNeighbors, G v ≤ ∑ e ∈ fccNearestNeighbors, G (0 + e) :=
        Finset.sum_le_sum fun e he => by
          rw [zero_add]; exact h e (hnn e he) (by revert e; decide)
      rw [Finset.sum_const, fccNearestNeighbors_card, nsmul_eq_mul] at hs
      rw [ite_eq_left rfl] at hp
      push_cast at hs; linarith
    · exact h u hu h0
  -- the minimum spreads along a line of neighbours
  have hline (k : ℕ) : G (v + k • ![1, 1, 0]) = G v := by
    induction k with
    | zero => simp
    | succ k ih =>
      have hu := add_nsmul_mem hv k
      have he := ih
      set u := v + k • ![1, 1, 0]
      have hp := h_poisson u
      have hm : (![1, 1, 0] : Fin 3 → ℤ) ∈ fccNearestNeighbors := by decide
      have hs : ∑ _e ∈ fccNearestNeighbors.erase ![1, 1, 0], G v
          ≤ ∑ e ∈ fccNearestNeighbors.erase ![1, 1, 0], G (u + e) :=
        Finset.sum_le_sum fun e he => hmin _ (add_mem hu (hnn e (Finset.mem_of_mem_erase he)))
      rw [Finset.sum_const, Finset.card_erase_of_mem hm, fccNearestNeighbors_card,
        show 12 - 1 = 11 from rfl, nsmul_eq_mul, Nat.cast_ofNat] at hs
      rw [← Finset.add_sum_erase _ _ hm, he] at hp
      have h1 : 0 ≤ (if u = 0 then c else 0) := by split_ifs <;> simp [hc.le]
      have h2 := hmin _ (add_mem hu (hnn _ hm))
      have h3 : v + (k + 1) • ![1, 1, 0] = u + ![1, 1, 0] := by rw [succ_nsmul, ← add_assoc]
      rw [h3]
      exact le_antisymm (by linarith) h2
  obtain ⟨k, hk⟩ := h_pos v hv
  rw [hline k] at hk
  obtain ⟨u, hu, h0, hlt⟩ := h_small _ hk
  exact absurd hlt (not_lt.2 (h u hu h0))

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
