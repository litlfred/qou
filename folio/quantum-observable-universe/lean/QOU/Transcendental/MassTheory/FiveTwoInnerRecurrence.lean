import QOU.Transcendental.MassTheory.FiveTwoInnerRecurrence.OhtsukiSumEqInnerF

/-
  5₂ INNER SUM — the exact cyclic recurrence that carries the phase cancellation.

  Ohtsuki's sum O_N = N²ζ Σ_{i+j<N} ζ^{−ij}/((ζ;ζ)_i (ζ;ζ)_j²) is first summed over j.
  Completing the j-range to all of 0..N−1 gives

      F(y) = Σ_{j<N} y^j / (ζ;ζ)_j²,        y^N = 1,

  and `ohtsukiSum_eq_innerF`: O_N = N²ζ Σ_i (F(ζ^{−i}) − T_i)/(ζ;ζ)_i with an explicit tail T_i.

  THE RECURRENCE (`innerF_rec`, sorry-free, purely algebraic): on y^N = 1,

      (1 − y)·F(y) − 2F(ζy) + F(ζ²y) = −1/N².

  Proof: (1 − σ)² with σ: y ↦ ζy multiplies y^j by (1 − ζ^j)², which turns
  1/(ζ;ζ)_j² into 1/(ζ;ζ)_{j−1}²; the only boundary term is 1/(ζ;ζ)_{N−1}² = 1/N²
  (`qPochZ_endpoint`, from ∏_{j<N}(1 − ζ^j) = N).

  WHY IT MATTERS. Along y = ζ^{−i} the recurrence is a 2×2 transfer matrix whose
  characteristic roots factor exactly: (1 − y)λ² − 2λ + 1 = (1 − (1−√y)λ)(1 − (1+√y)λ),
  |λ±| = 1/(2 sin(πi/2N)), 1/(2 cos(πi/2N)). So F grows like the horn product at
  level 2N, 1/∏_{k≤i} 2 sin(πk/2N), with no cancellation left to find. Numerically
  (`computations/probes/five_two_horn_split/inner_recurrence.py`)

      max_i |F(ζ^{−i})| · ∏_{k≤i} 2 sin(πk/2N) = 1.014, 1.047, 1.003, 1.002   (N = 30, 60, 120, 240).

  `norm_ohtsukiSum_le_of_innerF` turns that horn law into a bound on O_N whose
  exponential rate is max_a (2Λ(πa/2) + Λ(πa))/π = 0.45876 (saddle 4 sin(πa/2) sin(πa) = 1,
  a = 0.2389), against 0.48460 from `norm_ohtsukiSum_le` and the true Vol(5₂)/2π = 0.45011.

  WHAT IS STILL OPEN. The horn law for F is a hypothesis of
  `norm_ohtsukiSum_le_of_innerF`, not yet a theorem. Proving it is a transfer-matrix
  estimate along the recurrence plus an a priori bound on the boundary value F(1),
  which numerically has |F(1)| → 1 but needs its own argument.

  -- Ref: [ohtsuki2016] T. Ohtsuki, Quantum Topol. 7 (2016), eq. (7)

The earlier steps of this file are a chain of modules under `FiveTwoInnerRecurrence/`, one
archimedean step each (issue #12834).

Archimedean step: T3 norm_ohtsukiSum_le_of_innerF
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- **Conditional sharp bound.** If the completed inner sum obeys the horn law
`|F(ζ^{−i})| ≤ K / ∏_{k≤i} 2 sin(πk/2N)` (numerically `K → 1`), then
`|O_N| ≤ N² Σ_i (K / (σ_i S_i) + |T_i| / S_i)`, with `σ_i = sinProd (2N) i`. -/
theorem norm_ohtsukiSum_le_of_innerF {N : ℕ} {K : ℝ}
    (hF : ∀ i < N, ‖innerF N ((zetaN N)⁻¹ ^ i)‖ ≤ K / sinProd (2 * N) i) :
    ‖ohtsukiSum N‖ ≤ ∑ i ∈ Finset.range N, (N : ℝ) ^ 2
      * (K / sinProd (2 * N) i + ‖innerTail N i‖) / sinProd N i := by
  rw [ohtsukiSum_eq_innerF]
  refine le_trans (norm_sum_le _ _) (Finset.sum_le_sum (fun i hi => ?_))
  have hiN := Finset.mem_range.mp hi
  have hS := sinProd_pos hiN
  have hz : ‖zetaN N‖ = 1 := by
    rw [zetaN_eq, norm_pow, norm_hornUnit, one_pow]
  rw [norm_div, norm_mul, norm_mul, hz, norm_qPochZ hiN, mul_one, norm_pow, Complex.norm_natCast]
  apply div_le_div_of_nonneg_right _ hS.le
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  exact le_trans (norm_sub_le _ _) (by linarith [hF i hiN])

end QOU.Knot.FiveTwoHorn
