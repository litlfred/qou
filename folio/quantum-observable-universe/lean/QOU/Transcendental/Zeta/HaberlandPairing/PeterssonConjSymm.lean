import QOU.Transcendental.Zeta.HaberlandPairing.NatDegreePeriodPolynomialLe

/-!
# `petersson_conj_symm`

One link of `QOU.Transcendental.Zeta.HaberlandPairing`:
Haberland's formula: the Petersson product is a pairing of periods.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

Archimedean step: T3 petersson_conj_symm
-/

namespace QOU.Transcendental.Zeta.Haberland

open Complex ComplexConjugate MeasureTheory Polynomial PeriodPolynomial

/-- The standard fundamental domain of `SL₂(ℤ)` in the upper half-plane. -/
def fundamentalDomain : Set ℂ := {z | 0 < z.im ∧ |z.re| ≤ 1 / 2 ∧ 1 ≤ ‖z‖}

/-- The Petersson product `(f, g) = ∫_F f(z) conj(g(z)) y^{k-2} dx dy`. -/
noncomputable def petersson (k : ℕ) (f g : ℂ → ℂ) : ℂ :=
  ∫ z in fundamentalDomain, f z * conj (g z) * ((z.im ^ (k - 2) : ℝ) : ℂ)

/-- **The Petersson product is Hermitian:** `(g, f) = conj (f, g)`. -/
theorem petersson_conj_symm (k : ℕ) (f g : ℂ → ℂ) :
    petersson k g f = conj (petersson k f g) := by
  rw [petersson, petersson, ← integral_conj]
  congr 1; ext z
  simp only [map_mul, conj_conj, conj_ofReal]
  ring

end QOU.Transcendental.Zeta.Haberland
