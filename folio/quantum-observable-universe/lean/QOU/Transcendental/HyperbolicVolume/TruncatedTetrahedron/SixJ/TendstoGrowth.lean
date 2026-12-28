import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.AbsTermNonneg
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.AbsTermPosAndLog
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.EventuallyExistsIndex
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.EventuallyRanges
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.LogAbsSixJ
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.NormTrailingCoeff
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoExcess
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoHalfSum
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoLogRacah
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.SixJ.TendstoLogRegFact

/-!
# The growth of the 6j-symbols

Archimedean step: T3 tendsto_growth

-- Ref: [costantino2007] F. Costantino, 6j-symbols, hyperbolic structures and the volume
--   conjecture, Theorems 1.2, 2.5 and 3.9.
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology Real BlochWignerLobachevsky QOU.FluidDynamics

variable {θ : Fin 6 → ℝ} {c : ℕ → Fin 6 → ℕ}

/-- **The growth of the `6j`-symbols** of hyperbolic type at `exp(2πi/n)` is `sixJRate θ x`, where
`x` is the point of `racahInterval θ` at which the phase function is largest.
Cited result: arxiv-math-0611399v4#theorem:1.2 (part; the rest, the volume formula for
truncated tetrahedra, is in `sixJVolume`) -/
theorem tendsto_growth (hθ : IsHyperbolicType θ) (hc : ∀ n i, Admissible (c n ∘ triple i))
    (h : ∀ i, Tendsto (fun n : ℕ => (c n i : ℝ) / 2 / n) atTop (𝓝 (θ i))) {x : ℝ}
    (hx : x ∈ racahInterval θ) (hmax : IsMaxOn (phase θ) (racahInterval θ) x) :
    Tendsto (fun n => growth n (c n)) atTop (𝓝 (sixJRate θ x)) := by
  have hr := eventually_ranges hθ hc h
  have hone : Tendsto (fun n : ℕ => (1 : ℝ) / n) atTop (𝓝 0) :=
    tendsto_one_div_atTop_nhds_zero_nat
  have l0 : Tendsto (fun n : ℕ => π / n * log (regFact n 1)) atTop (𝓝 0) := by
    have := tendsto_log_regFact (k := fun _ => 1) (κ := 0)
      ((eventually_ge_atTop 1).mono fun n hn => by show 1 < 2 * n; omega) (by simpa using hone)
    simpa using this
  have l1 : ∀ i j, Tendsto (fun n : ℕ => π / n * log (regFact n (excess (c n ∘ triple i) j)))
      atTop (𝓝 (-Lob (π * (triSum θ i - 2 * θ (triple i j))))) := fun i j =>
    tendsto_log_regFact (hr.mono fun n hn => by have := hn.2.2.2.2 i j; omega)
      (tendsto_excess hc h i j)
  have l2 : ∀ i, Tendsto (fun n : ℕ => π / n * log (regFact n (halfSum (c n ∘ triple i) + 1)))
      atTop (𝓝 (-Lob (π * triSum θ i))) := fun i =>
    tendsto_log_regFact (hr.mono fun n hn => hn.2.2.1 i) (by
      simpa [add_div] using (tendsto_halfSum hc h i).add hone)
  have l3 : Tendsto (fun n : ℕ => π * (log (n : ℝ) / n)) atTop (𝓝 0) := by
    simpa using ((isLittleO_log_id_atTop.tendsto_div_nhds_zero).comp
      tendsto_natCast_atTop_atTop).const_mul π
  have hlim := (((l0.const_mul 2).add (tendsto_finset_sum Finset.univ fun i _ =>
    (tendsto_finset_sum Finset.univ fun j _ => l1 i j).sub (l2 i))).add
      ((tendsto_log_racah hθ hc h hx hmax).const_mul 2)).sub (l3.const_mul 2)
  have e : 2 * 0 + ∑ i, (∑ j, -Lob (π * (triSum θ i - 2 * θ (triple i j))) -
      -Lob (π * triSum θ i)) + 2 * phase θ x - 2 * 0 = sixJRate θ x := by
    rw [sixJRate, mul_zero, zero_add, sub_zero]
    congr 1
    exact Finset.sum_congr rfl fun i _ => by rw [Finset.sum_neg_distrib]; ring
  rw [e] at hlim
  refine hlim.congr' ?_
  filter_upwards [hr, eventually_exists_index hθ hc h one_pos hx]
    with n ⟨hn, h1, h1', h2, h3⟩ ⟨z, hz, hz2, _⟩
  have hS : 0 < ∑ z ∈ racahRange (c n), absTerm n (c n) z :=
    (absTerm_pos_and_log h2 hz hz2).1.trans_le
      (Finset.single_le_sum (fun z _ => absTerm_nonneg n (c n) z) hz)
  rw [growth, norm_trailingCoeff hn (hc n) h1 h1' h2 h3 hS.ne', log_absSixJ hn h1' h3 hS]

end QOU.HyperbolicVolume.TruncatedTetrahedron
