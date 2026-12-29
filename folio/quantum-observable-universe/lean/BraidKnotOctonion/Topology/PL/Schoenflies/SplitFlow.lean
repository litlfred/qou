/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Alexander
import BraidKnotOctonion.Topology.PL.Schoenflies.Flow
import Mathlib.GroupTheory.CosetCover

set_option autoImplicit false

/-!
# The ball of a polyhedral sphere moves past a plane

Let a polyhedral sphere in space separate finitely many segments (the edges of some components of a link) from its inside `X`. Then a
piecewise-linear movement of space carries `X` past any given horizontal plane, and a neighbourhood of the segments stays fixed.

*Why:* the homeomorphism of Alexander's theorem makes `X` a simplex. There the simplex shrinks towards one of its points, inside an
arbitrarily small neighbourhood of itself (`exists_shrink`). Back in the original space `X` is now as small as we like, near a point
`p`. Some ray from `p` that climbs misses all the segments, because each segment lies in a plane through `p` or on a line through `p`,
and finitely many planes do not fill space (`exists_ray`). The small set moves along this ray (`exists_push`).

* `Triangles.TriSphere.exists_split_flow` — the theorem.
-/

namespace QOU.MathlibExt.PL

open Set Shelling Topology

/-- **A simplex shrinks inside a small neighbourhood of itself** to any of its points. On the simplex the end map is a similarity with
this point as its centre. All points that are a little outside of the simplex stay fixed. -/
theorem exists_shrink {ι : Type} [Fintype ι] (b : AffineBasis ι ℝ (Fin 3 → ℝ)) {p : Fin 3 → ℝ} (hp : p ∈ convexHull ℝ (range b)) {ε : ℝ}
    (hε : 0 < ε) {U : Set (Fin 3 → ℝ)} (hU : U ∈ 𝓝 p) :
    ∃ F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsFlow F {x | ∃ i, b.coord i x ≤ -ε} ∧ F 1 '' convexHull ℝ (range b) ⊆ U ∧
      ∃ μ : ℝ, 0 < μ ∧ ∀ x ∈ convexHull ℝ (range b), F 1 x = p + μ • (x - p) := by
  set A := convexHull ℝ (range b) with hA
  have hAc := (Set.finite_range b).isCompact_convexHull ℝ
  obtain ⟨R, hR⟩ := hAc.isBounded.subset_closedBall p
  have hR0 : 0 ≤ R := dist_nonneg.trans (hR hp)
  have hRx : ∀ x ∈ A, ‖x - p‖ ≤ R := fun x hx => by rw [← dist_eq_norm]; exact hR hx
  -- the height of the cut-off
  set g : (Fin 3 → ℝ) → ℝ := fun x => max 0 ((Finset.univ.fold min 0 (fun i => b.coord i x) + ε) * (R * ε⁻¹)) with hg
  have gA : ∀ x ∈ A, g x = R := fun x hx => by
    rw [hA, b.convexHull_eq_nonneg_coord] at hx
    have : Finset.univ.fold min 0 (fun i => b.coord i x) = 0 :=
      le_antisymm (Finset.fold_min_le _ |>.2 (Or.inl le_rfl)) (Finset.le_fold_min _ |>.2 ⟨le_rfl, fun i _ => hx i⟩)
    simp only [hg, this, zero_add]
    rw [mul_left_comm, mul_inv_cancel₀ hε.ne', mul_one, max_eq_right hR0]
  have gO : ∀ x, (∃ i, b.coord i x ≤ -ε) → g x = 0 := fun x ⟨i, hi⟩ => by
    have : Finset.univ.fold min 0 (fun i => b.coord i x) ≤ -ε := Finset.fold_min_le _ |>.2 (Or.inr ⟨i, Finset.mem_univ i, hi⟩)
    exact max_eq_left (mul_nonpos_of_nonpos_of_nonneg (by linarith) (by positivity))
  have hgt : Tame g := (Tame.const 0).max (((Tame.fold_min _ _ fun i => Tame.affine (b.coord i)).add_const ε).mul_const _)
  have hc : ∀ j : Fin 3, Tame fun x => (p j - x j : ℝ) := fun j => by
    convert ((Tame.affine (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) j).toAffineMap).mul_const (-1)).add_const (p j) using 2
    simp; ring
  have hv : ∀ j : Fin 3, Tame fun x => cut (g x) (p j - x j) := fun j => by
    have := ((hgt.mul_const (-1)).max (hgt.min (hc j)))
    convert this using 2
    rw [cut, mul_neg_one]
  obtain ⟨L, hL, hb⟩ := Tame.exists_common hv
  set τ := (L + 2)⁻¹ with hτ
  have hτ0 : 0 < τ := by positivity
  have hτ2 : τ < 1 := inv_lt_one_of_one_lt₀ (by linarith)
  have hτ1 : τ ≤ 1 := hτ2.le
  obtain ⟨F, h1, h2⟩ := exists_flow (v := fun x j => cut (g x) (p j - x j) * τ) (fun j => ((hv j).mul_const τ).1) (c := L * τ)
    (by positivity) (by rw [hτ, ← div_eq_mul_inv, div_lt_one (by positivity)]; linarith)
    (fun j x y => by
      rw [← sub_mul, abs_mul, abs_of_pos hτ0]
      nlinarith [hb j x y]) R hR0
  have h3 : ∀ x ∈ A, F 1 x = p + (1 - τ) • (x - p) := fun x hx => by
    have h4 : ∀ j, |p j - x j| ≤ R := fun j => by
      rw [abs_sub_comm]; exact (norm_le_pi_norm (x - p) j).trans (hRx x hx)
    have h5 : ∀ j, cut (g x) (p j - x j) = p j - x j := fun j => cut_eq (by rw [gA x hx]; exact h4 j)
    rw [h2 x fun j => by
      rw [h5 j, abs_mul, abs_of_pos hτ0]
      exact (mul_le_of_le_one_right (abs_nonneg _) hτ1).trans (h4 j)]
    funext j
    simp only [Pi.add_apply, h5 j, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    ring
  have h4 : ∀ (N : ℕ), ∀ x ∈ A, (F 1)^[N] x = p + (1 - τ) ^ N • (x - p) ∧ (F 1)^[N] x ∈ A := by
    intro N
    induction N with
    | zero => exact fun x hx => ⟨by simp, hx⟩
    | succ N ih =>
      intro x hx
      obtain ⟨h5, h6⟩ := ih x hx
      rw [Function.iterate_succ_apply']
      refine ⟨by rw [h3 _ h6, h5, add_sub_cancel_left, smul_smul, pow_succ'], ?_⟩
      rw [h3 _ h6]
      exact (convex_convexHull ℝ _).add_smul_sub_mem hp h6 ⟨by linarith, by linarith⟩
  obtain ⟨δ, hδ, hball⟩ := Metric.mem_nhds_iff.1 hU
  obtain ⟨N, hN⟩ := exists_pow_lt_of_lt_one (div_pos hδ (by linarith : 0 < R + 1)) (by linarith : 1 - τ < 1)
  obtain ⟨G, h5, h6⟩ := h1.exists_iterate N
  refine ⟨G, h5.mono fun x hx => ?_, ?_, (1 - τ) ^ N, pow_pos (by linarith) N, fun x hx => by rw [h6, (h4 N x hx).1]⟩
  · funext j
    have : cut (g x) (p j - x j) = 0 := by rw [gO x hx, cut, neg_zero]; exact max_eq_left (min_le_left _ _)
    simp only [this, zero_mul, Pi.zero_apply]
  · rintro _ ⟨x, hx, rfl⟩
    refine hball ?_
    rw [h6, (h4 N x hx).1, Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, norm_smul, norm_pow, Real.norm_of_nonneg (by linarith)]
    rw [lt_div_iff₀ (by linarith)] at hN
    have h7 : 0 ≤ (1 - τ) ^ N := pow_nonneg (by linarith) N
    nlinarith [hRx x hx]

/-- **A climbing ray that misses finitely many segments.** -/
theorem exists_ray {J : Type} [Finite J] (a a' : J → Fin 3 → ℝ) {p : Fin 3 → ℝ} (hp : ∀ j, p ∉ segment ℝ (a j) (a' j)) (c : ℝ) :
    ∃ q : Fin 3 → ℝ, c < q 2 ∧ ∀ j, Disjoint (segment ℝ p q) (segment ℝ (a j) (a' j)) := by
  cases nonempty_fintype J
  -- a direction outside of all the planes
  let P : Option J → Submodule ℝ (Fin 3 → ℝ) := fun o => o.elim (LinearMap.ker (LinearMap.proj (R := ℝ) (φ := fun _ : Fin 3 => ℝ) 2))
    fun j => Submodule.span ℝ {a j - p, a' j - p}
  have hP : ∀ o ∈ (Finset.univ : Finset (Option J)), P o ≠ ⊤ := by
    rintro (_ | j) -
    · intro h
      have h1 : (Pi.single 2 1 : Fin 3 → ℝ) ∈ P none := h ▸ Submodule.mem_top
      have h2 : (Pi.single 2 1 : Fin 3 → ℝ) 2 = 0 := h1
      simp at h2
    · intro h
      have h1 : Module.finrank ℝ (P (some j)) ≤ 2 := by
        have h2 := finrank_span_finset_le_card (R := ℝ) ({a j - p, a' j - p} : Finset (Fin 3 → ℝ))
        rw [Finset.coe_pair] at h2
        exact h2.trans Finset.card_le_two
      rw [h, finrank_top, Module.finrank_fin_fun] at h1
      omega
  obtain ⟨u, hu⟩ : ∃ u, ∀ o, u ∉ P o := by
    by_contra hcon
    push_neg at hcon
    obtain ⟨o, ho⟩ := Subspace.exists_eq_top_of_iUnion_eq_univ (p := P) (Set.eq_univ_of_forall fun u => Set.mem_iUnion.2 (hcon u))
    exact hP o (Finset.mem_univ o) ho
  -- the ray in this direction
  have miss : ∀ (s : ℝ) (j : J), p + s • u ∉ segment ℝ (a j) (a' j) := fun s j h => by
    have h0 := h
    obtain ⟨α, β, -, -, hs, h⟩ := h
    have h1 : s • u = α • (a j - p) + β • (a' j - p) := by
      rw [eq_sub_of_add_eq' h.symm]
      nth_rw 1 [← one_smul ℝ p]
      rw [← hs]; module
    by_cases hs0 : s = 0
    · rw [hs0, zero_smul, add_zero] at h0; exact hp j h0
    · refine hu (some j) ((Submodule.smul_mem_iff _ hs0).1 ?_)
      rw [h1]
      exact Submodule.add_mem _ (Submodule.smul_mem _ _ (Submodule.subset_span (by simp))) (Submodule.smul_mem _ _ (Submodule.subset_span (by simp)))
  have hu2 : u 2 ≠ 0 := hu none
  refine ⟨p + ((c + 1 - p 2) / u 2) • u, ?_, fun j => Set.disjoint_left.2 ?_⟩
  · simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, div_mul_cancel₀ _ hu2]; linarith
  · intro x hx
    rw [segment_eq_image'] at hx
    obtain ⟨t, -, rfl⟩ := hx
    have h1 := miss (t * ((c + 1 - p 2) / u 2)) j
    simpa only [add_sub_cancel_left, smul_smul] using h1

/-- A piecewise-linear map is continuous. -/
lemma IsPL.continuousAt' {f : (Fin 3 → ℝ) → Fin 3 → ℝ} (hf : IsPL ℝ f) (x : Fin 3 → ℝ) : ContinuousAt f x := by
  obtain ⟨ι, _, K, A, hK, hu, hA⟩ := hf
  have hc : ∀ i, IsClosed (K i) := fun i => by
    obtain ⟨κ, _, φ, r, h⟩ := hK i
    rw [h, Set.setOf_forall]
    exact isClosed_iInter fun k => isClosed_le (φ k).continuous_of_finiteDimensional continuous_const
  exact ((locallyFinite_of_finite K).continuous hu hc fun i => ((A i).continuous_of_finiteDimensional.continuousOn).congr (hA i)).continuousAt

/-- A tame function is continuous. -/
lemma Tame.continuousAt' {g : (Fin 3 → ℝ) → ℝ} (hg : Tame g) (x : Fin 3 → ℝ) : ContinuousAt g x := by
  obtain ⟨-, L, hL, h⟩ := hg
  exact (LipschitzWith.of_dist_le_mul (K := ⟨L, hL⟩) fun x y => by rw [Real.dist_eq, dist_eq_norm]; exact h x y).continuous.continuousAt

/-! ### Both sides of a simplex are connected -/

section Sides

variable (b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ))

lemma isOpen_compl_outside : IsOpen (outside b)ᶜ := by
  have h : (outside b)ᶜ = ⋂ i, {y | 0 < b.coord i y} := by ext y; simp [outside]
  rw [h]
  exact isOpen_iInter_of_finite fun i => isOpen_lt continuous_const (b.coord i).continuous_of_finiteDimensional

lemma isPreconnected_compl_outside : IsPreconnected (outside b)ᶜ := by
  have h : (outside b)ᶜ = ⋂ i, b.coord i ⁻¹' Ioi 0 := by ext y; simp [outside]
  rw [h]
  exact (convex_iInter fun i => (convex_Ioi 0).affine_preimage (b.coord i)).isPreconnected

/-- The complement of a simplex is a union of four half-spaces, and any two of them meet. -/
lemma isPreconnected_compl_hull : IsPreconnected (convexHull ℝ (range b))ᶜ := by
  have h : (convexHull ℝ (range b))ᶜ = ⋃ i, b.coord i ⁻¹' Iio 0 := by
    rw [b.convexHull_eq_nonneg_coord]; ext y; simp
  rw [h]
  refine IsPreconnected.iUnion_of_reflTransGen (fun i => ((convex_Iio 0).affine_preimage (b.coord i)).isPreconnected) fun i j => .single ?_
  -- a point where the coordinates `i` and `j` are both negative
  obtain ⟨k, hki, hkj⟩ : ∃ k, k ≠ i ∧ k ≠ j := by revert i j; decide
  let w : Option (Option (Fin 2)) → ℝ := fun l => if l = k then 1 - ∑ m ∈ Finset.univ.erase k, (-1 : ℝ) else -1
  have hw : ∑ l, w l = 1 := by
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ k)]
    have : ∑ m ∈ Finset.univ.erase k, w m = ∑ m ∈ Finset.univ.erase k, (-1 : ℝ) :=
      Finset.sum_congr rfl fun m hm => if_neg (Finset.ne_of_mem_erase hm)
    rw [this]; simp only [w, if_true]; ring
  refine ⟨Finset.univ.affineCombination ℝ b w, ?_, ?_⟩ <;>
    simp only [mem_preimage, mem_Iio, b.coord_apply_combination_of_mem (Finset.mem_univ _) hw] <;> simp [w, hki.symm, hkj.symm]

end Sides

variable {T : Type} [Fintype T] [DecidableEq T] {Q : Triangles T}

/-- **The inside of a polyhedral sphere moves past a plane.** Let `S` be a triangulated sphere in space. Then `S` divides space into `X`
and `Y` as in `Triangles.TriSphere.exists_sides`; the complement of `X` and the complement of `Y` are open and connected. If finitely many segments miss `X`, then for each height `c` a piecewise-linear movement of
space from the identity carries `X` above the height `c`, and it fixes a neighbourhood of the segments. -/
theorem Triangles.TriSphere.exists_split_flow (hQ : Q.TriSphere) :
    ∃ X Y : Set (Fin 3 → ℝ), X ∪ Y = univ ∧ X ∩ Y = area ℝ Q.P Finset.univ ∧ IsBallPair ℝ 3 X (area ℝ Q.P Finset.univ) ∧
      (IsOpen Xᶜ ∧ IsPreconnected Xᶜ) ∧ (IsOpen Yᶜ ∧ IsPreconnected Yᶜ) ∧
      ∀ (J : Type) [Finite J] (a a' : J → Fin 3 → ℝ), (∀ j, Disjoint X (segment ℝ (a j) (a' j))) → ∀ c : ℝ,
        ∃ (F : ℝ → (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) (V : Set (Fin 3 → ℝ)), IsOpen V ∧ (∀ j, segment ℝ (a j) (a' j) ⊆ V) ∧ IsFlow F V ∧
          ∀ x ∈ X, c < F 1 x 2 := by
  obtain ⟨-, -, b, -⟩ := exists_split ℝ 2
  obtain ⟨X, Y, h1, h2, h3, H, hH, hX, hY, -⟩ := hQ.exists_sides b
  have cH := continuous_iff_continuousAt.2 hH.isPL.continuousAt'
  have cH' := continuous_iff_continuousAt.2 hH.isPL_symm.continuousAt'
  have back : ∀ {A B : Set (Fin 3 → ℝ)}, H '' A = B → IsOpen Bᶜ → IsPreconnected Bᶜ → IsOpen Aᶜ ∧ IsPreconnected Aᶜ := fun {A B} h o c => by
    subst h
    rw [← H.image_compl] at o c
    refine ⟨by simpa only [preimage_image_eq _ H.injective] using o.preimage cH, ?_⟩
    simpa only [H.symm_image_image] using c.image _ cH'.continuousOn
  refine ⟨X, Y, h1, h2, h3, back hX ?_ ?_, back hY ?_ ?_, fun J _ a a' hd c => ?_⟩
  · exact ((Set.finite_range b).isCompact_convexHull ℝ).isClosed.isOpen_compl
  · exact isPreconnected_compl_hull b
  · exact isOpen_compl_outside b
  · exact isPreconnected_compl_outside b
  have hp0 : b none ∈ convexHull ℝ (range b) := subset_convexHull ℝ _ ⟨none, rfl⟩
  set p := H.symm (b none) with hp
  have hXm : ∀ {x}, x ∈ X ↔ H x ∈ convexHull ℝ (range b) := fun {x} => by rw [← hX, H.injective.mem_set_image]
  have hpX : p ∈ X := hXm.2 (by rwa [hp, H.apply_symm_apply])
  -- the small ball moves up
  have hs : ∀ j, segment ℝ (a j) (a' j) = convexHull ℝ {a j, a' j} := fun j => (convexHull_pair _ _).symm
  have hKc := isCompact_iUnion fun j => (Set.toFinite {a j, a' j}).isCompact_convexHull ℝ
  obtain ⟨q, hq, hray⟩ := exists_ray a a' (fun j h => Set.disjoint_left.1 (hd j) hpX h) c
  obtain ⟨F₂, V₂, o₂, s₂, f₂, m₂⟩ := exists_push hKc.isClosed (Set.disjoint_iUnion_right.2 fun j => hs j ▸ hray j)
  have near : {y | c < F₂ 1 y 2} ∈ 𝓝 p := by
    have h4 : ∀ᶠ x in 𝓝 p, c < (x + (q - p)) 2 :=
      continuousAt_const.eventually_lt (((continuous_apply 2).comp (continuous_id.add continuous_const)).continuousAt)
        (by simpa using hq)
    filter_upwards [m₂, h4] with x h5 h6
    rw [h5]; exact h6
  -- the ball shrinks
  obtain ⟨ε, hε, hout⟩ : ∃ ε > 0, ∀ x ∈ ⋃ j, convexHull ℝ {a j, a' j}, ∃ i, b.coord i (H x) < -ε := by
    set m : (Fin 3 → ℝ) → ℝ := fun x => Finset.univ.fold min 0 fun i => b.coord i (H x) with hm
    have hmc := (continuous_iff_continuousAt.2 (Tame.fold_min Finset.univ 0 fun i => Tame.affine (b.coord i)).continuousAt').comp cH
    rcases (⋃ j, convexHull ℝ {a j, a' j}).eq_empty_or_nonempty with h0 | h0
    · exact ⟨1, one_pos, fun x hx => by rw [h0] at hx; exact hx.elim⟩
    obtain ⟨x₀, hx₀, hmax⟩ := hKc.exists_isMaxOn h0 hmc.continuousOn
    have neg : m x₀ < 0 := by
      obtain ⟨j, hj⟩ := Set.mem_iUnion.1 hx₀
      have h5 : H x₀ ∉ convexHull ℝ (range b) := fun h => Set.disjoint_left.1 (hd j) (hXm.2 h) (hs j ▸ hj)
      rw [b.convexHull_eq_nonneg_coord] at h5
      obtain ⟨i, hi⟩ := not_forall.1 h5
      exact (Finset.fold_min_lt _).2 (Or.inr ⟨i, Finset.mem_univ i, not_le.1 hi⟩)
    refine ⟨-m x₀ / 2, by linarith, fun x hx => ?_⟩
    have h8 : m x ≤ m x₀ := hmax hx
    have h6 : m x < -(-m x₀ / 2) := by linarith
    rcases (Finset.fold_min_lt _).1 h6 with h7 | ⟨i, -, h7⟩
    · linarith
    · exact ⟨i, h7⟩
  obtain ⟨F₁, f₁, m₁, -⟩ := exists_shrink b hp0 hε (U := H.symm ⁻¹' {y | c < F₂ 1 y 2}) (cH'.continuousAt.preimage_mem_nhds near)
  have o₁ : IsOpen (H ⁻¹' {x | ∃ i, b.coord i x < -ε}) := by
    refine IsOpen.preimage cH ?_
    rw [Set.setOf_exists]
    exact isOpen_iUnion fun i => isOpen_lt (b.coord i).continuous_of_finiteDimensional continuous_const
  refine ⟨_, H ⁻¹' {x | ∃ i, b.coord i x < -ε} ∩ V₂, o₁.inter o₂, fun j x hx => ?_,
    ((f₁.conj hH).mono ?_).trans (f₂.mono inter_subset_right), fun x hx => ?_⟩
  · have hx' : x ∈ ⋃ j, convexHull ℝ {a j, a' j} := Set.mem_iUnion.2 ⟨j, hs j ▸ hx⟩
    exact ⟨hout x hx', s₂ hx'⟩
  · rintro x ⟨⟨i, hi⟩, -⟩
    exact ⟨i, hi.le⟩
  · exact m₁ ⟨H x, hXm.1 hx, rfl⟩

end QOU.MathlibExt.PL
