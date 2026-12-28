/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.BallPair
import BraidKnotOctonion.Topology.PL.Schoenflies.FacetPush

set_option autoImplicit false

/-!
# The boundary of a simplex as a union of two balls

Let `Δ` be the simplex on an affine basis `b` of an `(n+1)`-dimensional space, with vertices
indexed by `Option (Option (Fin n))`; `none` is the chosen vertex.

* `isBallPair_facet` — the facet opposite `none` is an `n`-ball with boundary `facetBd b`.
* `isBallPair_rest` — the union of the other facets is an `n`-ball with the same boundary.
* `exists_extend_simplexBd` — a piecewise-linear homeomorphism between the boundaries of two
  simplices extends to the whole spaces.
* `exists_move_to_facet` — if a piecewise-linear homeomorphism of the space carries `X ∪ D` onto the
  boundary of `Δ`, where `X` and `D` are `n`-balls that meet exactly in their common boundary, then
  another one carries `D` onto the chosen facet and `X` onto the union of the others.
-/

namespace QOU.MathlibExt.PL

open Set

variable {𝕜 : Type*} [Field 𝕜] [LinearOrder 𝕜] [IsStrictOrderedRing 𝕜]
variable {E F : Type*} [AddCommGroup E] [Module 𝕜 E] [AddCommGroup F] [Module 𝕜 F]

variable (𝕜) in
/-- A bijection that is piecewise linear in both directions. -/
structure IsPLHomeo (h : E ≃ F) : Prop where
  isPL : IsPL 𝕜 h
  isPL_symm : IsPL 𝕜 h.symm

omit [IsStrictOrderedRing 𝕜] in
lemma IsCompactPL.isPLHomeo {h : E ≃ E} (hh : IsCompactPL 𝕜 h) : IsPLHomeo 𝕜 h :=
  ⟨hh.isPL, hh.isPL_symm⟩

namespace IsPLHomeo

omit [IsStrictOrderedRing 𝕜] in
lemma symm {h : E ≃ F} (hh : IsPLHomeo 𝕜 h) : IsPLHomeo 𝕜 h.symm := ⟨hh.isPL_symm, hh.isPL⟩

lemma trans {G : Type*} [AddCommGroup G] [Module 𝕜 G] {h : E ≃ F} {k : F ≃ G}
    (hh : IsPLHomeo 𝕜 h) (hk : IsPLHomeo 𝕜 k) : IsPLHomeo 𝕜 (h.trans k) :=
  ⟨hk.isPL.comp hh.isPL, hh.isPL_symm.comp hk.isPL_symm⟩

omit [IsStrictOrderedRing 𝕜] in
/-- Restriction to a polyhedral set. -/
lemma plHomeoOn {h : E ≃ F} (hh : IsPLHomeo 𝕜 h) {P : Set E} {Q : Set F} (hPQ : h '' P = Q)
    (hP : IsPLOn 𝕜 (id : E → E) P) (hQ : IsPLOn 𝕜 (id : F → F) Q) : PLHomeoOn 𝕜 h h.symm P Q := by
  refine (PLHomeoOn.mk (P := univ) (Q := univ) hh.isPL hh.isPL_symm (mapsTo_univ _ _)
    (mapsTo_univ _ _) ⟨fun x _ => h.symm_apply_apply x, fun x _ => h.apply_symm_apply x⟩).restrict
    (subset_univ _) (subset_univ _) (fun x hx => hPQ ▸ mem_image_of_mem h hx) ?_ hP hQ
  rintro y hy
  obtain ⟨x, hx, rfl⟩ := hPQ.symm.subset hy
  rwa [h.symm_apply_apply]

end IsPLHomeo

section Boundary

variable {ι : Type} [Fintype ι] (b : AffineBasis ι 𝕜 E)

/-- The boundary of the simplex on `b`. -/
def simplexBd : Set E := ⋃ i, facet b i

lemma isPolyhedron_facet [DecidableEq ι] (i : ι) : IsPolyhedron 𝕜 (facet b i) := by
  have e : facet b i = {x | b.coord i x ≤ (0 : E →ᵃ[𝕜] 𝕜) x} ∩
      ⋂ j, {x | (0 : E →ᵃ[𝕜] 𝕜) x ≤ b.coord j x} := by
    ext x
    rw [mem_facet_iff]
    simp only [AffineMap.coe_zero, Pi.zero_apply, mem_inter_iff, mem_setOf_eq, mem_iInter]
    exact ⟨fun h => ⟨h.1.le, h.2⟩, fun h => ⟨le_antisymm h.1 (h.2 i), h.2⟩⟩
  rw [e]
  exact (IsPolyhedron.affine_le _ _).inter
    (IsPolyhedron.iInter fun j => IsPolyhedron.affine_le _ _)

lemma isPLOn_id_facet [DecidableEq ι] (i : ι) : IsPLOn 𝕜 (id : E → E) (facet b i) :=
  IsPLOn.affine (AffineMap.id 𝕜 E) (isPolyhedron_facet b i)

lemma isPLOn_id_simplexBd [DecidableEq ι] : IsPLOn 𝕜 (id : E → E) (simplexBd b) :=
  IsPLOn.iUnion fun i => isPLOn_id_facet b i

/-- After translation the simplex is a bounded polyhedral body with `0` inside, and its boundary is
the gauge sphere. -/
lemma exists_body [Nonempty ι] [DecidableEq ι] :
    ∃ (c : E) (φ : ι → E →ₗ[𝕜] 𝕜) (r : ι → 𝕜), (∀ i, 0 < r i) ∧ BoundedBody φ ∧
      (∀ x, x ∈ simplexBd b ↔ x - c ∈ gaugeSphere φ r) ∧
        ∀ x, x ∈ convexHull 𝕜 (range b) ↔ x - c ∈ polySet φ r := by
  set N : 𝕜 := (Fintype.card ι : 𝕜) with hN
  have hN0 : 0 < N := by rw [hN]; exact_mod_cast Fintype.card_pos
  have h1 : ∑ _i : ι, N⁻¹ = 1 := by
    rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← hN, mul_inv_cancel₀ hN0.ne']
  set c : E := ∑ i, N⁻¹ • b i with hc
  have hcc : ∀ j, b.coord j c = N⁻¹ := fun j => by
    rw [hc, affine_sum _ _ _ _ h1, Finset.sum_eq_single j]
    · rw [b.coord_apply_eq, mul_one]
    · intro i _ hi; rw [b.coord_apply_ne (Ne.symm hi), mul_zero]
    · simp
  have hlin : ∀ j x, (b.coord j).linear (x - c) = b.coord j x - N⁻¹ := fun j x => by
    rw [← vsub_eq_sub x c, AffineMap.linearMap_vsub, vsub_eq_sub, hcc]
  have hr : ∀ _i : ι, (0 : 𝕜) < N⁻¹ := fun _ => inv_pos.mpr hN0
  have hdiv : ∀ j x, (-(b.coord j).linear) (x - c) / N⁻¹ = 1 - N * b.coord j x := fun j x => by
    rw [LinearMap.neg_apply, hlin, div_inv_eq_mul]
    linear_combination mul_inv_cancel₀ hN0.ne'
  refine ⟨c, fun i => -(b.coord i).linear, fun _ => N⁻¹, hr, ?_, fun x => ?_, fun x => ?_⟩
  · intro y hy
    have h2 : ∀ j, b.coord j (y + c) = (b.coord j).linear y + N⁻¹ := fun j => by
      have := hlin j (y + c)
      rw [add_sub_cancel_right] at this
      rw [this]; ring
    have h3 : ∀ j, 0 ≤ (b.coord j).linear y := fun j => by simpa using hy j
    have h4 : ∑ j, (b.coord j).linear y = 0 := by
      have := b.sum_coord_apply_eq_one (y + c)
      simp only [h2, Finset.sum_add_distrib, h1] at this
      linarith
    have h5 := (Finset.sum_eq_zero_iff_of_nonneg fun j _ => h3 j).mp h4
    have h6 : y + c = c := b.ext_elem fun j => by rw [h2, h5 j (Finset.mem_univ j), zero_add, hcc]
    simpa using h6
  · simp only [simplexBd, mem_iUnion, mem_facet_iff]
    constructor
    · rintro ⟨i, h0, hj⟩
      refine polyGauge_eq zero_le_one (i := i) (fun k => ?_) ?_
      · rw [hdiv]; linarith [mul_nonneg hN0.le (hj k)]
      · rw [hdiv, h0, mul_zero, sub_zero]
    · intro h
      have h' : polyGauge (fun i => -(b.coord i).linear) (fun _ => N⁻¹) (x - c) = 1 := h
      obtain ⟨i, hi⟩ := exists_eq_polyGauge (h'.symm ▸ one_pos :
        0 < polyGauge (fun i => -(b.coord i).linear) (fun _ => N⁻¹) (x - c))
      rw [h', hdiv] at hi
      refine ⟨i, ?_, fun j => ?_⟩
      · have : N * b.coord i x = 0 := by linarith
        exact (mul_eq_zero.mp this).resolve_left hN0.ne'
      · have h2 := le_polyGauge (φ := fun i => -(b.coord i).linear) (r := fun _ => N⁻¹) j (x - c)
        rw [h', hdiv] at h2
        exact nonneg_of_mul_nonneg_right (by linarith) hN0
  · rw [b.convexHull_eq_nonneg_coord]
    refine forall_congr' fun j => ?_
    rw [← div_le_one (hr j), hdiv, sub_le_self_iff, mul_nonneg_iff_of_pos_left hN0]

omit [IsStrictOrderedRing 𝕜] in
/-- A translation. -/
lemma isPLHomeo_addRight (c : E) : IsPLHomeo 𝕜 (Equiv.addRight c) :=
  ⟨by simpa using (IsPL.affine 𝕜 (AffineMap.id 𝕜 E + AffineMap.const 𝕜 E c)),
    by simpa [sub_eq_add_neg] using (IsPL.affine 𝕜 (AffineMap.id 𝕜 E + AffineMap.const 𝕜 E (-c)))⟩

variable {b}

/-- **A homeomorphism between the boundaries of two simplices extends to the whole spaces.** -/
theorem exists_extend_simplexBd [Nonempty ι] [DecidableEq ι] {κ : Type} [Fintype κ] [Nonempty κ]
    [DecidableEq κ] {b' : AffineBasis κ 𝕜 F} {f : E → F} {g : F → E}
    (h : PLHomeoOn 𝕜 f g (simplexBd b) (simplexBd b')) :
    ∃ H : E ≃ F, IsPLHomeo 𝕜 H ∧ EqOn H f (simplexBd b) := by
  obtain ⟨c, φ, r, hr, hb, hc, -⟩ := exists_body b
  obtain ⟨c', ψ, s, hs, hb', hc', -⟩ := exists_body b'
  have t := isPLHomeo_addRight (𝕜 := 𝕜) c
  have t' := isPLHomeo_addRight (𝕜 := 𝕜) c'
  have e : Equiv.addRight c '' gaugeSphere φ r = simplexBd b := by
    ext x
    rw [hc]
    exact ⟨by rintro ⟨y, hy, rfl⟩; simpa using hy, fun hx => ⟨_, hx, by simp⟩⟩
  have e' : Equiv.addRight c' '' gaugeSphere ψ s = simplexBd b' := by
    ext x
    rw [hc']
    exact ⟨by rintro ⟨y, hy, rfl⟩; simpa using hy, fun hx => ⟨_, hx, by simp⟩⟩
  have h1 := t.plHomeoOn e (isPLOn_id_gaugeSphere 𝕜 hr) (isPLOn_id_simplexBd b)
  have h2 := t'.plHomeoOn e' (isPLOn_id_gaugeSphere 𝕜 hs) (isPLOn_id_simplexBd b')
  obtain ⟨H, hH, hH', hHe, -, -⟩ := coneExtension hr hs hb hb' ((h1.trans h).trans h2.symm)
  refine ⟨((Equiv.addRight c).symm.trans H).trans (Equiv.addRight c'),
    (t.symm.trans ⟨hH, hH'⟩).trans t', fun x hx => ?_⟩
  have hx' : (Equiv.addRight c).symm x ∈ gaugeSphere φ r := h1.mapsTo_inv hx
  simp only [Equiv.trans_apply]
  rw [hHe hx']
  simp only [Function.comp_apply, Equiv.apply_symm_apply]

end Boundary

/-- **A simplex given by coordinates is a ball.** Let `p j` be points and `ℓ j` affine functions with
`ℓ i (p j) = δ i j`, and let every point `y` of the polyhedron `Z` be the combination of the `p j` with
weights `ℓ j y` of sum `1`. Then the points of `Z` with all `ℓ j ≥ 0` form an `n`-ball, and its
boundary consists of those at which some `ℓ j` vanishes. -/
theorem isBallPair_of_coords {n : ℕ} {Z : Set E} (p : Option (Fin n) → E)
    (ℓ : Option (Fin n) → E →ᵃ[𝕜] 𝕜) (hℓp : ∀ i j, ℓ i (p j) = if i = j then 1 else 0)
    (hsum : ∀ y ∈ Z, ∑ j, ℓ j y = 1) (hself : ∀ y ∈ Z, ∑ j, ℓ j y • p j = y) (hpZ : ∀ j, p j ∈ Z)
    (hZ : IsPolyhedron 𝕜 Z) :
    IsBallPair 𝕜 n {y | y ∈ Z ∧ ∀ j, 0 ≤ ℓ j y} {y | y ∈ Z ∧ (∀ j, 0 ≤ ℓ j y) ∧ ∃ j, ℓ j y = 0} := by
  set N : 𝕜 := (n : 𝕜) + 1 with hN
  have hN0 : 0 < N := by positivity
  have hNi : N * N⁻¹ = 1 := mul_inv_cancel₀ hN0.ne'
  -- barycentric coordinates on the standard ball
  let μ : (Fin n → 𝕜) → Option (Fin n) → 𝕜 := fun x o =>
    o.elim (N⁻¹ * (1 - ∑ i, x i)) fun i => N⁻¹ * (x i + 1)
  have hμ1 : ∀ x, ∑ j, μ x j = 1 := fun x => by
    rw [Fintype.sum_option]
    simp only [μ, Option.elim_none, Option.elim_some]
    rw [← Finset.mul_sum, Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ,
      Fintype.card_fin, nsmul_eq_mul, mul_one]
    linear_combination hNi
  let f₀ : (Fin n → 𝕜) → E := fun x => ∑ j, μ x j • p j
  have hf₀ : ∀ x k, ℓ k (f₀ x) = μ x k := by
    intro x k
    rw [affine_sum _ _ _ _ (hμ1 x)]
    simp [hℓp]
  let f : (Fin n → 𝕜) →ᵃ[𝕜] E :=
    (∑ i, (LinearMap.proj (R := 𝕜) (φ := fun _ : Fin n => 𝕜) i).smulRight
      (N⁻¹ • (p (some i) - p none))).toAffineMap + AffineMap.const 𝕜 _ (f₀ 0)
  have hf : ∀ x, f x = f₀ x := fun x => by
    simp only [f, f₀, μ, AffineMap.coe_add, Pi.add_apply, LinearMap.coe_toAffineMap,
      LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smulRight_apply, LinearMap.proj_apply,
      AffineMap.const_apply, Fintype.sum_option, Option.elim_none, Option.elim_some, Pi.zero_apply,
      Finset.sum_const_zero, sub_zero, zero_add, mul_one]
    have e : ∀ i : Fin n, (N⁻¹ * (x i + 1)) • p (some i) =
        x i • N⁻¹ • (p (some i) - p none) + N⁻¹ • p (some i) +
          x i • N⁻¹ • p none := fun i => by module
    rw [Finset.sum_congr rfl fun i _ => e i, Finset.sum_add_distrib, Finset.sum_add_distrib,
      ← Finset.sum_smul]
    module
  let g : E →ᵃ[𝕜] Fin n → 𝕜 :=
    AffineMap.pi fun i => N • ℓ (some i) - AffineMap.const 𝕜 E 1
  have hg : ∀ y i, g y i = N * ℓ (some i) y - 1 := fun y i => rfl
  have hgf : ∀ x, g (f x) = x := fun x => funext fun i => by
    rw [hg, hf, hf₀]
    change N * (N⁻¹ * (x i + 1)) - 1 = x i
    linear_combination (x i + 1) * hNi
  have hℓf : ∀ y ∈ Z, ∀ j, μ (g y) j = ℓ j y := fun y hy j => by
    rcases j with _ | i
    · change N⁻¹ * (1 - ∑ i, g y i) = _
      have h1 := hsum y hy
      rw [Fintype.sum_option] at h1
      simp only [hg, Finset.sum_sub_distrib, ← Finset.mul_sum, Finset.sum_const, Finset.card_univ,
        Fintype.card_fin, nsmul_eq_mul, mul_one]
      linear_combination (ℓ none y) * hNi - N⁻¹ * N * h1
    · change N⁻¹ * (g y i + 1) = _
      rw [hg]
      linear_combination (ℓ (some i) y) * hNi
  have hfg : ∀ y ∈ Z, f (g y) = y := fun y hy => by
    rw [hf]
    simp only [f₀, hℓf y hy]
    exact hself y hy
  have hball : ∀ x, x ∈ stdBall 𝕜 n ↔ ∀ j, 0 ≤ μ x j := fun x => by
    have hi := inv_pos.mpr hN0
    simp only [stdBall, polySet, mem_setOf_eq, Option.forall, μ, Option.elim_none, Option.elim_some,
      mul_nonneg_iff_of_pos_left hi, stdForm]
    simp [neg_le_iff_add_nonneg, add_comm]
  have hsph : ∀ x, x ∈ stdSphere 𝕜 n ↔ (∀ j, 0 ≤ μ x j) ∧ ∃ j, μ x j = 0 := fun x => by
    have hform : ∀ j, stdForm 𝕜 n j x / 1 = 1 - N * μ x j := by
      rintro (_ | i)
      · simp only [stdForm, μ, Option.elim_none, div_one, LinearMap.coeFn_sum, Finset.sum_apply,
          LinearMap.proj_apply]
        linear_combination (1 - ∑ i, x i) * hNi
      · simp only [stdForm, μ, Option.elim_some, div_one, LinearMap.neg_apply, LinearMap.proj_apply]
        linear_combination (x i + 1) * hNi
    constructor
    · intro h
      refine ⟨(hball x).mp (stdSphere_subset 𝕜 n h), ?_⟩
      have h' : polyGauge (stdForm 𝕜 n) (fun _ => 1) x = 1 := h
      obtain ⟨j, hj⟩ := exists_eq_polyGauge (h'.symm ▸ one_pos :
        0 < polyGauge (stdForm 𝕜 n) (fun _ => 1) x)
      rw [h', hform] at hj
      exact ⟨j, (mul_eq_zero.mp (by linarith : N * μ x j = 0)).resolve_left hN0.ne'⟩
    · rintro ⟨h, j, hj⟩
      refine polyGauge_eq zero_le_one (i := j) (fun k => ?_) ?_
      · rw [hform]; linarith [mul_nonneg hN0.le (h k)]
      · rw [hform, hj, mul_zero, sub_zero]
  have hfZ : ∀ x, x ∈ stdBall 𝕜 n → f x ∈ Z := fun x hx => by
    rw [hf]
    exact hZ.convex.sum_mem (fun j _ => (hball x).mp hx j) (hμ1 x) fun j _ => hpZ j
  have hℓ : ∀ x j, ℓ j (f x) = μ x j := fun x j => by rw [hf, hf₀]
  set X : Set E := {y | y ∈ Z ∧ ∀ j, 0 ≤ ℓ j y} with hX
  set C : Set E := {y | y ∈ Z ∧ (∀ j, 0 ≤ ℓ j y) ∧ ∃ j, ℓ j y = 0} with hC
  have hnn : ∀ j, IsPolyhedron 𝕜 {y | 0 ≤ ℓ j y} := fun j =>
    IsPolyhedron.affine_le (AffineMap.const 𝕜 E (0 : 𝕜)) (ℓ j)
  have hXp : IsPolyhedron 𝕜 X := by
    have : X = Z ∩ ⋂ j, {y | 0 ≤ ℓ j y} := by ext; simp [hX]
    rw [this]
    exact hZ.inter (IsPolyhedron.iInter hnn)
  have hCp : IsPLOn 𝕜 (id : E → E) C := by
    have : C = ⋃ j, X ∩ {y | ℓ j y ≤ 0} := by
      ext y
      simp only [hC, hX, mem_setOf_eq, mem_iUnion, mem_inter_iff]
      constructor
      · rintro ⟨h1, h2, j, h3⟩; exact ⟨j, ⟨h1, h2⟩, h3.le⟩
      · rintro ⟨j, ⟨h1, h2⟩, h3⟩; exact ⟨h1, h2, j, le_antisymm h3 (h2 j)⟩
    rw [this]
    exact IsPLOn.iUnion fun j => (IsPLOn.affine (AffineMap.id 𝕜 E) hXp).inter
      (IsPolyhedron.affine_le (ℓ j) (AffineMap.const 𝕜 E (0 : 𝕜)))
  have hCX : C ⊆ X := fun y hy => ⟨hy.1, hy.2.1⟩
  have h1 : PLHomeoOn 𝕜 f g (stdBall 𝕜 n) X :=
    ⟨IsPLOn.affine f isPolyhedron_polySet, IsPLOn.affine g hXp,
      fun x hx => ⟨hfZ x hx, fun j => by rw [hℓ]; exact (hball x).mp hx j⟩,
      fun y hy => (hball _).mpr fun j => by rw [hℓf y hy.1]; exact hy.2 j,
      fun x _ => hgf x, fun y hy => hfg y hy.1⟩
  refine ⟨f, g, h1, h1.restrict (stdSphere_subset 𝕜 n) hCX (fun x hx => ?_) (fun y hy => ?_)
    (isPLOn_id_gaugeSphere 𝕜 fun _ => one_pos) hCp⟩
  · obtain ⟨h2, j, h3⟩ := (hsph x).mp hx
    exact ⟨hfZ x (stdSphere_subset 𝕜 n hx), fun j => by rw [hℓ]; exact h2 j, j, by rw [hℓ]; exact h3⟩
  · refine (hsph _).mpr ⟨fun j => by rw [hℓf y hy.1]; exact hy.2.1 j, ?_⟩
    obtain ⟨j, hj⟩ := hy.2.2
    exact ⟨j, by rw [hℓf y hy.1]; exact hj⟩

section Facet

variable {n : ℕ} (b : AffineBasis (Option (Option (Fin n))) 𝕜 E)

/-- The boundary of the facet opposite `none`. -/
def facetBd : Set E := ⋃ j, facet b none ∩ facet b (some j)

/-- The union of the facets other than the one opposite `none`. -/
def restBd : Set E := ⋃ j, facet b (some j)

omit [IsStrictOrderedRing 𝕜] in
lemma simplexBd_eq : simplexBd b = restBd b ∪ facet b none := by
  ext x
  simp only [simplexBd, restBd, mem_iUnion, mem_union, Option.exists]
  tauto

omit [IsStrictOrderedRing 𝕜] in
lemma restBd_inter_facet : restBd b ∩ facet b none = facetBd b := by
  rw [restBd, facetBd, iUnion_inter]
  exact iUnion_congr fun j => inter_comm _ _

omit [IsStrictOrderedRing 𝕜] in
lemma restBd_eq : (⋃ i ∈ ({none}ᶜ : Set (Option (Option (Fin n)))), facet b i) = restBd b := by
  ext x
  simp only [restBd, mem_iUnion, Option.exists]
  simp

lemma isPLOn_id_facetBd : IsPLOn 𝕜 (id : E → E) (facetBd b) :=
  IsPLOn.iUnion fun j => (isPLOn_id_facet b none).inter (isPolyhedron_facet b (some j))

lemma isPLOn_id_restBd : IsPLOn 𝕜 (id : E → E) (restBd b) :=
  IsPLOn.iUnion fun j => isPLOn_id_facet b (some j)

/-- **The facet opposite `none` is an `n`-ball** with boundary `facetBd b`. -/
theorem isBallPair_facet : IsBallPair 𝕜 n (facet b none) (facetBd b) := by
  have h := isBallPair_of_coords (𝕜 := 𝕜) (Z := {y | b.coord none y = 0}) (fun j => b (some j))
    (fun j => b.coord (some j)) (fun i j => by rw [b.coord_apply]; simp)
    (fun y hy => by
      have h1 := b.sum_coord_apply_eq_one y
      rwa [Fintype.sum_option, show b.coord none y = 0 from hy, zero_add] at h1)
    (fun y hy => by
      have h1 := b.linear_combination_coord_eq_self y
      rwa [Fintype.sum_option, show b.coord none y = 0 from hy, zero_smul, zero_add] at h1)
    (fun j => b.coord_apply_ne (by simp))
    (by
      have := (IsPolyhedron.affine_le (b.coord none) (AffineMap.const 𝕜 E (0 : 𝕜))).inter
        (IsPolyhedron.affine_le (AffineMap.const 𝕜 E (0 : 𝕜)) (b.coord none))
      convert this using 1
      ext y
      exact le_antisymm_iff)
  convert h using 1
  · ext y
    simp only [mem_facet_iff, mem_setOf_eq, Option.forall]
    exact ⟨fun h => ⟨h.1, h.2.2⟩, fun h => ⟨h.1, h.1.ge, h.2⟩⟩
  · ext y
    simp only [facetBd, mem_iUnion, mem_inter_iff, mem_facet_iff, mem_setOf_eq, Option.forall]
    constructor
    · rintro ⟨j, ⟨h1, -, h2⟩, h3, -⟩; exact ⟨h1, h2, j, h3⟩
    · rintro ⟨h1, h2, j, h3⟩; exact ⟨j, ⟨h1, h1.ge, h2⟩, h3, h1.ge, h2⟩

/-- **The union of the other facets is an `n`-ball** with the same boundary: it is the image of the
facet under the push of `exists_facetPush`, which fixes the boundary of the facet. -/
theorem isBallPair_rest [DecidableEq E] : IsBallPair 𝕜 n (restBd b) (facetBd b) := by
  obtain ⟨h, hh, hfix, hF⟩ := exists_facetPush (b := b) none
    (Finset.univ.image fun j : Option (Fin n) => (Finset.univ.filter fun i => i ≠ none ∧ i ≠ some j).image b)
    (by
      intro V hV x hx
      obtain ⟨j, -, rfl⟩ := Finset.mem_image.mp hV
      have h1 : ∀ i, (i = none ∨ i = some j) → x ∈ facet b i := fun i hi =>
        convexHull_mono (by
          rintro _ hy
          obtain ⟨k, hk, rfl⟩ := Finset.mem_image.mp (Finset.mem_coe.mp hy)
          refine ⟨k, ?_, rfl⟩
          obtain ⟨-, h2, h3⟩ := Finset.mem_filter.mp hk
          rintro rfl
          exact hi.elim h2 h3) hx.1
      exact ⟨h1 _ (Or.inl rfl), mem_iUnion₂.mpr ⟨some j, by simp, h1 _ (Or.inr rfl)⟩⟩)
  rw [restBd_eq] at hF
  have hfix' : EqOn h id (facetBd b) := by
    intro x hx
    obtain ⟨j, h1, h2⟩ := mem_iUnion.mp hx
    refine hfix _ (Finset.mem_image_of_mem _ (Finset.mem_univ j)) x ?_
    rw [mem_facet_iff] at h1 h2
    rw [← b.linear_combination_coord_eq_self x]
    have hz : ∀ i, i ∉ (Finset.univ.filter fun i => i ≠ none ∧ i ≠ some j) → b.coord i x = 0 := by
      intro i hi
      by_cases hn : i = none
      · rw [hn]; exact h1.1
      · by_cases hj : i = some j
        · rw [hj]; exact h2.1
        · exact absurd (Finset.mem_filter.mpr ⟨Finset.mem_univ i, hn, hj⟩) hi
    rw [← Finset.sum_subset (Finset.subset_univ (Finset.univ.filter fun i => i ≠ none ∧ i ≠ some j))
      fun i _ hi => by rw [hz i hi, zero_smul]]
    refine (convex_convexHull 𝕜 _).sum_mem (fun i _ => h1.2 i) ?_ fun i hi =>
      subset_convexHull 𝕜 _ (Finset.mem_coe.mpr (Finset.mem_image_of_mem b hi))
    rw [Finset.sum_subset (Finset.subset_univ _) fun i _ hi => hz i hi, b.sum_coord_apply_eq_one]
  have hC : h '' facetBd b = facetBd b := by rw [hfix'.image_eq, image_id]
  exact (isBallPair_facet b).map
    (hh.isPLHomeo.plHomeoOn hF (isPLOn_id_facet b none) (isPLOn_id_restBd b))
    (hh.isPLHomeo.plHomeoOn hC (isPLOn_id_facetBd b) (isPLOn_id_facetBd b))

variable {b}

/-- **Moving a ball in the boundary of a simplex onto a facet.** -/
theorem exists_move_to_facet [DecidableEq E] {X D C : Set F} (hX : IsBallPair 𝕜 n X C) (hD : IsBallPair 𝕜 n D C)
    (hXD : X ∩ D ⊆ C) {H : F ≃ E} (hH : IsPLHomeo 𝕜 H) (hS : H '' (X ∪ D) = simplexBd b) :
    ∃ K : F ≃ E, IsPLHomeo 𝕜 K ∧ K '' X = restBd b ∧ K '' D = facet b none := by
  obtain ⟨U, V, h, hUX, hUD, -⟩ := exists_homeo_of_two_balls hX hD hXD (isBallPair_rest b)
    (isBallPair_facet b) (restBd_inter_facet b).subset
  rw [← simplexBd_eq] at h
  have hid : IsPLOn 𝕜 (id : F → F) (X ∪ D) := by
    have := h.isPL_inv.comp h.isPL h.mapsTo
    exact this.congr fun x hx => (h.invOn.1 hx).symm
  obtain ⟨L, hL, hLe⟩ := exists_extend_simplexBd ((hH.plHomeoOn hS hid (isPLOn_id_simplexBd b)).symm.trans h)
  have hK : EqOn (H.trans L) U (X ∪ D) := fun x hx => by
    rw [Equiv.trans_apply, hLe (hS ▸ mem_image_of_mem H hx), Function.comp_apply,
      H.symm_apply_apply]
  exact ⟨H.trans L, hH.trans hL, by rw [(hK.mono subset_union_left).image_eq, hUX.image_eq],
    by rw [(hK.mono subset_union_right).image_eq, hUD.image_eq]⟩

end Facet

end QOU.MathlibExt.PL
