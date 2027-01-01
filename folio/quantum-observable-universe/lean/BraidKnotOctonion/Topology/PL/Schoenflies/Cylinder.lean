/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Sphere
import Mathlib.Analysis.Convex.Join

set_option autoImplicit false

/-!
# Cylinders over flat balls

Let `φ` be a linear function and `e` a vector with `φ e = 1`. For a set `A` in the plane `φ = 0`, `cyl φ e A` consists of
the points of the segments from `x` to `x + e` for `x ∈ A`, and `top e A` is `A` moved by `e`.

* `isBallPair_cyl` : the cylinder over an arc is a disc.
* `isBallPair_cap` : a flat disc, the same disc moved by `e` and the cylinder over an arc of its boundary form a disc.
* `isStandard_prism_union` : if the prisms over two flat discs with a common arc in their boundaries are standard, then so is
  the prism over the union.

**Why.** The prism over the union of two discs comes from the two prisms by removing the common wall. This is the
surgery of `IsStandard.surgery`.
-/

namespace QOU.MathlibExt.PL

open Set

variable {E F G : Type*} [AddCommGroup E] [Module ℝ E] [AddCommGroup F] [Module ℝ F] [AddCommGroup G] [Module ℝ G]

namespace IsPLOn

lemma preimage {f : F → G} {P : Set F} (hf : IsPLOn ℝ f P) (M : E →ᵃ[ℝ] F) : IsPLOn ℝ (f ∘ M) (M ⁻¹' P) := by
  obtain ⟨ι, _, K, A, hK, rfl, hA⟩ := hf
  exact ⟨ι, inferInstance, fun i => M ⁻¹' K i, fun i => (A i).comp M, fun i => (hK i).preimage M, preimage_iUnion.symm,
    fun i x hx => hA i hx⟩

lemma prodMk {f : E → F} {g : E → G} {P : Set E} (hf : IsPLOn ℝ f P) (hg : IsPLOn ℝ g P) :
    IsPLOn ℝ (fun x => (f x, g x)) P := by
  obtain ⟨ι, _, K, A, hK, h1, hA⟩ := hf
  obtain ⟨κ, _, L, B, hL, h2, hB⟩ := hg
  refine ⟨ι × κ, inferInstance, fun p => K p.1 ∩ L p.2, fun p => IsPL.affineProd (A p.1) (B p.2),
    fun p => (hK p.1).inter (hL p.2), ?_, fun p x hx => ?_⟩
  · rw [← inter_self P]
    nth_rewrite 1 [← h1]
    rw [← h2, iUnion_inter_iUnion, iUnion_prod']
  · rw [IsPL.affineProd_apply]
    exact Prod.ext (hA p.1 hx.1) (hB p.2 hx.2)

lemma id_of {f : E → F} {P : Set E} (hf : IsPLOn ℝ f P) : IsPLOn ℝ (id : E → E) P := by
  have h0 : IsPLOn ℝ (id : E → E) univ := IsPL.id ℝ
  simpa using h0.inter_set hf

end IsPLOn

variable (φ : E →ₗ[ℝ] ℝ) (e : E)

/-- The projection to the plane `φ = 0` along `e`. -/
def flatProj : E →ₗ[ℝ] E := LinearMap.id - φ.smulRight e

lemma flatProj_apply (x : E) : flatProj φ e x = x - φ x • e := by simp [flatProj]

/-- The cylinder over a set in the plane `φ = 0`. -/
def cyl (A : Set E) : Set E := {x | flatProj φ e x ∈ A ∧ 0 ≤ φ x ∧ φ x ≤ 1}

/-- The set moved by `e`. -/
def top (A : Set E) : Set E := {x | x - e ∈ A}

variable {φ e} {A B C P Q l m n : Set E} {a c x : E}

lemma cyl_union : cyl φ e (A ∪ B) = cyl φ e A ∪ cyl φ e B := by
  ext x; simp only [cyl, mem_union, mem_setOf_eq]; tauto

omit [Module ℝ E] in
lemma top_union : top e (A ∪ B) = top e A ∪ top e B := rfl

lemma cyl_mono (h : A ⊆ B) : cyl φ e A ⊆ cyl φ e B := fun _ hx => ⟨h hx.1, hx.2⟩

lemma flatProj_of_zero (h : φ x = 0) : flatProj φ e x = x := by rw [flatProj_apply, h, zero_smul, sub_zero]

lemma flatProj_of_one (h : φ x = 1) : flatProj φ e x = x - e := by rw [flatProj_apply, h, one_smul]

lemma top_level (he : φ e = 1) (hA : ∀ x ∈ A, φ x = 0) (hx : x ∈ top e A) : φ x = 1 := by
  have := hA _ hx
  rw [map_sub, he] at this
  linarith

lemma mem_cyl_low (hA : ∀ x ∈ A, φ x = 0) (hx : x ∈ A) : x ∈ cyl φ e A :=
  ⟨by rwa [flatProj_of_zero (hA x hx)], (hA x hx).ge, by rw [hA x hx]; exact zero_le_one⟩

lemma mem_cyl_top (he : φ e = 1) (hA : ∀ x ∈ A, φ x = 0) (hx : x ∈ top e A) : x ∈ cyl φ e A := by
  have h1 := top_level he hA hx
  exact ⟨by rw [flatProj_of_one h1]; exact hx, by rw [h1]; exact zero_le_one, h1.le⟩

lemma isPLOn_id_top {n : ℕ} (h : IsBallPair ℝ n A C) : IsPLOn ℝ (id : E → E) (top e A) := by
  obtain ⟨f, g, h, -⟩ := h
  exact (h.isPL_inv.preimage (AffineMap.id ℝ E - AffineMap.const ℝ E e)).id_of

lemma isPolyhedron_slab' : IsPolyhedron ℝ {x : E | 0 ≤ φ x ∧ φ x ≤ 1} :=
  (IsPolyhedron.of_iff (𝕜 := ℝ) (-φ) 0 (P := fun x => 0 ≤ φ x) fun x => by simp).inter (IsPolyhedron.halfspace ℝ φ 1)

lemma IsPLOn.cyl {f : E → F} (h : IsPLOn ℝ f A) : IsPLOn ℝ (f ∘ flatProj φ e) (cyl φ e A) :=
  (h.preimage (flatProj φ e).toAffineMap).inter isPolyhedron_slab'

lemma IsBallPair.top {n : ℕ} (h : IsBallPair ℝ n A C) : IsBallPair ℝ n (top e A) (top e C) := by
  have e1 : ∀ A : Set E, Equiv.addRight e '' A = PL.top e A := fun A => by
    ext x
    exact ⟨by rintro ⟨y, hy, rfl⟩; simpa [PL.top] using hy, fun hx => ⟨x - e, hx, by simp⟩⟩
  have t := isPLHomeo_addRight (𝕜 := ℝ) e
  obtain ⟨f, g, h1, h2⟩ := id h
  have i1 := isPLOn_id_top (e := e) h
  have i2 : IsPLOn ℝ (id : E → E) (PL.top e C) := (h2.isPL_inv.preimage (AffineMap.id ℝ E - AffineMap.const ℝ E e)).id_of
  exact h.map (t.plHomeoOn (e1 A) h1.isPL_inv.id_of i1) (t.plHomeoOn (e1 C) h2.isPL_inv.id_of i2)

section Square

/-- The model: a square. -/
private def sq : Set ((Fin 1 → ℝ) × ℝ) := {z | z.1 ∈ stdBall ℝ 1 ∧ 0 ≤ z.2 ∧ z.2 ≤ 1}

private def sqBd : Set ((Fin 1 → ℝ) × ℝ) :=
  {z | z.1 ∈ stdBall ℝ 1 ∧ (0 ≤ z.2 ∧ z.2 ≤ 1) ∧ (z.1 ∈ stdSphere ℝ 1 ∨ z.2 = 0 ∨ z.2 = 1)}

private lemma mem_ball {y : Fin 1 → ℝ} : y ∈ stdBall ℝ 1 ↔ -1 ≤ y 0 ∧ y 0 ≤ 1 := by
  simp only [stdBall, polySet, stdForm, mem_setOf_eq, Option.forall]
  simp [neg_le, and_comm]

private lemma mem_sphere {y : Fin 1 → ℝ} : y ∈ stdSphere ℝ 1 ↔ y 0 = 1 ∨ y 0 = -1 := by
  have h0 := fun i => le_polyGauge (φ := stdForm ℝ 1) (r := fun _ => (1 : ℝ)) i y
  have h1 := h0 none
  have h2 := h0 (some 0)
  simp only [stdForm, Option.elim, div_one, LinearMap.neg_apply, LinearMap.proj_apply, Finset.univ_unique,
    Fin.default_eq_zero, Finset.sum_singleton] at h1 h2
  constructor
  · intro h
    have h : polyGauge (stdForm ℝ 1) (fun _ => 1) y = 1 := h
    obtain ⟨i, hi⟩ := exists_eq_polyGauge (by rw [h]; exact one_pos)
    rw [h] at hi
    rcases i with _ | i
    · left; simpa [stdForm] using hi
    · right
      have : -(y i) = 1 := by simpa [stdForm] using hi
      rw [Subsingleton.elim i 0] at this
      linarith
  · intro h
    refine polyGauge_eq zero_le_one (i := if y 0 = 1 then none else some 0) (fun k => ?_) ?_
    · rcases k with _ | k
      · simp only [stdForm, Option.elim, div_one, Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton,
          LinearMap.proj_apply]
        rcases h with h | h <;> rw [h]; norm_num
      · simp only [stdForm, Option.elim, div_one, LinearMap.neg_apply, LinearMap.proj_apply, Subsingleton.elim k 0]
        rcases h with h | h <;> rw [h] <;> norm_num
    · rcases h with h | h
      · simp [h, stdForm]
      · have : ¬ ((-1 : ℝ) = 1) := by norm_num
        simp [h, stdForm, this]

private def pt (r s : ℝ) : (Fin 1 → ℝ) × ℝ := (fun _ => r, s)

private lemma pt_eta (z : (Fin 1 → ℝ) × ℝ) : pt (z.1 0) z.2 = z :=
  Prod.ext (funext fun i => by rw [Subsingleton.elim i 0]; rfl) rfl

private lemma mem_seg {r s r' s' : ℝ} {z : (Fin 1 → ℝ) × ℝ} :
    z ∈ segment ℝ (pt r s) (pt r' s') ↔ ∃ t : ℝ, 0 ≤ t ∧ t ≤ 1 ∧ z.1 0 = r + t * (r' - r) ∧ z.2 = s + t * (s' - s) := by
  rw [segment_eq_image']
  constructor
  · rintro ⟨t, ht, rfl⟩
    exact ⟨t, ht.1, ht.2, by simp [pt], by simp [pt]⟩
  · rintro ⟨t, h0, h1, h2, h3⟩
    refine ⟨t, ⟨h0, h1⟩, ?_⟩
    rw [← pt_eta z, h2, h3]
    refine Prod.ext (funext fun i => ?_) ?_ <;> simp [pt]

private lemma mem_tri {r s r' s' r'' s'' : ℝ} {z : (Fin 1 → ℝ) × ℝ} :
    z ∈ convexHull ℝ {pt r s, pt r' s', pt r'' s''} ↔ ∃ i j k : ℝ, 0 ≤ i ∧ 0 ≤ j ∧ 0 ≤ k ∧ i + j + k = 1 ∧
      z.1 0 = i * r + j * r' + k * r'' ∧ z.2 = i * s + j * s' + k * s'' := by
  rw [convexHull_insert (by simp), convexHull_pair]
  simp only [convexJoin_singleton_left, mem_iUnion, exists_prop]
  constructor
  · rintro ⟨w, hw, hz⟩
    obtain ⟨t, h0, h1, h2, h3⟩ := mem_seg.1 hw
    rw [← pt_eta w] at hz
    obtain ⟨u, h4, h5, h6, h7⟩ := mem_seg.1 hz
    refine ⟨1 - u, u * (1 - t), u * t, by linarith, mul_nonneg h4 (by linarith), mul_nonneg h4 h0, by ring, ?_, ?_⟩
    · rw [h6, h2]; ring
    · rw [h7, h3]; ring
  · rintro ⟨i, j, k, hi, hj, hk, h1, h2, h3⟩
    rcases (add_nonneg hj hk).eq_or_lt with h | h
    · refine ⟨pt r' s', left_mem_segment ℝ _ _, mem_seg.2 ⟨0, le_rfl, zero_le_one, ?_, ?_⟩⟩ <;>
        obtain rfl : j = 0 := by linarith
      all_goals obtain rfl : k = 0 := by linarith
      all_goals obtain rfl : i = 1 := by linarith
      · rw [h2]; ring
      · rw [h3]; ring
    · have e1 : (j + k) * (k / (j + k)) = k := mul_div_cancel₀ _ h.ne'
      obtain rfl : i = 1 - (j + k) := by linarith
      refine ⟨pt (r' + k / (j + k) * (r'' - r')) (s' + k / (j + k) * (s'' - s')),
        mem_seg.2 ⟨k / (j + k), by positivity, (div_le_one h).2 (by linarith), rfl, rfl⟩,
        mem_seg.2 ⟨j + k, h.le, by linarith, ?_, ?_⟩⟩
      · rw [h2]; linear_combination (-(r'' - r')) * e1
      · rw [h3]; linear_combination (-(s'' - s')) * e1

private lemma indep_pt {r s r' s' r'' s'' : ℝ} (h : (r' - r) * (s'' - s) - (r'' - r) * (s' - s) ≠ 0) :
    AffineIndependent ℝ ![pt r s, pt r' s', pt r'' s''] := by
  rw [affineIndependent_iff_linearIndependent_vsub ℝ _ (0 : Fin 3)]
  have : LinearIndependent ℝ ![pt r' s' - pt r s, pt r'' s'' - pt r s] := by
    rw [LinearIndependent.pair_iff]
    intro u v huv
    have h1 : u * (r' - r) + v * (r'' - r) = 0 := by simpa [pt] using congrFun (congrArg Prod.fst huv) 0
    have h2 : u * (s' - s) + v * (s'' - s) = 0 := by simpa [pt] using congrArg Prod.snd huv
    constructor
    · refine (mul_eq_zero.1 ?_).resolve_right h; linear_combination (s'' - s) * h1 - (r'' - r) * h2
    · refine (mul_eq_zero.1 ?_).resolve_right h; linear_combination (r' - r) * h2 - (s' - s) * h1
  refine (linearIndependent_equiv (finSuccAboveEquiv (0 : Fin 3)) (f := fun i : {x : Fin 3 // x ≠ 0} =>
    ![pt r s, pt r' s', pt r'' s''] i -ᵥ ![pt r s, pt r' s', pt r'' s''] 0)).1 ?_
  convert this using 1
  funext i
  fin_cases i <;> rfl

private lemma isBallPair_sq : IsBallPair ℝ 2 sq sqBd := by
  have f1 : pt (-1) 0 ≠ pt 1 1 := fun h => by simpa [pt] using congrArg Prod.snd h
  -- the two triangles
  have h1 := isBallPair_triangle (indep_pt (r := -1) (s := 0) (r' := 1) (s' := 1) (r'' := 1) (s'' := 0) (by norm_num))
  have h2 := isBallPair_triangle (indep_pt (r := -1) (s := 0) (r' := 1) (s' := 1) (r'' := -1) (s'' := 1) (by norm_num))
  have arc : ∀ r s : ℝ, pt 1 1 ≠ pt r s → pt r s ≠ pt (-1) 0 →
      (segment ℝ (pt 1 1) (pt r s) ∩ segment ℝ (pt r s) (pt (-1) 0) ⊆ {pt r s}) →
      IsBallPair ℝ 1 (segment ℝ (pt 1 1) (pt r s) ∪ segment ℝ (pt r s) (pt (-1) 0)) {pt (-1) 0, pt 1 1} := by
    intro r s h3 h4 h5
    have g1 := isBallPair_segment (𝕜 := ℝ) h3
    have g2 := isBallPair_segment (𝕜 := ℝ) h4
    rw [pair_comm] at g1
    have := IsBallPair.glue (A := {pt r s}) (A' := {pt 1 1}) (B' := {pt (-1) 0}) g1 g2 (isBallPair_point _)
      (isBallPair_point _) (isBallPair_point _) (by rintro x ⟨rfl, h⟩; exact absurd h h3.symm)
      (by rintro x ⟨rfl, h⟩; exact absurd h h4) h5
    rwa [union_comm {pt 1 1}] at this
  have a1 := arc 1 0 (fun h => by simpa [pt] using congrArg Prod.snd h)
    (fun h => by have := congrFun (congrArg Prod.fst h) 0; norm_num [pt] at this) (by
      rintro z ⟨hz, hz'⟩
      obtain ⟨t, -, -, h3, h4⟩ := mem_seg.1 hz
      obtain ⟨u, -, -, h5, h6⟩ := mem_seg.1 hz'
      rw [mem_singleton_iff, ← pt_eta z]
      congr 1 <;> linarith)
  have a2 := arc (-1) 1 (fun h => by have := congrFun (congrArg Prod.fst h) 0; norm_num [pt] at this)
    (fun h => by simpa [pt] using congrArg Prod.snd h) (by
      rintro z ⟨hz, hz'⟩
      obtain ⟨t, -, -, h3, h4⟩ := mem_seg.1 hz
      obtain ⟨u, -, -, h5, h6⟩ := mem_seg.1 hz'
      rw [mem_singleton_iff, ← pt_eta z]
      congr 1 <;> linarith)
  have key : ∀ {z : (Fin 1 → ℝ) × ℝ}, z ∈ segment ℝ (pt (-1) 0) (pt 1 1) ↔ 0 ≤ z.2 ∧ z.2 ≤ 1 ∧ z.1 0 = 2 * z.2 - 1 := by
    intro z
    rw [mem_seg]
    exact ⟨fun ⟨t, h0, h1, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩,
      fun ⟨h0, h1, h2⟩ => ⟨z.2, h0, h1, by linarith, by linarith⟩⟩
  have t1 : ∀ {z : (Fin 1 → ℝ) × ℝ}, z ∈ convexHull ℝ {pt (-1) 0, pt 1 1, pt 1 0} ↔
      0 ≤ z.2 ∧ z.1 0 ≤ 1 ∧ 2 * z.2 - 1 ≤ z.1 0 := by
    intro z
    rw [mem_tri]
    exact ⟨fun ⟨i, j, k, hi, hj, hk, h, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩,
      fun ⟨h0, h1, h2⟩ => ⟨(1 - z.1 0) / 2, z.2, (z.1 0 + 1) / 2 - z.2, by linarith, h0, by linarith, by ring, by ring,
        by ring⟩⟩
  have t2 : ∀ {z : (Fin 1 → ℝ) × ℝ}, z ∈ convexHull ℝ {pt (-1) 0, pt 1 1, pt (-1) 1} ↔
      z.2 ≤ 1 ∧ -1 ≤ z.1 0 ∧ z.1 0 ≤ 2 * z.2 - 1 := by
    intro z
    rw [mem_tri]
    exact ⟨fun ⟨i, j, k, hi, hj, hk, h, h2, h3⟩ => ⟨by linarith, by linarith, by linarith⟩,
      fun ⟨h0, h1, h2⟩ => ⟨1 - z.2, (z.1 0 + 1) / 2, z.2 - (z.1 0 + 1) / 2, by linarith, by linarith, by linarith, by ring,
        by ring, by ring⟩⟩
  have hg := h1.glue h2 (isBallPair_segment f1) a1 a2
    (by
      rintro z ⟨hz, hz'⟩
      obtain ⟨h0, h3, h4⟩ := key.1 hz
      rcases hz' with hz' | hz' <;> obtain ⟨t, h5, h6, h7, h8⟩ := mem_seg.1 hz'
      · right; rw [mem_singleton_iff, ← pt_eta z]; congr 1 <;> linarith
      · left; rw [← pt_eta z]; congr 1 <;> linarith)
    (by
      rintro z ⟨hz, hz'⟩
      obtain ⟨h0, h3, h4⟩ := key.1 hz
      rcases hz' with hz' | hz' <;> obtain ⟨t, h5, h6, h7, h8⟩ := mem_seg.1 hz'
      · right; rw [mem_singleton_iff, ← pt_eta z]; congr 1 <;> linarith
      · left; rw [← pt_eta z]; congr 1 <;> linarith)
    (by
      rintro z ⟨hz, hz'⟩
      obtain ⟨h3, h4, h5⟩ := t1.1 hz
      obtain ⟨h6, h7, h8⟩ := t2.1 hz'
      exact key.2 ⟨h3, h6, by linarith⟩)
  convert hg using 1
  · ext z
    rw [mem_union, t1, t2]
    simp only [sq, mem_setOf_eq, mem_ball]
    constructor
    · rintro ⟨⟨h3, h4⟩, h5, h6⟩
      rcases le_total (2 * z.2 - 1) (z.1 0) with h | h
      exacts [Or.inl ⟨h5, h4, h⟩, Or.inr ⟨h6, h3, h⟩]
    · rintro (⟨h3, h4, h5⟩ | ⟨h3, h4, h5⟩)
      exacts [⟨⟨by linarith, h4⟩, h3, by linarith⟩, ⟨⟨h4, by linarith⟩, by linarith, h3⟩]
  · ext z
    simp only [sqBd, mem_setOf_eq, mem_ball, mem_sphere, mem_union, mem_seg]
    constructor
    · rintro ⟨⟨h3, h4⟩, ⟨h5, h6⟩, (h | h) | h | h⟩
      · exact Or.inl (Or.inl ⟨1 - z.2, by linarith, by linarith, by linarith, by linarith⟩)
      · exact Or.inr (Or.inr ⟨1 - z.2, by linarith, by linarith, by linarith, by linarith⟩)
      · exact Or.inl (Or.inr ⟨(1 - z.1 0) / 2, by linarith, by linarith, by linarith, by linarith⟩)
      · exact Or.inr (Or.inl ⟨(1 - z.1 0) / 2, by linarith, by linarith, by linarith, by linarith⟩)
    · rintro ((⟨t, h3, h4, h5, h6⟩ | ⟨t, h3, h4, h5, h6⟩) | ⟨t, h3, h4, h5, h6⟩ | ⟨t, h3, h4, h5, h6⟩)
      · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, Or.inl (Or.inl (by linarith))⟩
      · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, Or.inr (Or.inl (by linarith))⟩
      · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, Or.inr (Or.inr (by linarith))⟩
      · exact ⟨⟨by linarith, by linarith⟩, ⟨by linarith, by linarith⟩, Or.inl (Or.inr (by linarith))⟩

end Square

/-- **The cylinder over an arc is a disc.** -/
theorem isBallPair_cyl (he : φ e = 1) (hA : ∀ x ∈ A, φ x = 0) (h : IsBallPair ℝ 1 A C) :
    IsBallPair ℝ 2 (cyl φ e A) (A ∪ top e A ∪ cyl φ e C) := by
  have hC := h.subset
  obtain ⟨f, g, h1, h2⟩ := h
  -- the homeomorphism from the square
  let F' : (Fin 1 → ℝ) × ℝ → E := fun z => f z.1 + z.2 • e
  let G' : E → (Fin 1 → ℝ) × ℝ := fun x => (g (flatProj φ e x), φ x)
  have lev : ∀ z ∈ sq, φ (F' z) = z.2 ∧ flatProj φ e (F' z) = f z.1 := fun z hz => by
    have e1 : φ (F' z) = z.2 := by
      simp only [F', map_add, map_smul, he, hA _ (h1.mapsTo hz.1), smul_eq_mul, mul_one, zero_add]
    exact ⟨e1, by rw [flatProj_apply, e1]; simp [F']⟩
  have hsub : sqBd ⊆ sq := fun z hz => ⟨hz.1, hz.2.1⟩
  have back : ∀ x, F' (G' x) = f (g (flatProj φ e x)) + φ x • e := fun x => rfl
  have psq : IsPLOn ℝ F' sq := by
    have a1 : IsPLOn ℝ (fun z : (Fin 1 → ℝ) × ℝ => f z.1) {z | z.1 ∈ stdBall ℝ 1} :=
      h1.isPL.preimage (LinearMap.fst ℝ (Fin 1 → ℝ) ℝ).toAffineMap
    have a2 := a1.inter (K' := {z | 0 ≤ z.2 ∧ z.2 ≤ 1}) (isPolyhedron_slab' (φ := LinearMap.snd ℝ (Fin 1 → ℝ) ℝ))
    have a3 : IsPLOn ℝ (fun z : (Fin 1 → ℝ) × ℝ => z.2) ({z | z.1 ∈ stdBall ℝ 1} ∩ {z | 0 ≤ z.2 ∧ z.2 ≤ 1}) := by
      have : IsPLOn ℝ (fun z : (Fin 1 → ℝ) × ℝ => z.2) univ := IsPL.linear ℝ (LinearMap.snd ℝ (Fin 1 → ℝ) ℝ)
      simpa using this.inter_set a2
    have a4 : IsPLOn ℝ (fun y : E × ℝ => y.1 + y.2 • e) univ :=
      IsPL.linear ℝ (LinearMap.fst ℝ E ℝ + (LinearMap.snd ℝ E ℝ).smulRight e)
    exact a4.comp (a2.prodMk a3) (mapsTo_univ _ _)
  have pcyl : IsPLOn ℝ G' (cyl φ e A) := by
    have a1 := h1.isPL_inv.cyl (φ := φ) (e := e)
    have a2 : IsPLOn ℝ φ (cyl φ e A) := by
      have : IsPLOn ℝ φ univ := IsPL.linear ℝ φ
      simpa using this.inter_set a1
    exact a1.prodMk a2
  have H : PLHomeoOn ℝ F' G' sq (cyl φ e A) := by
    refine ⟨psq, pcyl, fun z hz => ?_, fun x hx => ⟨h1.mapsTo_inv hx.1, hx.2⟩, fun z hz => ?_, fun x hx => ?_⟩
    · obtain ⟨e1, e2⟩ := lev z hz
      exact ⟨by rw [e2]; exact h1.mapsTo hz.1, by rw [e1]; exact hz.2.1, by rw [e1]; exact hz.2.2⟩
    · obtain ⟨e1, e2⟩ := lev z hz
      exact Prod.ext (by change g _ = _; rw [e2]; exact h1.invOn.1 hz.1) e1
    · rw [back, h1.invOn.2 hx.1, flatProj_apply, sub_add_cancel]
  have hCA : cyl φ e C ⊆ cyl φ e A := cyl_mono hC
  have sub2 : A ∪ top e A ∪ cyl φ e C ⊆ cyl φ e A :=
    union_subset (union_subset (fun x hx => mem_cyl_low hA hx) fun x hx => mem_cyl_top he hA hx) hCA
  have pA : IsPLOn ℝ (id : E → E) A := h1.isPL_inv.id_of
  have ptop : IsPLOn ℝ (id : E → E) (top e A) := (h1.isPL_inv.preimage (AffineMap.id ℝ E - AffineMap.const ℝ E e)).id_of
  have pC : IsPLOn ℝ (id : E → E) (cyl φ e C) := (h2.isPL_inv.cyl (φ := φ) (e := e)).id_of
  have psqBd : IsPLOn ℝ (id : (Fin 1 → ℝ) × ℝ → _) sqBd := by
    obtain ⟨f', g', -, h4⟩ := isBallPair_sq
    exact h4.isPL_inv.id_of
  refine isBallPair_sq.map H (H.restrict hsub sub2 (fun z hz => ?_) (fun x hx => ?_) psqBd ((pA.union ptop).union pC))
  · obtain ⟨e1, e2⟩ := lev z (hsub hz)
    rcases hz.2.2 with h | h | h
    · exact Or.inr ⟨by rw [e2]; exact h2.mapsTo h, by rw [e1]; exact hz.2.1.1, by rw [e1]; exact hz.2.1.2⟩
    · refine Or.inl (Or.inl ?_)
      rw [← flatProj_of_zero (e := e) (e1.trans h), e2]
      exact h1.mapsTo hz.1
    · refine Or.inl (Or.inr ?_)
      change F' z - e ∈ A
      rw [← flatProj_of_one (e1.trans h), e2]
      exact h1.mapsTo hz.1
  · obtain ⟨a1, a2⟩ := H.mapsTo_inv (sub2 hx)
    refine ⟨a1, a2, ?_⟩
    rcases hx with (hx | hx) | hx
    · exact Or.inr (Or.inl (hA x hx))
    · exact Or.inr (Or.inr (top_level he hA hx))
    · exact Or.inl (h2.mapsTo_inv hx.1)

lemma cyl_singleton (he : φ e = 1) (ha : φ a = 0) : cyl φ e {a} = segment ℝ a (a + e) := by
  rw [segment_eq_image']
  ext x
  constructor
  · rintro ⟨h1, h2⟩
    rw [mem_singleton_iff, flatProj_apply, sub_eq_iff_eq_add] at h1
    exact ⟨φ x, h2, by rw [add_sub_cancel_left]; exact h1.symm⟩
  · rintro ⟨t, ht, rfl⟩
    have : φ (a + t • (a + e - a)) = t := by simp [he, ha]
    refine ⟨?_, by rw [this]; exact ht.1, by rw [this]; exact ht.2⟩
    rw [mem_singleton_iff, flatProj_apply, this]
    simp

/-- An arc with a segment attached to each end. -/
lemma isBallPair_three_arcs [FiniteDimensional ℝ E] {a' c' : E} (h : IsBallPair ℝ 1 l {a, c}) (hac : a ≠ c) (ha : a ≠ a')
    (hc : c ≠ c') (h1 : a' ≠ c) (h2 : a' ≠ c') (hl : l ∩ segment ℝ a a' ⊆ {a}) (hl' : l ∩ segment ℝ c c' ⊆ {c})
    (hd : ∀ x ∈ segment ℝ a a', x ∉ segment ℝ c c') :
    IsBallPair ℝ 1 (l ∪ (segment ℝ a a' ∪ segment ℝ c c')) {a', c'} := by
  have p := fun x : E => isBallPair_point (𝕜 := ℝ) x
  have g1 := IsBallPair.glue (A := {a}) (A' := {c}) (B' := {a'}) h (isBallPair_segment ha) (p _) (p _) (p _)
    (by rintro x ⟨rfl, hx⟩; exact hac hx) (by rintro x ⟨rfl, hx⟩; exact ha hx) hl
  have g2 := IsBallPair.glue (A := {c}) (A' := {a'}) (B' := {c'}) g1 (isBallPair_segment hc) (p _) (p _) (p _)
    (by rintro x ⟨rfl, hx⟩; exact h1 hx.symm) (by rintro x ⟨rfl, hx⟩; exact hc hx)
    (by rintro x ⟨hx | hx, hx'⟩
        exacts [hl' ⟨hx, hx'⟩, absurd hx' (hd x hx)])
  rwa [union_assoc] at g2

/-- **A flat disc and the cylinder over an arc of its boundary form a disc.** Also the lower arc, with the segments over its
ends, is an arc. -/
theorem isBallPair_shelf [FiniteDimensional ℝ E] (he : φ e = 1) (hP : ∀ x ∈ P, φ x = 0) (h : IsBallPair ℝ 2 P (l ∪ m))
    (hl : IsBallPair ℝ 1 l {a, c}) (hm : IsBallPair ℝ 1 m {a, c}) (hac : a ≠ c) (hlm : l ∩ m ⊆ {a, c}) :
    IsBallPair ℝ 2 (P ∪ cyl φ e l) (top e l ∪ (m ∪ cyl φ e {a, c})) ∧
      IsBallPair ℝ 1 (m ∪ cyl φ e {a, c}) {a + e, c + e} ∧ top e ({a, c} : Set E) = {a + e, c + e} ∧
      (top e l ∩ (m ∪ cyl φ e {a, c}) ⊆ {a + e, c + e}) := by
  have lP : l ⊆ P := subset_union_left.trans h.subset
  have mP : m ⊆ P := subset_union_right.trans h.subset
  have hl0 : ∀ x ∈ l, φ x = 0 := fun x hx => hP x (lP hx)
  have hm0 : ∀ x ∈ m, φ x = 0 := fun x hx => hP x (mP hx)
  have al : a ∈ l := hl.subset (Or.inl rfl)
  have cl : c ∈ l := hl.subset (Or.inr rfl)
  have am : a ∈ m := hm.subset (Or.inl rfl)
  have cm : c ∈ m := hm.subset (Or.inr rfl)
  have a0 := hl0 a al
  have c0 := hl0 c cl
  have hle := hl.top (e := e)
  have hme := hm.top (e := e)
  have te : top e ({a, c} : Set E) = {a + e, c + e} := by
    ext x; simp [top, sub_eq_iff_eq_add]
  rw [te] at hle hme
  have ca := cyl_singleton (φ := φ) (e := e) he a0
  have cc := cyl_singleton (φ := φ) (e := e) he c0
  have cac : cyl φ e {a, c} = segment ℝ a (a + e) ∪ segment ℝ c (c + e) := by
    rw [insert_eq, cyl_union, ca, cc]
  have ne0 : e ≠ 0 := by rintro rfl; rw [map_zero] at he; exact zero_ne_one he
  have hd : ∀ x ∈ segment ℝ a (a + e), x ∉ segment ℝ c (c + e) := fun x hx hx' => by
    rw [← ca] at hx; rw [← cc] at hx'
    exact hac (hx.1.symm.trans hx'.1)
  have n1 : a ≠ a + e := fun h => ne0 (by simpa using h)
  have n2 : c ≠ c + e := fun h => ne0 (by simpa using h)
  have n3 : a + e ≠ c := fun h => by have := congrArg φ h; rw [map_add, a0, he, c0] at this; norm_num at this
  have n3' : a ≠ c + e := fun h => by have := congrArg φ h; rw [map_add, a0, he, c0] at this; norm_num at this
  have n4 : a + e ≠ c + e := fun h => hac (add_right_cancel h)
  -- the two broken arcs
  have segtop : ∀ {b x : E}, φ b = 0 → φ x = 1 → x ∈ segment ℝ b (b + e) → x = b + e := fun {b x} hb hx hxs => by
    rw [← cyl_singleton he hb] at hxs
    have := hxs.1
    rw [flatProj_of_one hx, mem_singleton_iff, sub_eq_iff_eq_add] at this
    exact this
  have seglow : ∀ {b x : E}, φ b = 0 → φ x = 0 → x ∈ segment ℝ b (b + e) → x = b := fun {b x} hb hx hxs => by
    rw [← cyl_singleton he hb] at hxs
    have := hxs.1
    rwa [flatProj_of_zero hx] at this
  have b1 : IsBallPair ℝ 1 (top e l ∪ cyl φ e {a, c}) {a, c} := by
    have := isBallPair_three_arcs hle n4 n1.symm n2.symm n3' hac
      (by rintro x ⟨hx, hx'⟩; rw [segment_symm] at hx'; exact segtop a0 (top_level he hl0 hx) hx')
      (by rintro x ⟨hx, hx'⟩; rw [segment_symm] at hx'; exact segtop c0 (top_level he hl0 hx) hx')
      (fun x hx hx' => by rw [segment_symm] at hx hx'; exact hd x hx hx')
    rwa [cac, segment_symm ℝ a, segment_symm ℝ c]
  have b2 : IsBallPair ℝ 1 (m ∪ cyl φ e {a, c}) {a + e, c + e} := by
    rw [cac]
    exact isBallPair_three_arcs hm hac n1 n2 n3 n4 (by rintro x ⟨hx, hx'⟩; exact seglow a0 (hm0 x hx) hx')
      (by rintro x ⟨hx, hx'⟩; exact seglow c0 (hm0 x hx) hx') hd
  have hcyl := isBallPair_cyl he hl0 hl
  rw [union_assoc] at hcyl
  have low2 : ∀ x ∈ cyl φ e {a, c}, φ x = 0 → x ∈ ({a, c} : Set E) := fun x hx h0 => by
    have := hx.1; rwa [flatProj_of_zero h0] at this
  have top2 : ∀ x ∈ cyl φ e {a, c}, φ x = 1 → x ∈ ({a + e, c + e} : Set E) := fun x hx h0 => by
    have := hx.1; rw [flatProj_of_one h0] at this
    rw [← te]; exact this
  have g1 := h.glue hcyl hl hm b1 hlm
    (by
      rintro x ⟨hx, hx' | hx'⟩
      · have := top_level he hl0 hx'
        rw [hl0 x hx] at this; exact absurd this zero_ne_one
      · exact low2 x hx' (hl0 x hx))
    (by rintro x ⟨hx, hx'⟩
        have := hx'.1
        rwa [flatProj_of_zero (hP x hx)] at this)
  have r1 : m ∪ (top e l ∪ cyl φ e {a, c}) = top e l ∪ (m ∪ cyl φ e {a, c}) := by
    ext x; simp only [mem_union]; tauto
  rw [r1] at g1
  refine ⟨g1, b2, te, ?_⟩
  rintro x ⟨hx, hx' | hx'⟩
  · have := top_level he hl0 hx
    rw [hm0 x hx'] at this; exact absurd this zero_ne_one
  · exact top2 x hx' (top_level he hl0 hx)

/-- **A flat disc, the same disc moved by `e` and the cylinder over an arc of its boundary form a disc.** -/
theorem isBallPair_cap [FiniteDimensional ℝ E] (he : φ e = 1) (hP : ∀ x ∈ P, φ x = 0) (h : IsBallPair ℝ 2 P (l ∪ m))
    (hl : IsBallPair ℝ 1 l {a, c}) (hm : IsBallPair ℝ 1 m {a, c}) (hac : a ≠ c) (hlm : l ∩ m ⊆ {a, c}) :
    IsBallPair ℝ 2 (P ∪ top e P ∪ cyl φ e l) (m ∪ top e m ∪ cyl φ e {a, c}) := by
  obtain ⟨g1, b2, te, hi⟩ := isBallPair_shelf he hP h hl hm hac hlm
  have hle := hl.top (e := e)
  have hme := hm.top (e := e)
  rw [te] at hle hme
  have htP := h.top (e := e)
  rw [top_union] at htP
  have g2 := g1.glue htP hle b2 hme hi
    (by rintro x ⟨hx, hx'⟩; rw [← te]; exact hlm ⟨hx, hx'⟩)
    (by
      rintro x ⟨hx | hx, hx'⟩
      · have := top_level he hP hx'
        rw [hP x hx] at this; exact absurd this zero_ne_one
      · have := hx.1
        rwa [flatProj_of_one (top_level he hP hx')] at this)
  convert g2 using 1
  · ext x; simp only [mem_union]; tauto
  · ext x; simp only [mem_union]; tauto

/-- **A flat disc and the cylinder over its boundary form a disc**, whose boundary is the upper curve. -/
theorem isBallPair_cup [FiniteDimensional ℝ E] (he : φ e = 1) (hP : ∀ x ∈ P, φ x = 0) (h : IsBallPair ℝ 2 P (l ∪ m))
    (hl : IsBallPair ℝ 1 l {a, c}) (hm : IsBallPair ℝ 1 m {a, c}) (hac : a ≠ c) (hlm : l ∩ m ⊆ {a, c}) :
    IsBallPair ℝ 2 (cyl φ e (l ∪ m) ∪ P) (top e (l ∪ m)) := by
  obtain ⟨g1, b2, te, hi⟩ := isBallPair_shelf he hP h hl hm hac hlm
  have mP : m ⊆ P := subset_union_right.trans h.subset
  have hm0 : ∀ x ∈ m, φ x = 0 := fun x hx => hP x (mP hx)
  have hle := hl.top (e := e)
  have hme := hm.top (e := e)
  rw [te] at hle hme
  have hc := isBallPair_cyl he hm0 hm
  have r1 : m ∪ top e m ∪ cyl φ e {a, c} = (m ∪ cyl φ e {a, c}) ∪ top e m := by
    ext x; simp only [mem_union]; tauto
  rw [r1] at hc
  rw [union_comm (top e l)] at g1
  have hi' : (m ∪ cyl φ e {a, c}) ∩ top e m ⊆ {a + e, c + e} := by
    rintro x ⟨hx | hx, hx'⟩
    · have := top_level he hm0 hx'
      rw [hm0 x hx] at this; exact absurd this zero_ne_one
    · have := hx.1
      rw [flatProj_of_one (top_level he hm0 hx')] at this
      rw [← te]; exact this
  have g2 := g1.glue hc b2 hle hme (by rwa [inter_comm]) hi'
    (by
      rintro x ⟨hx | hx, hx'⟩
      · have := hx'.1
        rw [flatProj_of_zero (hP x hx)] at this
        exact Or.inl this
      · exact Or.inr ⟨hlm ⟨hx.1, hx'.1⟩, hx.2⟩)
  convert g2 using 1
  · rw [cyl_union]
    ext x; simp only [mem_union]; tauto
  · exact top_union

/-- The reflection of the slab that exchanges the two levels. -/
lemma exists_flip (he : φ e = 1) : ∃ R : E ≃ E, IsPLHomeo ℝ R ∧ (∀ x, φ (R x) = 1 - φ x) ∧ (∀ x, R (R x) = x) ∧
    (∀ A : Set E, R '' cyl φ e A = cyl φ e A) ∧ ∀ A : Set E, (∀ x ∈ A, φ x = 0) → R '' A = top e A ∧ R '' top e A = A := by
  let R : E →ᵃ[ℝ] E := (LinearMap.id - (2 : ℝ) • φ.smulRight e).toAffineMap + AffineMap.const ℝ E e
  have hR : ∀ x, R x = x - (2 : ℝ) • φ x • e + e := fun x => rfl
  have hφ : ∀ x, φ (R x) = 1 - φ x := fun x => by
    rw [hR, map_add, map_sub, map_smul, map_smul, he]; simp only [smul_eq_mul]; ring
  have hRR : ∀ x, R (R x) = x := fun x => by rw [hR (R x), hφ, hR]; module
  have hp : ∀ x, flatProj φ e (R x) = flatProj φ e x := fun x => by
    rw [flatProj_apply, flatProj_apply, hφ, hR]; module
  let T : E ≃ E := ⟨R, R, hRR, hRR⟩
  have im : ∀ A : Set E, T '' A = {x | R x ∈ A} := fun A => by
    ext x
    exact ⟨by rintro ⟨y, hy, rfl⟩; change R (R y) ∈ A; rwa [hRR], fun hx => ⟨R x, hx, hRR x⟩⟩
  refine ⟨T, ⟨IsPL.affine ℝ R, IsPL.affine ℝ R⟩, hφ, hRR, fun A => ?_, fun A hA => ⟨?_, ?_⟩⟩
  · rw [im]
    ext x
    simp only [cyl, mem_setOf_eq, hp, hφ]
    constructor <;> rintro ⟨h1, h2, h3⟩ <;> exact ⟨h1, by linarith, by linarith⟩
  · rw [im]
    ext x
    have key : φ x = 1 → R x = x - e := fun h => by rw [hR, h]; module
    constructor
    · intro hx
      have h1 : φ x = 1 := by have := hA _ hx; rw [hφ] at this; linarith
      change x - e ∈ A
      rw [← key h1]; exact hx
    · intro hx
      change R x ∈ A
      rw [key (top_level he hA hx)]; exact hx
  · rw [im]
    ext x
    have key : φ x = 0 → R x - e = x := fun h => by rw [hR, h]; module
    constructor
    · intro hx
      have h1 : φ x = 0 := by have := top_level he hA hx; rw [hφ] at this; linarith
      rw [← key h1]; exact hx
    · intro hx
      change R x - e ∈ A
      rw [key (hA x hx)]; exact hx

/-- **The prism over the union of two flat discs with a common arc in their boundaries.** -/
theorem isStandard_prism_union {E : Type} [AddCommGroup E] [Module ℝ E] [FiniteDimensional ℝ E] [DecidableEq E]
    {b : AffineBasis (Option (Option (Fin 2))) ℝ E} {φ : E →ₗ[ℝ] ℝ} {e a c : E} {P Q l m n : Set E}
    (he : φ e = 1) (hP : ∀ x ∈ P, φ x = 0) (hQ : ∀ x ∈ Q, φ x = 0) (h : IsBallPair ℝ 2 P (l ∪ m))
    (h' : IsBallPair ℝ 2 Q (n ∪ m)) (hl : IsBallPair ℝ 1 l {a, c}) (hm : IsBallPair ℝ 1 m {a, c})
    (hn : IsBallPair ℝ 1 n {a, c}) (hac : a ≠ c) (hlm : l ∩ m ⊆ {a, c}) (hnm : n ∩ m ⊆ {a, c}) (hln : l ∩ n ⊆ {a, c})
    (hPQ : P ∩ Q ⊆ m) (s : IsStandard b (P ∪ top e P ∪ cyl φ e (l ∪ m)))
    (s' : IsStandard b (Q ∪ top e Q ∪ cyl φ e (n ∪ m))) :
    IsStandard b ((P ∪ Q) ∪ top e (P ∪ Q) ∪ cyl φ e (l ∪ n)) := by
  have c1 := isBallPair_cap he hP h hl hm hac hlm
  have c2 := isBallPair_cap he hQ h' hn hm hac hnm
  have mP : m ⊆ P := subset_union_right.trans h.subset
  have mQ : m ⊆ Q := subset_union_right.trans h'.subset
  have lP : l ⊆ P := subset_union_left.trans h.subset
  have nQ : n ⊆ Q := subset_union_left.trans h'.subset
  have hm0 : ∀ x ∈ m, φ x = 0 := fun x hx => hP x (mP hx)
  have c3 := isBallPair_cyl he hm0 hm
  -- a flat disc and a cylinder
  have k1 : ∀ {P A : Set E} {x}, (∀ x ∈ P, φ x = 0) → x ∈ P → x ∈ cyl φ e A → x ∈ A := fun hP hx hx' => by
    have := hx'.1; rwa [flatProj_of_zero (hP _ hx)] at this
  have k2 : ∀ {P A : Set E} {x}, (∀ x ∈ P, φ x = 0) → x ∈ top e P → x ∈ cyl φ e A → x ∈ top e A := fun hP hx hx' => by
    have := hx'.1; rwa [flatProj_of_one (top_level he hP hx)] at this
  have k3 : ∀ {P Q : Set E} {x}, (∀ x ∈ P, φ x = 0) → (∀ x ∈ Q, φ x = 0) → x ∈ P → x ∉ top e Q := fun hP hQ hx hx' => by
    have := top_level he hQ hx'
    rw [hP _ hx] at this; exact zero_ne_one this
  have k4 : ∀ {A B : Set E} {x}, A ∩ B ⊆ {a, c} → x ∈ cyl φ e A → x ∈ cyl φ e B → x ∈ cyl φ e {a, c} :=
    fun h hx hx' => ⟨h ⟨hx.1, hx'.1⟩, hx.2⟩
  have low : ∀ x, x ∈ P → x ∈ Q → x ∈ m ∪ top e m ∪ cyl φ e {a, c} := fun x h1 h2 => Or.inl (Or.inl (hPQ ⟨h1, h2⟩))
  have up : ∀ x, x ∈ top e P → x ∈ top e Q → x ∈ m ∪ top e m ∪ cyl φ e {a, c} := fun x h1 h2 =>
    Or.inl (Or.inr (hPQ ⟨h1, h2⟩))
  have r : ∀ {P l : Set E}, P ∪ top e P ∪ cyl φ e l ∪ cyl φ e m = P ∪ top e P ∪ cyl φ e (l ∪ m) := fun {P l} => by
    rw [cyl_union, union_assoc]
  have := IsStandard.surgery (b := b) c1 c2 c3
    (by
      rintro x ⟨(hx | hx) | hx, (hx' | hx') | hx'⟩
      · exact low x hx hx'
      · exact absurd hx' (k3 hP hQ hx)
      · exact low x hx (nQ (k1 hP hx hx'))
      · exact absurd hx (k3 hQ hP hx')
      · exact up x hx hx'
      · exact up x hx (nQ (k2 hP hx hx'))
      · exact low x (lP (k1 hQ hx' hx)) hx'
      · exact up x (lP (k2 hQ hx' hx)) hx'
      · exact Or.inr (k4 hln hx hx'))
    (by
      rintro x ⟨(hx | hx) | hx, hx'⟩
      · exact Or.inl (Or.inl (k1 hP hx hx'))
      · exact Or.inl (Or.inr (k2 hP hx hx'))
      · exact Or.inr (k4 hlm hx hx'))
    (by
      rintro x ⟨(hx | hx) | hx, hx'⟩
      · exact Or.inl (Or.inl (k1 hQ hx hx'))
      · exact Or.inl (Or.inr (k2 hQ hx hx'))
      · exact Or.inr (k4 hnm hx hx'))
    (by rw [r]; exact s) (by rw [r]; exact s')
  convert this using 1
  rw [cyl_union, top_union]
  ext x; simp only [mem_union]; tauto

end QOU.MathlibExt.PL
