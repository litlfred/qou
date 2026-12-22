import QOU.Transcendental.MassTheory.DilogPartBOffResonance.ExistsOffResonance
import QOU.Transcendental.MassTheory.DilogPartBOffResonance.RegLogEq
import QOU.Transcendental.MassTheory.DilogPartBOffResonance.RegSumLimit

/-!
# The regularised dilogarithm limit past the branch point, off the resonances

Bean `qou-icx5`. For `0 < x < 1` and `q > 1` the arguments `x qᵏ` cross the branch point `1`
of the logarithm. With `regLog` the logarithm of `Φ_n(x; q)`, less the pole and the phase of
each negative factor,
`(1 - q) · regLog x q n → Li₂(x) - π²/3` as `q → 1⁺`, `n (q - 1) → ∞`,
uniformly over the `q` with `|1 - x qᵏ| ≥ η (q - 1)` for `k < n`.

Relation to the earlier assembly. `tendsto_partB_total_joint_of_no_resonance` and
`ae_partB_total_tendsto` prove the same value for the difference of the positive part and
the tail `∑ log (1 - q⁻ʲ)`. That tail is the negative part of the product only when the
crossing falls exactly on a power of `q`. Here the crossing is wherever `x` puts it, `n` is
finite, and the sum is the one obtained from the product itself.

Steps: `regSum_split` (exact identity), `regSum_limit` (the limit), `regLog_eq` (phases and
poles), `exists_offResonance` (the condition on `q` holds for `q` arbitrarily close to `1`).

Literature: the limit below the branch point is the classical one of L. D. Faddeev and
R. M. Kashaev, *Quantum dilogarithm*, Mod. Phys. Lett. A 9 (1994), 427-434.
-/

set_option autoImplicit false

namespace QOU.Archimedean

/-- **The regularised Faddeev limit past the branch point, off the resonances.** -/
-- Ref: [leitner2026] thm:dilogarithm-archimedean-limit
-- Ref: [faddeev1994] https://doi.org/10.1142/S0217732394002793
theorem regLog_limit {x η : ℝ} (hx0 : 0 < x) (hx1 : x < 1) (hη : 0 < η) :
    ∀ ε > (0 : ℝ), ∃ δ > (0 : ℝ), ∀ (q : ℝ) (n : ℕ),
      1 < q → q < 1 + δ → δ⁻¹ < n * (q - 1) →
      (∀ k < n, η * (q - 1) ≤ |1 - x * q ^ k|) →
        ‖(1 - q : ℂ) * regLog x q n
          - ((QPochhammer.LiTwo x - Real.pi ^ 2 / 3 : ℝ) : ℂ)‖ < ε := by
  intro ε hε
  obtain ⟨δ, hδ, h⟩ := regSum_limit hx0 hx1 hη ε hε
  refine ⟨δ, hδ, fun q n h1 h2 h3 h4 => ?_⟩
  have e : (1 - q : ℂ) * regLog x q n - ((QPochhammer.LiTwo x - Real.pi ^ 2 / 3 : ℝ) : ℂ)
      = (((q - 1) * regSum x q n - (QPochhammer.LiTwo x - Real.pi ^ 2 / 3) : ℝ) : ℂ) := by
    rw [regLog_eq]; push_cast; ring
  rw [e, Complex.norm_real, Real.norm_eq_abs]
  exact h q n h1 h2 h3 h4

end QOU.Archimedean
