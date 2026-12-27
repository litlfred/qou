import QOU.StandardModel.GmoNonetEpsilonSize

/-!
# GMO deviation with both mechanisms: rung curvature and singlet mixing

`QOU.StandardModel.GmoNonet` treats a nonet whose diagonal is linear in strange content
(`a, a+δ, a+2δ`). The strange-rung law (`GmoEpsilonFromRungLaw`,
`CrossingEnergySecondOrderDiscriminator`) makes the diagonal a general function
`f₀, f₁, f₂` of strange content. Here both are combined: the nonet block is
`diag(f₀, f₂) + A·(√2, x)(√2, x)ᵀ`, the kaon entry is `f₁`, and `G(λ) = 4f₁ − 3λ − f₀`.
Write `δ₁ = f₁ − f₀` and `Δ² = f₂ − 2f₁ + f₀`. The two GMO values then have

* sum `2δ₁ − 3Δ² − 3A(2 + x²)`,
* product `−2(4δ₁² + 6δ₁Δ² − 6Aδ₁(1 − x²) − 9AΔ²)`.

At `Δ² = 0` this is the linear case; at `A = 0` the mixing drops out. So the size of the
deviation is fixed by three numbers: the rung curvature `Δ²/δ₁`, the singlet ratio `A/δ₁`
and `x`. No measured value enters.
-/

namespace QOU.StandardModel.GmoNonet

variable {R : Type*} [CommRing R]

/-- Trace and determinant of the nonet block with a general strange-content diagonal. -/
def trF (f₀ f₂ A x : R) : R := (f₀ + 2 * A) + (f₂ + A * x ^ 2)
def dtF (f₀ f₂ A x : R) : R := (f₀ + 2 * A) * (f₂ + A * x ^ 2) - 2 * A ^ 2 * x ^ 2

/-- The GMO combination at eigenvalue `λ`, kaon entry `f₁`, pion entry `f₀`. -/
def gmoF (f₀ f₁ l : R) : R := 4 * f₁ - 3 * l - f₀

theorem gmoF_sum (f₀ f₁ f₂ A x l₁ l₂ : R) (hs : l₁ + l₂ = trF f₀ f₂ A x) :
    gmoF f₀ f₁ l₁ + gmoF f₀ f₁ l₂ =
      2 * (f₁ - f₀) - 3 * (f₂ - 2 * f₁ + f₀) - 3 * A * (2 + x ^ 2) := by
  unfold gmoF; unfold trF at hs; linear_combination (-3 : R) * hs

theorem gmoF_prod (f₀ f₁ f₂ A x l₁ l₂ : R) (hs : l₁ + l₂ = trF f₀ f₂ A x)
    (hp : l₁ * l₂ = dtF f₀ f₂ A x) :
    gmoF f₀ f₁ l₁ * gmoF f₀ f₁ l₂ =
      -2 * (4 * (f₁ - f₀) ^ 2 + 6 * (f₁ - f₀) * (f₂ - 2 * f₁ + f₀)
        - 6 * A * (f₁ - f₀) * (1 - x ^ 2) - 9 * A * (f₂ - 2 * f₁ + f₀)) := by
  unfold gmoF; unfold trF at hs; unfold dtF at hp
  linear_combination (-3 * (4 * f₁ - f₀) : R) * hs + 9 * hp

/-- With a linear diagonal (`Δ² = 0`) this is `gmo_nonet_prod`. -/
theorem gmoF_prod_linear (a δ A x l₁ l₂ : R) (hs : l₁ + l₂ = trF a (a + 2 * δ) A x)
    (hp : l₁ * l₂ = dtF a (a + 2 * δ) A x) :
    gmoF a (a + δ) l₁ * gmoF a (a + δ) l₂ = -4 * δ * (2 * δ - 3 * A * (1 - x ^ 2)) := by
  rw [gmoF_prod a (a + δ) (a + 2 * δ) A x l₁ l₂ hs hp]; ring

/-- With no singlet term (`A = 0`) the product is `−2(4δ₁² + 6δ₁Δ²)`: the rung curvature
alone. -/
theorem gmoF_prod_no_singlet (f₀ f₁ f₂ x l₁ l₂ : R) (hs : l₁ + l₂ = trF f₀ f₂ 0 x)
    (hp : l₁ * l₂ = dtF f₀ f₂ 0 x) :
    gmoF f₀ f₁ l₁ * gmoF f₀ f₁ l₂ =
      -2 * (4 * (f₁ - f₀) ^ 2 + 6 * (f₁ - f₀) * (f₂ - 2 * f₁ + f₀)) := by
  rw [gmoF_prod f₀ f₁ f₂ 0 x l₁ l₂ hs hp]; ring

end QOU.StandardModel.GmoNonet
