/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.FaddeevContour.IntegrandRelations
import QOU.Transcendental.MathlibExt.FaddeevContour.StateIntegral
import QOU.Transcendental.MathlibExt.SeparatedContour.Linear
import QOU.Transcendental.MathlibExt.RamanujanMaster.ExpDecay
import Mathlib.MeasureTheory.Integral.Asymptotics

/-!
# Two relations of the state integral

Archimedean step: T3 `stateIntegral_relations`
-/

set_option autoImplicit false

open Set Filter Topology MeasureTheory

namespace Complex.Faddeev

attribute [local irreducible] extension

open QCalculus.ContiguityDescent (linProd)

variable {ι : Type*} [Fintype ι] {b z : ℂ} {A B : ι → ℂ} {x : ℝ}

theorem integrable_line (hb : 0 < b.re) (h0 : z.re < 0) (h1 : (∑ j, B j - ∑ i, A i).re < z.re) (hx : Offset b A B x) :
    Integrable fun s : ℝ => integrand b z A B (x + s * I) := by
  have hline : ∀ s : ℝ, ((x : ℂ) + s * I).re = x := fun s => by simp
  obtain ⟨C, hC, δ, hδ, Y, hT⟩ := integrand_tail (l := pure ()) (b := fun _ => b) (z := fun _ => z) (A := fun _ => A)
    (B := fun _ => B) hb (tendsto_pure_nhds _ _) (tendsto_pure_nhds _ _) (tendsto_pure_nhds _ _) (tendsto_pure_nhds _ _)
    h0 h1 x x
  rw [eventually_pure] at hT
  have hc : Continuous fun s : ℝ => integrand b z A B (x + s * I) := by
    rw [continuous_iff_continuousAt]
    exact fun s => ContinuousAt.comp (g := integrand b z A B) (f := fun s : ℝ => (x : ℂ) + s * I)
      (analyticAt_integrand_left hb (fun h => hx.2 _ h (hline s)) (not_mem_rightPoles hb hx.1 (hline s).le)).continuousAt
      (by fun_prop)
  refine hc.locallyIntegrable.integrable_of_isBigO_cocompact (g := fun s => Real.exp (-(δ * |s|))) ?_
    ((RamanujanMaster.integrable_exp_neg_mul_abs hδ).integrableAtFilter _)
  refine Asymptotics.IsBigO.of_bound C ?_
  have : ∀ᶠ s : ℝ in cocompact ℝ, Y ≤ |s| := tendsto_norm_cocompact_atTop.eventually (eventually_ge_atTop Y)
  filter_upwards [this] with s hs
  have := hT ((x : ℂ) + s * I) (hline s).ge (hline s).le (by simpa using hs)
  simpa [abs_of_pos (Real.exp_pos _)] using this

theorem eventually_not_mem_leftPoles (hb : 0 < b.re) (B : ι → ℂ) (p : ℂ) : ∀ᶠ w in 𝓝[≠] p, w ∉ leftPoles b B := by
  have h1 : ∀ᶠ w in 𝓝[≠] p, p.re - 1 < w.re :=
    (continuous_re.continuousAt.eventually (lt_mem_nhds (by linarith))).filter_mono nhdsWithin_le_nhds
  have hc : IsClosed ({w | w ∈ leftPoles b B ∧ p.re - 1 < w.re} \ {p}) :=
    ((finite_leftPoles_gt hb B (p.re - 1)).subset Set.diff_subset).isClosed
  have h3 : ∀ᶠ w in 𝓝[≠] p, w ∉ {w | w ∈ leftPoles b B ∧ p.re - 1 < w.re} \ {p} :=
    mem_nhdsWithin_of_mem_nhds (hc.isOpen_compl.mem_nhds fun h => h.2 rfl)
  filter_upwards [h1, h3, self_mem_nhdsWithin] with w a1 a2 a3 h
  exact a2 ⟨⟨h, a1⟩, a3⟩

theorem eventually_not_mem_rightPoles (hb : 0 < b.re) {A : ι → ℂ} {p : ℂ} (h : p ∉ rightPoles b A) :
    ∀ᶠ w in 𝓝 p, w ∉ rightPoles b A := by
  have : ∀ᶠ w in 𝓝 p, ∀ i, ¬ Pole b (b + b⁻¹ - (w + A i)) := eventually_all.2 fun i =>
    (by fun_prop : ContinuousAt (fun w : ℂ => (b + b⁻¹ - (w + A i), b)) p).eventually (eventually_not_pole hb fun h' => h ⟨i, h'⟩)
  exact this.mono fun w hw ⟨i, h⟩ => hw i h

/-- **The two relations.** The value at `(z, A)` is a combination of values at `(z - l b⁻¹, A + b⁻¹)` in two ways. -/
theorem stateIntegral_relations (hb : 0 < b.re) (h0 : z.re < 0) (h1 : (∑ j, B j - ∑ i, A i).re < z.re)
    (hd : ∀ w ∈ leftPoles b B, w ∉ rightPoles b fun i => A i + b⁻¹) :
    stateIntegral b z A B = ∑ l ∈ Finset.range (Fintype.card ι + 1), (linProd fun i => expMul b⁻¹ (A i)).coeff l *
      stateIntegral b (z - l * b⁻¹) (fun i => A i + b⁻¹) B ∧
    stateIntegral b z A B = ∑ l ∈ Finset.range (Fintype.card ι + 1),
      (expMul b⁻¹ (-z) * (linProd fun i => expMul b⁻¹ (B i)).coeff l) *
        stateIntegral b (z - l * b⁻¹) (fun i => A i + b⁻¹) B := by
  have hbi := inv_re_pos hb
  -- a line that is admissible for all three integrands
  obtain ⟨x, hx, hx'⟩ : ∃ x : ℝ, Offset b (fun i => A i + b⁻¹) B x ∧ ∀ w ∈ leftPoles b B, w.re ≠ x + b⁻¹.re := by
    obtain ⟨x, -, hx⟩ := exists_offset b (fun i : ι ⊕ ι => A (i.elim id id) + b⁻¹)
      (Sum.elim B fun j => B j + b⁻¹) 0
    refine ⟨x, ⟨fun i => hx.1 (Sum.inl i), fun w ⟨j, hj⟩ => hx.2 w ⟨Sum.inl j, hj⟩⟩, fun w ⟨j, hj⟩ h => ?_⟩
    refine hx.2 (w - b⁻¹) ⟨Sum.inr j, ?_⟩ (by rw [sub_re]; linarith)
    simpa using hj
  have hxA : Offset b A B x := ⟨fun i => by have := hx.1 i; rw [add_re] at this; linarith, hx.2⟩
  have hxA' : Offset b A B (x + b⁻¹.re) := ⟨fun i => by have := hx.1 i; rw [add_re (A i)] at this; linarith, hx'⟩
  have hz : ∀ l ∈ Finset.range (Fintype.card ι + 1), (z - l * b⁻¹).re < 0 ∧
      (∑ j, B j - ∑ i, (A i + b⁻¹)).re < (z - l * b⁻¹).re := fun l hl => by
    have h2 : (l : ℝ) ≤ Fintype.card ι := by exact_mod_cast Nat.lt_succ_iff.1 (Finset.mem_range.1 hl)
    have h3 : (l * b⁻¹ : ℂ).re = l * b⁻¹.re := by simp
    have h4 : ((Fintype.card ι : ℂ) * b⁻¹).re = Fintype.card ι * b⁻¹.re := by simp
    rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← sub_sub, sub_re z, sub_re (_ - _), h3, h4]
    have h5 : (0 : ℝ) ≤ l := by positivity
    constructor <;> nlinarith
  have hs : ∀ l ∈ Finset.range (Fintype.card ι + 1), stateIntegral b (z - l * b⁻¹) (fun i => A i + b⁻¹) B =
      SeparatedContour.separatedIntegral (integrand b (z - l * b⁻¹) (fun i => A i + b⁻¹) B) (leftPoles b B) x I :=
    fun l hl => stateIntegral_eq hb (hz l hl).1 (hz l hl).2 hx
  have hfin : {p | p ∈ leftPoles b B ∧ SeparatedContour.side x I p < 0}.Finite := by
    simpa only [side_I, sub_neg] using finite_leftPoles_gt hb B x
  have hline : ∀ s : ℝ, ((x : ℂ) + s * I).re = x := fun s => by simp
  constructor
  · rw [stateIntegral_eq hb h0 h1 hxA, Finset.sum_congr rfl fun l hl => by rw [hs l hl]]
    exact SeparatedContour.separatedIntegral_sum hfin (fun l hl => integrable_line hb (hz l hl).1 (hz l hl).2 hx)
      (fun s => integrand_lower hb (not_mem_rightPoles hb hx.1 (hline s).le)) (fun _ _ p _ => meromorphicAt_integrand hb p)
      (fun p hp => ((eventually_not_mem_rightPoles hb (hd p hp)).filter_mono nhdsWithin_le_nhds).mono
        fun w hw => integrand_lower hb hw)
  · have e : ((x + b⁻¹.re : ℝ) : ℂ) + (b⁻¹.im : ℝ) * I = x + b⁻¹ := by
      conv_rhs => rw [← re_add_im b⁻¹]
      push_cast; ring
    rw [stateIntegral_eq hb h0 h1 hxA', Finset.sum_congr rfl fun l hl => by rw [hs l hl],
      ← SeparatedContour.separatedIntegral_slide _ _ _ _ b⁻¹.im I_ne_zero, e,
      ← SeparatedContour.separatedIntegral_translate (L' := leftPoles b B) b⁻¹ I_ne_zero
        (fun p h => h.imp fun j h => Pole.of_step (Or.inr rfl) (by rwa [add_right_comm] at h))
        (fun p hp h => analyticAt_integrand_left hb h fun h' => hd p hp (h'.imp fun i h' => by
          rwa [add_assoc, add_comm b⁻¹] at h'))
        (fun p _ => meromorphicAt_integrand hb p)]
    exact SeparatedContour.separatedIntegral_sum hfin (fun l hl => integrable_line hb (hz l hl).1 (hz l hl).2 hx)
      (fun s => integrand_translate hb fun h => hx.2 _ h (hline s)) (fun _ _ p _ => meromorphicAt_integrand hb p)
      (fun p _ => (eventually_not_mem_leftPoles hb B p).mono fun w hw => integrand_translate hb hw)

end Complex.Faddeev
