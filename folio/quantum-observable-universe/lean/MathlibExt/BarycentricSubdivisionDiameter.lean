import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Convex.Combination
import MathlibExt.ConeSubdivisionChains

/-!
# Barycentric subdivision shrinks simplices

In a real normed space `E`, take `bary w` to be the barycentre of the vertices of `w`. Every
linear simplex `v` that occurs in the `r`-fold barycentric subdivision `S^r w` of an `m`-simplex
`w` has its vertices in the convex hull of those of `w` and

  `diam v ≤ (m / (m + 1))^r · diam w`

(`mem_support_S_pow`). This is Hatcher, *Algebraic Topology*, Prop. 2.21, step (1).

**Why.** A point of the convex hull of `w` is at distance at most `m/(m+1) · diam w` from the
barycentre, because the distance to the barycentre is convex and at a vertex `w_j` it is
`‖Σ_i (w_j - w_i)‖ / (m + 1)`, a sum of `m` nonzero terms each at most `diam w`
(`dist_bary_le`). A simplex of `S w` is the cone from the barycentre on a simplex of the
subdivision of a face; by induction on `m` the latter has diameter at most
`(m-1)/m · diam w ≤ m/(m+1) · diam w`, and the new edges from the barycentre obey the bound
just proved.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.BarycentricSubdivisionDiameter

open Finsupp Set Metric MathlibExt.ConeSubdivisionChains

variable {k : Type*} [CommRing k]

section support

variable {P : Type*} [DecidableEq P]

/-- The support of a linear image lies in the union of the supports of the images of the
basis vectors in the support. -/
theorem support_map_subset {m m' : ℕ} (L : Ch k P m →ₗ[k] Ch k P m') (y : Ch k P m)
    {v : Fin (m' + 1) → P} (hv : v ∈ (L y).support) :
    ∃ u ∈ y.support, v ∈ (L (single u 1)).support := by
  have hy : y = ∑ u ∈ y.support, y u • single u (1 : k) := by
    conv_lhs => rw [← Finsupp.sum_single y]
    simp [Finsupp.sum]
  rw [hy, map_sum] at hv
  obtain ⟨u, hu, hv⟩ := Finset.mem_biUnion.1 (Finsupp.support_finset_sum hv)
  rw [map_smul] at hv
  exact ⟨u, hu, Finsupp.support_smul hv⟩

theorem mem_support_cone {b : P} {m : ℕ} (y : Ch k P m) {v : Fin (m + 2) → P}
    (hv : v ∈ (cone b m y).support) : ∃ u ∈ y.support, v = Fin.cons b u := by
  have := Finsupp.mapDomain_support hv
  simp only [Finset.mem_image] at this
  obtain ⟨u, hu, rfl⟩ := this
  exact ⟨u, hu, rfl⟩

theorem mem_support_bd_single {m : ℕ} (w : Fin (m + 2) → P) {v : Fin (m + 1) → P}
    (hv : v ∈ (bd m (single w (1 : k))).support) : ∃ i : Fin (m + 2), v = w ∘ i.succAbove := by
  rw [bd_single] at hv
  obtain ⟨i, -, hv⟩ := Finset.mem_biUnion.1 (Finsupp.support_finset_sum hv)
  exact ⟨i, Finset.mem_singleton.1 (Finsupp.support_single_subset (Finsupp.support_smul hv))⟩

end support

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The barycentre of the vertices. -/
def bary (m : ℕ) (w : Fin (m + 1) → E) : E := Finset.univ.centerMass (fun _ => (1 : ℝ)) w

theorem bary_mem_convexHull (m : ℕ) (w : Fin (m + 1) → E) : bary m w ∈ convexHull ℝ (range w) :=
  Finset.centerMass_mem_convexHull _ (fun _ _ => zero_le_one) (by simp; positivity)
    fun i _ => mem_range_self i

theorem bary_eq (m : ℕ) (w : Fin (m + 1) → E) :
    bary m w = ((m : ℝ) + 1)⁻¹ • ∑ i, w i := by
  simp [bary, Finset.centerMass]

omit [NormedSpace ℝ E] in
theorem dist_le_diam {m : ℕ} (w : Fin (m + 1) → E) (i j : Fin (m + 1)) :
    dist (w i) (w j) ≤ diam (range w) :=
  dist_le_diam_of_mem (finite_range w).isBounded (mem_range_self i) (mem_range_self j)

/-- A vertex is at distance at most `m/(m+1) · diam w` from the barycentre. -/
theorem dist_vertex_bary_le {m : ℕ} (w : Fin (m + 1) → E) (j : Fin (m + 1)) :
    dist (w j) (bary m w) ≤ m / (m + 1) * diam (range w) := by
  have hm : (0 : ℝ) < m + 1 := by positivity
  have key : w j - bary m w = ((m : ℝ) + 1)⁻¹ • ∑ i, (w j - w i) := by
    rw [bary_eq, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ, Fintype.card_fin,
      smul_sub, ← Nat.cast_smul_eq_nsmul ℝ, smul_smul, Nat.cast_add, Nat.cast_one,
      inv_mul_cancel₀ hm.ne', one_smul]
  rw [dist_eq_norm, key, norm_smul, Real.norm_eq_abs, abs_of_pos (inv_pos.2 hm)]
  have hsum : ‖∑ i, (w j - w i)‖ ≤ m * diam (range w) := by
    refine (norm_sum_le _ _).trans ?_
    rw [← Finset.sum_erase_add _ _ (Finset.mem_univ j), sub_self, norm_zero, add_zero]
    calc ∑ i ∈ Finset.univ.erase j, ‖w j - w i‖
        ≤ ∑ _i ∈ Finset.univ.erase j, diam (range w) :=
          Finset.sum_le_sum fun i _ => by rw [← dist_eq_norm]; exact dist_le_diam w j i
      _ = m * diam (range w) := by simp
  calc ((m : ℝ) + 1)⁻¹ * ‖∑ i, (w j - w i)‖ ≤ ((m : ℝ) + 1)⁻¹ * (m * diam (range w)) :=
        mul_le_mul_of_nonneg_left hsum (inv_pos.2 hm).le
    _ = m / (m + 1) * diam (range w) := by ring

/-- A point of the convex hull is at distance at most `m/(m+1) · diam w` from the barycentre. -/
theorem dist_bary_le {m : ℕ} (w : Fin (m + 1) → E) {x : E} (hx : x ∈ convexHull ℝ (range w)) :
    dist x (bary m w) ≤ m / (m + 1) * diam (range w) := by
  obtain ⟨_, ⟨j, rfl⟩, h⟩ := convexHull_exists_dist_ge hx (bary m w)
  exact h.trans (dist_vertex_bary_le w j)

/-- `v` is `c`-small relative to `w`: its vertices lie in the hull of those of `w`, and its
diameter is at most `c · diam w`. -/
def Small {m : ℕ} (c : ℝ) (w v : Fin (m + 1) → E) : Prop :=
  range v ⊆ convexHull ℝ (range w) ∧ diam (range v) ≤ c * diam (range w)

omit [NormedSpace ℝ E] in
theorem diam_face_le {m : ℕ} (w : Fin (m + 2) → E) (i : Fin (m + 2)) :
    diam (range (w ∘ i.succAbove)) ≤ diam (range w) :=
  diam_mono (range_comp_subset_range _ _) (finite_range w).isBounded

/-- One subdivision is `m/(m+1)`-small. -/
theorem small_S [DecidableEq E] : ∀ (m : ℕ) (w : Fin (m + 1) → E) (v : Fin (m + 1) → E),
    v ∈ (S (k := k) bary m (single w 1)).support → Small (m / (m + 1)) w v
  | 0, w, v, hv => by
    have : v = w := Finset.mem_singleton.1 (Finsupp.support_single_subset hv)
    subst this
    refine ⟨subset_convexHull ℝ _, ?_⟩
    haveI : Unique (Fin (0 + 1)) := inferInstanceAs (Unique (Fin 1))
    have : diam (range v) = 0 := by
      rw [range_unique]; exact diam_singleton
    simp [this]
  | m + 1, w, v, hv => by
    rw [S_single] at hv
    obtain ⟨u, hu, rfl⟩ := mem_support_cone _ hv
    obtain ⟨f, hf, hu⟩ := support_map_subset _ _ hu
    obtain ⟨i, rfl⟩ := mem_support_bd_single w hf
    obtain ⟨hu1, hu2⟩ := small_S m (w ∘ i.succAbove) u hu
    have hface : convexHull ℝ (range (w ∘ i.succAbove)) ⊆ convexHull ℝ (range w) :=
      convexHull_mono (range_comp_subset_range _ _)
    have hsub : range u ⊆ convexHull ℝ (range w) := hu1.trans hface
    have hrange : range (Fin.cons (bary (m + 1) w) u : Fin (m + 2) → E) =
        insert (bary (m + 1) w) (range u) := by
      rw [Fin.range_cons]
    have hc : (m : ℝ) / (m + 1) ≤ ((m + 1 : ℕ) : ℝ) / ((m + 1 : ℕ) + 1) := by
      push_cast
      rw [div_le_div_iff₀ (by positivity) (by positivity)]
      nlinarith
    have hD : 0 ≤ diam (range w) := diam_nonneg
    have hb : ∀ x ∈ range u, dist x (bary (m + 1) w) ≤
        ((m + 1 : ℕ) : ℝ) / ((m + 1 : ℕ) + 1) * diam (range w) := fun x hx =>
      dist_bary_le w (hsub hx)
    refine ⟨?_, ?_⟩
    · rw [hrange]
      exact insert_subset (bary_mem_convexHull _ w) hsub
    · rw [hrange]
      refine diam_le_of_forall_dist_le (by positivity) ?_
      intro x hx y hy
      rcases hx with rfl | hx <;> rcases hy with rfl | hy
      · simp; positivity
      · rw [dist_comm]; exact hb y hy
      · exact hb x hx
      · calc dist x y ≤ diam (range u) := dist_le_diam_of_mem (finite_range u).isBounded hx hy
          _ ≤ m / (m + 1) * diam (range (w ∘ i.succAbove)) := hu2
          _ ≤ m / (m + 1) * diam (range w) :=
              mul_le_mul_of_nonneg_left (diam_face_le w i) (by positivity)
          _ ≤ _ := mul_le_mul_of_nonneg_right hc hD

theorem Small.trans {m : ℕ} {c c' : ℝ} (hc' : 0 ≤ c') {w u v : Fin (m + 1) → E}
    (h₁ : Small c w u) (h₂ : Small c' u v) : Small (c' * c) w v := by
  refine ⟨h₂.1.trans ?_, h₂.2.trans ?_⟩
  · exact (convexHull_mono h₁.1).trans (convex_convexHull ℝ _).convexHull_eq.le
  · rw [mul_assoc]
    exact mul_le_mul_of_nonneg_left h₁.2 hc'

/-- `r` subdivisions are `(m/(m+1))^r`-small. -/
theorem small_S_pow [DecidableEq E] (m : ℕ) (w : Fin (m + 1) → E) :
    ∀ (r : ℕ) (v : Fin (m + 1) → E),
      v ∈ (((S (k := k) bary m) ^ r) (single w 1)).support → Small ((m / (m + 1)) ^ r) w v
  | 0, v, hv => by
    simp only [pow_zero, Module.End.one_apply] at hv
    have := Finset.mem_singleton.1 (Finsupp.support_single_subset hv)
    subst this
    exact ⟨subset_convexHull ℝ _, by simp⟩
  | r + 1, v, hv => by
    rw [pow_succ', Module.End.mul_apply] at hv
    obtain ⟨u, hu, hv⟩ := support_map_subset _ _ hv
    have h1 := small_S_pow m w r u hu
    have h2 := small_S m u v hv
    rw [pow_succ']
    exact h1.trans (by positivity) h2

end MathlibExt.BarycentricSubdivisionDiameter

end
