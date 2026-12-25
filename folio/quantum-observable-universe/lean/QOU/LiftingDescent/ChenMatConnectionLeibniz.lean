import QOU.LiftingDescent.ChenMultiplicativeIntegralBridge
import QOU.Core.CategoricalConnectionLeibniz

/-!
# The matrix connection satisfies the real Leibniz rule

`matConnection Ω` on the matrix Frobenius–Hopf object `Mat_d(R)` has `Ω¹ = 𝟙` and
`∇ = ad_Ω ≫ ρ⁻¹`, and its `leibniz_rhs` was chosen as `(ad_Ω(a)·b + a·ad_Ω(b)) ≫ ρ⁻¹`.
By `CategoricalConnection.leibnizSum_mk_unit` that is exactly the Leibniz sum, so the
connection satisfies `CategoricalConnection.IsLeibniz`: the one concrete instance of the
structure carries a genuine derivation, not only a free right side. Bean qou-dmte.
-/

set_option autoImplicit false

namespace QOU.Torsion.ChenMultiplicativeIntegralBridge

open CategoryTheory MonoidalCategory

variable {R : Type*} [CommRing R]

/-- **`matConnection Ω` satisfies the Leibniz rule** `∇(ab) = ∇(a)·b + a·∇(b)`. -/
theorem matConnection_isLeibniz {d : ℕ} (Ω : Matrix (Fin d) (Fin d) R) :
    (matConnection (R := R) Ω).IsLeibniz := by
  unfold QOU.CategoricalConnection.IsLeibniz matConnection
  rw [QOU.CategoricalConnection.leibnizSum_mk_unit]

/-- `matConnection Ω` as a `QOU.LeibnizConnection`: an instance of
`def:categorical-connection` with its Leibniz rule proved. -/
def matLeibnizConnection {d : ℕ} (Ω : Matrix (Fin d) (Fin d) R) :
    QOU.LeibnizConnection (matFrobHopf (R := R) d) :=
  ⟨matConnection Ω, matConnection_isLeibniz Ω⟩

end QOU.Torsion.ChenMultiplicativeIntegralBridge
