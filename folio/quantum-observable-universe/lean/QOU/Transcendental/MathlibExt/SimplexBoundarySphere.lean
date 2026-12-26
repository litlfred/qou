import QOU.Transcendental.BraidKnotOctonion.CechPLComplex
import MathlibExt.SphereFaceCount
import Mathlib.Analysis.Convex.GaugeRescale
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The boundary of a simplex is a sphere

The realised boundary of the `(n + 1)`-simplex, the complex on `Fin (n + 2)` whose faces are the
proper subsets (`MathlibExt.SphereFaceCount.properFaces`), is homeomorphic to the unit sphere
`Sⁿ` of `ℝⁿ⁺¹` (`nonempty_homeomorph_sphere`).

**Why.** Dropping the last barycentric coordinate and centring at the barycentre maps the simplex
affinely onto the convex body `K = {y | yᵢ ≥ −c, Σ yᵢ ≤ c}`, `c = 1/(n+2)`, with inverse `bwd`.
The interior of `K` is where every barycentric coordinate `bwd y j` is positive, so the frontier
of `K` is the image of the boundary of the simplex. Mathlib's gauge rescale
(`exists_homeomorph_image_interior_closure_frontier_eq_unitBall`) carries the frontier of the
bounded convex body `K` onto the unit sphere.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.SimplexBoundarySphere

open Set Metric CentralExtension.Cech.PL MathlibExt.SphereFaceCount

variable (n : ℕ)

/-- The barycentric weight of each vertex at the barycentre. -/
def c : ℝ := 1 / (n + 2)

/-- Barycentric coordinates of a point of `ℝⁿ⁺¹`. -/
def bwd (y : EuclideanSpace ℝ (Fin (n + 1))) : Fin (n + 2) → ℝ :=
  Fin.lastCases (c n - ∑ i, y i) fun i => y i + c n

/-- The point of `ℝⁿ⁺¹` with barycentric coordinates `x`. -/
def fwd (x : Fin (n + 2) → ℝ) : EuclideanSpace ℝ (Fin (n + 1)) :=
  WithLp.toLp 2 fun i => x i.castSucc - c n

/-- The convex body: the image of the simplex. -/
def K : Set (EuclideanSpace ℝ (Fin (n + 1))) := {y | ∀ j, 0 ≤ bwd n y j}

/-- **The boundary of the `(n + 1)`-simplex is homeomorphic to the unit sphere `Sⁿ`.** -/
theorem nonempty_homeomorph_sphere :
    Nonempty (PSpace (properFaces n) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) := by
  have hc : 0 < c n := by unfold c; positivity
  have hc1 : ((n : ℝ) + 2) * c n = 1 := by unfold c; field_simp
  have bwd_cast : ∀ y i, bwd n y i.castSucc = y i + c n := fun y i => by
    simp [bwd]
  have bwd_last : ∀ y, bwd n y (Fin.last _) = c n - ∑ i, y i := fun y => by
    simp [bwd]
  have hcont : ∀ j, Continuous fun y : EuclideanSpace ℝ (Fin (n + 1)) => bwd n y j := by
    intro j
    induction j using Fin.lastCases with
    | last =>
      simp only [bwd_last]
      exact continuous_const.sub (continuous_finset_sum _ fun i _ => PiLp.continuous_apply 2 _ i)
    | cast i =>
      simp only [bwd_cast]
      exact (PiLp.continuous_apply 2 _ i).add continuous_const
  have hfwd : Continuous (fwd n) :=
    (PiLp.continuous_toLp 2 _).comp (continuous_pi fun i =>
      (continuous_apply _).sub continuous_const)
  have fwd_bwd : ∀ y, fwd n (bwd n y) = y := fun y => by
    ext i
    simp [fwd, bwd_cast]
  have bwd_fwd : ∀ x : Fin (n + 2) → ℝ, ∑ j, x j = 1 → bwd n (fwd n x) = x := by
    intro x hx
    funext j
    induction j using Fin.lastCases with
    | last =>
      rw [bwd_last]
      rw [Fin.sum_univ_castSucc] at hx
      have hf : ∀ i, (fwd n x) i = x i.castSucc - c n := fun i => rfl
      simp only [hf, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul]
      push_cast
      linear_combination hc1 - hx
    | cast i =>
      rw [bwd_cast]
      simp [fwd]
  have sum_bwd : ∀ y, ∑ j, bwd n y j = 1 := fun y => by
    rw [Fin.sum_univ_castSucc, bwd_last]
    simp only [bwd_cast, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul]
    push_cast
    linear_combination hc1
  -- moving off a point along a direction lowers one barycentric coordinate
  have hdir : ∀ (y : EuclideanSpace ℝ (Fin (n + 1))) (j : Fin (n + 2)),
      ∃ v : EuclideanSpace ℝ (Fin (n + 1)), ∀ t : ℝ, bwd n (y + t • v) j = bwd n y j - t := by
    intro y j
    induction j using Fin.lastCases with
    | last =>
      refine ⟨EuclideanSpace.single 0 1, fun t => ?_⟩
      simp only [bwd_last, PiLp.add_apply, PiLp.smul_apply, EuclideanSpace.single_apply,
        smul_eq_mul, Finset.sum_add_distrib, mul_ite, mul_one, mul_zero, Finset.sum_ite_eq',
        Finset.mem_univ, if_true]
      ring
    | cast i =>
      refine ⟨-EuclideanSpace.single i 1, fun t => ?_⟩
      simp only [bwd_cast, PiLp.add_apply, PiLp.smul_apply, PiLp.neg_apply,
        EuclideanSpace.single_apply, smul_eq_mul, if_true]
      ring
  have hclosed : IsClosed (K n) := by
    simp only [K, setOf_forall]
    exact isClosed_iInter fun j => isClosed_le continuous_const (hcont j)
  have hint : interior (K n) = {y | ∀ j, 0 < bwd n y j} := by
    apply Subset.antisymm
    · intro y hy j
      by_contra hneg
      have h0 : bwd n y j = 0 := le_antisymm (not_lt.1 hneg) (interior_subset hy j)
      obtain ⟨v, hv⟩ := hdir y j
      have hcv : Continuous fun t : ℝ => y + t • v := continuous_const.add
        (continuous_id.smul continuous_const)
      have hnhds : (fun t : ℝ => y + t • v) ⁻¹' interior (K n) ∈ nhds (0 : ℝ) :=
        hcv.continuousAt.preimage_mem_nhds (by simpa using isOpen_interior.mem_nhds hy)
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hnhds
      have hmem := interior_subset (hball (show ε / 2 ∈ ball (0 : ℝ) ε by
        rw [mem_ball, dist_zero_right, Real.norm_eq_abs, abs_of_pos (by positivity)]
        linarith)) j
      rw [hv, h0] at hmem
      linarith
    · refine interior_maximal (s := K n) (t := {y | ∀ j, 0 < bwd n y j})
        (fun y hy j => (hy j).le) ?_
      simp only [setOf_forall]
      exact isOpen_iInter_of_finite fun j => isOpen_lt continuous_const (hcont j)
  have hfront : frontier (K n) = {y | (∀ j, 0 ≤ bwd n y j) ∧ ¬ ∀ j, 0 < bwd n y j} := by
    rw [frontier, hclosed.closure_eq, hint]
    rfl
  have hconv : Convex ℝ (K n) := by
    intro y hy z hz a b ha hb hab j
    have hlin : bwd n (a • y + b • z) j = a * bwd n y j + b * bwd n z j := by
      induction j using Fin.lastCases with
      | last =>
        simp only [bwd_last, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul,
          Finset.sum_add_distrib, ← Finset.mul_sum]
        linear_combination (-(c n)) * hab
      | cast i =>
        simp only [bwd_cast, PiLp.add_apply, PiLp.smul_apply, smul_eq_mul]
        linear_combination (-(c n)) * hab
    rw [hlin]
    exact add_nonneg (mul_nonneg ha (hy j)) (mul_nonneg hb (hz j))
  have himg : K n = fwd n '' stdSimplex ℝ (Fin (n + 2)) := by
    ext y
    constructor
    · intro hy
      exact ⟨bwd n y, ⟨hy, sum_bwd y⟩, fwd_bwd y⟩
    · rintro ⟨x, ⟨hx0, hx1⟩, rfl⟩ j
      rw [bwd_fwd x hx1]
      exact hx0 j
  have hbdd : Bornology.IsBounded (K n) := by
    rw [himg]
    exact ((isCompact_stdSimplex _).image hfwd).isBounded
  have hne : (interior (K n)).Nonempty := ⟨0, by
    rw [hint]
    intro j
    induction j using Fin.lastCases with
    | last => simp [bwd_last, hc]
    | cast i => simp [bwd_cast, hc]⟩
  obtain ⟨h, -, -, hsph⟩ := exists_homeomorph_image_interior_closure_frontier_eq_unitBall
    hconv hne hbdd
  -- the boundary of the simplex is the frontier of `K`
  have hkey : ∀ x : Fin (n + 2) → ℝ, (∀ i, 0 ≤ x i) →
      ((∃ f ∈ properFaces n, ∀ i, 0 < x i → i ∈ f) ↔ ¬ ∀ j, 0 < x j) := by
    intro x hx0
    constructor
    · rintro ⟨f, hf, hsupp⟩ hpos
      exact (Finset.mem_erase.1 hf).1 (Finset.eq_univ_of_forall fun i => hsupp i (hpos i))
    · intro hnot
      push_neg at hnot
      obtain ⟨j, hj⟩ := hnot
      refine ⟨Finset.univ.erase j, Finset.mem_erase.2 ⟨fun h => ?_, Finset.mem_powerset.2
        (Finset.subset_univ _)⟩, fun i hi => Finset.mem_erase.2 ⟨fun e => ?_, Finset.mem_univ _⟩⟩
      · have hj := Finset.mem_univ j
        rw [← h] at hj
        exact Finset.notMem_erase j _ hj
      · subst e
        linarith
  let e₁ : PSpace (properFaces n) ≃ₜ frontier (K n) :=
    { toFun := fun p => ⟨fwd n p.1, by
        rw [hfront]
        refine ⟨fun j => ?_, ?_⟩
        · rw [bwd_fwd _ p.2.2.1]
          exact p.2.1 j
        · rw [bwd_fwd _ p.2.2.1]
          exact (hkey _ p.2.1).1 p.2.2.2⟩
      invFun := fun y => ⟨bwd n y.1, by
        have hy := (Set.ext_iff.1 hfront y.1).1 y.2
        exact ⟨hy.1, sum_bwd _, (hkey _ hy.1).2 hy.2⟩⟩
      left_inv := fun p => Subtype.ext (bwd_fwd _ p.2.2.1)
      right_inv := fun y => Subtype.ext (fwd_bwd _)
      continuous_toFun := continuous_induced_rng.2 (hfwd.comp continuous_subtype_val)
      continuous_invFun :=
        continuous_induced_rng.2 (continuous_pi fun j => (hcont j).comp continuous_subtype_val) }
  exact ⟨e₁.trans ((h.image (frontier (K n))).trans (Homeomorph.setCongr hsph))⟩

end MathlibExt.SimplexBoundarySphere

end
