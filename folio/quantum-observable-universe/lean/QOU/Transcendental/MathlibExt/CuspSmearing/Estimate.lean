/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import QOU.Transcendental.MathlibExt.CuspSmearing.Compare
import QOU.Transcendental.MathlibExt.Smearing.MeasureMean
import MathlibExt.CuspChains.SmearPairing

/-!
# Smeared cycles of cusp tuples with almost maximal volume

Let `G` be a group with a bi-invariant measure, acting on `Y`, and let `Γ` act on `Y` through `G` with
finite covolume. For each cusp `c` let `β c y` be the signed distance of a point `y` to the horoball of
`c`, negative inside. Let `κ` be a rounding of points to cusps such that `y` is within `C` of the
horoball of `κ y`. Let `F` be a `Γ`-invariant alternating function on tuples of cusps with values at
most `V`, such as the signed volume of ideal simplices.

Suppose that for each `V₀ < V` and `r` there is a tuple `v`, congruent to its reflection along all
faces, so that `F s ≥ V₀` whenever the points `g v i` are within `C` of the horoballs of `s i` and
the centre `g p` lies at depth at most `r` in these (`Cuspidal`). Then for each `V₀ < V` there is a cycle `w` of
cusp tuples with `F w ≥ V₀ ‖w‖` and `F w > 0` (`exists_smeared_cycle`).

**Why.** Smear `v`. Where `g p` is not deep in a horoball, `F ≥ V₀`. The set of `g` for which `g p`
is deeper than `r` is small modulo `Γ` for large `r`, as the covolume is finite, while the rest does
not become small.

Archimedean step: T3 exists_smeared_cycle
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.CuspChains

open MeasureTheory Set Finsupp Filter MathlibExt.OrbitChains MathlibExt.Smearing GromovNorm

/-- For each `V₀ < V` and all bounds `C`, `r` there is a tuple `v`, congruent to its reflection along
all faces, with `F s ≥ V₀` whenever `g v i` is within `C` of the horoball of `s i` and `g p` is at
depth at most `r` in it. -/
def Cuspidal (G : Type) {S Y : Type} [Group G] [MulAction G Y] {n : ℕ} (β : S → Y → ℝ) (p : Y)
    (σ : Equiv.Perm (Fin n)) (F : (Fin n → S) → ℝ) (V : ℝ) : Prop :=
  ∀ V₀ < V, ∀ C r : ℝ, ∃ v : Fin n → Y,
    (∀ i : Fin n, ∃ a : G, ∀ j, j ≠ i → a • v j = v (σ j)) ∧
    ∀ (g : G) (s : Fin n → S), (∀ i, β (s i) (g • v i) ≤ C ∧ -r ≤ β (s i) (g • p)) → V₀ ≤ F s

variable {G Γ S Y : Type} [Group G] [MeasurableSpace G] [MeasurableMul G] (μ : Measure G)
  [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [Group Γ] [Countable Γ] [Countable S]
  [MulAction G Y] [MulAction Γ Y] [MulAction Γ S]

/-- **Smeared cycles of cusp tuples with almost maximal volume.** -/
theorem exists_smeared_cycle (K : Rounding Γ S Y (measureMean μ)) (φ : Γ → G)
    (hφ : ∀ γ (y : Y), φ γ • y = γ • y) {β : S → Y → ℝ} (hβ : ∀ (γ : Γ) c y, β (γ • c) (γ • y) = β c y)
    {p : Y} (hβm : ∀ c, Measurable fun g : G => β c (g • p)) (hb : ∀ y, ∃ r, ∀ c, -r ≤ β c y)
    {C₀ : ℝ} (hC : ∀ y, β (K.κ y) y ≤ C₀)
    {D : Set G} (hD : MeasurableSet D) (hDf : μ D ≠ ⊤) (hDc : ∀ g, ∃ γ, φ γ * g ∈ D)
    {U : Set G} (hU : MeasurableSet U) (hU0 : 0 < μ U)
    (hUd : ∀ γ γ', ∀ g ∈ U, ∀ g' ∈ U, φ γ * g = φ γ' * g' → γ = γ')
    {r₀ : ℝ} (hUr : ∀ g ∈ U, ∀ c, -r₀ ≤ β c (g • p))
    {n : ℕ} {F : (Fin (n + 3) → S) → ℝ} (hF : ∀ (g : Γ) s, F (g • s) = F s)
    {σ : Equiv.Perm (Fin (n + 3))} (hσ : ∀ s, F (s ∘ σ) = - F s)
    (hF0 : ∀ s, ¬ Function.Injective s → F s = 0) {V : ℝ} (hV : ∀ s, |F s| ≤ V)
    (h : Cuspidal G β p σ F V) {V₀ : ℝ} (h0 : 0 ≤ V₀) (hV₀ : V₀ < V) :
    ∃ w : C ℝ S (n + 3), d ℝ S (n + 2) w ∈ rel ℝ Γ S (n + 2) ∧ 0 < linearCombination ℝ F w ∧
      V₀ * l1 w ≤ linearCombination ℝ F w := by
  obtain ⟨V₁, hV1, hV1'⟩ := exists_between hV₀
  -- the deep part
  let B : ℕ → Set G := fun N => {g | ∃ c, β c (g • p) < -N}
  have hBm : ∀ N, MeasurableSet (B N) := fun N => by
    have : B N = ⋃ c, {g | β c (g • p) < -N} := by ext; simp [B]
    rw [this]
    exact MeasurableSet.iUnion fun c => measurableSet_lt (hβm c) measurable_const
  have hBinv : ∀ N γ g, g ∈ B N → φ γ * g ∈ B N := fun N γ g ⟨c, hc⟩ =>
    ⟨γ • c, by rwa [mul_smul, hφ, hβ]⟩
  have hU1 : μ U ≠ ⊤ := ne_top_of_le_ne_top hDf
    (measure_le_of_translates μ φ hU hD (fun g _ => hDc g) hUd)
  set m := μ.real U with hm
  have hm0 : 0 < m := ENNReal.toReal_pos hU0.ne' hU1
  have hV2 : 0 < V₁ + V := by linarith
  let δ : ℝ := (V₁ - V₀) / 2 * m / (V₁ + V)
  have hδ : 0 < δ := by
    have : 0 < V₁ - V₀ := sub_pos.2 hV1
    positivity
  have hlim : Tendsto (fun N => μ (D ∩ B N)) atTop (nhds 0) := by
    have h1 := tendsto_measure_iInter_atTop (μ := μ) (s := fun N => D ∩ B N)
      (fun N => (hD.inter (hBm N)).nullMeasurableSet)
      (fun N N' hN g hg => ⟨hg.1, hg.2.imp fun c hc => hc.trans_le
        (neg_le_neg (Nat.cast_le.2 hN))⟩) ⟨0, measure_ne_top_of_subset inter_subset_left hDf⟩
    have h2 : ⋂ N, D ∩ B N = ∅ := eq_empty_iff_forall_notMem.2 fun g hg => by
      obtain ⟨r, hr⟩ := hb (g • p)
      obtain ⟨N, hN⟩ := exists_nat_ge r
      obtain ⟨c, hc⟩ := (mem_iInter.1 hg N).2
      linarith [hr c]
    rwa [h2, measure_empty] at h1
  obtain ⟨N, hN, hNr⟩ := ((hlim.eventually (gt_mem_nhds (ENNReal.ofReal_pos.2 hδ))).and
    (tendsto_natCast_atTop_atTop.eventually_ge_atTop r₀)).exists
  obtain ⟨v, hv, hvF⟩ := h V₁ hV1' C₀ N
  refine ⟨K.smear v (v ∘ σ), K.d_smear fun i => ?_, ?_⟩
  · obtain ⟨a, ha⟩ := hv i
    exact ⟨a, fun j => ha _ (Fin.succAbove_ne i j)⟩
  -- the pieces
  let T := (K.fin v).toFinset
  let A : Tup Γ S (n + 3) → Set G := fun x => K.cells v x.out
  have hT : ∀ x ∈ T, NC x.out := fun x hx => by
    obtain ⟨g, hg, rfl⟩ := (K.fin v).mem_toFinset.1 hx
    obtain ⟨γ, h⟩ := exists_out (Γ := Γ) fun i => K.κ (g • v i)
    exact h ▸ hg.smul γ
  have hA : ∀ x ∈ T, MeasurableSet (A x) ∧ μ (A x) ≠ ⊤ := fun x hx => K.P_cells v (hT x hx)
  have hcoe : ∀ x ∈ T, K.coeff v x = μ.real (A x) := fun x hx => by
    conv_lhs => rw [← otup_out x]
    rw [K.coeff_otup, K.weight_eq (hT x hx)]; rfl
  have hround : ∀ γ g, (fun i => K.κ ((φ γ * g) • v i)) = γ • fun i => K.κ (g • v i) :=
    fun γ g => funext fun i => by rw [mul_smul, hφ, K.equi]; rfl
  have hdisj : ∀ x ∈ T, ∀ x' ∈ T, ∀ γ γ', ∀ g ∈ A x, ∀ g' ∈ A x', φ γ * g = φ γ' * g' →
      x = x' ∧ γ = γ' := fun x hx x' hx' γ γ' g hg g' hg' he => by
    have e : γ • x.out = γ' • x'.out := by
      rw [← (funext hg : (fun i => K.κ (g • v i)) = x.out),
        ← (funext hg' : (fun i => K.κ (g' • v i)) = x'.out), ← hround, ← hround, he]
    have e1 : x = x' := by rw [← otup_out x, ← otup_out x', ← otup_smul γ, e, otup_smul]
    subst e1
    refine ⟨rfl, ?_⟩
    have := K.free.eq_one (hT x hx) (g := γ'⁻¹ * γ) (by rw [mul_smul, e, inv_smul_smul])
    exact (inv_mul_eq_one.1 this).symm
  have hsub : (K.coeff v).support ⊆ T := fun x hx => by
    obtain ⟨s, rfl⟩ := Quotient.mk''_surjective x
    obtain ⟨hs, g, hg⟩ := K.exists_of_weight_ne_zero (Finsupp.mem_support_iff.1 hx)
    have e : (fun i => K.κ (g • v i)) = s := funext hg
    exact (K.fin v).mem_toFinset.2 ⟨g, e.symm ▸ hs, congrArg (otup Γ) e.symm⟩
  have hpd : ∀ E : Set G, (T : Set (Tup Γ S (n + 3))).PairwiseDisjoint fun x => A x ∩ E :=
    fun E x hx x' hx' hne => disjoint_left.2 fun g hg hg' =>
      hne (hdisj x hx x' hx' 1 1 g hg.1 g hg'.1 rfl).1
  -- the weight is not small
  have hW : m ≤ ∑ x ∈ T, μ.real (A x) := by
    have h1 : μ U ≤ μ (⋃ x ∈ T, A x) := by
      refine measure_le_of_translates μ φ hU (T.measurableSet_biUnion fun x hx => (hA x hx).1)
        (fun g hg => ?_) hUd
      have h2 : V₁ ≤ F fun i => K.κ (g • v i) := hvF g _ fun i =>
        ⟨hC _, (neg_le_neg hNr).trans (hUr g hg _)⟩
      have h3 : NC fun i => K.κ (g • v i) := by
        by_contra hn
        have := hF0 (fun i => K.κ (g • v i)) fun hi => hn ⟨0, 1, hi.ne zero_ne_one⟩
        linarith
      obtain ⟨γ, h4⟩ := exists_out (Γ := Γ) fun i => K.κ (g • v i)
      refine ⟨γ, mem_iUnion₂.2 ⟨otup Γ fun i => K.κ (g • v i),
        (K.fin v).mem_toFinset.2 ⟨g, h3, rfl⟩, fun i => ?_⟩⟩
      rw [← h4, ← hround]
    have h2 : μ (⋃ x ∈ T, A x) = ∑ x ∈ T, μ (A x) := measure_biUnion_finset
      (by simpa using hpd univ) fun x hx => (hA x hx).1
    rw [hm]
    simp only [Measure.real]
    rw [← ENNReal.toReal_sum fun x hx => (hA x hx).2, ← h2]
    exact ENNReal.toReal_mono (h2 ▸ ENNReal.sum_ne_top.2 fun x hx => (hA x hx).2) h1
  -- the deep part is small
  have hS : ∑ x ∈ T, μ.real (A x ∩ B N) ≤ δ := by
    have h1 : μ (⋃ x ∈ T, A x ∩ B N) ≤ μ (D ∩ B N) := by
      refine measure_le_of_translates μ φ
        (T.measurableSet_biUnion fun x hx => (hA x hx).1.inter (hBm N)) (hD.inter (hBm N))
        (fun g hg => ?_) fun γ γ' g hg g' hg' he => ?_
      · obtain ⟨x, hx, hg⟩ := mem_iUnion₂.1 hg
        obtain ⟨γ, h⟩ := hDc g
        exact ⟨γ, h, hBinv N γ g hg.2⟩
      · obtain ⟨x, hx, hg⟩ := mem_iUnion₂.1 hg
        obtain ⟨x', hx', hg'⟩ := mem_iUnion₂.1 hg'
        exact (hdisj x hx x' hx' γ γ' g hg.1 g' hg'.1 he).2
    have h2 : μ (⋃ x ∈ T, A x ∩ B N) = ∑ x ∈ T, μ (A x ∩ B N) :=
      measure_biUnion_finset (hpd _) fun x hx => (hA x hx).1.inter (hBm N)
    simp only [Measure.real]
    rw [← ENNReal.toReal_sum fun x hx => measure_ne_top_of_subset inter_subset_left (hA x hx).2,
      ← h2]
    exact ENNReal.toReal_le_of_le_ofReal hδ.le (h1.trans hN.le)
  -- each piece
  have hx : ∀ x ∈ T, V₁ * μ.real (A x) - (V₁ + V) * μ.real (A x ∩ B N) ≤ μ.real (A x) * F x.out := by
    intro x hx
    have hle : μ.real (A x ∩ B N) ≤ μ.real (A x) := measureReal_mono inter_subset_left (hA x hx).2
    have hn : 0 ≤ μ.real (A x ∩ B N) := measureReal_nonneg
    by_cases he : A x ⊆ B N
    · rw [inter_eq_left.2 he]
      nlinarith [neg_le_of_abs_le (hV x.out), measureReal_nonneg (μ := μ) (s := A x)]
    · obtain ⟨g, hg, hgB⟩ := not_subset.1 he
      have : V₁ ≤ F x.out := hvF g _ fun i =>
        ⟨by rw [← hg i]; exact hC _, not_lt.1 fun h => hgB ⟨_, h⟩⟩
      nlinarith
  have hsum := Finset.sum_le_sum hx
  rw [Finset.sum_sub_distrib, ← Finset.mul_sum, ← Finset.mul_sum] at hsum
  have h1 : ((K.coeff v).sum fun x a => a * F x.out) = ∑ x ∈ T, μ.real (A x) * F x.out := by
    refine (Finsupp.sum_of_support_subset _ hsub (fun x a => a * F x.out)
      fun _ _ => zero_mul _).trans ?_
    exact Finset.sum_congr rfl fun x hx => by rw [hcoe x hx]
  have h2 : ((K.coeff v).sum fun _ a => a) = ∑ x ∈ T, μ.real (A x) := by
    refine (Finsupp.sum_of_support_subset _ hsub (fun _ a => a) fun _ _ => rfl).trans ?_
    exact Finset.sum_congr rfl fun x hx => by rw [hcoe x hx]
  have hl := K.l1_smear_le (fun A => measureMean_nonneg μ A) v σ
  rw [K.pairing_smear hF hσ, h1]
  rw [h2] at hl
  set W := ∑ x ∈ T, μ.real (A x)
  have h3 : (V₁ + V) * ∑ x ∈ T, μ.real (A x ∩ B N) ≤ (V₁ - V₀) / 2 * W := by
    refine (mul_le_mul_of_nonneg_left hS hV2.le).trans ?_
    have : (V₁ + V) * δ = (V₁ - V₀) / 2 * m := by simp only [δ]; field_simp
    rw [this]
    exact mul_le_mul_of_nonneg_left hW (by linarith)
  have hW0 : 0 < W := hm0.trans_le hW
  have h4 : (V₁ + V₀) / 2 * W ≤ ∑ x ∈ T, μ.real (A x) * F x.out := by linarith
  have h5 : 0 < (V₁ + V₀) / 2 * W := mul_pos (by linarith) hW0
  refine ⟨by linarith, (mul_le_mul_of_nonneg_left hl h0).trans ?_⟩
  nlinarith

end MathlibExt.CuspChains
