import QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
import QOU.Observations.ZeemanLande

/-!
# QOU.Observations.RibbonSpinOrbit — the ribbon twist is `q` to the power `2 L·S`

Ring-first, no measured value.  For the Jones–Wenzl ribbon twist `θ_n(A) = (−1)ⁿ A^{n(n+2)}`
(`ribbonTwistJWUnit`, with `n = 2j`) and `q = A⁴`, the balancing ratio of the two spin–orbit
channels of `V_ℓ ⊗ V_{1/2}` is a power of `q` whose exponent is the eigenvalue of `2 L·S`:

* `twist_balance_plus`:  `θ_{2ℓ+1} = θ_{2ℓ} θ_1 q^ℓ`,
* `twist_balance_minus`: `θ_{2ℓ−1} q^{ℓ+1} = θ_{2ℓ} θ_1`  (`ℓ ≥ 1`),

and `ℓ`, `−(ℓ + 1)` are exactly the eigenvalues of `D = 2 L·S` on the spin–orbit block
(`QOU.Observations.ZeemanLande.spinOrbit_Qplus`, `spinOrbit_Qminus`).  So the ribbon route to
spin–orbit (`prop:framing-spin-orbit-belt-scale`) gives the angular factor `2 L·S`, written
multiplicatively, and the Dirac route (`prop:dirac-coulomb-first-order`) gives its radial
strength; the two are factors of one term, not two terms.
-/

namespace QOU.Observations.RibbonSpinOrbit

open QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow

variable {R : Type*} [CommRing R]

/-- **Balancing on the aligned channel.**  `θ_{2ℓ+1} = θ_{2ℓ} θ_1 (A⁴)^ℓ`. -/
theorem twist_balance_plus (A : Rˣ) (ℓ : ℕ) :
    ribbonTwistJWUnit A (2 * ℓ + 1)
      = ribbonTwistJWUnit A (2 * ℓ) * ribbonTwistJWUnit A 1 * (A ^ 4) ^ ℓ := by
  ext
  simp only [ribbonTwistJWUnit, Units.val_mul, Units.val_pow_eq_pow_val, Units.val_neg,
    Units.val_one]
  ring

/-- **Balancing on the anti-aligned channel.**  `θ_{2ℓ−1} (A⁴)^{ℓ+1} = θ_{2ℓ} θ_1` for
`ℓ ≥ 1`. -/
theorem twist_balance_minus (A : Rˣ) (ℓ : ℕ) (hℓ : 1 ≤ ℓ) :
    ribbonTwistJWUnit A (2 * ℓ - 1) * (A ^ 4) ^ (ℓ + 1)
      = ribbonTwistJWUnit A (2 * ℓ) * ribbonTwistJWUnit A 1 := by
  obtain ⟨k, rfl⟩ : ∃ k, ℓ = k + 1 := ⟨ℓ - 1, by omega⟩
  rw [show 2 * (k + 1) - 1 = 2 * k + 1 by omega]
  ext
  simp only [ribbonTwistJWUnit, Units.val_mul, Units.val_pow_eq_pow_val, Units.val_neg,
    Units.val_one]
  ring

/-- **Statement of `prop:ribbon-twist-spin-orbit-eigenvalue`.**  The ribbon balancing ratios on
the two channels are `q^ℓ` and `q^{−(ℓ+1)}`, and `ℓ`, `−(ℓ + 1)` are the eigenvalues of
`D = 2 L·S` on the spin–orbit block. -/
theorem ribbon_spin_orbit_statement {E : Type*} [Ring E] [Algebra R E]
    (U : QOU.Observations.ZeemanLande.Units2 R E) (A : Rˣ) (ℓ : ℕ) (hℓ : 1 ≤ ℓ) (u β : R)
    (hβ : β ^ 2 = ((ℓ : R) - u) * ((ℓ : R) + u + 1)) :
    ribbonTwistJWUnit A (2 * ℓ + 1)
        = ribbonTwistJWUnit A (2 * ℓ) * ribbonTwistJWUnit A 1 * (A ^ 4) ^ ℓ
      ∧ ribbonTwistJWUnit A (2 * ℓ - 1) * (A ^ 4) ^ (ℓ + 1)
        = ribbonTwistJWUnit A (2 * ℓ) * ribbonTwistJWUnit A 1
      ∧ QOU.Observations.ZeemanLande.spinOrbit2 U u β * QOU.Observations.ZeemanLande.Qplus U ℓ u β
        = (ℓ : R) • QOU.Observations.ZeemanLande.Qplus U ℓ u β
      ∧ QOU.Observations.ZeemanLande.spinOrbit2 U u β * QOU.Observations.ZeemanLande.Qminus U ℓ u β
        = (-((ℓ : R) + 1)) • QOU.Observations.ZeemanLande.Qminus U ℓ u β :=
  ⟨twist_balance_plus A ℓ, twist_balance_minus A ℓ hℓ,
    QOU.Observations.ZeemanLande.spinOrbit_Qplus U ℓ u β hβ,
    QOU.Observations.ZeemanLande.spinOrbit_Qminus U ℓ u β hβ⟩

end QOU.Observations.RibbonSpinOrbit
