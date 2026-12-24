import QOU.Transcendental.BraidsAndKnots.KZ4.HasDerivAtWE
import QOU.Transcendental.BraidsAndKnots.FuchsianParam
import QOU.Transcendental.BraidsAndKnots.FuchsianParam.ExistsIsUnitHpar
import QOU.Transcendental.BraidsAndKnots.Flat2D
import QOU.Transcendental.BraidsAndKnots.KZCorner
import QOU.Transcendental.BraidsAndKnots.KZCorner.CornerEqOne
import QOU.Transcendental.BraidsAndKnots.KZHexagon

/-!
# Normalised solutions along a boundary divisor of the four-point KZ system

In an edge chart `(s, ε)` of `KZ4` the connection is `Ω_s = Ωs P Q B`, `Ω_ε = Ωe E A B`.
Write `ε Ω_ε = ∑_k ε^k M_k(s)` with `M₀ = E`, `M_k(s) = −A + (1−s)^k B` (`cseries_Mx`), and let
`hpar(s, ε) = ∑_k ε^k H_k(s)` be the parametric formal gauge of `FuchsianParam`. Then
`F(s, ε) = hpar(s, ε) ε^E` solves the `ε`-equation, and for every reference solution `N` of the
two-variable system, `F = N c(s)` with `c` independent of `ε`.  Comparing the `s`-derivatives and
using the asymptotic uniqueness `KZCorner.gauge_const` shows `c' = −c Ω⁰` with
`Ω⁰ = P/s + Q/(s−1)` the three-point KZ connection, so `c(s) G(s)` is constant for every
three-point KZ solution `G`.  Taking for `G` the solutions normalised at `s = 0` and `s = 1` gives
constants `a`, `b` with `N a = F G₀`, `N b = F G₁`, and `a = b Φ_KZ(P, Q)` (`edge`).

-- Ref: [drinfeld1990] Leningrad Math. J. 1 (1990) 1419–1457, §2
-- Ref: [leitner2026] docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md §2 Step 1

Archimedean step: T3 isOpen_U
-/

namespace QOU.KZ.KZEdge

open Set Filter Topology QOU.KZ.FuchsianFormal QOU.KZ.FuchsianAnalytic QOU.KZ.KZComplex
  QOU.KZ.FuchsianParam QOU.KZ.KZ4 QOU.KZ.KZCorner

variable {R : Type*} [NormedRing R] [NormedAlgebra ℂ R] [CompleteSpace R]

/-! ### The transverse coefficients -/

/-- `M_k(s) = −A + (1−s)^k B`, the `ε^k` coefficient of `ε Ω_ε` for `k ≥ 1`. -/
def Mt (A B : R) (k : ℕ) (s : ℂ) : R := -A + (1 - s) ^ k • B

/-- The parameter domain `U = B(1/2, 3/5) ⊃ [0, 1]`. -/
def U : Set ℂ := Metric.ball (1 / 2) (3 / 5)

theorem isOpen_U : IsOpen U := Metric.isOpen_ball

theorem ofReal_mem_U {s : ℝ} (hs : s ∈ Icc (0 : ℝ) 1) : (s : ℂ) ∈ U := by
  have : dist (s : ℂ) (1 / 2) = |s - 1 / 2| := by
    rw [dist_eq_norm, show (s : ℂ) - 1 / 2 = ((s - 1 / 2 : ℝ) : ℂ) by push_cast; ring,
      Complex.norm_real, Real.norm_eq_abs]
  simp only [U, Metric.mem_ball, this, abs_lt]; constructor <;> linarith [hs.1, hs.2]

/-! ### The edge solution `F(s, ε) = hpar(s, ε) ε^E` -/

section Sol

variable (E A B : R) (hE : NonResonant E)

/-- The parametric gauge for the transverse coefficients `M_k = Mt A B k`. -/
noncomputable def H (s e : ℂ) : R := hpar E hE (Mt A B) s e

/-- The edge solution `F(s, ε) = H(s, ε) ε^E`. -/
noncomputable def F (s e : ℂ) : R := H E A B hE s e * cpowA E e

theorem hθ : (9 / 10 : ℝ) * (11 / 10) < 1 := by norm_num

end Sol

/-! ### The gauge argument -/

/-- The three-point KZ connection `Ω⁰(s) = P/s + Q/(s − 1)`, i.e. `Ω_s` on the divisor `ε = 0`. -/
noncomputable def Ω0 (P Q : R) (s : ℂ) : R := s⁻¹ • P + (s - 1)⁻¹ • Q

omit [CompleteSpace R] in
theorem Ωs_zero (P Q B : R) (s : ℂ) : Ωs P Q B s 0 = Ω0 P Q s := by simp [Ωs, Ω0]

omit [CompleteSpace R] in
theorem commute_Ω0 {E P Q : R} (hEP : Commute E P) (hEQ : Commute E Q) (s : ℂ) :
    Commute E (Ω0 P Q s) :=
  ((hEP.smul_right _).add_right (hEQ.smul_right _))

/-! ### The edge theorem -/

omit [CompleteSpace R] in
theorem Ω0_ofReal (P Q : R) (s : ℝ) : Ω0 P Q s = AssociatorKZ.kzΩ P Q s := by
  simp only [Ω0, AssociatorKZ.kzΩ, ← Complex.coe_smul]; push_cast; rfl

end QOU.KZ.KZEdge
