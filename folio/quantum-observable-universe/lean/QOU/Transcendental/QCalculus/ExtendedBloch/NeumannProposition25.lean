import QOU.Transcendental.QCalculus.ExtendedBloch.RogersTransfer

/-!
# The extended pre-Bloch group and Neumann's Proposition 2.5: `neumann_proposition_2_5`

The files of this folder form a chain, with one analytic statement in each file.

-- Ref: [neumann2004] library/0307092v2/0307092v2.pdf, §2
-/

namespace ExtendedBloch

open Complex QOU.MathlibExt Filter Topology

/-- **The Rogers dilogarithm on the extended pre-Bloch group.** -/
noncomputable def PreBloch.rogers : PreBloch →+ CModPiSq :=
  QuotientAddGroup.lift _ (FreeAbelianGroup.lift Cover.rogers) <| by
    refine (AddSubgroup.closure_le _).mpr ?_
    rintro g (⟨X, hX, rfl⟩ | ⟨w, p, q, p', q', rfl⟩)
    · change FreeAbelianGroup.lift Cover.rogers _ = 0
      rw [map_sum]
      simp only [map_zsmul, FreeAbelianGroup.lift_apply_of]
      exact altRogers_of_mem hX
    · change FreeAbelianGroup.lift Cover.rogers _ = 0
      simp only [map_sub, map_add, FreeAbelianGroup.lift_apply_of]
      rw [rogers_transfer, sub_self]

/-- **Neumann, Proposition 2.5.** The formula
`R(z; p, q) = R(z) + πi/2 (p log(1−z) + q log z) − π²/6` gives a well-defined map
`R : Ĉ → ℂ/π²ℤ`. The relations that define `P̂(ℂ)` are functional equations for `R` modulo
`π²`: the lifted five-term relation and the transfer relation. The lifted five-term relation is
the most general lift of the five-term relation with this property. So `R` gives a homomorphism
`P̂(ℂ) → ℂ/π²ℤ`.

Cited result: 0307092v2#proposition:2.5 -/
theorem neumann_proposition_2_5 :
    ∃ R : Cover → CModPiSq,
      (∀ w p q, R (Cover.mk w p q) = cls (rogersP w
        + Real.pi * I / 2 * (p * w.log1z + q * w.logz) - (Real.pi : ℂ) ^ 2 / 6)) ∧
      (∀ X ∈ FThat, ∑ i : Fin 5, (-1 : ℤ) ^ (i : ℕ) • R (X i) = 0) ∧
      (∀ w p q p' q', R (Cover.mk w p q) + R (Cover.mk w p' q')
        = R (Cover.mk w p q') + R (Cover.mk w p' q)) ∧
      (∀ p q : Fin 5 → ℤ, (∀ x y X, FTplus x y → IsPoint x y p q X →
        ∑ i : Fin 5, (-1 : ℤ) ^ (i : ℕ) • R (X i) = 0) ↔ InV p q) ∧
      ∃ φ : PreBloch →+ CModPiSq, ∀ c, φ (PreBloch.of c) = R c := by
  refine ⟨Cover.rogers, fun _ _ _ => rfl, fun X hX => altRogers_of_mem hX, rogers_transfer,
    fun p q => ⟨fun h => inV_of_altSum fun x y hxy => ?_, fun hv x y X hxy hX => ?_⟩,
    PreBloch.rogers, fun c => FreeAbelianGroup.lift_apply_of _ _⟩
  · let w : Fin 5 → SplitPlane := fun i =>
      principal (five x y i) (five_ne hxy.1 i).1 (five_ne hxy.1 i).2
    have hp : IsPoint x y p q fun i => Cover.mk (w i) (p i) (q i) := fun i => ⟨w i, rfl, rfl⟩
    rw [← dev_of_isPoint hxy hp, ← altRogers_eq]
    exact h x y _ hxy hp
  · change altRogers X = 0
    rw [altRogers_eq, dev_of_isPoint hxy hX, altSum_shift_of_inV hxy hv]

end ExtendedBloch
