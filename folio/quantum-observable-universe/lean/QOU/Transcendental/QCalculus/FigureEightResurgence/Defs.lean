import QOU.Transcendental.MathlibExt.Polylog.Clausen.SummableClausenTwo
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateTheorem

/-!
# `FigureEightResurgence`: definitions

The overview is in `FigureEightResurgence.lean`.

Archimedean step: none.
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

noncomputable section

/-- The Euler coefficient `(−1)ᵐ q^{m(m+1)/2}/(q;q)_m`. -/
def eul (q : ℂ) (m : ℕ) : ℂ := (-1) ^ m * q ^ (m * (m + 1) / 2) / qPochFin q q m

/-- The Lambert term `q^{j+1}/(1 − q^{j+1})`. -/
def lamb (q : ℂ) (j : ℕ) : ℂ := q ^ (j + 1) / (1 - q ^ (j + 1))

/-- `∑ k a_k x^k`, the Euler derivative of `A(x) = ∑ a_k x^k`. -/
def gD (q x : ℂ) : ℂ := ∑' k : ℕ, (k : ℂ) * (gCoef q k * x ^ k)

/-- The loss factor `16 e^{2Z/y}/y³` in the bounds of the `q`-series for `|q| ≤ e^{−y}`, `Z = π²/6`. -/
def serK (y : ℝ) : ℝ := 16 * Real.exp ((∑' n : ℕ, 1 / ((n : ℝ) + 1) ^ 2) / y) ^ 2 / y ^ 3

/-- A function of `(ζ, b)`, analytic for `Re b > 0`, that extends the state integral of the figure-eight
knot. There is exactly one (`Complex.Faddeev.exists_state_extension`). -/
structure IsState (G : ℂ → ℂ → ℂ) : Prop where
  /-- analytic in both variables -/
  ana : ∀ ζ b : ℂ, 0 < b.re → AnalyticAt ℂ (fun p : ℂ × ℂ => G p.1 p.2) (ζ, b)
  /-- equal to the integral on its strip of convergence -/
  eq : ∀ ζ b : ℂ, 0 < b.re → |ζ.re| < Complex.Faddeev.stripWidth b → G ζ b = Complex.Faddeev.stateWide ζ b

/-- The normalisation `e^{−πi(b² + b⁻² + 3)/6}`. -/
def nrm (b : ℂ) : ℂ := exp (-(Real.pi * I * ((b ^ 2 + b⁻¹ ^ 2 + 3) / 6)))

/-- The logarithmic solution `B(1) + E₁ A(1)/2` at the symmetric point. -/
def gW (q : ℂ) : ℂ := gB q 1 + E1 q / 2 * gA q 1

/-- `V/(2π) = Cl₂(π/3)/π`, where `V = 2 Cl₂(π/3)` is the volume of the figure-eight knot complement. -/
def volR : ℝ := Polylog.Clausen.clausenTwo (Real.pi / 3) / Real.pi

/-- The kernel of the exponent of the state integral for real `b`, with `τ = b²`. -/
def expo (τ : ℝ) (θ : ℂ) (s : ℝ) : ℂ :=
  sinh (θ * s) / (s * Real.sinh (τ * s) * Real.sinh s) - θ / (τ * s ^ 2)

end

end QOU.QCalculus.FigureEightResurgence
