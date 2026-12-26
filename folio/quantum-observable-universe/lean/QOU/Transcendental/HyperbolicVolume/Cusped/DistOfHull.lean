import QOU.Transcendental.HyperbolicVolume.Cusped.Horofunction
import QOU.Transcendental.HyperbolicVolume.Cusped.CoshDist
import QOU.Transcendental.HyperbolicVolume.Straightening.QHyp
import MathlibExt.OrderedConeCocycle

/-!
# The part of an ideal simplex outside horoballs is bounded

Let `u i` be null vectors, each the vector of a horoball, and let `p` be a point of `H³` in the convex hull of their
ideal points. If `p` is not deep in any of these horoballs, `e ≤ ⟨u i, p⟩` for each `i`, then the distance of `p` to
any point `x` is bounded in terms of the numbers `⟨u i, x⟩` alone.

**Why.** Let `p = Σ μ i u i` with `μ i ≥ 0`. Then `1 = ⟨p, p⟩ = Σ μ i ⟨u i, p⟩ ≥ e Σ μ i`, so `μ i ≤ 1 / e`, and
`cosh d(p, x) = Σ μ i ⟨u i, x⟩`.

Archimedean step: T3 cosh_dist_le_of_mem_cone
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open QOU.FluidDynamics MathlibExt.OrderedConeCocycle

/-- **The part of an ideal simplex outside horoballs is bounded.** -/
theorem cosh_dist_le_of_mem_cone {ι : Type*} [Fintype ι] {u : ι → ℝ × ℂ × ℝ} {p x : H3} {e : ℝ} (he : 0 < e)
    (h : ∀ i, e ≤ Bf (u i) (hypVec p)) (hx : ∀ i, 0 ≤ Bf (u i) (hypVec x)) (hp : liftH p ∈ cone (K := ℝ) u) :
    Real.cosh (dist p x) ≤ (∑ i, Bf (u i) (hypVec x)) / e := by
  obtain ⟨r, hr, c, hc, hs⟩ := hp
  have hpt := p.pos
  let μ : ι → ℝ := fun i => (r * p.t)⁻¹ * c i
  have hμ0 : ∀ i, 0 ≤ μ i := fun i => mul_nonneg (inv_nonneg.2 (mul_pos hr hpt).le) (hc i)
  have hμ : hypVec p = ∑ i, μ i • u i := by
    simp only [μ, mul_smul, ← Finset.smul_sum]
    rw [← hs, smul_smul, hypVec]
    congr 1
    field_simp
  have hB : ∀ Z, Bf Z (hypVec p) = ∑ i, μ i * Bf Z (u i) := fun Z => by rw [hμ, Bf_sum]
  have h1 : ∑ i, μ i * e ≤ 1 := by
    have := hB (hypVec p)
    rw [Bf_self, Q_hyp] at this
    rw [this]
    exact Finset.sum_le_sum fun i _ => mul_le_mul_of_nonneg_left (by rw [Bf_comm]; exact h i) (hμ0 i)
  rw [← Bf_hypVec, Bf_comm, hB, le_div_iff₀ he, Finset.sum_mul]
  refine Finset.sum_le_sum fun i _ => ?_
  have h2 : μ i * e ≤ 1 :=
    (Finset.single_le_sum (fun j _ => mul_nonneg (hμ0 j) he.le) (Finset.mem_univ i)).trans h1
  calc μ i * Bf (hypVec x) (u i) * e = μ i * e * Bf (u i) (hypVec x) := by rw [Bf_comm]; ring
    _ ≤ 1 * Bf (u i) (hypVec x) := mul_le_mul_of_nonneg_right h2 (hx i)
    _ = _ := one_mul _

end QOU.HyperbolicVolume
