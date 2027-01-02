/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Stack
import BraidKnotOctonion.Topology.PL.Schoenflies.PrismStandard
import BraidKnotOctonion.Topology.PL.Schoenflies.Drum
import BraidKnotOctonion.Topology.PL.Schoenflies.GlueDisc
import BraidKnotOctonion.Topology.PL.Schoenflies.MoveSphere

set_option autoImplicit false

/-!
# Thin drums

* `isDrum_prism` : the prism over a flat shellable disc is a drum.
* `Triangles.exists_thin_drum` : move the vertices of a flat triangulated disc upwards, such that the edges of the
  boundary stay parallel. For a short time the traces of the boundary edges, with the first and the last disc, form a drum.

**Why.** After stretching the vertical direction a thin drum is close to a prism, and `exists_drum_move` applies.
-/

namespace QOU.MathlibExt.PL

open Set Shelling

lemma _root_.QOU.MathlibExt.PL.Shelling.Shell.map {V W T : Type} [DecidableEq V] [DecidableEq W] [DecidableEq T]
    {tri : T → Fin 3 → V} {X : Finset T} {f : V → W} (hf : Function.Injective f) (h : Shell tri X) :
    Shell (fun t k => f (tri t k)) X := by
  have hb : ∀ X : Finset T, bd (fun t k => f (tri t k)) X = (bd tri X).image (Prod.map f f) := fun X =>
    bd_map (fun _ _ _ _ h => hf h)
  have hI := hf.prodMap hf
  have hi : ∀ {t a b c}, Is tri t a b c → Is (fun t k => f (tri t k)) t (f a) (f b) (f c) := fun ⟨k, h1, h2, h3⟩ =>
    ⟨k, congrArg f h1, congrArg f h2, congrArg f h3⟩
  have hm : ∀ {a b} {X : Finset T}, (a, b) ∈ bd tri X → (f a, f b) ∈ bd (fun t k => f (tri t k)) X := fun {a b X} h => by
    rw [hb]; exact Finset.mem_image.2 ⟨_, h, rfl⟩
  induction h with
  | one t => exact .one t
  | ear X t a b c _ ht htX hba hc hbd ih =>
    refine .ear X t _ _ _ ih (hi ht) htX (hm hba) (fun h => hc ?_) ?_
    · rw [show verts (fun t k => f (tri t k)) X = (verts tri X).image f from verts_map] at h
      exact (hf.mem_finset_image).1 h
    · rw [hb, hbd, hb, Finset.image_insert, Finset.image_insert, Finset.image_erase hI]; rfl
  | fill X t a b c _ ht htX hba hcb hbd ih =>
    refine .fill X t _ _ _ ih (hi ht) htX (hm hba) (hm hcb) ?_
    rw [hb, hbd, hb, Finset.image_insert, Finset.image_erase hI, Finset.image_erase hI]; rfl

lemma _root_.QOU.MathlibExt.PL.Shelling.Shell.bd_nonempty {V T : Type} [DecidableEq V] [DecidableEq T]
    {tri : T → Fin 3 → V} (hinj : ∀ t, Function.Injective (tri t)) {X : Finset T} (h : Shell tri X) :
    (bd tri X).Nonempty := by
  induction h with
  | one t =>
    refine ⟨(tri t 0, tri t (0 + 1)), mem_bd.2 ⟨mem_dirs.2 ⟨t, Finset.mem_singleton_self t, 0, rfl⟩, fun h => ?_⟩⟩
    obtain ⟨u, hu, l, hl⟩ := mem_dirs.1 h
    rw [Finset.mem_singleton.1 hu] at hl
    obtain ⟨h1, h2⟩ := Prod.ext_iff.1 hl
    have h1 := hinj t h1
    have h2 := hinj t h2
    exact (by decide : ∀ l : Fin 3, l = 0 + 1 → l + 1 = 0 → False) l h1 h2
  | ear X t a b c _ _ _ _ _ hbd _ => rw [hbd]; exact Finset.insert_nonempty _ _
  | fill X t a b c _ _ _ _ _ hbd _ => rw [hbd]; exact Finset.insert_nonempty _ _

/-- **The boundary of a disc is the union of two arcs.** -/
lemma exists_arcs {E T : Type} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E] [DecidableEq E] [DecidableEq T]
    {tri : T → Fin 3 → E} (h : IsTriangulated ℝ tri) {X : Finset T} (hX : Shell tri X) :
    ∃ (l m : Set E) (a c : E), a ≠ c ∧ edgeUnion ℝ (bd tri X) = l ∪ m ∧ IsBallPair ℝ 1 l {a, c} ∧
      IsBallPair ℝ 1 m {a, c} ∧ l ∩ m ⊆ {a, c} := by
  obtain ⟨⟨b, a⟩, hba⟩ := hX.bd_nonempty fun t => (h.indep t).injective
  obtain ⟨m, hm, hn, hC⟩ := (isBallPair_of_shell h hX).1 a b hba
  have hld : ∀ e ∈ pathEdges (a :: (m ++ [b])), e ∈ dirs tri X := fun e he =>
    (mem_bd.1 (hC ▸ Finset.mem_insert_of_mem (List.mem_toFinset.mpr he))).1
  have hab : a ≠ b := by
    rintro rfl
    exact (List.nodup_cons.1 hn).1 (by simp)
  obtain ⟨t, ht, ⟨k, hk⟩, ⟨l, hl⟩⟩ := exists_of_mem_dirs (mem_bd.1 hba).1
  refine ⟨polyline ℝ (a :: (m ++ [b])), segment ℝ a b, a, b, hab, ?_, isBallPair_polyline hn (h.embedded hld),
    isBallPair_segment hab, ?_⟩
  · rw [hC, edgeUnion_insert, edgeUnion_pathEdges, union_comm, segment_symm]
  · rw [inter_comm]
    exact closing_inter_polyline hm hn (h.seg ⟨l, hl⟩ ⟨k, hk⟩ hld)

variable {b : AffineBasis (Option (Option (Fin 2))) ℝ (Fin 3 → ℝ)} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ}

/-- **The prism over a flat disc is a drum.** -/
theorem isDrum_prism (he : φ e = 1) {T : Type} [DecidableEq T] {tri : T → Fin 3 → Fin 3 → ℝ}
    (h : IsTriangulated ℝ tri) (h0 : ∀ t k, φ (tri t k) = 0) {X : Finset T} (hX : Shell tri X) :
    IsDrum b φ 0 1 (area ℝ tri X) (top e (area ℝ tri X)) (cyl φ e (edgeUnion ℝ (bd tri X))) (edgeUnion ℝ (bd tri X))
      (top e (edgeUnion ℝ (bd tri X))) := by
  have hball := (isBallPair_of_shell h hX).2
  have std := isStandard_prism_of_shell (b := b) he h h0 hX
  have hP : ∀ x ∈ area ℝ tri X, φ x = 0 := fun x hx => by
    obtain ⟨t, -, hx⟩ := mem_iUnion₂.1 hx
    have : convexHull ℝ (range (tri t)) ⊆ {x | φ x = 0} := convexHull_min (by rintro _ ⟨k, rfl⟩; exact h0 t k)
      (convex_hyperplane φ.isLinear 0)
    exact this hx
  obtain ⟨l, m, a, c, hac, hγ, hl, hm, hlm⟩ := exists_arcs h hX
  rw [hγ] at hball std ⊢
  have hC : ∀ x ∈ l ∪ m, φ x = 0 := fun x hx => hP x (hball.subset hx)
  have low := isBallPair_cup he hP hball hl hm hac hlm
  obtain ⟨R, hR, -, -, hR1, hR2⟩ := exists_flip (φ := φ) (e := e) he
  have up : IsBallPair ℝ 2 (cyl φ e (l ∪ m) ∪ top e (area ℝ tri X)) (l ∪ m) :=
    low.of_image hR (by rw [image_union, hR1, (hR2 _ hP).2]) (hR2 _ hC).1
  refine ⟨one_pos, std, hball, hball.top, low, up, hP, fun x hx => top_level he hP hx, fun x hx => hx.2, fun x => ?_,
    fun x => ?_, ?_⟩
  · exact ⟨fun hx => ⟨mem_cyl_low hC hx, hC x hx⟩, fun ⟨h1, h2⟩ => by have := h1.1; rwa [flatProj_of_zero h2] at this⟩
  · exact ⟨fun hx => ⟨mem_cyl_top he hC hx, top_level he hC hx⟩, fun ⟨h1, h2⟩ => by
      have := h1.1; rwa [flatProj_of_one h2] at this⟩
  · obtain ⟨f, g, -, k⟩ := id hball
    exact (k.isPL_inv.cyl (φ := φ) (e := e)).id_of

/-- **The image of a drum** under a homeomorphism of space. -/
lemma IsDrum.image {s t s' t' : ℝ} {ψ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {L M W γ δ L' M' W' γ' δ' : Set (Fin 3 → ℝ)}
    (h : IsDrum b ψ s t L M W γ δ) {K : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)} (hK : IsPLHomeo ℝ K) (hL : K '' L = L')
    (hM : K '' M = M') (hW : K '' W = W') (lt : s' < t') (levL : ∀ x ∈ L', φ x = s') (levM : ∀ x ∈ M', φ x = t')
    (mem : ∀ x ∈ W', s' ≤ φ x ∧ φ x ≤ t') (bot : ∀ x, x ∈ γ' ↔ x ∈ W' ∧ φ x = s') (top : ∀ x, x ∈ δ' ↔ x ∈ W' ∧ φ x = t')
    (hγ : γ' ⊆ L') (hδ : δ' ⊆ M') : IsDrum b φ s' t' L' M' W' γ' δ' := by
  have g1 : γ = L ∩ W := by
    ext x
    exact ⟨fun hx => ⟨h.ballL.subset hx, ((h.bot x).1 hx).1⟩, fun hx => (h.bot x).2 ⟨hx.2, h.levL x hx.1⟩⟩
  have g2 : δ = M ∩ W := by
    ext x
    exact ⟨fun hx => ⟨h.ballM.subset hx, ((h.top x).1 hx).1⟩, fun hx => (h.top x).2 ⟨hx.2, h.levM x hx.1⟩⟩
  have k1 : K '' γ = γ' := by
    rw [g1, image_inter K.injective, hL, hW]
    ext x
    exact ⟨fun hx => (bot x).2 ⟨hx.2, levL x hx.1⟩, fun hx => ⟨hγ hx, ((bot x).1 hx).1⟩⟩
  have k2 : K '' δ = δ' := by
    rw [g2, image_inter K.injective, hM, hW]
    ext x
    exact ⟨fun hx => (top x).2 ⟨hx.2, levM x hx.1⟩, fun hx => ⟨hδ hx, ((top x).1 hx).1⟩⟩
  have back : ∀ {A B : Set (Fin 3 → ℝ)}, K '' A = B → K.symm '' B = A := fun {A B} e => by
    rw [← e, ← image_comp]; simp
  refine ⟨lt, ?_, h.ballL.of_image hK.symm (back hL) (back k1), h.ballM.of_image hK.symm (back hM) (back k2),
    h.low.of_image hK.symm (by rw [image_union, back hL, back hW]) (back k2),
    h.up.of_image hK.symm (by rw [image_union, back hM, back hW]) (back k1), levL, levM, mem, bot, top, ?_⟩
  · have := (isStandard_image_iff (b := b) hK (A := L ∪ M ∪ W)).2 h.std
    rwa [image_union, image_union, hL, hM, hW] at this
  · have h1 : IsPLOn ℝ K.symm univ := hK.isPL_symm
    have h2 := h1.inter_preimage h.poly
    rwa [univ_inter, ← K.image_eq_preimage_symm, hW] at h2

/-- The cylinder over a segment. -/
lemma cyl_segment (he : φ e = 1) {p q : Fin 3 → ℝ} (hp : φ p = 0) (hq : φ q = 0) :
    cyl φ e (segment ℝ p q) = convexHull ℝ {p, q, p + e, q + e} := by
  apply Subset.antisymm
  · rintro x ⟨⟨i, j, hi, hj, hij, h1⟩, h2, h3⟩
    rw [flatProj_apply] at h1
    have hmem : ∀ y ∈ ({p, q, p + e, q + e} : Set (Fin 3 → ℝ)), y ∈ convexHull ℝ {p, q, p + e, q + e} :=
      fun y hy => subset_convexHull ℝ _ hy
    have a1 := (convex_convexHull ℝ _) (hmem p (by simp)) (hmem q (by simp)) hi hj hij
    have a2 := (convex_convexHull ℝ _) (hmem (p + e) (by simp)) (hmem (q + e) (by simp)) hi hj hij
    have a3 := (convex_convexHull ℝ _) a1 a2 (sub_nonneg.2 h3) h2 (sub_add_cancel 1 (φ x))
    convert a3 using 1
    obtain rfl : i = 1 - j := by linarith
    calc x = (x - φ x • e) + φ x • e := by abel
      _ = _ := by rw [← h1]; module
  · intro x hx
    obtain ⟨i, j, k, l, hi, hj, hk, hl, h1, rfl⟩ := exists_of_mem_hull_four hx
    have hφ : φ (i • p + j • q + k • (p + e) + l • (q + e)) = k + l := by simp [hp, hq, he]
    refine ⟨?_, by rw [hφ]; linarith, by rw [hφ]; linarith⟩
    rw [flatProj_apply, hφ]
    exact ⟨i + k, j + l, by linarith, by linarith, by linarith, by module⟩

/-- **A thin drum.** Move the vertices of a flat triangulated disc upwards, such that the edges of the boundary stay
parallel. For a short time the traces of the boundary edges form a drum with the first and the last disc. -/
theorem Triangles.exists_thin_drum (he : φ e = 1) {T : Type} [Fintype T] [DecidableEq T] (Δ : Triangles T) {c : ℝ}
    (hc : ∀ t k, φ (Δ.P t k) = c) {D : Finset T} (hD : Shell Δ.P D) (d : (Fin 3 → ℝ) → Fin 3 → ℝ)
    (hd : ∀ x, φ (d x) = 1) (hpar : ∀ p q, (p, q) ∈ bd Δ.P D → ∃ k : ℝ, d q - d p = k • (q - p)) :
    ∃ δ > 0, ∀ τ : ℝ, 0 < τ → τ < δ → IsDrum b φ c (c + τ) (area ℝ Δ.P D)
      (⋃ t ∈ D, convexHull ℝ (range fun k => Δ.P t k + τ • d (Δ.P t k)))
      (⋃ x ∈ bd Δ.P D, convexHull ℝ {x.1, x.2, x.1 + τ • d x.1, x.2 + τ • d x.2}) (edgeUnion ℝ (bd Δ.P D))
      (⋃ x ∈ bd Δ.P D, segment ℝ (x.1 + τ • d x.1) (x.2 + τ • d x.2)) := by
  -- the triangulation with labelled vertices at the level zero
  let p : {x // x ∈ Δ.vts} → Fin 3 → ℝ := fun v => v.1 - c • e
  have hv : ∀ v : {x // x ∈ Δ.vts}, φ v.1 = c := fun v => by
    obtain ⟨x, -, hx⟩ := Finset.mem_image.1 v.2
    rw [← hx]; exact hc _ _
  have hp : ∀ v, φ (p v) = 0 := fun v => by simp only [p, map_sub, map_smul, he, hv]; simp
  have tr : ∀ {A : Finset {x // x ∈ Δ.vts}} {w}, IsBaryOn A w → realize p w = realize Subtype.val w - c • e :=
    fun {A w} hw => by
      unfold realize
      simp only [p, smul_sub, Finset.sum_sub_distrib]
      rw [← Finset.sum_smul, hw.2.1, one_smul]
  have hm : ∀ t ∈ D, ∀ u ∈ D, MeetsProperly p (Finset.univ.image (Δ.tri t)) (Finset.univ.image (Δ.tri u)) :=
    fun t _ u _ w w' hw hw' h => Δ.meets t u w w' hw hw' (by rw [tr hw, tr hw'] at h; exact sub_left_injective h)
  obtain ⟨δ₀, h0, hδ⟩ := exists_drum_move (X := D) (tri := Δ.tri) he hp hm (fun _ => 0) fun v => d v.1 - e
  have hbd : ∀ {x y : {x // x ∈ Δ.vts}}, (x, y) ∈ bd Δ.tri D ↔ (x.1, y.1) ∈ bd Δ.P D := fun {x y} => by
    have : bd Δ.P D = (bd Δ.tri D).image (Prod.map Subtype.val Subtype.val) :=
      bd_map (tri := Δ.tri) (f := Subtype.val) fun _ _ _ _ h => Subtype.val_injective h
    rw [this]
    exact ((Subtype.val_injective.prodMap Subtype.val_injective).mem_finset_image (a := (x, y))).symm
  choose! k hk using hpar
  set M := ∑ x ∈ bd Δ.P D, |k x.1 x.2| with hMdef
  have hM0 : 0 ≤ M := Finset.sum_nonneg fun _ _ => abs_nonneg _
  have hM : ∀ p q, (p, q) ∈ bd Δ.P D → |k p q| ≤ M := fun p q h =>
    Finset.single_le_sum (f := fun x : (Fin 3 → ℝ) × (Fin 3 → ℝ) => |k x.1 x.2|) (fun _ _ => abs_nonneg _) h
  refine ⟨min δ₀ (1 / (M + 1)), lt_min h0 (by positivity), fun τ hτ0 hτ => ?_⟩
  obtain ⟨H, hH, h1, h2, h3⟩ := hδ τ hτ0.le (hτ.trans_le (min_le_left _ _)) fun x y hxy => by
    have hxy' := hbd.1 hxy
    refine ⟨1 + τ * k x.1 y.1, ?_, ?_⟩
    · have a1 := hM _ _ hxy'
      have a2 := (lt_div_iff₀ (by positivity)).1 (hτ.trans_le (min_le_right _ _))
      have a3 := neg_abs_le (k x.1 y.1)
      nlinarith
    · have := hk _ _ hxy'
      have e1 : d y.1 = d x.1 + k x.1 y.1 • (y.1 - x.1) := by rw [← this]; abel
      simp only [p]
      rw [e1]; module
  -- the stretch
  let A : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ) := (LinearMap.id + (τ - 1) • φ.smulRight e).toAffineMap + AffineMap.const ℝ _ (c • e)
  let A' : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ) := (LinearMap.id + (τ⁻¹ - 1) • φ.smulRight e).toAffineMap - AffineMap.const ℝ _ ((c * τ⁻¹) • e)
  have hA : ∀ x, A x = x + (τ - 1) • φ x • e + c • e := fun x => rfl
  have hA' : ∀ x, A' x = x + (τ⁻¹ - 1) • φ x • e - (c * τ⁻¹) • e := fun x => rfl
  have hτi : τ * τ⁻¹ = 1 := mul_inv_cancel₀ hτ0.ne'
  have pA : ∀ x, φ (A x) = τ * φ x + c := fun x => by
    rw [hA, map_add, map_add, map_smul, map_smul, map_smul, he]; simp only [smul_eq_mul]; ring
  have pA' : ∀ x, φ (A' x) = τ⁻¹ * φ x - c * τ⁻¹ := fun x => by
    rw [hA', map_sub, map_add, map_smul, map_smul, map_smul, he]; simp only [smul_eq_mul]; ring
  let B : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ) := ⟨A, A', fun x => by
      rw [hA', pA, hA]
      have : (τ - 1) * φ x + c + (τ⁻¹ - 1) * (τ * φ x + c) - c * τ⁻¹ = 0 := by linear_combination φ x * hτi
      rw [← sub_eq_zero, ← zero_smul ℝ e, ← this]; module, fun x => by
      rw [hA, pA', hA']
      have : (τ⁻¹ - 1) * φ x - c * τ⁻¹ + (τ - 1) * (τ⁻¹ * φ x - c * τ⁻¹) + c = 0 := by
        linear_combination (φ x - c) * hτi
      rw [← sub_eq_zero, ← zero_smul ℝ e, ← this]; module⟩
  have hB : IsPLHomeo ℝ B := ⟨IsPL.affine ℝ A, IsPL.affine ℝ A'⟩
  have low : ∀ v, A (p v) = v.1 := fun v => by rw [hA, hp]; simp only [p]; module
  have up : ∀ v, A (p v + e + τ • (d v.1 - e)) = v.1 + τ • d v.1 := fun v => by
    have : φ (p v + e + τ • (d v.1 - e)) = 1 := by
      rw [map_add, map_add, hp, map_smul, map_sub, he, hd]; simp
    rw [hA, this]; simp only [p]; module
  -- the prism
  let tri₀ : T → Fin 3 → Fin 3 → ℝ := fun t k => Δ.P t k - c • e
  have hsub : Function.Injective fun x : Fin 3 → ℝ => x - c • e := sub_left_injective
  have im : ∀ s : Set (Fin 3 → ℝ), (fun x => x - c • e) '' convexHull ℝ s = convexHull ℝ ((fun x => x - c • e) '' s) :=
    fun s => by
      have := (AffineMap.id ℝ (Fin 3 → ℝ) - AffineMap.const ℝ (Fin 3 → ℝ) (c • e)).image_convexHull s
      exact this
  have hrange : ∀ t, range (tri₀ t) = (fun x => x - c • e) '' range (Δ.P t) := fun t => by rw [← range_comp]; rfl
  have ht₀ : IsTriangulated ℝ tri₀ := by
    refine ⟨fun t => ?_, fun t u => ?_, ?_⟩
    · have := (Δ.isTriangulated.indep t).map' (AffineMap.id ℝ (Fin 3 → ℝ) - AffineMap.const ℝ (Fin 3 → ℝ) (c • e)) hsub
      exact this
    · rw [hrange, hrange, ← im, ← im, ← image_inter hsub, ← image_inter hsub, ← im]
      exact image_mono (Δ.isTriangulated.meet t u)
    · intro x y hxy
      obtain ⟨h1, h2⟩ := Prod.ext_iff.1 hxy
      exact Δ.coh (Prod.ext (hsub h1) (hsub h2))
  have hD₀ : Shell tri₀ D := hD.map hsub
  have hbd₀ : bd tri₀ D = (bd Δ.P D).image (Prod.map (fun x => x - c • e) fun x => x - c • e) :=
    bd_map (tri := Δ.P) (f := fun x => x - c • e) fun _ _ _ _ h => hsub h
  have h00 : ∀ t k, φ (tri₀ t k) = 0 := fun t k => hp (Δ.tri t k)
  have prism := isDrum_prism (b := b) he ht₀ h00 hD₀
  have lab : ∀ {x : (Fin 3 → ℝ) × (Fin 3 → ℝ)}, x ∈ bd Δ.P D → ∃ u v : {x // x ∈ Δ.vts}, x = (u.1, v.1) ∧ (u, v) ∈ bd Δ.tri D :=
    fun {x} hx => by
      obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 (mem_bd.1 hx).1
      have : x = ((Δ.tri t k).1, (Δ.tri t (k + 1)).1) := hk.symm
      exact ⟨_, _, this, hbd.2 (by rw [← this]; exact hx)⟩
  have topim : ∀ s : Set (Fin 3 → ℝ), top e (convexHull ℝ s) = convexHull ℝ ((fun x => x + e) '' s) := fun s => by
    have h1 := (AffineMap.id ℝ (Fin 3 → ℝ) + AffineMap.const ℝ (Fin 3 → ℝ) e).image_convexHull s
    have h2 : top e (convexHull ℝ s) = (fun x => x + e) '' convexHull ℝ s := by
      ext x
      exact ⟨fun hx => ⟨x - e, hx, sub_add_cancel x e⟩, by rintro ⟨y, hy, rfl⟩; simpa [top] using hy⟩
    rw [h2]; exact h1
  have hKL : B '' (H '' area ℝ tri₀ D) = area ℝ Δ.P D := by
    unfold area
    simp only [image_iUnion]
    refine iUnion₂_congr fun t ht => ?_
    have := h1 t ht
    rw [show convexHull ℝ (range (tri₀ t)) = convexHull ℝ (range fun k => p (Δ.tri t k)) from rfl, this]
    refine (A.image_convexHull _).trans ?_
    rw [← range_comp]
    congr 2
    funext k
    simp only [Function.comp_apply, smul_zero, add_zero]
    exact low _
  have hKM : B '' (H '' top e (area ℝ tri₀ D)) = ⋃ t ∈ D, convexHull ℝ (range fun k => Δ.P t k + τ • d (Δ.P t k)) := by
    have : top e (area ℝ tri₀ D) = ⋃ t ∈ D, top e (convexHull ℝ (range (tri₀ t))) := by
      ext x; simp [area, top]
    rw [this]
    simp only [image_iUnion]
    refine iUnion₂_congr fun t ht => ?_
    rw [topim, ← range_comp, show convexHull ℝ (range ((fun x => x + e) ∘ tri₀ t)) =
      convexHull ℝ (range fun k => p (Δ.tri t k) + e) from rfl, h2 t ht]
    refine (A.image_convexHull _).trans ?_
    rw [← range_comp]
    congr 2
    funext k
    exact up _
  have hKW : B '' (H '' cyl φ e (edgeUnion ℝ (bd tri₀ D))) =
      ⋃ x ∈ bd Δ.P D, convexHull ℝ {x.1, x.2, x.1 + τ • d x.1, x.2 + τ • d x.2} := by
    have : cyl φ e (edgeUnion ℝ (bd tri₀ D)) =
        ⋃ x ∈ bd Δ.P D, cyl φ e (segment ℝ (x.1 - c • e) (x.2 - c • e)) := by
      rw [hbd₀]
      ext x
      constructor
      · rintro ⟨h1, h2⟩
        obtain ⟨y, hy, h1⟩ := mem_iUnion₂.1 h1
        obtain ⟨z, hz, rfl⟩ := Finset.mem_image.1 hy
        exact mem_iUnion₂.2 ⟨z, hz, h1, h2⟩
      · intro h1
        obtain ⟨z, hz, h1, h2⟩ := mem_iUnion₂.1 h1
        exact ⟨mem_iUnion₂.2 ⟨_, Finset.mem_image_of_mem _ hz, h1⟩, h2⟩
    rw [this]
    simp only [image_iUnion]
    refine iUnion₂_congr fun x hx => ?_
    obtain ⟨u, v, rfl, huv⟩ := lab hx
    have a1 := cyl_segment he (hp u) (hp v)
    change B '' (H '' cyl φ e (segment ℝ (p u) (p v))) = _
    rw [a1, h3 u v huv]
    refine (A.image_convexHull _).trans ?_
    simp only [image_insert_eq, image_singleton, smul_zero, add_zero]
    rw [low, low, up, up]
  have lev : ∀ {s : Set (Fin 3 → ℝ)} {r : ℝ}, (∀ x ∈ s, φ x = r) → ∀ x ∈ convexHull ℝ s, φ x = r := fun {s r} h x hx => by
    have : convexHull ℝ s ⊆ {x | φ x = r} := convexHull_min h (convex_hyperplane φ.isLinear r)
    exact this hx
  have hφ1 : ∀ {x : (Fin 3 → ℝ) × (Fin 3 → ℝ)}, x ∈ bd Δ.P D → φ x.1 = c ∧ φ x.2 = c := fun {x} hx => by
    obtain ⟨u, v, rfl, -⟩ := lab hx; exact ⟨hv u, hv v⟩
  have hφ2 : ∀ {x}, φ x = c → φ (x + τ • d x) = c + τ := fun {x} h => by rw [map_add, map_smul, h, hd]; simp
  refine prism.image (hH.trans hB) (by rw [Equiv.coe_trans, image_comp]; exact hKL)
    (by rw [Equiv.coe_trans, image_comp]; exact hKM) (by rw [Equiv.coe_trans, image_comp]; exact hKW) (by linarith)
    ?_ ?_ ?_ ?_ ?_ (isBallPair_of_shell Δ.isTriangulated hD).2.subset ?_
  · intro x hx
    obtain ⟨t, -, hx⟩ := mem_iUnion₂.1 hx
    exact lev (by rintro _ ⟨k, rfl⟩; exact hc t k) x hx
  · intro x hx
    obtain ⟨t, -, hx⟩ := mem_iUnion₂.1 hx
    exact lev (by rintro _ ⟨k, rfl⟩; exact hφ2 (hc t k)) x hx
  · intro x hx
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 hx
    obtain ⟨e1, e2⟩ := hφ1 hy
    obtain ⟨i, j, k, l, hi, hj, hk, hl, hs, rfl⟩ := exists_of_mem_hull_four hx
    have : φ (i • y.1 + j • y.2 + k • (y.1 + τ • d y.1) + l • (y.2 + τ • d y.2)) = c + (k + l) * τ := by
      rw [map_add, map_add, map_add, map_smul, map_smul, map_smul, map_smul, hφ2 e1, hφ2 e2, e1, e2]
      simp only [smul_eq_mul]; linear_combination c * hs
    rw [this]
    constructor <;> nlinarith
  · intro x
    constructor
    · intro hx
      obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 hx
      obtain ⟨e1, e2⟩ := hφ1 hy
      rw [← convexHull_pair] at hx
      exact ⟨mem_iUnion₂.2 ⟨y, hy, convexHull_mono (by intro z; simp; tauto) hx⟩,
        lev (by rintro _ (rfl | rfl); exacts [e1, e2]) x hx⟩
    · rintro ⟨hx, hx'⟩
      obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 hx
      obtain ⟨e1, e2⟩ := hφ1 hy
      obtain ⟨i, j, k, l, hi, hj, hk, hl, hs, rfl⟩ := exists_of_mem_hull_four hx
      have : φ (i • y.1 + j • y.2 + k • (y.1 + τ • d y.1) + l • (y.2 + τ • d y.2)) = c + (k + l) * τ := by
        rw [map_add, map_add, map_add, map_smul, map_smul, map_smul, map_smul, hφ2 e1, hφ2 e2, e1, e2]
        simp only [smul_eq_mul]; linear_combination c * hs
      rw [this] at hx'
      have h5 : k + l = 0 := (mul_eq_zero.1 (by linarith : (k + l) * τ = 0)).resolve_right hτ0.ne'
      obtain rfl : k = 0 := by linarith
      obtain rfl : l = 0 := by linarith
      exact mem_iUnion₂.2 ⟨y, hy, i, j, hi, hj, by linarith, by simp⟩
  · intro x
    constructor
    · intro hx
      obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 hx
      obtain ⟨e1, e2⟩ := hφ1 hy
      rw [← convexHull_pair] at hx
      exact ⟨mem_iUnion₂.2 ⟨y, hy, convexHull_mono (by intro z; simp; tauto) hx⟩,
        lev (by rintro _ (rfl | rfl); exacts [hφ2 e1, hφ2 e2]) x hx⟩
    · rintro ⟨hx, hx'⟩
      obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 hx
      obtain ⟨e1, e2⟩ := hφ1 hy
      obtain ⟨i, j, k, l, hi, hj, hk, hl, hs, rfl⟩ := exists_of_mem_hull_four hx
      have : φ (i • y.1 + j • y.2 + k • (y.1 + τ • d y.1) + l • (y.2 + τ • d y.2)) = c + (k + l) * τ := by
        rw [map_add, map_add, map_add, map_smul, map_smul, map_smul, map_smul, hφ2 e1, hφ2 e2, e1, e2]
        simp only [smul_eq_mul]; linear_combination c * hs
      rw [this] at hx'
      have h5 : k + l - 1 = 0 := (mul_eq_zero.1 (by linear_combination hx' : (k + l - 1) * τ = 0)).resolve_right hτ0.ne'
      obtain rfl : i = 0 := by linarith
      obtain rfl : j = 0 := by linarith
      exact mem_iUnion₂.2 ⟨y, hy, k, l, hk, hl, by linarith, by simp⟩
  · intro x hx
    obtain ⟨y, hy, hx⟩ := mem_iUnion₂.1 hx
    obtain ⟨t, ht, k, hk⟩ := mem_dirs.1 (mem_bd.1 hy).1
    rw [← hk, ← convexHull_pair] at hx
    refine mem_iUnion₂.2 ⟨t, ht, convexHull_mono ?_ hx⟩
    rintro _ (rfl | rfl)
    exacts [⟨k, rfl⟩, ⟨k + 1, rfl⟩]

end QOU.MathlibExt.PL
