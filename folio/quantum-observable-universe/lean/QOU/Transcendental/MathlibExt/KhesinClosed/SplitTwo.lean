import QOU.Transcendental.MathlibExt.KhesinClosed.SplitTwo.AbsDoubleSum

/-!
# The linking number of two closed orbits as a double sum

The linking number of two closed orbits differs from the double sum of the linking numbers of their
unit loops by the linking numbers with the loops of the remaining times and with the quadrilaterals
(`split_two`).

Archimedean step: T1 split_two angle along a curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal NNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking
  MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [MeasurableSpace M] {ν : Measure M}
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {μ : ThreeForm I M}
  [CompactSpace M] [IsManifold I ∞ M] [SimplyConnectedSpace M]

/-- **The linking number of two closed orbits as a double sum.** -/
theorem split_two (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) (hμ : IsVolumeForm μ)
    {g : ℝ → M → M} (h0 : ∀ x, g 0 x = x) (hadd : ∀ s t x, g (s + t) x = g s (g t x))
    (hgs : ∀ p x, PiecewiseC1 I (orb g p x) 1) (A B z₁ z₂ : R3) {T₁ T₂ : ℝ} (hT₁ : 0 < T₁)
    (hT₂ : 0 < T₂) {N₁ N₂ : ℕ} (hN₁ : (N₁ : ℝ) < T₁) (hN₂ : (N₂ : ℝ) < T₂) {x y : M}
    (hd : ∀ i j, Apart (crv g k ρ A B z₁ T₁ N₁ i x) (crv g k ρ A B z₂ T₂ N₂ j y)) {n : ℤ}
    (hn : Link μ (unitOrbit g (midPath k ρ A B) T₁ x) (unitOrbit g (midPath k ρ A B) T₂ y) n)
    {Λ : M → M → ℝ} (hΛ : ∀ u v, ∀ m : ℤ, Link μ (legLoop g (cone k ρ z₁) 1 u)
      (legLoop g (cone k ρ z₂) 1 v) m → Λ u v = m) {a : ℕ → ℕ → ℝ≥0∞} {b c : ℕ → ℝ≥0∞}
    (ha : ∀ i ≤ N₁, ∀ j ≤ N₂, ∀ m : ℤ, Link μ (legLoop g (cone k ρ z₁) (tm T₁ N₁ i) (g i x))
      (legLoop g (cone k ρ z₂) (tm T₂ N₂ j) (g j y)) m → ENNReal.ofReal |(m : ℝ)| ≤ a i j)
    (hb : ∀ i ≤ N₁, ∀ m : ℤ, Link μ (legLoop g (cone k ρ z₁) (tm T₁ N₁ i) (g i x))
      (qloop k ρ A B z₂ (g T₂ y) y) m → ENNReal.ofReal |(m : ℝ)| ≤ b i)
    (hc : ∀ j ≤ N₂, ∀ m : ℤ, Link μ (legLoop g (cone k ρ z₂) (tm T₂ N₂ j) (g j y))
      (qloop k ρ A B z₁ (g T₁ x) x) m → ENNReal.ofReal |(m : ℝ)| ≤ c j) :
    ENNReal.ofReal |(n : ℝ) - ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂,
        Λ (g (i : ℕ) x) (g (j : ℕ) y)| ≤
      ∑ i ∈ Finset.range (N₁ + 1), a i N₂ + ∑ j ∈ Finset.range N₂, a N₁ j +
        ∑ i ∈ Finset.range (N₁ + 1), b i + ∑ j ∈ Finset.range (N₂ + 1), c j + 64 := by
  have hdis : ∀ w, w ∈ trc g k ρ A B z₁ T₁ N₁ x → w ∉ trc g k ρ A B z₂ T₂ N₂ y := by
    rintro w h1 h2
    obtain ⟨i, s, hs, rfl⟩ := mem_iUnion.1 h1
    obtain ⟨j, t, ht, h3⟩ := mem_iUnion.1 h2
    exact hd i j s hs t ht h3.symm
  have hcm := isPath_midPath hk hρ A B
  have lA : IsLoop I (unitOrbit g (midPath k ρ A B) T₁ x) := isLoop_unitOrbit h0 hcm hT₁ (hgs _ _)
  have mA : ∀ s ∈ Icc (0 : ℝ) 1, unitOrbit g (midPath k ρ A B) T₁ x s ∈
      trc g k ρ A B z₁ T₁ N₁ x := unitOrbit_mem hT₁ (fun x y => (hcm x y).1)
    (mem_trc (Sum.inr 0) x) (mem_trc (Sum.inr 2) x)
  have loops : ∀ z p w, IsLoop I (legLoop g (cone k ρ z) p w) := fun z p w => by
    have hC := isPath_cone hk hρ z
    exact ⟨piecewiseC1_jn (hgs _ _) (piecewiseC1_jn (hC _).2.2 (piecewiseC1_rev (hC _).2.2) (by
      rw [(hC _).2.1, rev, sub_zero, (hC _).2.1])) (by rw [jn_zero, (hC _).1, orb, mul_one]),
        legLoop_closed h0 (fun x => (hC x).1) _ _⟩
  obtain ⟨p, e, hp, he, h1⟩ := split_one hk hρ hI hμ h0 hadd hgs A B z₂ hT₂ hN₂ lA
    (fun s hs => hdis _ (mA s hs)) hn
  have lV := fun j : Fin (N₂ + 1) => loops z₂ (tm T₂ N₂ j) (g (j : ℕ) y)
  have lU := fun i : Fin (N₁ + 1) => loops z₁ (tm T₁ N₁ i) (g (i : ℕ) x)
  have lQ := isLoop_qloop (ρ := ρ) hk A B z₂ (g T₂ y) y
  choose q v hq hv h2 using fun j : Fin (N₂ + 1) => split_one hk hρ hI hμ h0 hadd hgs A B z₁ hT₁ hN₁
    (lV j) (fun s hs h => hdis _ h (legLoop_mem hadd A B z₂ hT₂ hN₂ y (Nat.lt_succ_iff.1 j.2) s hs))
      ((hp j).symm hI hμ lA (lV j))
  obtain ⟨u, w, hu, hw, h3⟩ := split_one hk hρ hI hμ h0 hadd hgs A B z₁ hT₁ hN₁ lQ
    (fun s hs h => hdis _ h (qloop_mem hρ h0 A B z₂ T₂ N₂ y s hs)) (he.symm hI hμ lA lQ)
  let q' : ℕ → ℕ → ℝ := fun i j =>
    if h : i < N₁ + 1 ∧ j < N₂ + 1 then (q ⟨j, h.2⟩ ⟨i, h.1⟩ : ℝ) else 0
  let u' : ℕ → ℝ := fun i => if h : i < N₁ + 1 then (u ⟨i, h⟩ : ℝ) else 0
  let v' : ℕ → ℝ := fun j => if h : j < N₂ + 1 then (v ⟨j, h⟩ : ℝ) else 0
  have eq' : ∀ (i : Fin (N₁ + 1)) (j : Fin (N₂ + 1)), q' i j = q j i := fun i j =>
    dif_pos ⟨i.2, j.2⟩
  have eu' : ∀ i : Fin (N₁ + 1), u' i = u i := fun i => dif_pos i.2
  have ev' : ∀ j : Fin (N₂ + 1), v' j = v j := fun j => dif_pos j.2
  refine abs_double_sum q' u' v' w n (fun i j => Λ (g (i : ℕ) x) (g (j : ℕ) y)) ?_ ?_ ?_ ?_ ?_ ?_
  · rw [← Fin.sum_univ_eq_sum_range (fun j => ∑ i ∈ Finset.range (N₁ + 1), q' i j + v' j),
      ← Fin.sum_univ_eq_sum_range u']
    simp_rw [← Fin.sum_univ_eq_sum_range (fun i => q' i _), eq', eu', ev']
    rw [h1, Finset.sum_congr rfl fun j _ => h2 j, h3]
    push_cast; ring
  · intro i hi j hj
    have h4 := (hq ⟨j, by omega⟩ ⟨i, by omega⟩).symm hI hμ (lV _) (lU _)
    simp only [tm, if_pos hi, if_pos hj] at h4
    exact (hΛ _ _ _ h4).trans (eq' ⟨i, by omega⟩ ⟨j, by omega⟩).symm
  · intro i hi j hj
    rw [show q' i j = _ from eq' ⟨i, by omega⟩ ⟨j, by omega⟩]
    exact ha i hi j hj _ ((hq ⟨j, by omega⟩ ⟨i, by omega⟩).symm hI hμ (lV _) (lU _))
  · intro i hi
    rw [show u' i = _ from eu' ⟨i, by omega⟩]
    exact hb i hi _ ((hu ⟨i, by omega⟩).symm hI hμ lQ (lU _))
  · intro j hj
    rw [show v' j = _ from ev' ⟨j, by omega⟩]
    exact hc j hj _ (hv ⟨j, by omega⟩)
  · exact quad_quad hμ hk hρ A B z₂ z₁ _ _ _ _ _ hw

end

end MathlibExt.KhesinClosed
