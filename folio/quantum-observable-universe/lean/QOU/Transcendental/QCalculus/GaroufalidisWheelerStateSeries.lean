import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.Defs
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.DifferentiableOnGAGB
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.NormQLt
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.TendstoGeometricTail
import QOU.Transcendental.QCalculus.GaroufalidisWheelerStateSeries.ResidueSeriesStep

/-!
# The residue series of the state integral

-- Ref: [garoufalidis-wheeler-modular] §5.5, eq. (250).

`residueSeries ζ b` is the combination `κ(b)(Ã B − τ⁻¹ B̃ A + Λ Ã A)` at `z = ζ b`, `τ = b²`. It is
analytic in `ζ` and in `b`, satisfies the two difference equations of the state integral, and
differs from its constant term by `o(R⁻ᵏ)` along `ζ + k(b⁻¹ − b)`, for any `R` with
`R |q| < 1` and `R |q̃| < 1`.

*Why.* `A` and `B` are power series in `t⁻¹ = e(−z)` whose coefficients decrease like `q^{k²/2}`, and
along the sequence `t⁻¹` and `t̃⁻¹` are multiplied by `qᵏ` and `q̃ᵏ`. The equations are the
three-term recurrences of `A` and `B`; the inhomogeneous terms of `B` cancel against the shift of `Λ`.

Archimedean step: T2 residueSeries_tail
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerFigureEight

open Complex Topology Filter
open QOU.QCalculus.GaroufalidisWheelerSlash
open Complex.Faddeev MathlibExt.QPochhammerTheta

/-- **The tail of the residue series** along `ζ + k(b⁻¹ − b)`. -/
theorem residueSeries_tail {b : ℂ} (hb : 0 < b.re) (hi : 0 < b.im) {R : ℝ} (hR : 1 ≤ R)
    (h1 : R * ‖e (b ^ 2)‖ < 1) (h2 : R * ‖e (-1 / b ^ 2)‖ < 1) (ζ : ℂ) :
    Tendsto (fun k : ℕ => (R : ℂ) ^ k * (residueSeries (ζ + k * (b⁻¹ - b)) b -
      2 * Real.pi * deriv (stateNumer b (ζ + k * (b⁻¹ - b))) 0)) atTop (𝓝 0) := by
  have hb0 : b ≠ 0 := by rintro rfl; simp at hb
  obtain ⟨hq, hq'⟩ := norm_q_lt hb hi
  have per : ∀ k : ℕ, e (-k) = 1 ∧ e k = 1 := fun k => by
    unfold e
    exact ⟨exp_eq_one_iff.2 ⟨-k, by push_cast; ring⟩, exp_eq_one_iff.2 ⟨k, by push_cast; ring⟩⟩
  have pw : ∀ x : ℂ, ∀ k : ℕ, e (k * x) = e x ^ k := fun x k => by
    unfold e; rw [← exp_nat_mul]; congr 1; ring
  have y1 : ∀ k : ℕ, e (-((ζ + k * (b⁻¹ - b)) * b)) = e (-(ζ * b)) * e (b ^ 2) ^ k := fun k => by
    rw [← pw, ← e_add, show -((ζ + k * (b⁻¹ - b)) * b) = -(ζ * b) + k * b ^ 2 + -k by
      field_simp; ring, e_add _ (-k), (per k).1, mul_one]
  have y2 : ∀ k : ℕ, e (-((ζ + k * (b⁻¹ - b)) / b)) = e (-(ζ / b)) * e (-1 / b ^ 2) ^ k := fun k => by
    rw [← pw, ← e_add, show -((ζ + k * (b⁻¹ - b)) / b) = -(ζ / b) + k * (-1 / b ^ 2) + k by
      field_simp; ring, e_add _ k, (per k).2, mul_one]
  have df : ∀ q : ℂ, ‖q‖ < 1 → DifferentiableAt ℂ (gA q) 0 ∧ DifferentiableAt ℂ (gB q) 0 := by
    intro q hq
    have := differentiableOn_gA_gB isOpen_univ (α := fun _ => q) (η := id)
      (differentiableOn_const _) differentiableOn_id fun _ _ => hq
    exact ⟨(this.1 0 trivial).differentiableAt univ_mem, (this.2 0 trivial).differentiableAt univ_mem⟩
  have v0 : ∀ q : ℂ, gA q 0 = 1 ∧ gB q 0 = 0 := by
    intro q
    constructor
    · unfold gA
      rw [tsum_eq_single 0 fun k hk => by rw [zero_pow hk, mul_zero]]
      simp [gCoef, qPochFin]
    · unfold gB
      rw [tsum_eq_single 0 fun k hk => by rw [zero_pow hk, mul_zero]]
      simp [harm]
  have tA := tendsto_geometric_tail (df _ hq).1 (y := e (-(ζ * b))) hR h1
  have tB := tendsto_geometric_tail (df _ hq).2 (y := e (-(ζ * b))) hR h1
  have tA' := tendsto_geometric_tail (df _ hq').1 (y := e (-(ζ / b))) hR h2
  have tB' := tendsto_geometric_tail (df _ hq').2 (y := e (-(ζ / b))) hR h2
  rw [(v0 _).1] at tA tA'
  rw [(v0 _).2] at tB tB'
  simp only [sub_zero] at tB tB'
  have lim : ∀ q : ℂ, ‖q‖ < 1 → ∀ y : ℂ, Tendsto (fun k : ℕ => gA q (y * q ^ k)) atTop (𝓝 1) := by
    intro q hq y
    have t1 : Tendsto (fun k : ℕ => y * q ^ k) atTop (𝓝 0) := by
      simpa using (tendsto_pow_atTop_nhds_zero_of_norm_lt_one hq).const_mul y
    rw [← (v0 q).1]
    exact (df q hq).1.continuousAt.tendsto.comp t1
  have lA := lim _ hq (e (-(ζ * b)))
  have lA' := lim _ hq' (e (-(ζ / b)))
  have inv : Tendsto (fun k : ℕ => ((k : ℂ) + 1)⁻¹) atTop (𝓝 0) := by
    rw [tendsto_zero_iff_norm_tendsto_zero]
    refine tendsto_one_div_add_atTop_nhds_zero_nat.congr fun k => ?_
    rw [norm_inv, show (k : ℂ) + 1 = ((k + 1 : ℝ) : ℂ) by push_cast; ring, norm_real,
      Real.norm_of_nonneg (by positivity), one_div]
  have ratio : Tendsto (fun k : ℕ => (k : ℂ) * ((k : ℂ) + 1)⁻¹) atTop (𝓝 1) := by
    have := (inv.const_sub 1)
    rw [sub_zero] at this
    refine this.congr fun k => ?_
    have : (k : ℂ) + 1 ≠ 0 := by exact_mod_cast k.succ_ne_zero
    field_simp; ring
  have ll := (inv.const_mul (lam (ζ * b) (b ^ 2))).sub (ratio.const_mul ((b⁻¹ - b) / b))
  have T := (((inv.mul (lA'.mul tB)).sub ((inv.mul (lA.mul tB')).const_mul (b ^ 2)⁻¹)).add
    (ll.mul ((tA'.mul lA).add tA))).const_mul (kap b)
  simp only [mul_zero, zero_mul, sub_zero, add_zero] at T
  refine T.congr fun k => ?_
  have hk : (k : ℂ) + 1 ≠ 0 := by exact_mod_cast k.succ_ne_zero
  have l1 : lam ((ζ + k * (b⁻¹ - b)) * b) (b ^ 2) =
      lam (ζ * b) (b ^ 2) - k * ((b⁻¹ - b) / b) := by
    unfold lam; field_simp; ring
  simp only [residueSeries, state_pole hb hi, y1, y2, l1]
  field_simp
  ring

end QOU.QCalculus.GaroufalidisWheelerFigureEight
