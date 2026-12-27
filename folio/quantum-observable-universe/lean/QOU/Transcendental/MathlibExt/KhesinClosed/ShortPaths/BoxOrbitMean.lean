import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.OrbitSplit
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.BoxFrac
import QOU.Transcendental.MathlibExt.KhesinClosed.ShortPaths.EdgeMean
import MathlibExt.CurvePieces.OrbitSum

/-!
# The orbit box of a linking form is the orbit sum up to `O(1 + T₁ + T₂)` in the mean

Take a linking form `K` and a smooth field `ξ` with flow `g`. Let `Λ` be the linking number of
the unit orbit loops, closed by paths to two fixed points. Then the integral of
`K(g_s x, g_t y)(ξ, ξ)` over `[0, T₁] × [0, T₂]` differs from the orbit sum of `Λ` by at most
`C (1 + T₁ + T₂)` in the mean (`box_orbit_mean`). The edge terms must be integrable; they are
kernel integrals with a path at one end.

Archimedean step: T1 the box integral of a linking form against the orbit sum
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [MeasurableSpace M]
  {μ : ThreeForm I M} {ν : Measure M} [IsFiniteMeasure ν] {K : Kernel I M} {ξ : Field I M}
  {g : ℝ → M → M}

/-- The orbit box: the integral of `K(g_s x, g_t y)(ξ, ξ)` over `[0, T₁] × [0, T₂]`. -/
def boxInt (K : Kernel I M) (ξ : Field I M) (g : ℝ → M → M) (T : ℝ × ℝ) (p : M × M) : ℝ :=
  ∫ q in Icc 0 T.1 ×ˢ Icc 0 T.2, kbox K ξ g p.1 p.2 q

/-- **The orbit box is the orbit sum up to `O(1 + T₁ + T₂)` in the mean.** -/
theorem box_orbit_mean (hK : IsLinkingForm μ ν K) (hξ : SmoothField 0 ξ) (hf : IsFlow ξ g)
    (hadd : ∀ s t x, g (s + t) x = g s (g t x)) (gm : Measurable fun q : ℝ × M => g q.1 q.2)
    (pr : ∀ t, MeasurePreserving (g t) ν ν) {C₁ C₂ : M → ℝ → M}
    (hl₁ : ∀ x, IsLoop I (legLoop g C₁ 1 x)) (hl₂ : ∀ x, IsLoop I (legLoop g C₂ 1 x))
    {Λ : M × M → ℝ}
    (hΛ : ∀ p, ∀ n : ℤ, Link μ (legLoop g C₁ 1 p.1) (legLoop g C₂ 1 p.2) n → Λ p = n)
    (hlk : ∀ᵐ p ∂(ν.prod ν), ∀ i j : ℕ,
      ∃ n, Link μ (legLoop g C₁ 1 (g i p.1)) (legLoop g C₂ 1 (g j p.2)) n)
    (hF : Measurable fun w : M × M => kI K (orb g 1 w.1) (C₂ w.2))
    (hG : Measurable fun w : M × M => kI K (C₁ w.1) (orb g 1 w.2))
    (hH : Measurable fun w : M × M => kI K (C₁ w.1) (C₂ w.2))
    (iF : nF ν (fun w : M × M => kI K (orb g 1 w.1) (C₂ w.2)) ≠ ⊤)
    (iG : nF ν (fun w : M × M => kI K (C₁ w.1) (orb g 1 w.2)) ≠ ⊤)
    (iH : nF ν (fun w : M × M => kI K (C₁ w.1) (C₂ w.2)) ≠ ⊤) :
    ∃ C : ℝ, ∀ T : ℝ × ℝ, 0 ≤ T.1 → 0 ≤ T.2 →
      n1 (ν.prod ν) (fun p => boxInt K ξ g T p -
        orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ T p) ≤
        ENNReal.ofReal (C * (1 + T.1 + T.2)) := by
  set F := fun w : M × M => kI K (orb g 1 w.1) (C₂ w.2)
  set G := fun w : M × M => kI K (C₁ w.1) (orb g 1 w.2)
  set H' := fun w : M × M => kI K (C₁ w.1) (C₂ w.2)
  set f := fun w : M × M => kp K ξ w.1 w.2
  have hfm : Measurable f := hK.measurable ξ ξ hξ hξ
  have hfi : Integrable f (ν.prod ν) := hK.integrable ξ ξ hξ hξ
  set S : ℝ≥0∞ := nF ν f + 2 * nF ν F + 2 * nF ν G + 4 * nF ν H'
  have hS : S ≠ ⊤ := by
    have := hfi.2.ne
    simp only [S]; finiteness
  refine ⟨S.toReal, ?_⟩
  rintro ⟨T₁, T₂⟩ h₁ h₂
  dsimp only at h₁ h₂ ⊢
  set N₁ := ⌊T₁⌋₊
  set N₂ := ⌊T₂⌋₊
  have it : ∀ (n : ℕ) x, (g 1)^[n] x = g n x := fun n x => by
    induction n with
    | zero => simp [hf.zero]
    | succ n ih => rw [Function.iterate_succ_apply', ih, ← hadd, Nat.cast_succ, add_comm]
  have hs : ∀ p, orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ (T₁, T₂) p =
      ∑ i ∈ Finset.range N₁, ∑ j ∈ Finset.range N₂, Λ (g (i : ℕ) p.1, g (j : ℕ) p.2) := fun p => by
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    rw [Prod.map_iterate, Prod.map_iterate, Function.iterate_id, Function.iterate_id]
    exact congrArg Λ (Prod.ext (it i p.1) (it j p.2))
  obtain ⟨-, hfr⟩ := box_frac hfi hfm gm pr h₁ h₂
  have hem := edge_mean hF hG hH pr N₁ N₂ (g := g) (ν := ν)
  have pt : ∀ᵐ p ∂(ν.prod ν), ‖boxInt K ξ g (T₁, T₂) p -
      orbitSum (Prod.map (g 1) id) (Prod.map id (g 1)) Λ (T₁, T₂) p‖ₑ ≤
      ‖(∫ q in Icc 0 T₁ ×ˢ Icc 0 T₂, fbox f g p q) -
        ∫ q in Icc 0 (N₁ : ℝ) ×ˢ Icc 0 (N₂ : ℝ), fbox f g p q‖ₑ +
      ‖∑ i ∈ Finset.range N₁, (F (g i p.1, g N₂ p.2) - F (g i p.1, g 0 p.2)) +
        ∑ j ∈ Finset.range N₂, (G (g N₁ p.1, g j p.2) - G (g 0 p.1, g j p.2)) +
        (H' (g N₁ p.1, g N₂ p.2) - H' (g N₁ p.1, g 0 p.2) - H' (g 0 p.1, g N₂ p.2) +
          H' (g 0 p.1, g 0 p.2))‖ₑ := by
    filter_upwards [hlk] with p hp
    rw [hs, (orbitSum_split hK hf hadd hl₁ hl₂ hΛ hp N₁ N₂).2]
    refine le_of_eq_of_le ?_ (enorm_sub_le (E := ℝ))
    congr 1
    simp only [boxInt, fbox, f, kbox, F, G, H']
    ring
  refine (lintegral_mono_ae pt).trans ?_
  have m1 : AEMeasurable (fun p : M × M => ‖(∫ q in Icc 0 T₁ ×ˢ Icc 0 T₂, fbox f g p q) -
        ∫ q in Icc 0 (N₁ : ℝ) ×ˢ Icc 0 (N₂ : ℝ), fbox f g p q‖ₑ) (ν.prod ν) := by
    have hu := (measurable_fbox hfm gm).stronglyMeasurable
    exact ((hu.integral_prod_right' (ν := volume.restrict _)).measurable.sub
      (hu.integral_prod_right' (ν := volume.restrict _)).measurable).enorm.aemeasurable
  rw [lintegral_add_left' m1]
  have hN₁ : (N₁ : ℝ≥0∞) ≤ ENNReal.ofReal (1 + T₁ + T₂) := by
    rw [← ENNReal.ofReal_natCast]; exact ENNReal.ofReal_le_ofReal (by
      have := Nat.floor_le h₁; linarith)
  have hN₂ : (N₂ : ℝ≥0∞) ≤ ENNReal.ofReal (1 + T₁ + T₂) := by
    rw [← ENNReal.ofReal_natCast]; exact ENNReal.ofReal_le_ofReal (by
      have := Nat.floor_le h₂; linarith)
  have h1 : (1 : ℝ≥0∞) ≤ ENNReal.ofReal (1 + T₁ + T₂) := by
    rw [← ENNReal.ofReal_one]; exact ENNReal.ofReal_le_ofReal (by linarith)
  have hT : ENNReal.ofReal (T₁ + T₂) ≤ ENNReal.ofReal (1 + T₁ + T₂) :=
    ENNReal.ofReal_le_ofReal (by linarith)
  rw [ENNReal.ofReal_mul ENNReal.toReal_nonneg, ENNReal.ofReal_toReal hS]
  calc _ ≤ ENNReal.ofReal (T₁ + T₂) * nF ν f + (2 * N₁ * nF ν F + 2 * N₂ * nF ν G + 4 * nF ν H') :=
        add_le_add hfr hem
    _ ≤ ENNReal.ofReal (1 + T₁ + T₂) * nF ν f + (2 * ENNReal.ofReal (1 + T₁ + T₂) * nF ν F +
          2 * ENNReal.ofReal (1 + T₁ + T₂) * nF ν G + 4 * (ENNReal.ofReal (1 + T₁ + T₂) * nF ν H')) := by
        gcongr
        exact le_mul_of_one_le_left (zero_le _) h1
    _ = S * ENNReal.ofReal (1 + T₁ + T₂) := by simp only [S]; ring

end

end MathlibExt.KhesinClosed
