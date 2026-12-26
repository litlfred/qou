import QOU.Transcendental.BraidKnotOctonion.BorromeanColouredJonesRoot

/-!
# The volume conjecture for the Borromean rings, for their coloured Jones polynomials

`bor A hδ p r s` is the Kauffman bracket of the closed braid `(σ₁σ₂⁻¹)³`, with its components cabled by
`p`, `r`, `s ∈ ℤ[A, A⁻¹][z]`; the colour `N = d + 1` is the Chebyshev polynomial `S_d(z)`, and `S_d(δ)` is the bracket of the
unknot of that colour. A sequence `J` is the sequence of normalised coloured Jones polynomials of the Borromean rings when
`⟨S_d, S_d, S_d⟩ = S_d(δ) · J d` for all `d`. There is exactly one (`borJones_existsUnique`). That this braid closes to the
Borromean rings [rolfsen], and that `8 Cl₂(π/2)` is the hyperbolic volume of their complement [thurston1978], are cited,
not proved here.

Archimedean step: T3 `volume_conjecture_borromean`

-- Ref: [habiro2000], [garoufalidis-le-2011]
-/

namespace QOU.Knot.FigureEightVolume

open Real QOU.HeckeTemperleyLieb.TLRect Polynomial MathlibExt.KashaevJones

/-- **The volume conjecture for the Borromean rings.** For the normalised coloured Jones polynomials `J_N` of the Borromean
rings at `q = e^{2πi/N}` (`A = e^{πi/2N}`), `(2π/N) log |J_N| → 8 Cl₂(π/2)`, the hyperbolic volume of the
complement (cited). -/
theorem volume_conjecture_borromean {δ : LaurentPolynomial ℤ}
    (hδ : δ = -((tU : LaurentPolynomial ℤ) ^ 2 + ((tU⁻¹ : (LaurentPolynomial ℤ)ˣ) : LaurentPolynomial ℤ) ^ 2))
    (J : ℕ → LaurentPolynomial ℤ)
    (hJ : ∀ d : ℕ, bor tU hδ (Chebyshev.S _ d) (Chebyshev.S _ d) (Chebyshev.S _ d) = (Chebyshev.S _ d).eval δ * J d) :
    Filter.Tendsto (fun d : ℕ => (2 * π / ((d + 1 : ℕ) : ℝ)) * Real.log ‖spec (quarterRoot (d + 1)) (J d)‖)
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) := by
  have key : ∀ d : ℕ, ‖spec (quarterRoot (d + 1)) (J d)‖ = |borromeanKashaev (d + 1)| := fun d => by
    rw [(borJones_unique hδ d (J d)).1 (hJ d), map_borJones, spec_tU, borJones_quarterRoot d.succ_pos rfl, Complex.norm_real,
      Real.norm_eq_abs]
  simp only [key, Real.log_abs]
  exact volume_conjecture_figureEight_borromean.2.2.1.comp (Filter.tendsto_add_atTop_nat 1)

end QOU.Knot.FigureEightVolume
