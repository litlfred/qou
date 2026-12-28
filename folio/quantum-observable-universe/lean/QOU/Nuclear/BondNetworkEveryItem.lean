import QOU.Nuclear.BondNetworkTrace

/-!
# The trace of a bond network: every item in one theorem

`bond_network_every_item` states together, for nucleons `V` with three strands each, bonds `E` and
free strands `F`: the trace as a sum over maps to the vertices of the octahedron, its value without
bonds, the lower bound over an ordered ring for `|t| ≤ 1`, and the network of four nucleons with a
bond between any two, whose trace is negative for one `t > 1`.
-/

namespace QOU.Nuclear.BondNetwork

open Finset

/-- **The trace of a bond network.** -/
theorem bond_network_every_item :
    (∀ {R : Type*} [CommRing R] [IsDomain R] [CharZero R] (t : R) {V E F : Type} [Fintype V]
      [DecidableEq V] [Fintype E] [DecidableEq E] [Fintype F] [DecidableEq F]
      (φ : (E × Bool) ⊕ F ≃ V × Fin 3),
      2 ^ Fintype.card E * ZT t φ = 4 ^ Fintype.card V *
        ∑ x : V → Oct, ∏ e : E, (1 - t * (dot (x (endA φ e)) (x (endB φ e)) : R)) ∧
      (Fintype.card E = 0 → ZT t φ = 24 ^ Fintype.card V)) ∧
    (∀ {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] (t : R), |t| ≤ 1 →
      ∀ {V E F : Type} [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] [Fintype F]
        [DecidableEq F] (φ : (E × Bool) ⊕ F ≃ V × Fin 3), (∀ e, endA φ e ≠ endB φ e) →
        2 ^ (Fintype.card E / 3) * 24 ^ Fintype.card V
          ≤ 3 ^ (Fintype.card E / 3) * (2 ^ Fintype.card E * ZT t φ) ∧
        2 * Fintype.card E ≤ 3 * Fintype.card V) ∧
    (∀ {R : Type*} [CommRing R] (t : R),
      ∑ x : Fin 4 → Oct, ∏ e : Fin 6, (1 - t * (dot (x (![0, 0, 0, 1, 1, 2] e))
        (x (![1, 2, 3, 2, 3, 3] e)) : R)) = 144 * (9 - 4 * t ^ 3 + t ^ 4)) ∧
    ((∀ e, endA tetraWire e = ![0, 0, 0, 1, 1, 2] e ∧ endB tetraWire e = ![1, 2, 3, 2, 3, 3] e) ∧
      ZT (39 / 25 : ℚ) tetraWire < 0) := by
  refine ⟨fun t V E F _ _ _ _ _ _ φ => ⟨traceT_eq' t φ, fun h => ?_⟩,
    fun t ht V E F _ _ _ _ _ _ φ hl => ⟨traceT_lower ht φ hl, two_mul_bonds_le φ⟩,
    fun t => N_tetra t, fun e => ?_, tetra_trace_neg⟩
  · haveI := Fintype.card_eq_zero_iff.1 h
    exact traceT_free t φ
  · fin_cases e <;> exact ⟨rfl, rfl⟩

end QOU.Nuclear.BondNetwork
