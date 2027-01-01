import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicLimit.AesmLinking

/-!
# Shortest geodesics give the same limit: `exists_compare`

One step towards `geodesic_limit`; see `GeodesicLimit.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ProbabilityTheory
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M}
  {k : OpenPartialHomeomorph M R3}
variable [CompactSpace M] [SimplyConnectedSpace M] [IsFiniteMeasure ν]
  {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M} {c : M → M → ℝ → M} {G : Metric2 I M}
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
      exact mul_le_mul_right (add_le_add le_rfl hS1) _
    refine (ENNReal.div_le_div_right h6 _).trans (le_of_eq ?_)
    rw [div_eq_mul_inv, div_eq_mul_inv, mul_right_comm]
  · rw [← ENNReal.ofReal_mul (Nat.cast_nonneg m)]
    exact ENNReal.ofReal_le_ofReal (mul_le_mul_of_nonneg_right hEw (by positivity))

end

end MathlibExt.KhesinClosed
