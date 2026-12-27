import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean
import QOU.Transcendental.MathlibExt.KhesinClosed.PolygonMeans

/-!
# Shortest geodesics give the same limit

The linking numbers of the orbits, closed by shortest geodesics, and those of the orbits, closed by
the paths through a middle point, are both near the double sum of the linking numbers of the unit
loops through two points of a chart. One pair of points is good for both
(`exists_compare`). So both numbers have the same limit (`geodesic_limit`).

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u

/-- The triangle inequality through a third function. -/
lemma n1_sub_le {Ω : Type*} [MeasurableSpace Ω] {m : Measure Ω} {f f' s : Ω → ℝ}
    (hf : AEStronglyMeasurable (fun x => f x - s x) m) :
    n1 m (fun x => f x - f' x) ≤ n1 m (fun x => f x - s x) + n1 m fun x => f' x - s x := by
  unfold n1
  rw [← lintegral_add_left' hf.enorm]
  refine lintegral_mono fun x => ?_
  have h1 : f x - f' x = (f x - s x) - (f' x - s x) := by ring
  change ‖f x - f' x‖ₑ ≤ _
  rw [h1]
  exact enorm_sub_le

/-- The double sum over the orbits is measurable. -/
lemma aesm_orbitSum {Ω : Type*} [MeasurableSpace Ω] {m : Measure Ω} {φ ψ : Ω → Ω} {Λ : Ω → ℝ}
    (hφ : MeasurePreserving φ m m) (hψ : MeasurePreserving ψ m m) (hΛ : AEStronglyMeasurable Λ m)
    (T : ℝ × ℝ) : AEStronglyMeasurable (orbitSum φ ψ Λ T) m := by
  unfold orbitSum
  refine Finset.aestronglyMeasurable_fun_sum _ fun i _ =>
    Finset.aestronglyMeasurable_fun_sum _ fun j _ => ?_
  exact hΛ.comp_measurePreserving ((hψ.iterate j).comp (hφ.iterate i))

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
  {k : OpenPartialHomeomorph M R3}

/-- **A random point of the unit ball of a chart.** -/
theorem exists_rand [IsFiniteMeasure ν] (hI : ∀ x : M, extChartAt I x x ∈ interior (range I))
    (hμ : IsVolumeForm μ) (hν : IsVolumeMeasure μ ν) (hk : SmoothChart I k) :
    ∃ (π : Measure M) (C : ℝ≥0∞), IsProbabilityMeasure π ∧ C ≠ ⊤ ∧ Rand ν k 1 C π := by
  have hm := measurableSet_chartCBall k 1
  have h0 : ν (chartCBall k 1) ≠ 0 := fun h => by
    obtain ⟨C, hC, h1⟩ := exists_density_ge hI hμ hν hk 1
    have h2 := h1 _ hm
    rw [h, mul_zero] at h2
    have h3 : IsOpen {z : R3 | nrm z < 1} := isOpen_lt continuous_nrm continuous_const
    have h4 : 0 < volume {z : R3 | nrm z < 1} := h3.measure_pos _ ⟨0, by
      change nrm 0 < 1
      exact lt_of_pow_lt_pow_left₀ 2 zero_le_one (by rw [nrm_sq]; simp)⟩
    refine absurd (h4.trans_le ((measure_mono fun z hz => ?_).trans h2)) (lt_irrefl _)
    have hz' : nrm z ≤ 1 := le_of_lt hz
    refine ⟨⟨hk.symm_mem z, ?_⟩, hz'⟩
    change nrm (k (k.symm z)) ≤ 1
    rwa [hk.right_inv]
  refine ⟨ν[|chartCBall k 1], (ν (chartCBall k 1))⁻¹, cond_isProbabilityMeasure h0,
    ENNReal.inv_ne_top.2 h0, fun A hA => ?_, ae_cond_mem hm⟩
  rw [cond_apply hm]
  exact mul_le_mul_left' (measure_mono inter_subset_right) _

omit [IsManifold I ∞ M] [MeasurableSpace M] [BorelSpace M] in
/-- The paths of two closed orbits that have a linking number do not meet. -/
lemma apart_of_link {g : ℝ → M → M} {c : M → M → ℝ → M} (hc : ∀ x y, c x y 0 = x) {T₁ T₂ : ℝ}
    (hT₁ : 0 < T₁) (hT₂ : 0 < T₂) {x y : M} {n : ℤ}
    (h : Link μ (unitOrbit g c T₁ x) (unitOrbit g c T₂ y) n) :
    Apart (c (g T₁ x) x) (c (g T₂ y) y) := fun s hs t ht e => by
  have p : ∀ {T : ℝ}, 0 < T → ∀ s ∈ Icc (0 : ℝ) 1,
      T / (T + 1) + s * (1 - T / (T + 1)) ∈ Icc (0 : ℝ) 1 := fun {T} hT s hs => by
    have h0 : 0 < T + 1 := by linarith
    have h1 := (div_lt_one h0).2 (lt_add_one T)
    have h2 := div_pos hT h0
    constructor <;> nlinarith [hs.1, hs.2]
  refine h.1 _ (p hT₁ s hs) _ (p hT₂ t ht) ?_
  have e1 := unitOrbit_right (g := g) hT₁ hc x s hs
  have e2 := unitOrbit_right (g := g) hT₂ hc y t ht
  exact e1.trans (e.trans e2.symm)

variable [CompactSpace M] [SimplyConnectedSpace M] [IsFiniteMeasure ν]
  {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M} {c : M → M → ℝ → M} {G : Metric2 I M}

omit [IsFiniteMeasure ν] in
/-- The linking numbers of closed orbits are measurable. -/
lemma aesm_linking (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g)
    (hc : ∀ x y, IsPath I (c x y) x y) (hcm : Measurable fun r : (M × M) × ℝ => c r.1.1 r.1.2 r.2)
    {T₁ T₂ : ℝ} (hT₁ : 0 < T₁) (hT₂ : 0 < T₂) {L : M × M → ℝ}
    (hL : ∀ᵐ p ∂(ν.prod ν), ∃ n : ℤ, Link μ (unitOrbit g c T₁ p.1) (unitOrbit g c T₂ p.2) n ∧
      L p = n) : AEStronglyMeasurable L (ν.prod ν) := by
  have hgs := piecewise_orb h hg
  have pr := flow_pres h hν hg
  have gm : Measurable fun q : ℝ × M => g q.1 q.2 := (continuous_flow_manifold h hν hg).measurable
  have mo : ∀ (T s : ℝ), Measurable fun x => unitOrbit g c T x s := fun T s => by
    unfold unitOrbit closedOrbit
    split_ifs
    · exact gm.comp (measurable_const.prodMk measurable_id)
    · exact hcm.comp (((pr T).measurable.prodMk measurable_id).prodMk measurable_const)
  obtain ⟨L', hL', hLn, -⟩ := exists_linkFun h.interior h.volume (Z := M × M)
    (X := fun p => unitOrbit g c T₁ p.1) (Y := fun p => unitOrbit g c T₂ p.2)
    (fun t _ => (mo _ t).comp measurable_fst) (fun t _ => (mo _ t).comp measurable_snd)
    (fun p => isLoop_unitOrbit hg.zero hc hT₁ (hgs T₁ p.1))
    fun p => isLoop_unitOrbit hg.zero hc hT₂ (hgs T₂ p.2)
  refine hL'.aestronglyMeasurable.congr ?_
  filter_upwards [hL] with p ⟨n, hn, e⟩
  rw [e, hLn p n hn]

variable (hk : SmoothChart I k) (hρ : Legs I ν k ρ) (hν : IsVolumeMeasure μ ν) (h : IsFieldOn I μ ξ)
  (hg : IsFlow ξ g) (hG : IsMetric G) (hc : IsGeodesicSystem G c)

include hk hρ hν h hg hG hc

/-- **The two kinds of linking numbers differ by at most `C (1 + S + T)` in the mean.** -/
theorem exists_compare (A B : R3) : ∃ K : ℝ≥0∞, K ≠ ⊤ ∧ ∀ T₁ T₂ : ℝ, 0 < T₁ → 0 < T₂ →
    (⌊T₁⌋₊ : ℝ) ≠ T₁ → (⌊T₂⌋₊ : ℝ) ≠ T₂ → ∀ N N' : M × M → ℝ,
      AEStronglyMeasurable N (ν.prod ν) → AEStronglyMeasurable N' (ν.prod ν) →
      (∀ᵐ p ∂(ν.prod ν), ∃ n : ℤ, Link μ (unitOrbit g (midPath k ρ A B) T₁ p.1)
        (unitOrbit g (midPath k ρ A B) T₂ p.2) n ∧ N p = n) →
      (∀ᵐ p ∂(ν.prod ν), ∃ n : ℤ, Link μ (unitOrbit g c T₁ p.1)
        (unitOrbit g c T₂ p.2) n ∧ N' p = n) →
      n1 (ν.prod ν) (fun p => N' p - N p) ≤ K * ENNReal.ofReal (1 + T₁ + T₂) := by
  have hI := h.interior
  have hμ := h.volume
  obtain ⟨π, C, _, hC, hπ⟩ := exists_rand hI hμ hν hk
  obtain ⟨K₁, hK₁, err⟩ := geodesic_error hk hρ hν h hg hG hc hC hπ
  have hps := isPathSystem_midPath (I := I) (ν := ν) hI hk hρ A B
  choose Λ hΛi hΛn E hE using fun (w : M × M) (hw : coo k 1 w.1 ≠ coo k 1 w.2) =>
    error_mean hk hρ hI hμ hν h hg A B hw
  let S₀ : ℕ → Set (M × M) := fun m => {w | ∃ hw, E w hw ≤ m}
  obtain ⟨m, hm⟩ : ∃ m, (π.prod π) (S₀ m) ≠ 0 := by
    by_contra hcon
    push_neg at hcon
    have h2 := measure_eq_zero_iff_ae_notMem.1 (measure_iUnion_null hcon)
    have h3 : ∀ᵐ _w ∂(π.prod π), False := by
      filter_upwards [h2, ae_coo_ne hI hμ hν hk hC hπ] with w a1 a2
      obtain ⟨m, hm⟩ := exists_nat_ge (E w a2)
      exact a1 (mem_iUnion.2 ⟨m, a2, hm⟩)
    obtain ⟨_, h4⟩ := h3.exists
    exact h4
  set γ := (π.prod π) (S₀ m)
  have hγ : γ ≠ ⊤ := measure_ne_top _ _
  refine ⟨2 * (K₁ + 1) / γ + ENNReal.ofReal m, ENNReal.add_ne_top.2 ⟨ENNReal.div_ne_top
    (by finiteness) hm, ENNReal.ofReal_ne_top⟩, fun T₁ T₂ hT₁ hT₂ hn₁ hn₂ N N' mN mN' hN hN' => ?_⟩
  have hgs := piecewise_orb h hg
  obtain ⟨Φ, mΦ, iΦ, hΦ⟩ := err T₁ T₂ hT₁ hT₂ hn₁ hn₂ (hN'.mono fun p ⟨n, hn, _⟩ =>
    apart_of_link (fun x y => (hc.path x y).1) hT₁ hT₂ hn)
  have hap := ae_apart_random hk hρ hν h hg hps.path hps.measurable hC hπ (T₁ := T₁) (T₂ := T₂)
    (hN.mono fun p ⟨n, hn, _⟩ => apart_of_link (fun x y => (hps.path x y).1) hT₁ hT₂ hn)
      ⌊T₁⌋₊ ⌊T₂⌋₊
  set S := ENNReal.ofReal (1 + T₁ + T₂)
  have hS1 : 1 ≤ S := by
    rw [← ENNReal.ofReal_one]; exact ENNReal.ofReal_le_ofReal (by linarith)
  have hh := half_le_good hm hγ le_rfl mΦ (ENNReal.mul_ne_top hK₁ ENNReal.ofReal_ne_top) iΦ
    (hΦ.and hap)
  obtain ⟨w, ⟨hw, hEw⟩, ⟨hw1, hw2⟩, hwΦ⟩ := nonempty_of_measure_ne_zero
    ((ENNReal.half_pos hm).trans_le hh).ne'
  have uniq : ∀ {c : M → M → ℝ → M} {L : M × M → ℝ}, (∀ x y, IsPath I (c x y) x y) →
      (∀ᵐ p ∂(ν.prod ν), ∃ n : ℤ, Link μ (unitOrbit g c T₁ p.1) (unitOrbit g c T₂ p.2) n ∧
        L p = n) → ∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ, Link μ (unitOrbit g c T₁ p.1)
          (unitOrbit g c T₂ p.2) n → L p = n := fun hc hL => by
    filter_upwards [hL] with p ⟨n, hn, e⟩ n' hn'
    rw [e, Link.unique hI hμ (isLoop_unitOrbit hg.zero hc hT₂ (hgs T₂ p.2)) hn hn']
  have e1 := hw1.2 (Λ w hw) (hΛn w hw) N' (uniq hc.path hN')
  have e2 := hE w hw (T₁, T₂) hT₁ hT₂ hn₁ hn₂ hw2.2 N (uniq hps.path hN)
  have pr := flow_pres h hν hg 1
  have mS := aesm_orbitSum (pr.prod (MeasurePreserving.id ν)) ((MeasurePreserving.id ν).prod pr)
    (hΛi w hw).1 (T₁, T₂)
  refine (n1_sub_le (mN'.sub mS)).trans ((add_le_add (e1.trans hwΦ) e2).trans ?_)
  rw [add_mul]
  refine add_le_add ?_ ?_
  · have h6 : 2 * (K₁ * S + 1) ≤ 2 * (K₁ + 1) * S := by
      rw [mul_assoc, add_mul, one_mul]
      exact mul_le_mul_left' (add_le_add le_rfl hS1) _
    refine (ENNReal.div_le_div_right h6 _).trans (le_of_eq ?_)
    rw [div_eq_mul_inv, div_eq_mul_inv, mul_right_comm]
  · rw [← ENNReal.ofReal_mul (Nat.cast_nonneg m)]
    exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right hEw (by positivity))

/-- **Shortest geodesics give the same limit.** -/
theorem geodesic_limit {A B : R3} {Q : M × M → ℝ} (hQ : Integrable Q (ν.prod ν))
    (hex : ∀ᶠ T : ℝ × ℝ in large, ∀ᵐ p ∂(ν.prod ν), ∃ n,
      Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1) (unitOrbit g (midPath k ρ A B) T.2 p.2) n)
    (hlim : ∀ N : ℝ × ℝ → M × M → ℝ, (∀ᶠ T in large, ∀ᵐ p ∂(ν.prod ν), ∀ n : ℤ,
        Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1) (unitOrbit g (midPath k ρ A B) T.2 p.2) n →
          N T p = n) → (∀ᶠ T in large, AEStronglyMeasurable (N T) (ν.prod ν)) ∧
          Tendsto (fun T : ℝ × ℝ => n1 (ν.prod ν) fun p => N T p / (T.1 * T.2) - Q p) large (𝓝 0))
    {N' : ℝ × ℝ → M × M → ℝ} (hN' : ∀ᶠ T : ℝ × ℝ in large, ∀ᵐ p ∂(ν.prod ν), ∃ n : ℤ,
      Link μ (unitOrbit g c T.1 p.1) (unitOrbit g c T.2 p.2) n ∧ N' T p = n) :
    (∀ᶠ T in large, AEStronglyMeasurable (N' T) (ν.prod ν)) ∧
      Tendsto (fun T : ℝ × ℝ => n1 (ν.prod ν) fun p => N' T p / (T.1 * T.2) - Q p) large
        (𝓝 0) := by
  have hI := h.interior
  have hμ := h.volume
  have hgs := piecewise_orb h hg
  have hps := isPathSystem_midPath (I := I) (ν := ν) hI hk hρ A B
  -- the linking numbers for the paths through a middle point
  have hv : ∀ (T : ℝ × ℝ) (p : M × M), ∃ v : ℝ, 0 < T.2 → ∀ n : ℤ,
      Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1) (unitOrbit g (midPath k ρ A B) T.2 p.2) n →
        v = n := fun T p => by
    by_cases h1 : ∃ n, Link μ (unitOrbit g (midPath k ρ A B) T.1 p.1)
      (unitOrbit g (midPath k ρ A B) T.2 p.2) n
    · obtain ⟨n, hn⟩ := h1
      exact ⟨n, fun hT m hm => congrArg _ (Link.unique hI hμ
        (isLoop_unitOrbit hg.zero hps.path hT (hgs T.2 p.2)) hn hm)⟩
    · exact ⟨0, fun _ n hn => absurd ⟨n, hn⟩ h1⟩
  choose N hN using hv
  obtain ⟨mN, tN⟩ := hlim N (large_pos.mono fun T hT => Eventually.of_forall fun p =>
    hN T p hT.2)
  have t2 : ∀ {P : ℝ × ℝ → Prop}, (∀ᵐ T, P T) → ∀ᶠ T in large, P T := fun h =>
    Filter.Eventually.filter_mono inf_le_right h
  have f1 := t2 (Measure.quasiMeasurePreserving_fst.ae ae_floor)
  have f2 := t2 (Measure.quasiMeasurePreserving_snd.ae ae_floor)
  have mN' : ∀ᶠ T in large, AEStronglyMeasurable (N' T) (ν.prod ν) := by
    filter_upwards [hN', large_pos] with T h1 hT
    exact aesm_linking hν h hg hc.path hc.measurable hT.1 hT.2 h1
  refine ⟨mN', ?_⟩
  obtain ⟨K, hK, cmp⟩ := exists_compare hk hρ hν h hg hG hc A B
  have t1 : Tendsto (fun T : ℝ × ℝ => T.1) large atTop := tendsto_fst.mono_left inf_le_left
  have t2 : Tendsto (fun T : ℝ × ℝ => T.2) large atTop := tendsto_snd.mono_left inf_le_left
  have b1 : Tendsto (fun T : ℝ × ℝ => ENNReal.ofReal
      (K.toReal * (1 + T.1 + T.2) / (T.1 * T.2))) large (𝓝 0) := by
    have i1 := tendsto_inv_atTop_zero.comp t1
    have i2 := tendsto_inv_atTop_zero.comp t2
    have h := (((i1.mul i2).add i2).add i1).const_mul K.toReal
    simp only [mul_zero, add_zero] at h
    rw [← ENNReal.ofReal_zero]
    refine ENNReal.tendsto_ofReal (h.congr' ?_)
    filter_upwards [large_pos] with T ⟨h1, h2⟩
    simp only [Function.comp_apply]
    field_simp
  have hsum := tN.add b1
  simp only [add_zero] at hsum
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hsum
    (Eventually.of_forall fun _ => zero_le _) ?_
  filter_upwards [mN, mN', large_pos, f1, f2, hex, hN'] with T m1 m2 ⟨p1, p2⟩ h1 h2 h3 h4
  have h5 := cmp T.1 T.2 p1 p2 h1 h2 (N T) (N' T) m1 m2 (h3.mono fun p ⟨n, hn⟩ =>
    ⟨n, hn, hN T p p2 n hn⟩) h4
  have e : (fun p => N' T p / (T.1 * T.2) - Q p) = fun p =>
      (N T p / (T.1 * T.2) - Q p) + (T.1 * T.2)⁻¹ * (N' T p - N T p) := by
    funext p; field_simp; ring
  rw [e]
  refine (n1_add_le (((continuous_id.div_const _).comp_aestronglyMeasurable m1).sub hQ.1)).trans
      (add_le_add le_rfl ?_)
  rw [n1_const_mul, Real.enorm_eq_ofReal (by positivity)]
  refine (mul_le_mul_left' h5 _).trans (le_of_eq ?_)
  rw [div_eq_inv_mul, ENNReal.ofReal_mul (by positivity), ENNReal.ofReal_mul ENNReal.toReal_nonneg,
    ENNReal.ofReal_toReal hK]

end

end MathlibExt.KhesinClosed
