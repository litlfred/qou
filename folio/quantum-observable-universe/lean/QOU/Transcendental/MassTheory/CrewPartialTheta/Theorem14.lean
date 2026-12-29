import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem14.MeanTwistChi

/-!
# Resurgence of partial theta series: Theorem 1.4

-- Ref: [crew2023] S. Crew, V. Fantini, A. Goswami, R. Osburn, C. Wheeler, *Resurgence, Habiro
-- elements and strange identities*, arXiv:2304.07001v3, Theorem 1.4.

The median sum is the partial theta series, by the proof of Theorem 1.2. The limits exist because
the mean values of `χ(k) e(k² r)` vanish. For this, split the period into coprime parts which belong
to `s` and to `t`, and let `e` be an integer which is `-1` on the first part and `1` on the second.
Multiplication by `e` preserves `k²` and exchanges the classes of `±(nt - ms)` and `±(nt + ms)`.

Archimedean step: T2 median_torus_knot
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {s t n m : ℕ}

/-- **Theorem 1.4** of S. Crew, V. Fantini, A. Goswami, R. Osburn, C. Wheeler, *Resurgence,
Habiro elements and strange identities*.
Here `χ = chi ℂ s t n m` is the function `χ_{s,t}^{(n,m)}`,
`formalSeries M b χ` with `M = 2st`, `b = 4st` is the series `𝓕_χ`, and `S` is its median
resummation.

For a rational number `α ≠ 0`, the radial limit of `S` at `-1/(2πiα)` exists, the limit of the
partial
theta series `θ^{(1)}_{0,4st,χ}` at `α` exists, and the two are equal. The source takes `(n, m)`
in a set `𝒟(s,t)` of pairs with distinct functions `χ`; the proof holds for all `0 < n < s` and
`0 < m < t`. No strange identity is assumed.

Cited result: arxiv-2304.07001v3#theorem:1.4 -/
theorem median_torus_knot (hst : s.Coprime t) (hn : 0 < n) (hn' : n < s) (hm : 0 < m)
    (hm' : m < t) : ∃ S : ℂ → ℂ,
    (∀ x : ℂ, 0 < x.re →
      IsMedianResummation (formalSeries (2 * s * t) (4 * s * t) (chi ℂ s t n m)) x (S x)) ∧
    ∀ α : ℚ, α ≠ 0 → ∃ V : ℂ, HasRadialLimit S (-1 / (2 * π * I * α)) V ∧
      ∀ δ : ℝ, 0 < δ → Tendsto (fun u => pts 1 0 (4 * s * t) (chi ℂ s t n m) (α + u))
        (𝓝[sector δ] 0) (𝓝 V) := by
  have h := evenPeriodic_chi (fun (x : ℂ) => (self_eq_neg (a := x)).1) hst hn hn' hm hm'
  have hb : 0 < 4 * s * t := by have := h.pos; nlinarith
  refine ⟨fun x => partialTheta (chi ℂ s t n m) (toUpper (4 * s * t) x),
    fun x hx => h.isMedianResummation hb hx, fun α hα => ?_⟩
  set r : ℚ := α / (4 * s * t : ℕ) with hr
  have h1 := h.twist r (mean_twist_chi hst hn hn' hm hm' r)
  have hV : Tendsto (fun y : ℝ => partialTheta (chi ℂ s t n m) (r + I * y)) (𝓝[>] 0)
      (𝓝 ((∑' l, medCoeff (2 * s * t * r.den) (twist (chi ℂ s t n m) r) l))) := by
    refine ((h1.tendsto_partialTheta one_pos le_rfl).comp (tendsto_vertical le_rfl)).congr'
      (eventually_nhdsWithin_of_forall fun y hy => ?_)
    exact (h.partialTheta_add r (by simpa using hy)).symm
  refine ⟨_, radial_of_vertical h hb hα hV, fun δ hδ => ?_⟩
  refine ((h.tendsto_rat r hV hδ).comp (tendsto_div_sector hb δ)).congr fun u => ?_
  rw [Function.comp, pts_one, hr]
  congr 1; push_cast; ring

end QOU.MassTheory.CrewPartialTheta
