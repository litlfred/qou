/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.StraightFamily
import MathlibExt.Smearing.SmearBounds
import MathlibExt.CycleClass
import MathlibExt.GromovSingularChains
import QOU.Transcendental.MathlibExt.Smearing.RoundingExists
import QOU.Transcendental.MathlibExt.GromovSeminorm

/-!
# The seminorm of a top class is at most its volume over the supremal volume

Let `G` be a locally compact unimodular group of isometries of a proper metric space `Y`, `Γ` a
group acting freely on `Y` through elements of `G`, with compact quotient `M`, and `s` a
`G`-invariant function of `(n+2)`-tuples of points, such as the signed volume of the straight
simplex on them. Suppose that `s` is a cocycle on `M`: a functional `Φ` on the chains of `M` vanishes
on boundaries and has value `s w` on the straight simplex on `w`.

Say that `s` has robust values up to `V` (`Robust`) if for all `b < V` and all `C` there are a tuple
`v` such that `s ≥ b` on all tuples within `C` of `v`, and a tuple `v'` such that `s ≤ -b` on all
tuples within `C` of `v'`, the faces of `v'` being `G`-translates of those of `v`.

**Then `V ‖α‖ ≤ |Φ α|` for every class `α` that spans the homology of `M` in degree `n+1`**
(`Straight.mul_gromovNorm_le`). For hyperbolic volume this is Gromov's inequality
`‖M‖ ≤ Vol(M) / vₙ`, by Thurston's smearing: the positive translates of `v` and the negative ones of
`v'`, averaged over `G` and rounded to an orbit of `Γ`, form a finite cycle, whose value under `Φ` is
at least `b` times its norm.

Archimedean step: T3 Straight.mul_gromovNorm_le
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.Smearing

open Finsupp Set Metric MeasureTheory MathlibExt.LinearSimplices MathlibExt.SingularSubdivision
  MathlibExt.SingularAffine MathlibExt.CycleClass MathlibExt.GromovSingularChains GromovNorm

/-- The function `s` of `(n+2)`-tuples has robust values up to `±V`, on tuples with congruent faces. -/
def Robust (G : Type*) {Y : Type*} [Group G] [MulAction G Y] [PseudoMetricSpace Y] {n : ℕ}
    (s : (Fin (n + 2) → Y) → ℝ) (V : ℝ) : Prop :=
  ∀ C, ∀ b < V, ∃ v v' : Fin (n + 2) → Y,
    (∀ i : Fin (n + 2), ∃ g : G, ∀ j, g • v (i.succAbove j) = v' (i.succAbove j)) ∧
    (∀ w : Fin (n + 2) → Y, (∀ i, dist (w i) (v i) ≤ C) → b ≤ s w) ∧
    ∀ w : Fin (n + 2) → Y, (∀ i, dist (w i) (v' i) ≤ C) → s w ≤ -b

variable {G Γ Y M : Type} [Group G] [MeasurableSpace G] [MeasurableMul G] (μ : Measure G)
  [μ.IsMulLeftInvariant] [μ.IsMulRightInvariant] [Group Γ] [MetricSpace Y] [ProperSpace Y]
  [MeasurableSpace Y] [BorelSpace Y] [MulAction G Y] [IsIsometricSMul G Y] [MulAction Γ Y]
  [TopologicalSpace M] [CompactSpace M] {p : C(Y, M)}

/-- **Gromov's upper bound by smearing.** -/
theorem Straight.mul_gromovNorm_le [NeZero μ] [Nonempty Y] (S : Straight Γ Y) (hpo : IsOpenMap p)
    (hsurj : Function.Surjective p) (hinj : ∀ y, ∃ r > 0, InjOn p (ball y r))
    (hp : ∀ y y', p y = p y' ↔ ∃ h : Γ, h • y = y')
    (hfree : ∀ (h : Γ) (y : Y), h • y = y → h = 1)
    (hlift : ∀ h : Γ, ∃ g : G, ∀ y : Y, g • y = h • y)
    (hmeas : ∀ y : Y, Measurable fun g : G => g • y)
    (hfin : ∀ (y z : Y) r, μ {g : G | dist (g • y) z ≤ r} ≠ ⊤) {n : ℕ}
    {s : (Fin (n + 2) → Y) → ℝ} (hs : ∀ (g : G) w, s (fun i => g • w i) = s w)
    {Φ : SC (singular M) ℝ (n + 1) →ₗ[ℝ] ℝ} (hΦ : ∀ c, Φ (sbd (n + 1) c) = 0)
    (hΦs : ∀ w, Φ (single (p.comp (S.S (n + 1) w)) 1) = s w) {V : ℝ} (hV : Robust G s V)
    (α : absCyc (X := M) (k := ℝ) n)
    (hα : ∀ z : absCyc (X := M) (k := ℝ) n, ∃ (r : ℝ) (c : SC (singular M) ℝ (n + 2)),
      z.1 = r • α.1 + sbd (n + 1) c) :
    V * gromovNorm (TopCat.of M) (n + 1) (toGromov ℝ M (n + 1) α.1) ≤ |Φ α.1| := by
  set N := gromovNorm (TopCat.of M) (n + 1) (toGromov ℝ M (n + 1) α.1) with hN
  have hle : ∀ b ∈ boundaries ℝ (TopCat.of M) (n + 1), N ≤ l1 (toGromov ℝ M (n + 1) α.1 + b) :=
    fun b hb => ciInf_le (f := fun b : boundaries ℝ (TopCat.of M) (n + 1) =>
      l1 (toGromov ℝ M (n + 1) α.1 + (b : Chain ℝ (TopCat.of M) (n + 1))))
      ⟨0, by rintro _ ⟨b, rfl⟩; exact l1_nonneg _⟩ ⟨b, hb⟩
  have hN0 : 0 ≤ N := Real.iInf_nonneg fun b => l1_nonneg _
  -- the bound for each `b < V`
  have key : ∀ b, 0 < b → b < V → b * N ≤ |Φ α.1| := by
    intro b hb0 hb
    obtain ⟨R, hR, hpos⟩ := exists_rounding μ hpo hsurj hinj hp hfree hlift hmeas hfin
    obtain ⟨x₀⟩ := ‹Nonempty Y›
    obtain ⟨C, hC⟩ := hR x₀
    obtain ⟨v, v', hface, hv, hv'⟩ := hV C b hb
    let F := S.family p (fun h y => ((hp _ _).2 ⟨h, rfl⟩).symm) x₀
    obtain ⟨g₀, hg₀⟩ := hface (Fin.last _)
    have h0 : g₀ • v 0 = v' 0 := by simpa using hg₀ 0
    have near : ∀ (u : Fin (n + 2) → Y) (g : G) i,
        dist (g⁻¹ • R.κ (g • u i) • x₀) (u i) ≤ C := fun u g i => by
      rw [← dist_smul g, smul_inv_smul, dist_comm]; exact hC _
    have val : ∀ (u : Fin (n + 2) → Y) (g : G),
        Φ (single (F.T (n + 1) (orb fun i => R.κ (g • u i))) 1) =
          s fun i => g⁻¹ • R.κ (g • u i) • x₀ := fun u g => by
      rw [hs g⁻¹ fun i => R.κ (g • u i) • x₀]; exact hΦs _
    have h1 := R.le_smear (measureMean_nonneg μ) F h0 Φ
      (fun g => (val v g).symm ▸ hv _ (near v g)) fun g => (val v' g).symm ▸ hv' _ (near v' g)
    have h2 := R.l1_smear_le (measureMean_nonneg μ) F h0
    have h3 := hpos (v 0)
    set W := (measureMean μ).m {g : G | R.κ (g • v 0) = 1}
    obtain ⟨r, c, hz⟩ := hα ⟨R.smear F v v', LinearMap.mem_ker.2 (R.sbd_smear F hface)⟩
    replace hz : R.smear F v v' = r • α.1 + sbd (n + 1) c := hz
    have h4 : 2 * W * b ≤ r * Φ α.1 := by
      rw [hz, map_add, hΦ, add_zero, map_smul, smul_eq_mul] at h1; exact h1
    have hr : r ≠ 0 := by rintro rfl; nlinarith [mul_pos h3 hb0]
    have h5 : |r| * N ≤ 2 * W := by
      refine le_trans ?_ h2
      have h6 := hle (r⁻¹ • toGromov ℝ M (n + 1) (sbd (n + 1) c))
        (Submodule.smul_mem _ _ ⟨_, (toGromov_sbd (n + 1) c).symm⟩)
      have h7 : l1 (R.smear F v v') = |r| * l1 (toGromov ℝ M (n + 1) α.1 +
          r⁻¹ • toGromov ℝ M (n + 1) (sbd (n + 1) c)) := by
        rw [← l1_smul, smul_add, smul_smul, mul_inv_cancel₀ hr, one_smul, ← map_smul, ← map_add,
          ← hz, l1_toGromov]
        rfl
      rw [h7]
      exact mul_le_mul_of_nonneg_left h6 (abs_nonneg r)
    have h8 : |r| * (b * N) ≤ |r| * |Φ α.1| := by
      rw [← abs_mul]
      refine le_trans ?_ (h4.trans (le_abs_self _))
      nlinarith
    exact le_of_mul_le_mul_left h8 (abs_pos.2 hr)
  by_contra hlt
  push_neg at hlt
  have hNpos : 0 < N := hN0.lt_of_ne fun h => by
    rw [← h, mul_zero] at hlt; exact absurd hlt (not_lt.2 (abs_nonneg _))
  obtain ⟨b, hb1, hb2⟩ := exists_between ((div_lt_iff₀ hNpos).2 hlt)
  exact absurd (key b ((div_nonneg (abs_nonneg _) hN0).trans_lt hb1) hb2)
    (not_le.2 ((div_lt_iff₀ hNpos).1 hb1))

end MathlibExt.Smearing
