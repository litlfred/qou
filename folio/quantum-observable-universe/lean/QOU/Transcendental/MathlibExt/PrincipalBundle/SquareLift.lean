import Mathlib.Topology.UnitInterval
import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
import QOU.Transcendental.MathlibExt.PrincipalBundle

/-!
# A principal bundle has a section over a square

`exists_lift_square`: a continuous map `f` of the plane into `X` lifts to `P` over the square
`[−1, 1] × [−1, 1]`.

## The argument

If `f` lifts over `A × [a, b]` and over `A × [b, c]`, it lifts over `A × [a, c]`. On the
common side `A × {b}` the two lifts differ by a continuous function `γ` with values in `G`.
Extend `γ` to be constant in the second variable and multiply the second lift by it. By Lebesgue's
lemma the square is a grid of cells, each of which `f` maps into the domain of one local section.
Gluing the cells of a column and then the columns gives the lift.

Archimedean step: T3 exists_lift_square
-/

namespace PrincipalBundle

open Set Topology

variable {G P X : Type*} [Group G] [TopologicalSpace G] [TopologicalSpace P] [TopologicalSpace X]
  [MulAction G P] [ContinuousSMul G P]

/-- **A map of the plane into the base lifts over the square.** -/
theorem exists_lift_square {π : P → X} (hπ : IsPrincipalBundle G π) {f : ℝ × ℝ → X}
    (hf : Continuous f) : LiftsOn π f (Icc (-1) 1 ×ˢ Icc (-1) 1) := by
  -- two lifts over adjacent strips glue to one
  have glue : ∀ (f : ℝ × ℝ → X) (A : Set ℝ) (a b c : ℝ), a ≤ b → b ≤ c →
      LiftsOn π f (A ×ˢ Icc a b) → LiftsOn π f (A ×ˢ Icc b c) → LiftsOn π f (A ×ˢ Icc a c) := by
    intro f A a b c hab hbc h₁ h₂
    obtain ⟨F₁, c₁, e₁⟩ := h₁
    obtain ⟨F₂, c₂, e₂⟩ := h₂
    obtain ⟨τ, hτ, hτ'⟩ := hπ.translation
    -- the transition function on the common side, constant in the second variable
    let γ : ℝ × ℝ → G := fun z => τ (F₂ (z.1, b), F₁ (z.1, b))
    have side₁ : ∀ y ∈ A, (y, b) ∈ A ×ˢ Icc a b := fun y hy => ⟨hy, hab, le_rfl⟩
    have side₂ : ∀ y ∈ A, (y, b) ∈ A ×ˢ Icc b c := fun y hy => ⟨hy, le_rfl, hbc⟩
    have hfib : ∀ y ∈ A, π (F₂ (y, b)) = π (F₁ (y, b)) := fun y hy =>
      (e₂ _ (side₂ y hy)).trans (e₁ _ (side₁ y hy)).symm
    have pr : ∀ S : Set ℝ, ContinuousOn (fun z : ℝ × ℝ => (z.1, b)) (A ×ˢ S) := fun S =>
      (continuous_fst.prodMk continuous_const).continuousOn
    have hγ : ContinuousOn γ (A ×ˢ Icc b c) := hτ.comp
      ((c₂.comp (pr _) fun z hz => side₂ _ hz.1).prodMk
        (c₁.comp (pr _) fun z hz => side₁ _ hz.1)) fun z hz => hfib _ hz.1
    refine ⟨fun z => if z.2 ≤ b then F₁ z else γ z • F₂ z, ?_, fun z hz => ?_⟩
    · refine ContinuousOn.if (p := fun z : ℝ × ℝ => z.2 ≤ b) ?_ ?_ ?_
      · rintro ⟨y, t⟩ ⟨⟨hy, -⟩, ht⟩
        have ht' : t = b := frontier_le_subset_eq continuous_snd continuous_const ht
        subst ht'
        exact (hτ' (F₂ (y, t), F₁ (y, t)) (hfib y hy)).symm
      · refine c₁.mono ?_
        rintro ⟨y, t⟩ ⟨⟨hy, ht⟩, htb⟩
        have : t ≤ b := closure_minimal (fun z hz => hz)
          (isClosed_le continuous_snd continuous_const) htb
        exact ⟨hy, ht.1, this⟩
      · refine (hγ.smul c₂).mono ?_
        rintro ⟨y, t⟩ ⟨⟨hy, ht⟩, htb⟩
        have : b ≤ t := closure_minimal (s := {z : ℝ × ℝ | ¬ z.2 ≤ b}) (t := {z | b ≤ z.2})
          (fun z hz => (not_le.1 hz).le) (isClosed_le continuous_const continuous_snd) htb
        exact ⟨hy, this, ht.2⟩
    · by_cases hb : z.2 ≤ b
      · simp only [hb, if_true]
        exact e₁ z ⟨hz.1, hz.2.1, hb⟩
      · simp only [hb, if_false]
        rw [hπ.proj_smul]
        exact e₂ z ⟨hz.1, (not_le.1 hb).le, hz.2.2⟩
  -- hence lifts over the cells of a subdivision glue to a lift over the whole strip
  have steps : ∀ (f : ℝ × ℝ → X) (A : Set ℝ) (a δ : ℝ), 0 ≤ δ → ∀ n : ℕ,
      (∀ i ≤ n, LiftsOn π f (A ×ˢ Icc (a + i * δ) (a + (i + 1) * δ))) →
        LiftsOn π f (A ×ˢ Icc a (a + (n + 1) * δ)) := by
    intro f A a δ hδ n
    induction n with
    | zero => intro h; simpa using h 0 le_rfl
    | succ n ih =>
        intro h
        have ih := ih fun i hi => h i (hi.trans n.le_succ)
        have hn := h (n + 1) le_rfl
        push_cast at hn ⊢
        exact glue f A _ _ _ (by nlinarith [n.cast_nonneg (α := ℝ)]) (by nlinarith) ih hn
  choose U hU σ hσ hσ' using hπ.local_section
  obtain ⟨ε, hε, hleb⟩ := lebesgue_number_lemma_of_metric (c := fun x => f ⁻¹' interior (U x))
    (isCompact_Icc.prod isCompact_Icc : IsCompact (Icc (-1 : ℝ) 1 ×ˢ Icc (-1 : ℝ) 1))
    (fun x => isOpen_interior.preimage hf)
    (fun z _ => mem_iUnion.2 ⟨f z, mem_interior_iff_mem_nhds.2 (hU _)⟩)
  obtain ⟨n, hn⟩ := exists_nat_gt (2 / ε)
  have hn0 : (0 : ℝ) < n + 1 := by positivity
  set δ : ℝ := 2 / (n + 1) with hδdef
  have hδ : 0 < δ := by positivity
  have hδε : δ < ε := by
    rw [hδdef, div_lt_iff₀ hn0]
    rw [div_lt_iff₀ hε] at hn
    nlinarith
  have hδn : -1 + ((n : ℝ) + 1) * δ = 1 := by
    rw [hδdef]; field_simp; norm_num
  have hbd : ∀ i : ℕ, i ≤ n → -1 + (i : ℝ) * δ ∈ Icc (-1 : ℝ) 1 := fun i hi => by
    have : (i : ℝ) * δ ≤ (n + 1) * δ :=
      mul_le_mul_of_nonneg_right (by exact_mod_cast hi.trans n.le_succ) hδ.le
    exact ⟨by have : 0 ≤ (i : ℝ) * δ := by positivity
              linarith, by linarith⟩
  -- one cell
  have cell : ∀ i ≤ n, ∀ j ≤ n, LiftsOn π f
      (Icc (-1 + (i : ℝ) * δ) (-1 + (i + 1) * δ) ×ˢ Icc (-1 + (j : ℝ) * δ) (-1 + (j + 1) * δ)) := by
    intro i hi j hj
    obtain ⟨x, hx⟩ := hleb (-1 + (i : ℝ) * δ, -1 + (j : ℝ) * δ) ⟨hbd i hi, hbd j hj⟩
    have hsub : ∀ z ∈ Icc (-1 + (i : ℝ) * δ) (-1 + (i + 1) * δ) ×ˢ
        Icc (-1 + (j : ℝ) * δ) (-1 + (j + 1) * δ), f z ∈ U x := by
      rintro ⟨s, t⟩ ⟨hs, ht⟩
      refine interior_subset (hx ?_)
      simp only [mem_Icc] at hs ht
      rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq, abs_lt, abs_lt]
      refine ⟨⟨?_, ?_⟩, ?_, ?_⟩ <;> dsimp only <;> linarith
    exact ⟨σ x ∘ f, (hσ x).comp hf.continuousOn hsub, fun z hz => hσ' x _ (hsub z hz)⟩
  -- the columns
  have col : ∀ i ≤ n, LiftsOn π f
      (Icc (-1 + (i : ℝ) * δ) (-1 + (i + 1) * δ) ×ˢ Icc (-1 : ℝ) 1) := fun i hi => by
    have := steps f _ _ δ hδ.le n (cell i hi)
    rwa [hδn] at this
  -- the square, with the two variables exchanged
  have swap : ∀ {S T : Set ℝ} {f : ℝ × ℝ → X}, LiftsOn π f (S ×ˢ T) →
      LiftsOn π (f ∘ Prod.swap) (T ×ˢ S) := by
    rintro S T f ⟨F, hF, hF'⟩
    exact ⟨F ∘ Prod.swap, hF.comp continuous_swap.continuousOn fun z hz => ⟨hz.2, hz.1⟩,
      fun z hz => hF' _ ⟨hz.2, hz.1⟩⟩
  have := swap (steps _ _ _ δ hδ.le n fun i hi => swap (col i hi))
  rw [hδn] at this
  simpa [Function.comp_def] using this

end PrincipalBundle
