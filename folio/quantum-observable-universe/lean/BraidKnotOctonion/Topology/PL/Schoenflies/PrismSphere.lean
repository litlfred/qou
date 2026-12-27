/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Data.Fintype.Powerset
import BraidKnotOctonion.Topology.PL.Schoenflies.Prism
import BraidKnotOctonion.Topology.PL.Schoenflies.GlueDisc

set_option autoImplicit false

/-!
# The boundary of a triangular prism

`exists_prism_sphere`: the boundary of the prism over a triangle is a triangulated sphere with eight triangles.
-/

namespace QOU.MathlibExt.PL

open Set Shelling

/-- The vertices of the eight triangles: the bottom, the top and two triangles for each side. -/
def prismTri : Fin 8 → Fin 3 → Fin 3 × Fin 2 :=
  ![![(0, 0), (2, 0), (1, 0)], ![(0, 1), (1, 1), (2, 1)],
    ![(0, 0), (1, 0), (1, 1)], ![(0, 0), (1, 1), (0, 1)],
    ![(1, 0), (2, 0), (2, 1)], ![(1, 0), (2, 1), (1, 1)],
    ![(2, 0), (0, 0), (2, 1)], ![(0, 0), (0, 1), (2, 1)]]

lemma prismTri_stair : ∀ t : Fin 8, ∃ x : Fin 3, Finset.univ.image (prismTri t) ⊆ stair Finset.univ x := by
  decide +kernel

lemma prismTri_coh : Function.Injective fun x : Fin 8 × Fin 3 => (prismTri x.1 x.2, prismTri x.1 (x.2 + 1)) := by
  decide +kernel

lemma prismTri_inj : ∀ t, Function.Injective (prismTri t) := by decide +kernel

lemma prismTri_conn : Conn prismTri Finset.univ := by
  unfold Conn Adj
  decide +kernel

/-- `v` is a vertex of the triangle `t`. -/
private def At (t : Fin 8) (v : Fin 3 × Fin 2) : Prop := ∃ k, prismTri t k = v

private def Next (v : Fin 3 × Fin 2) (i j : Fin 8) : Prop := ∃ w, w ≠ v ∧ At i v ∧ At i w ∧ At j v ∧ At j w

private instance (t : Fin 8) (v : Fin 3 × Fin 2) : Decidable (At t v) := by unfold At; infer_instance

private instance (v : Fin 3 × Fin 2) (i j : Fin 8) : Decidable (Next v i j) := by unfold Next; infer_instance

private lemma fan_aux : ∀ (v : Fin 3 × Fin 2) (Y : Finset (Fin 8)), (∃ t ∈ Y, At t v) → (∀ i ∈ Y, ∀ j, Next v i j → j ∈ Y) →
    ∀ t, At t v → t ∈ Y := by decide +kernel

lemma prismTri_fan (v : Fin 3 × Fin 2) : FanOn prismTri Finset.univ v :=
  fun Y _ h1 h2 t _ ht => fan_aux v Y h1 (fun i hi j h => h2 i hi j (Finset.mem_univ _) h) t ht

variable {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ} {e : Fin 3 → ℝ}

/-- The position of a vertex of the prism over `q` with the height `r`. -/
def prismAt (q : Fin 3 → Fin 3 → ℝ) (e : Fin 3 → ℝ) (r : ℝ) (v : Fin 3 × Fin 2) : Fin 3 → ℝ :=
  if v.2 = 0 then q v.1 else q v.1 + r • e

/-- The weights in the prism are determined by the point, on each staircase simplex and also for two of them. -/
lemma prismAt_meets (he : φ e = 1) {q : Fin 3 → Fin 3 → ℝ} {c : ℝ} (hq : ∀ i, φ (q i) = c) (hf : Frame ℝ (q 0) (q 1) (q 2))
    {r : ℝ} (hr : r ≠ 0) (x y : Fin 3) :
    MeetsProperly (prismAt q e r) (stair Finset.univ x) (stair Finset.univ y) := by
  have key := stair_meets (p := fun i => q i - c • e) (e := r • e) (φ := r⁻¹ • φ) (A := Finset.univ) (B := Finset.univ) (x := x)
    (x' := y) (by simp [he, hr]) (fun v => by simp [he, hq]) (fun t t' ht ht' h => by
      have s : ∀ t : Fin 3 → ℝ, IsBaryOn Finset.univ t → realize (fun i => q i - c • e) t = t 0 • q 0 + t 1 • q 1 + t 2 • q 2 - c • e :=
        fun t ht => by
          have h1 := ht.2.1
          rw [Fin.sum_univ_three] at h1
          unfold realize
          rw [Fin.sum_univ_three]
          calc _ = t 0 • q 0 + t 1 • q 1 + t 2 • q 2 - ((t 0 + t 1 + t 2) * c) • e := by module
            _ = _ := by rw [h1, one_mul]
      rw [s t ht, s t' ht'] at h
      have h1 := ht.2.1; have h2 := ht'.2.1
      rw [Fin.sum_univ_three] at h1 h2
      obtain ⟨a, b, d⟩ := hf.bary_unique (𝕜 := ℝ) h1 h2 (sub_left_injective h)
      funext i; fin_cases i <;> assumption)
  intro t t' ht ht' h
  refine key t t' ht ht' ?_
  have s : ∀ t : Fin 3 × Fin 2 → ℝ, ∑ v, t v = 1 → realize (prismPos (fun i => q i - c • e) (r • e)) t =
      realize (prismAt q e r) t - c • e := fun t h1 => by
    have : c • e = ∑ v, t v • c • e := by rw [← Finset.sum_smul, h1, one_smul]
    unfold realize
    conv_rhs => rw [this, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun v _ => ?_
    unfold prismPos prismAt
    split_ifs <;> module
  rw [s t ht.2.1, s t' ht'.2.1, h]

/-- **Triangles from positions.** The vertices of some triples have positions such that any two triples meet properly. -/
theorem exists_triangles {V T : Type} [Fintype V] [DecidableEq V] {f : V → Fin 3 → ℝ} {tri : T → Fin 3 → V}
    (hi : ∀ t, Function.Injective (tri t)) (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))
    (hm : ∀ t u, MeetsProperly f (Finset.univ.image (tri t)) (Finset.univ.image (tri u))) :
    ∃ Q : Triangles T, Q.P = (fun t k => f (tri t k)) ∧ ∀ t k u l, f (tri t k) = f (tri u l) → tri t k = tri u l := by
  have single : ∀ v : V, IsBaryOn {v} (Pi.single v 1 : V → ℝ) := fun v =>
    ⟨fun u => by by_cases h : u = v <;> simp [Pi.single_apply, h], by simp, fun u hu => by
      simp [Finset.mem_singleton.not.1 hu]⟩
  have pos : ∀ v, realize f (Pi.single v 1) = f v := fun v => by
    unfold realize
    rw [Finset.sum_eq_single v (fun u _ h => by simp [h]) fun h => absurd (Finset.mem_univ v) h]
    simp
  have mem : ∀ t k, tri t k ∈ Finset.univ.image (tri t) := fun t k => Finset.mem_image_of_mem _ (Finset.mem_univ k)
  have inj : ∀ t k u l, f (tri t k) = f (tri u l) → tri t k = tri u l := fun t k u l h => by
    have := hm t u _ _ ((single (tri t k)).mono (Finset.singleton_subset_iff.2 (mem t k)))
      ((single (tri u l)).mono (Finset.singleton_subset_iff.2 (mem u l))) (by rw [pos, pos, h])
    by_contra hne
    have := congrFun this (tri t k)
    simp [hne] at this
  have hrange : ∀ t, range (fun k => f (tri t k)) = f '' ((Finset.univ.image (tri t) : Finset _) : Set V) := fun t => by
    rw [Finset.coe_image, Finset.coe_univ, image_univ, ← range_comp]; rfl
  refine ⟨{ P := fun t k => f (tri t k)
            frame := fun t => frame_of_meets (hm t t) (mem t 0) (mem t 1) (mem t 2) (fun e => by simpa using hi t e)
              (fun e => by simpa using hi t e) fun e => by simpa using hi t e
            meet := fun t u x h1 h2 => by
              rw [hrange] at h1 h2 ⊢
              rw [hrange]
              obtain ⟨w, hw, rfl⟩ := mem_hull_iff.1 h1
              obtain ⟨w', hw', h⟩ := mem_hull_iff.1 h2
              have := hm u t _ _ hw' hw h
              subst this
              refine convexHull_mono (s := f '' ((Finset.univ.image (tri t) ∩ Finset.univ.image (tri u) : Finset _) : Set V)) ?_
                (mem_hull_iff.2 ⟨w', ⟨hw.1, hw.2.1, fun v hv => by
                  rw [Finset.mem_inter, not_and_or] at hv
                  exact hv.elim (hw.2.2 v) (hw'.2.2 v)⟩, rfl⟩)
              rw [Finset.coe_inter]
              exact image_inter_subset _ _ _
            coh := fun x y h => hcoh (Prod.ext (inj _ _ _ _ (Prod.ext_iff.1 h).1) (inj _ _ _ _ (Prod.ext_iff.1 h).2)) }, rfl, inj⟩

/-- **The boundary of a prism is a triangulated sphere.** -/
theorem exists_prism_sphere (he : φ e = 1) {q : Fin 3 → Fin 3 → ℝ} {c : ℝ} (hq : ∀ i, φ (q i) = c)
    (hf : Frame ℝ (q 0) (q 1) (q 2)) {r : ℝ} (hr : r ≠ 0) :
    ∃ Q : Triangles (Fin 8), Q.TriSphere ∧ Q.P = fun t k => prismAt q e r (prismTri t k) := by
  obtain ⟨Q, hP, inj⟩ := exists_triangles (f := prismAt q e r) prismTri_inj prismTri_coh fun t u w w' hw hw' h => by
    obtain ⟨x, hx⟩ := prismTri_stair t
    obtain ⟨y, hy⟩ := prismTri_stair u
    exact prismAt_meets he hq hf hr x y _ _ (hw.mono hx) (hw'.mono hy) h
  have hin : ∀ x ∈ verts prismTri Finset.univ, ∀ y ∈ verts prismTri Finset.univ, prismAt q e r x = prismAt q e r y → x = y := by
    intro x hx y hy h
    obtain ⟨t, -, k, rfl⟩ := mem_verts.1 hx
    obtain ⟨u, -, l, rfl⟩ := mem_verts.1 hy
    exact inj _ _ _ _ h
  have hrange : ∀ t, range (Q.P t) = prismAt q e r '' ((Finset.univ.image (prismTri t) : Finset _) : Set (Fin 3 × Fin 2)) := fun t => by
    rw [hP, Finset.coe_image, Finset.coe_univ, image_univ, ← range_comp]; rfl
  refine ⟨Q, ⟨?_, ?_, ?_, ?_, fun t u h => ?_⟩, hP⟩
  · rw [hP]; exact conn_map (f := prismAt q e r) prismTri_conn
  · rw [hP, bd_map hin, show bd prismTri Finset.univ = ∅ by decide +kernel, Finset.image_empty]
  · rw [hP, eul_map hin]
    decide +kernel
  · rw [hP]; exact fanOn_map (f := prismAt q e r) hin prismTri_fan
  · refine (by decide +kernel : ∀ t u : Fin 8, Finset.univ.image (prismTri t) = Finset.univ.image (prismTri u) → t = u) t u ?_
    have sub : ∀ {t u}, range (Q.P t) = range (Q.P u) → Finset.univ.image (prismTri t) ⊆ Finset.univ.image (prismTri u) := by
      intro t u h v hv
      obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hv
      have : prismAt q e r (prismTri t k) ∈ range (Q.P u) := by rw [← h, hP]; exact ⟨k, rfl⟩
      obtain ⟨l, hl⟩ := this
      rw [hP] at hl
      rw [← inj _ _ _ _ hl]
      exact Finset.mem_image_of_mem _ (Finset.mem_univ l)
    exact (sub h).antisymm (sub h.symm)

end QOU.MathlibExt.PL
