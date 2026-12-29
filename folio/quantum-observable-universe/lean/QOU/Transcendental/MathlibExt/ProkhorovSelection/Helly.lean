/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import Mathlib.MeasureTheory.Measure.Stieltjes
import Mathlib.Topology.Sequences
import Mathlib.Topology.Metrizable.Basic

/-!
# Helly's selection theorem

A sequence of monotone functions `ℝ → [0, 1]` has a subsequence that converges to a right-continuous
monotone function at every point where the limit is continuous.

A diagonal argument (compactness of `[0,1]^ℚ`) gives a subsequence that converges at every rational.
The limit `F` is the right-continuous regularisation of the limit on the rationals; at a point of
continuity of `F` the values of the subsequence are squeezed between the limits at nearby rationals.

Archimedean step: T2 `exists_subseq_tendsto_stieltjesFunction`
-/

set_option autoImplicit false

namespace Monotone

open Filter Topology Set

/-- **Helly's selection theorem.** -/
theorem exists_subseq_tendsto_stieltjesFunction (f : ℕ → ℝ → ℝ) (hf : ∀ n, Monotone (f n))
    (h01 : ∀ n x, f n x ∈ Icc (0 : ℝ) 1) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ ∃ F : StieltjesFunction ℝ,
      (∀ x, F x ∈ Icc (0 : ℝ) 1) ∧
      ∀ x, ContinuousAt F x → Tendsto (fun n => f (φ n) x) atTop (𝓝 (F x)) := by
  -- convergence at the rationals
  let u : ℕ → ℚ → Icc (0 : ℝ) 1 := fun n q => ⟨f n q, h01 n q⟩
  obtain ⟨g', φ, hφ, hlim⟩ := CompactSpace.tendsto_subseq u
  let g : ℚ → ℝ := fun q => g' q
  have hg : ∀ q : ℚ, Tendsto (fun n => f (φ n) q) atTop (𝓝 (g q)) := fun q =>
    (continuous_subtype_val.tendsto _).comp ((tendsto_pi_nhds.mp hlim) q)
  have hg01 : ∀ q, g q ∈ Icc (0 : ℝ) 1 := fun q => (g' q).2
  have hgm : ∀ q r : ℚ, q ≤ r → g q ≤ g r := fun q r h =>
    le_of_tendsto_of_tendsto' (hg q) (hg r) fun n => hf _ (by exact_mod_cast h)
  -- the monotone extension to the reals
  let G : ℝ → ℝ := fun x => sSup (g '' {q : ℚ | (q : ℝ) ≤ x})
  have hbdd : ∀ x, BddAbove (g '' {q : ℚ | (q : ℝ) ≤ x}) := fun x =>
    ⟨1, by rintro _ ⟨q, _, rfl⟩; exact (hg01 q).2⟩
  have hne : ∀ x : ℝ, (g '' {q : ℚ | (q : ℝ) ≤ x}).Nonempty := fun x => by
    obtain ⟨q, hq⟩ := exists_rat_lt x
    exact ⟨_, q, hq.le, rfl⟩
  have hGm : Monotone G := fun x y h =>
    csSup_le_csSup (hbdd y) (hne x) (image_mono fun q hq => le_trans hq h)
  have hGq : ∀ q : ℚ, G q = g q := fun q => by
    refine le_antisymm (csSup_le (hne _) ?_) (le_csSup (hbdd _) ⟨q, le_refl (q : ℝ), rfl⟩)
    rintro _ ⟨r, hr, rfl⟩
    exact hgm r q (by exact_mod_cast hr)
  have hG01 : ∀ x, G x ∈ Icc (0 : ℝ) 1 := fun x => by
    obtain ⟨_, q, hq, rfl⟩ := hne x
    exact ⟨(hg01 q).1.trans (le_csSup (hbdd x) ⟨q, hq, rfl⟩),
      csSup_le (hne x) (by rintro _ ⟨r, _, rfl⟩; exact (hg01 r).2)⟩
  let F := hGm.stieltjesFunction
  have hGF : ∀ x, G x ≤ F x := fun x => hGm.le_rightLim le_rfl
  have hFG : ∀ x y, x < y → F x ≤ G y := fun x y h => hGm.rightLim_le h
  refine ⟨φ, hφ, F, fun x => ⟨(hG01 x).1.trans (hGF x),
    (hFG x (x + 1) (by linarith)).trans (hG01 _).2⟩, fun x hx => ?_⟩
  -- squeeze at a point of continuity
  rw [tendsto_order]
  constructor
  · intro a ha
    obtain ⟨y, hyx, hy⟩ : ∃ y < x, a < F y := by
      have h₁ : ∀ᶠ y in 𝓝[<] x, a < F y :=
        (hx.tendsto.mono_left nhdsWithin_le_nhds).eventually (lt_mem_nhds ha)
      obtain ⟨y, hy₁, hy₂⟩ := (h₁.and self_mem_nhdsWithin).exists
      exact ⟨y, hy₂, hy₁⟩
    obtain ⟨q, hyq, hqx⟩ := exists_rat_btwn hyx
    have hq : a < g q := hy.trans_le ((hFG y q hyq).trans (hGq q).le)
    filter_upwards [(hg q).eventually (lt_mem_nhds hq)] with n hn
    exact hn.trans_le (hf _ hqx.le)
  · intro a ha
    obtain ⟨y, hxy, hy⟩ : ∃ y > x, F y < a := by
      have h₁ : ∀ᶠ y in 𝓝[>] x, F y < a :=
        (hx.tendsto.mono_left nhdsWithin_le_nhds).eventually (gt_mem_nhds ha)
      obtain ⟨y, hy₁, hy₂⟩ := (h₁.and self_mem_nhdsWithin).exists
      exact ⟨y, hy₂, hy₁⟩
    obtain ⟨q, hxq, hqy⟩ := exists_rat_btwn hxy
    have hq : g q < a := (((hGq q).ge.trans (hGF q)).trans (F.mono hqy.le)).trans_lt hy
    filter_upwards [(hg q).eventually (gt_mem_nhds hq)] with n hn
    exact (hf _ hxq.le).trans_lt hn

end Monotone
