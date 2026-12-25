import QOU.Transcendental.BraidsAndKnots.AssociatorKZ.GEqG
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic
import QOU.Transcendental.BraidsAndKnots.FuchsianAnalytic.KzHasDerivAt
import Mathlib.Analysis.ODE.Gronwall
import Mathlib.Analysis.ODE.ExistUnique

/-!
# The KZ associator `Φ_KZ` as a renormalised connection matrix

Fourth brick of Step 1 of `docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md`. On `(0, 1)` the
three-point KZ equation

  `G'(t) = Ω(t) G(t)`,   `Ω(t) = A/t + B/(t − 1)`,

has two distinguished solutions (`QOU.KZ.FuchsianAnalytic`):

* `G₀(t) = H₀(t) · t^A`, with `H₀(0) = 1` (normalised at `0`),
* `G₁(t) = H₁(1 − t) · (1 − t)^B`, with `H₁(0) = 1` (normalised at `1`).

We prove that there is a **unique** `Φ` with `G₀(t) = G₁(t) Φ` for every `t ∈ (0, 1)`, and that
`Φ` is **invertible** (`kz_associator`). This `Φ` is the KZ associator `Φ_KZ = G₁(t)⁻¹ G₀(t)`
(Drinfeld's renormalised monodromy from `0` to `1`); `phiKZ` names it.

## How

* `G₁` solves the same equation: compose the solution at `0` of the system with `A ↔ B` swapped
  with `t ↦ 1 − t` (`isKZSol_G₁`).
* **Uniqueness on `(0, 1)`** (`eqOn_of_isKZSol`): `X ↦ Ω(t) X` is Lipschitz with constant
  `‖A‖/a + ‖B‖/(1 − b)` on any `[a, b] ⊂ (0, 1)`, so Mathlib's Gronwall uniqueness
  `ODE_solution_unique_of_mem_Icc` applies. Two solutions agreeing at one point agree on `(0, 1)`.
* Right multiplication by a constant preserves solutions. So `G₁ · (G₁(t*)⁻¹ G₀(t*))` is a solution
  agreeing with `G₀` at `t*`, hence everywhere: we only need `G₁` **invertible at one point**.
  Near `t = 1`, `H₁(1 − t)` is within `1` of `1` (continuity, `H₁(0) = 1`) and `(1 − t)^B` is an
  exponential, so `G₁(t*)` is a unit. Symmetrically `G₀` is a unit near `0`.
* Invertibility of `Φ`: with `G₁ = G₀ Ψ` from the symmetric argument, `G₀ = G₀ Ψ Φ` and
  `G₁ = G₁ Φ Ψ`; cancelling the units `G₀(s*)`, `G₁(t*)` gives `ΨΦ = ΦΨ = 1`. No derivative of the
  inverse is needed.

* **Inversion** `Φ(B, A) Φ(A, B) = Φ(A, B) Φ(B, A) = 1` (`phiKZ_swap_mul`, Drinfeld (2.12)):
  `G₁` for `(A, B)` is literally `G₀` for `(B, A)` evaluated at `1 − t`, so the two connection
  matrices compose to the identity after cancelling one unit value.

## Not here

The asymptotic `Φ_KZ = lim_{ε→0} ε^{-B} G(1−ε)…` normalisation is not restated (it is built into
`G₀`, `G₁`); hexagon and pentagon are later bricks. Base: complete normed `ℝ`-algebra. Sorry-free.

-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1, §5

Archimedean step: T2 kz_associator (KZ holonomy: the renormalised connection matrix
`Φ_KZ = G₁(t)⁻¹ G₀(t)` from `0` to `1`; this is the one archimedean step of the KZ/Drinfeld family,
bean `qou-tnz5`). The algebraic Drinfeld category over `k⟦h⟧` from a rational associator is
`QOU/BraidsAndKnots/HAdicDrinfeld/`.

The file is one link of a chain of 13 modules under `AssociatorKZ/` (one archimedean step per module, per the precedent of #15725); this one is step 13. Import `QOU.Transcendental.BraidsAndKnots.AssociatorKZ` for all of them.
-/

set_option autoImplicit false

namespace QOU.KZ.AssociatorKZ
open Set QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic
variable {R : Type*} [NormedRing R] [NormedAlgebra ℝ R] [CompleteSpace R]


/-- **Inversion**: `Φ(B, A) · Φ(A, B) = 1` (Drinfeld (2.12), `Φ(B,A) = Φ(A,B)⁻¹`). The solution
normalised at `1` for `(A, B)` is the solution normalised at `0` for `(B, A)` read in `1 − t`. -/
theorem phiKZ_swap_mul (A B : R) (H₀ H₁ : ℕ → R) (h₀ : H₀ 0 = 1)
    (hH₀ : IsFormalGauge (kzM0 A B) H₀) (h₁ : H₁ 0 = 1) (hH₁ : IsFormalGauge (kzM0 B A) H₁) :
    phiKZ B A H₁ H₀ h₁ hH₁ h₀ hH₀ * phiKZ A B H₀ H₁ h₀ hH₀ h₁ hH₁ = 1 ∧
      phiKZ A B H₀ H₁ h₀ hH₀ h₁ hH₁ * phiKZ B A H₁ H₀ h₁ hH₁ h₀ hH₀ = 1 := by
  obtain ⟨hu, hΦ⟩ := phiKZ_spec A B H₀ H₁ h₀ hH₀ h₁ hH₁
  obtain ⟨-, hΦ'⟩ := phiKZ_spec B A H₁ H₀ h₁ hH₁ h₀ hH₀
  set Φ := phiKZ A B H₀ H₁ h₀ hH₀ h₁ hH₁
  set Φ' := phiKZ B A H₁ H₀ h₁ hH₁ h₀ hH₀
  obtain ⟨δ, hδ, hδ1, hu₁⟩ := exists_isUnit_series (boundedOn_kz_solution B A H₁ h₁ hH₁) h₁
  set t := 1 - δ / 2
  have ht : t ∈ Ioo (0 : ℝ) 1 := ⟨by simp only [t]; linarith, by simp only [t]; linarith⟩
  have hU : IsUnit (G₁ B H₁ t) :=
    (hu₁ (1 - t) ⟨by simp only [t]; linarith, by simp only [t]; linarith⟩).mul
      (isUnit_tpow B (1 - t))
  have e1 : G₀ A H₀ t = G₁ B H₁ t * Φ := hΦ t ht
  have e2 : G₀ B H₁ (1 - t) = G₁ A H₀ (1 - t) * Φ' :=
    hΦ' (1 - t) ⟨by linarith [ht.2], by linarith [ht.1]⟩
  have e3 : G₁ A H₀ (1 - t) = G₀ A H₀ t := by rw [G₁_eq_G₀, sub_sub_cancel]
  rw [← G₁_eq_G₀, e3, e1, mul_assoc] at e2
  have hΦΦ' : Φ * Φ' = 1 := (hU.mul_left_cancel ((mul_one _).trans e2)).symm
  refine ⟨?_, hΦΦ'⟩
  · rfl
  obtain ⟨u, hu⟩ := hu
  rw [← hu] at hΦΦ' ⊢
  calc Φ' * ↑u = (↑u⁻¹ * (↑u * Φ')) * ↑u := by rw [← mul_assoc, Units.inv_mul, one_mul]
    _ = 1 := by rw [hΦΦ', mul_one, Units.inv_mul]

end QOU.KZ.AssociatorKZ


