import QOU.Transcendental.MathlibExt.KhesinClosed.GeodesicMean.ExistsLinkBounds

/-!
# The mean error for orbits that are closed by shortest geodesics: `error_point`

One step towards `geodesic_error`; see `GeodesicMean.lean`.

Archimedean step: T2 the kernel `1/r²` is integrable
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

universe u
variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type u} [MetricSpace M] [ChartedSpace H M] [CompactSpace M] [IsManifold I ∞ M]
  [SimplyConnectedSpace M]
  [MeasurableSpace M] [BorelSpace M] {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν]
  {k : OpenPartialHomeomorph M R3} {ρ : M → ℝ → M} {ξ : Field I M} {g : ℝ → M → M}
  {c : M → M → ℝ → M} {G : Metric2 I M}

/-- The unit loops through the random points. -/
def legs (g : ℝ → M → M) (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M)
    (p : Icc (0 : ℝ) 1) (w : M × M) : ℝ → M := legLoop g (cone k ρ (coo k 1 w.2)) p w.1

/-- The end loops through the random points. -/
def ends (g : ℝ → M → M) (c : M → M → ℝ → M) (k : OpenPartialHomeomorph M R3) (ρ : M → ℝ → M)
    (T : ℝ) (w : M × M) : ℝ → M := errLoop c (cone k ρ (coo k 1 w.2)) (g T w.1) w.1

/-- The number of the unit loop, as a time in the unit interval. -/
def tmI {T : ℝ} (hT : 0 < T) (hn : (⌊T⌋₊ : ℝ) ≠ T) (i : ℕ) : Icc (0 : ℝ) 1 :=
  ⟨tm T ⌊T⌋₊ i, tm_mem (lt_of_le_of_ne (Nat.floor_le hT.le) hn) (Nat.lt_floor_add_one T).le i⟩

omit [IsFiniteMeasure ν] [BorelSpace M] in
/-- **The error for one pair of orbits.** -/
theorem error_point {P : Measure (M × M)} (hk : SmoothChart I k) (hρ : Legs I ν k ρ)
    (h : IsFieldOn I μ ξ) (hg : IsFlow ξ g) (hc : ∀ x y, IsPath I (c x y) x y)
    {C₀ C₁ C₂ C₃ : ℝ≥0∞} {F₀ F₁ F₂ F₃} (f₀ : Bounds μ P (legs g k ρ) (legs g k ρ) C₀ F₀)
    (f₁ : Bounds μ P (legs g k ρ) (ends g c k ρ) C₁ F₁)
    (f₂ : Bounds μ P (ends g c k ρ) (legs g k ρ) C₂ F₂)
    (f₃ : Bounds μ P (ends g c k ρ) (ends g c k ρ) C₃ F₃) {T₁ T₂ : ℝ} (hT₁ : 0 < T₁)
    (hT₂ : 0 < T₂) (hn₁ : (⌊T₁⌋₊ : ℝ) ≠ T₁) (hn₂ : (⌊T₂⌋₊ : ℝ) ≠ T₂) {w p : M × M}
    (h1 : ∀ i j, Apart (crvP g c (cone k ρ (coo k 1 w.1)) T₁ ⌊T₁⌋₊ i p.1)
      (crvP g c (cone k ρ (coo k 1 w.2)) T₂ ⌊T₂⌋₊ j p.2)) {Λ : M × M → ℝ}
    (hΛ : ∀ p, ∀ n : ℤ, Link μ (legLoop g (cone k ρ (coo k 1 w.1)) 1 p.1)
      (legLoop g (cone k ρ (coo k 1 w.2)) 1 p.2) n → Λ p = n) {n : ℤ}
    (hn : Link μ (unitOrbit g c T₁ p.1) (unitOrbit g c T₂ p.2) n) :
    ENNReal.ofReal |(n : ℝ) - ∑ i ∈ Finset.range ⌊T₁⌋₊, ∑ j ∈ Finset.range ⌊T₂⌋₊,
      Λ (g (i : ℕ) p.1, g (j : ℕ) p.2)| ≤ errR (fun i => Prod.map (g i) id)
        (fun i j => F₀ (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j)) (fun i => F₁ (tmI hT₁ hn₁ i) T₂)
          (fun j => F₂ T₁ (tmI hT₂ hn₂ j)) (F₃ T₁ T₂) ⌊T₁⌋₊ ⌊T₂⌋₊ ((p.1, w.1), (p.2, w.2)) := by
  have a₁ := lt_of_le_of_ne (Nat.floor_le hT₁.le) hn₁
  have a₂ := lt_of_le_of_ne (Nat.floor_le hT₂.le) hn₂
  have hcn := isPath_cone hk hρ
  have k₀ : ∀ i ≤ ⌊T₁⌋₊, ∀ j ≤ ⌊T₂⌋₊, ∀ m : ℤ,
      Link μ (legLoop g (cone k ρ (coo k 1 w.1)) (tm T₁ ⌊T₁⌋₊ i) (g i p.1))
        (legLoop g (cone k ρ (coo k 1 w.2)) (tm T₂ ⌊T₂⌋₊ j) (g j p.2)) m →
            ENNReal.ofReal |(m : ℝ)| ≤
          F₀ (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j) ((g i p.1, w.1), (g j p.2, w.2)) := fun i _ j _ m hm =>
    f₀.link (tmI hT₁ hn₁ i) (tmI hT₂ hn₂ j) ((g i p.1, w.1), (g j p.2, w.2)) m hm
  have k₁ : ∀ i ≤ ⌊T₁⌋₊, ∀ m : ℤ,
      Link μ (legLoop g (cone k ρ (coo k 1 w.1)) (tm T₁ ⌊T₁⌋₊ i) (g i p.1))
        (errLoop c (cone k ρ (coo k 1 w.2)) (g T₂ p.2) p.2) m → ENNReal.ofReal |(m : ℝ)| ≤
          F₁ (tmI hT₁ hn₁ i) T₂ ((g i p.1, w.1), (p.2, w.2)) := fun i _ m hm =>
    f₁.link (tmI hT₁ hn₁ i) T₂ ((g i p.1, w.1), (p.2, w.2)) m hm
  have k₂ : ∀ j ≤ ⌊T₂⌋₊, ∀ m : ℤ,
      Link μ (errLoop c (cone k ρ (coo k 1 w.1)) (g T₁ p.1) p.1)
        (legLoop g (cone k ρ (coo k 1 w.2)) (tm T₂ ⌊T₂⌋₊ j) (g j p.2)) m →
            ENNReal.ofReal |(m : ℝ)| ≤
          F₂ T₁ (tmI hT₂ hn₂ j) ((p.1, w.1), (g j p.2, w.2)) := fun j _ m hm =>
    f₂.link T₁ (tmI hT₂ hn₂ j) ((p.1, w.1), (g j p.2, w.2)) m hm
  have k₃ : ∀ m : ℤ, Link μ (errLoop c (cone k ρ (coo k 1 w.1)) (g T₁ p.1) p.1)
        (errLoop c (cone k ρ (coo k 1 w.2)) (g T₂ p.2) p.2) m → ENNReal.ofReal |(m : ℝ)| ≤
          F₃ T₁ T₂ ((p.1, w.1), (p.2, w.2)) := fun m hm =>
    f₃.link T₁ T₂ ((p.1, w.1), (p.2, w.2)) m hm
  have kΛ : ∀ u v, ∀ m : ℤ, Link μ (legLoop g (cone k ρ (coo k 1 w.1)) 1 u)
      (legLoop g (cone k ρ (coo k 1 w.2)) 1 v) m → (fun u v => Λ (u, v)) u v = m :=
    fun u v m hm => hΛ (u, v) m hm
  have key := split_paths h.interior h.volume hg.zero (flow_add_manifold h hg) (piecewise_orb h hg)
      hc
    (hcn _) (hcn _) hT₁ hT₂ a₁ a₂ h1 hn kΛ k₀ k₁ k₂ k₃
  unfold errR
  exact key

end

end MathlibExt.KhesinClosed
