import QOU.Core.VolumeConjectureCuts
import QOU.Transcendental.Realisation.ConjectureCutRealisation
import QOU.Transcendental.Realisation.ConjectureCutRealisation.CutsConvergeIff

/-!
# QOU.Transcendental.Realisation.CutOrderRealisation — strict order and positivity on cuts

Bean `qou-tnz2` (owner rulings 2026-12-04, 21:01Z conjectures on cuts). The two
order notions used by `VolumeConjectureFourOneCut` mean what they say at the real
place:

* `cutLt_of_realise_lt`: *if the real point of `c` is below that of `d`, a rational
  upper probe of `c` lies below a rational lower probe of `d`* (`CutLt c d`);
  `realise_lt_of_cutLt` is the converse direction;
* `evalR_pos_of_polyPos`: *a polynomial that is `≥ δ > 0` on a probe box is positive
  at the real point of the tuple.*

Archimedean step: T2 cutLt_of_realise_lt

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Realisation.CutOrderRealisation

open QOU.Core.LawvereCut QOU.Core.ConjectureCutForms QOU.Core.VolumeConjectureCuts
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Realisation.ConjectureCutRealisation

/-- **Real order gives probe order.** -/
theorem cutLt_of_realise_lt (c d : Cut ℚ) (hc : c.Located) (hd : d.Located)
    (h : realise c hc < realise d hd) : CutLt c d := by
  obtain ⟨ε, hε0, hε⟩ := exists_rat_btwn (show (0 : ℝ) < (realise d hd - realise c hc) / 2 by
    linarith)
  obtain ⟨a, b, ha, hb, hab⟩ := hc ε (by exact_mod_cast hε0)
  obtain ⟨a', b', ha', hb', hab'⟩ := hd ε (by exact_mod_cast hε0)
  refine ⟨b, a', hb, ha', ?_⟩
  have h1 := (realise_spec c hc).1 a ha
  have h2 := (realise_spec d hd).2 b' hb'
  have h3 : (b : ℝ) - a ≤ ε := by exact_mod_cast hab
  have h4 : (b' : ℝ) - a' ≤ ε := by exact_mod_cast hab'
  have : (b : ℝ) < a' := by linarith
  exact_mod_cast this

/-- **Probe order gives real order.** -/
theorem realise_lt_of_cutLt (c d : Cut ℚ) (hc : c.Located) (hd : d.Located)
    (h : CutLt c d) : realise c hc < realise d hd := by
  obtain ⟨q, r, hq, hr, hqr⟩ := h
  have h1 := (realise_spec c hc).2 q hq
  have h2 := (realise_spec d hd).1 r hr
  have : (q : ℝ) < r := by exact_mod_cast hqr
  linarith

/-- **Positivity on a probe box is positivity at the real point.** -/
theorem evalR_pos_of_polyPos {n : ℕ} (P : MvPolynomial (Fin n) ℚ) (c : Fin n → Cut ℚ)
    (hc : ∀ i, (c i).Located) (hP : PolyPos P c) : 0 < evalR P (realiseTuple c hc) := by
  set x := realiseTuple c hc with hx
  obtain ⟨δ, hδ, a, b, hab, hPb⟩ := hP
  by_contra hneg
  push_neg at hneg
  have hcont := (continuous_evalR P).continuousAt (x := x)
  rw [Metric.continuousAt_iff] at hcont
  obtain ⟨η, hη, hη'⟩ := hcont (δ : ℝ) (by exact_mod_cast hδ)
  have hr : ∀ i, ∃ r : ℚ, |(r : ℝ) - x i| < η / 2 := fun i => by
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show x i - η / 2 < x i + η / 2 by linarith)
    exact ⟨r, abs_sub_lt_iff.mpr ⟨by linarith, by linarith⟩⟩
  choose r hr using hr
  set y : Fin n → ℚ := fun i => max (a i) (min (b i) (r i))
  have hyb : ∀ i, a i ≤ y i ∧ y i ≤ b i := fun i =>
    ⟨le_max_left _ _, max_le ((realise_mem_box hc hab i).1.trans (realise_mem_box hc hab i).2
      |> fun h => by exact_mod_cast h) (min_le_left _ _)⟩
  have hyx : ∀ i, |(y i : ℝ) - x i| < η / 2 := fun i => by
    have := abs_clamp_sub_le (r := (r i : ℝ)) (realise_mem_box hc hab i).1
      (realise_mem_box hc hab i).2
    have hcast : ((y i : ℚ) : ℝ) = max (a i : ℝ) (min (b i : ℝ) (r i : ℝ)) := by
      simp [y]
    rw [hcast]
    exact lt_of_le_of_lt this (hr i)
  have hdist : dist (fun i => (y i : ℝ)) x < η := by
    rw [dist_pi_lt_iff hη]
    intro i
    rw [Real.dist_eq]
    linarith [hyx i]
  have h1 := hη' hdist
  rw [Real.dist_eq, evalR_cast] at h1
  have h2 := hPb y hyb
  have : (δ : ℝ) ≤ (MvPolynomial.eval y P : ℝ) := by exact_mod_cast h2
  have := (abs_sub_lt_iff.mp h1).1
  linarith

end QOU.Transcendental.Realisation.CutOrderRealisation
