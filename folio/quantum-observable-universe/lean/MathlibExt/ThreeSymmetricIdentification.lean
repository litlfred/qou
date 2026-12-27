import MathlibExt.ThreeSymmetricModelFlag
import MathlibExt.ThreeSymmetricModelTwistor

/-!
# The Lie algebras of the homogeneous nearly Kähler spaces of dimension 6

A homogeneous nearly Kähler structure of dimension 6 that is not Kähler, on the level of Lie
algebras, with an isotropy algebra `𝔥` of dimension at least two, is one of four spaces up to an
isomorphism and a scale (`flag`,
`triple`, `twistor`, `sphere` and `lieAlgebra` for an `IsNearlyKahlerPair`):

| `dim 𝔥` | `𝔤` | space |
|---|---|---|
| 2 | `𝔰𝔲(3)` | the flags in `ℂ³` |
| 3 | `𝔰𝔬(3) × 𝔰𝔬(3) × 𝔰𝔬(3)` | `S³ × S³` |
| 4 | `𝔰𝔭(2)` | `ℂP³` |
| 8 | the compact form of `G₂` | `S⁶` |

In dimension 0 and 1 the space is locally `S³ × S³` with its standard structure. So
`IsNearlyKahlerPair.classification` and this file give the list in Butruille's Theorem 1 on the
level of Lie algebras. Each of the four spaces comes from an automorphism of order 3.

The passage from a homogeneous space to its Lie algebra, and back, is not part of this file.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, Lemma 5.1 and Theorem 1.
-/

namespace MathlibExt.ThreeSymmetric

open Module So3

variable {L L' M M' : Type*} [LieRing L] [LieAlgebra ℝ L] [LieRing L'] [LieAlgebra ℝ L']
  [AddCommGroup M] [Module ℝ M] [AddCommGroup M'] [Module ℝ M']

/-- Two pairs are isomorphic up to scale: an isomorphism `φ` of the Lie algebras that respects the
isotropy algebras and induces a complex linear homothety `U` of the tangent spaces. -/
def IsHomothetic (g : LinearMap.BilinForm ℝ M) (J : End ℝ M) (π : L →ₗ[ℝ] M)
    (g' : LinearMap.BilinForm ℝ M') (J' : End ℝ M') (π' : L' →ₗ[ℝ] M') : Prop :=
  ∃ (φ : L ≃ₗ⁅ℝ⁆ L') (U : M ≃ₗ[ℝ] M') (m : ℝ), 0 < m ∧ (∀ a, π' (φ a) = U (π a)) ∧
    (∀ x, U (J x) = J' (U x)) ∧ ∀ x y, g' (U x) (U y) = m * g x y

variable {g : LinearMap.BilinForm ℝ M} {J : End ℝ M} {Λ : M →ₗ[ℝ] End ℝ M} {ι : M →ₗ[ℝ] L}
  {π : L →ₗ[ℝ] M} [Invertible (3 : ℝ)] [Invertible (2 : ℝ)]

omit [Invertible (3 : ℝ)] [Invertible (2 : ℝ)] in
/-- `IsNearlyKahlerPair.unique` for a pair whose isotropy algebra has the dimension `d`. -/
theorem IsNearlyKahlerPair.homothetic {g' : LinearMap.BilinForm ℝ M'} {J' : End ℝ M'}
    {Λ' : M' →ₗ[ℝ] End ℝ M'} {ι' : M' →ₗ[ℝ] L'} {π' : L' →ₗ[ℝ] M'}
    (h : IsNearlyKahlerPair g J Λ ι π) (h' : IsNearlyKahlerPair g' J' Λ' ι' π')
    (h6 : finrank ℝ M = 6) (h6' : finrank ℝ M' = 6) {d : ℕ} (hd : 1 < d)
    (h1 : finrank ℝ (LinearMap.ker π) = d) (h2 : finrank ℝ (LinearMap.ker π') = d) :
    IsHomothetic g J π g' J' π' :=
  h.unique h' h6 h6' (h1 ▸ hd) (h1.trans h2.symm)

section four

variable (h : IsNearlyKahlerPair g J Λ ι π) (h6 : finrank ℝ M = 6) {s : ℝ} (hs : s * s = 3)
  {ω : ℂ} (hω : ω * ω + ω + 1 = 0) (hstar : star ω = ω * ω)
include h h6 hs

/-- **Isotropy of dimension 2: the flags in `ℂ³`.** Here `ω` is a primitive cube root of unity, and
`s` is a square root of three. -/
theorem IsNearlyKahlerPair.flag (hd : finrank ℝ (LinearMap.ker π) = 2) : IsHomothetic g J π
    (FlagModel.form.restrict (compl (FlagModel.shift hω hstar)))
    (s⁻¹ • twice (shiftCompl (FlagModel.shift_cube hω hstar)))
    (proj (FlagModel.shift_cube hω hstar)) :=
  h.homothetic (FlagModel.pair hω hstar hs).1 h6 (FlagModel.pair hω hstar hs).2.2 (by omega) hd
    (FlagModel.pair hω hstar hs).2.1

/-- **Isotropy of dimension 3: the space `S³ × S³`** with the structure of Ledger and Obata. -/
theorem IsNearlyKahlerPair.triple (hd : finrank ℝ (LinearMap.ker π) = 3) : IsHomothetic g J π
    ((sumForm (dot ℝ)).restrict (compl (cyclic ℝ (So3 ℝ))))
    (s⁻¹ • twice (shiftCompl (cyclic_cube ℝ))) (proj (cyclic_cube (𝔤 := So3 ℝ) ℝ)) :=
  h.homothetic (pair_triple hs).1 h6 (pair_triple hs).2.2 (by omega) hd (pair_triple hs).2.1

/-- **Isotropy of dimension 4: the complex projective space `ℂP³`.** -/
theorem IsNearlyKahlerPair.twistor (hd : finrank ℝ (LinearMap.ker π) = 4) : IsHomothetic g J π
    (TwistorModel.form.restrict (compl (TwistorModel.shift hs)))
    (s⁻¹ • twice (shiftCompl (TwistorModel.shift_cube hs))) (proj (TwistorModel.shift_cube hs)) :=
  h.homothetic (TwistorModel.pair hs).1 h6 (TwistorModel.pair hs).2.2 (by omega) hd
    (TwistorModel.pair hs).2.1

/-- **Isotropy of dimension 8: the six-sphere.** -/
theorem IsNearlyKahlerPair.sphere (hd : finrank ℝ (LinearMap.ker π) = 8) : IsHomothetic g J π
    (tangentForm hω hstar) (s⁻¹ • twice (shiftCompl (G2.shift_cube hω hstar)))
    (proj (G2.shift_cube (R := ℝ) hω hstar)) :=
  h.homothetic (pair_g2 hω hstar hs) h6 (finrank_shift hω hstar).2 (by omega) hd
    (finrank_shift hω hstar).1

end four

omit [Invertible (3 : ℝ)] [Invertible (2 : ℝ)] in
/-- **The Lie algebras.** The isotropy algebra has dimension at most one, and then the space is
locally `S³ × S³`, or `𝔤` is one of `𝔰𝔲(3)`, `𝔰𝔬(3) × 𝔰𝔬(3) × 𝔰𝔬(3)`, `𝔰𝔭(2)` and the compact form
of `G₂`. -/
theorem IsNearlyKahlerPair.lieAlgebra [FiniteDimensional ℝ L] (h : IsNearlyKahlerPair g J Λ ι π)
    (h6 : finrank ℝ M = 6) :
    finrank ℝ (LinearMap.ker π) ≤ 1 ∨
    (finrank ℝ (LinearMap.ker π) = 2 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ FlagModel.Su3)) ∨
    (finrank ℝ (LinearMap.ker π) = 3 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ Triple (So3 ℝ))) ∨
    (finrank ℝ (LinearMap.ker π) = 4 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ TwistorModel.Sp2)) ∨
    (finrank ℝ (LinearMap.ker π) = 8 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ G2 ℝ ℂ)) := by
  obtain ⟨s, hs⟩ := exists_sq_eq_three
  obtain ⟨ω, hω, hstar⟩ := exists_cube_root_complex
  have : Invertible (3 : ℝ) := invertibleOfNonzero three_ne_zero
  have : Invertible (2 : ℝ) := invertibleOfNonzero two_ne_zero
  rcases h.classification h6 ((pow_two s).trans hs) with hd | hd | hd | hd | hd
  · exact Or.inl hd.1
  · obtain ⟨φ, -⟩ := h.flag h6 hs hω hstar hd
    exact Or.inr (Or.inl ⟨hd, ⟨φ⟩⟩)
  · obtain ⟨φ, -⟩ := h.triple h6 hs hd
    exact Or.inr (Or.inr (Or.inl ⟨hd, ⟨φ⟩⟩))
  · obtain ⟨φ, -⟩ := h.twistor h6 hs hd
    exact Or.inr (Or.inr (Or.inr (Or.inl ⟨hd, ⟨φ⟩⟩)))
  · obtain ⟨φ, -⟩ := h.sphere h6 hs hω hstar hd
    exact Or.inr (Or.inr (Or.inr (Or.inr ⟨hd, ⟨φ⟩⟩)))

end MathlibExt.ThreeSymmetric
