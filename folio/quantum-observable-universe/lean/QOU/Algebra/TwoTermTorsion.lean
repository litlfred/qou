import QOU.Algebra.BlockDetProd

/-!
# Torsion of a two-generator one-relator presentation complex (Wada–Kitano)

Let `M` be a free module of finite rank `n` over a commutative ring `R` (the twisted
coefficients `R^n` of a representation `Φ`). A presentation `⟨x, z | r⟩` with Fox
derivatives `A = Φ(∂r/∂x)`, `B = Φ(∂r/∂z)` gives the twisted chain complex of its
presentation 2-complex, written here with operators acting on the left:

  `0 → M --d₁--> M × M --d₂--> M → 0`,  `d₁ m = ((X − 1) m, (Z − 1) m)`,  `d₂ (u, v) = A u + B v`,

with `X = Φ(x)`, `Z = Φ(z)`. That `d₂ ∘ d₁ = 0` is the Fox fundamental formula
`A (X − 1) + B (Z − 1) = Φ(r) − 1 = 0`.

**Torsion.** Milnor's torsion of a based acyclic complex compares the basis of the
middle term with the image of the basis of `M` under `d₁` followed by a lift, through `d₂`,
of the basis of the last term. A lift is a section `S = (S₁, S₂)` of `d₂`
(`A S₁ + B S₂ = 1`), and the torsion is the determinant of `(a, b) ↦ d₁ a + S b`, the
block map `[[X − 1, S₁], [Z − 1, S₂]]` (`torsion`).

**Wada–Kitano (`kitano`).** For every section,

  `det A · torsion = (−1)^n · det (Z − 1)`.

Nothing is inverted and exactness is not assumed. When `det A` is a non-zero-divisor
the torsion does not depend on the section (`torsion_indep`), and over a field the
identity says `torsion = (−1)^n · det(Z − 1) / det A`: the torsion is, up to the sign
`(−1)^n` and the reciprocal fixed by Milnor's versus Turaev's convention, the Wada
quotient `det Φ(∂r/∂x) / det(Φ(z) − 1)` [Wada 1994; Kitano 1996].
-/

namespace QOU.Algebra.TwoTermTorsion

open QOU.Algebra.BlockDetProd

variable {R : Type*} [CommRing R] {M : Type*} [AddCommGroup M] [Module R M]

/-- Composition of block endomorphisms. -/
theorem blk_comp (P Q S U P' Q' S' U' : M →ₗ[R] M) :
    blk P Q S U ∘ₗ blk P' Q' S' U'
      = blk (P ∘ₗ P' + Q ∘ₗ S') (P ∘ₗ Q' + Q ∘ₗ U') (S ∘ₗ P' + U ∘ₗ S')
          (S ∘ₗ Q' + U ∘ₗ U') := by
  ext y <;> simp

/-- The torsion of the presentation complex for the section `(S₁, S₂)` of `d₂`:
the determinant of `(a, b) ↦ d₁ a + S b`. -/
noncomputable def torsion (X Z S₁ S₂ : M →ₗ[R] M) : R :=
  LinearMap.det (blk (X - 1) S₁ (Z - 1) S₂)

variable [Module.Free R M] [Module.Finite R M]

/-- **Wada–Kitano**, cleared form: for the Fox matrices `A`, `B` of the relator
(`hfox`: `d₂ ∘ d₁ = 0`) and any section `(S₁, S₂)` of `d₂` (`hsec`),
`det A · torsion = (−1)^n · det (Z − 1)`. -/
theorem kitano (X Z A B S₁ S₂ : M →ₗ[R] M)
    (hfox : A ∘ₗ (X - 1) + B ∘ₗ (Z - 1) = 0) (hsec : A ∘ₗ S₁ + B ∘ₗ S₂ = 1) :
    LinearMap.det A * torsion X Z S₁ S₂
      = (-1) ^ Module.finrank R M * LinearMap.det (Z - 1) := by
  have h : blk A B 0 1 ∘ₗ blk (X - 1) S₁ (Z - 1) S₂ = blk 0 1 (Z - 1) S₂ := by
    rw [blk_comp, hfox, hsec]
    congr 1 <;> ext <;> simp
  unfold torsion
  rw [← det_blk_upper A B, ← LinearMap.det_comp, h, det_blk_antidiag]

/-- The torsion does not depend on the section when `det A` is a non-zero-divisor. -/
theorem torsion_indep (X Z A B S₁ S₂ S₁' S₂' : M →ₗ[R] M)
    (hfox : A ∘ₗ (X - 1) + B ∘ₗ (Z - 1) = 0) (hsec : A ∘ₗ S₁ + B ∘ₗ S₂ = 1)
    (hsec' : A ∘ₗ S₁' + B ∘ₗ S₂' = 1) (hA : LinearMap.det A ∈ nonZeroDivisors R) :
    torsion X Z S₁ S₂ = torsion X Z S₁' S₂' := by
  have h := kitano X Z A B S₁ S₂ hfox hsec
  have h' := kitano X Z A B S₁' S₂' hfox hsec'
  have : LinearMap.det A * (torsion X Z S₁ S₂ - torsion X Z S₁' S₂') = 0 := by
    rw [mul_sub, h, h', sub_self]
  exact sub_eq_zero.mp ((mem_nonZeroDivisors_iff.mp hA).2 _ (by rwa [mul_comm] at this))

end QOU.Algebra.TwoTermTorsion
