/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Shelling
import BraidKnotOctonion.Topology.PL.Seifert.EdgeCount
import BraidKnotOctonion.Topology.PL.ConnectedSum.AffineIsotopy
import BraidKnotOctonion.Topology.PL.ConnectedSum.CarryTriangle
import BraidKnotOctonion.Topology.PL.Markov.Steps
import Mathlib.LinearAlgebra.CrossProduct

set_option autoImplicit false

/-!
# The boundary of an embedded disc is a trivial knot

* `exists_triangle` : every triangle in `ℝ³` is Δ-equivalent to the unknot.
* `exists_of_shell` : an embedded triangulated disc, built from one triangle by adding ears and filling corners, has a boundary
  that is Δ-equivalent to the unknot. Each step is one Δ-move.
* `SeifertSurface.deltaEquiv_unknot` : a link with a connected Seifert surface of Euler characteristic one is a trivial knot.
* `seifertGenus_eq_zero_iff` : **a knot that has a Seifert surface has genus zero if and only if it is trivial.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink

/-! ## One triangle -/

/-- **Every triangle is a trivial knot.** -/
theorem exists_triangle {a b c : Fin 3 → ℝ} (h : Frame ℝ a b c) : ∃ M : PolygonalLink ℝ (Fin 3 → ℝ),
    M.dedges = {(a, b), (b, c), (c, a)} ∧ DeltaEquiv unknot M := by
  set u := b - a with hu
  set v := c - a with hv
  have hli : LinearIndependent ℝ ![u, v] := LinearIndependent.pair_iff.2 fun s t e => h s t e
  have hn : crossProduct u v ≠ 0 := crossProduct_ne_zero_iff_linearIndependent.2 hli
  set n := crossProduct u v with hnd
  -- the linear map with columns `u, v, s • n`, and the sign `s` that makes its determinant positive
  let A : ℝ → (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ) := fun s =>
    (LinearMap.proj 0).smulRight u + (LinearMap.proj 1).smulRight v + (LinearMap.proj 2).smulRight (s • n)
  have hA : ∀ s x, A s x = x 0 • u + x 1 • v + x 2 • (s • n) := fun s x => by simp [A]
  have hinj : Function.Injective (A 1) := by
    rw [injective_iff_map_eq_zero]
    intro x hx
    rw [hA, one_smul] at hx
    have h2 : x 2 = 0 := by
      have e := congrArg (dotProduct n) hx
      have h1 : dotProduct n u = 0 := by rw [dotProduct_comm]; exact dot_self_cross u v
      have h2 : dotProduct n v = 0 := by rw [dotProduct_comm]; exact dot_cross_self u v
      rw [dotProduct_add, dotProduct_add, dotProduct_smul, dotProduct_smul, dotProduct_smul, h1, h2, smul_zero, smul_zero,
        add_zero, zero_add, dotProduct_zero, smul_eq_mul] at e
      refine (mul_eq_zero.1 e).resolve_right fun e => hn (funext fun i => ?_)
      exact mul_self_eq_zero.1 ((Finset.sum_eq_zero_iff_of_nonneg fun j _ => mul_self_nonneg (n j)).1 e i (Finset.mem_univ i))
    rw [h2, zero_smul, add_zero] at hx
    obtain ⟨h0, h1⟩ := h _ _ hx
    funext i
    fin_cases i
    exacts [h0, h1, h2]
  have hne : LinearMap.det (A 1) ≠ 0 := fun e => by
    have := LinearMap.bot_lt_ker_of_det_eq_zero e
    rw [LinearMap.ker_eq_bot.2 hinj] at this
    exact lt_irrefl _ this
  have hneg : LinearMap.det (A (-1)) = -LinearMap.det (A 1) := by
    have e : A (-1) = A 1 ∘ₗ LinearMap.pi fun i => ((![1, 1, -1] : Fin 3 → ℝ) i • (LinearMap.id : ℝ →ₗ[ℝ] ℝ)) ∘ₗ LinearMap.proj i := by
      refine LinearMap.ext fun x => ?_
      rw [LinearMap.comp_apply, hA, hA]
      simp
    rw [e, LinearMap.det_comp, LinearMap.det_pi]
    simp [Fin.prod_univ_three]
  obtain ⟨s, hs⟩ : ∃ s, 0 < LinearMap.det (A s) := by
    rcases hne.lt_or_gt with h | h
    · exact ⟨-1, by rw [hneg]; exact neg_pos.2 h⟩
    · exact ⟨1, h⟩
  let g : (Fin 3 → ℝ) →ᵃ[ℝ] (Fin 3 → ℝ) := (A s).toAffineMap + AffineMap.const ℝ _ a
  have hg : ∀ x, g x = x 0 • u + x 1 • v + x 2 • (s • n) + a := fun x => by
    change A s x + a = _
    rw [hA]
  have hlin : g.linear = A s := by simp [g]
  have hgd : 0 < LinearMap.det g.linear := by rw [hlin]; exact hs
  have hgi : Function.Injective g := g.linear_injective_iff.1 (injective_of_det_pos hgd)
  obtain ⟨M, hM⟩ := unknot.exists_map hgi
  refine ⟨M, ?_, deltaEquiv_affine (by simp) hgd hM⟩
  rw [hM, dedges_unknot, image_insert_eq, image_insert_eq, image_singleton]
  have e1 : g ![0, 0, 0] = a := by rw [hg]; simp
  have e2 : g ![1, 0, 0] = b := by rw [hg]; simp [hu]
  have e3 : g ![0, 1, 0] = c := by rw [hg]; simp [hv]
  simp only [Prod.map, e1, e2, e3]

/-! ## Points of triangles -/

section points

variable {V : Type} [Fintype V] [DecidableEq V] {pos : V → Fin 3 → ℝ}

lemma isBaryOn_pair {A : Finset V} {x y : V} (hx : x ∈ A) (hy : y ∈ A) {r s : ℝ} (hr : 0 ≤ r) (hs : 0 ≤ s) (h : r + s = 1) :
    IsBaryOn A (Pi.single x r + Pi.single y s) ∧ realize pos (Pi.single x r + Pi.single y s) = r • pos x + s • pos y := by
  refine ⟨⟨fun v => add_nonneg ?_ ?_, by simp [Finset.sum_add_distrib, h], fun v hv => ?_⟩, ?_⟩
  · by_cases e : v = x
    · subst e; simpa using hr
    · rw [Pi.single_eq_of_ne e]
  · by_cases e : v = y
    · subst e; simpa using hs
    · rw [Pi.single_eq_of_ne e]
  · rw [Pi.add_apply, Pi.single_eq_of_ne (ne_of_mem_of_not_mem hx hv).symm, Pi.single_eq_of_ne (ne_of_mem_of_not_mem hy hv).symm, add_zero]
  · simp [realize, add_smul, Finset.sum_add_distrib, Pi.single_apply, ite_smul]

lemma exists_weight_segment {A : Finset V} {x y : V} (hx : x ∈ A) (hy : y ∈ A) {z : Fin 3 → ℝ}
    (hz : z ∈ segment ℝ (pos x) (pos y)) : ∃ t, IsBaryOn A t ∧ realize pos t = z ∧ ∀ v, v ≠ x → v ≠ y → t v = 0 := by
  obtain ⟨r, s, hr, hs, h, rfl⟩ := hz
  obtain ⟨h1, h2⟩ := isBaryOn_pair (pos := pos) hx hy hr hs h
  exact ⟨_, h1, h2, fun v h3 h4 => by simp [Pi.single_eq_of_ne h3, Pi.single_eq_of_ne h4]⟩

lemma exists_weight_hull {A : Finset V} {a b c : V} (ha : a ∈ A) (hb : b ∈ A) (hc : c ∈ A) {z : Fin 3 → ℝ}
    (hz : z ∈ convexHull ℝ {pos a, pos b, pos c}) : ∃ t, IsBaryOn A t ∧ realize pos t = z := by
  rw [convexHull_insert (by simp), convexHull_pair] at hz
  simp only [mem_convexJoin, mem_singleton_iff, exists_eq_left] at hz
  obtain ⟨y, hy, r, s, hr, hs, h, rfl⟩ := hz
  obtain ⟨t, h1, rfl, -⟩ := exists_weight_segment hb hc hy
  refine ⟨Pi.single a r + s • t, ⟨fun v => add_nonneg ?_ (mul_nonneg hs (h1.1 v)), ?_, fun v hv => ?_⟩, ?_⟩
  · by_cases e : v = a
    · subst e; simpa using hr
    · rw [Pi.single_eq_of_ne e]
  · simp [Finset.sum_add_distrib, ← Finset.mul_sum, h1.2.1, h]
  · rw [Pi.add_apply, Pi.single_eq_of_ne (ne_of_mem_of_not_mem ha hv).symm, Pi.smul_apply, h1.2.2 v hv, smul_zero, add_zero]
  · simp [realize, add_smul, Finset.sum_add_distrib, Pi.single_apply, ite_smul, Finset.smul_sum, mul_smul]

lemma realize_pair {t : V → ℝ} (ht : ∑ v, t v = 1) (h0 : ∀ v, 0 ≤ t v) {x y : V} (hxy : x ≠ y)
    (h : ∀ v, v ≠ x → v ≠ y → t v = 0) : realize pos t ∈ segment ℝ (pos x) (pos y) := by
  have h1 : ∀ {M : Type} [AddCommMonoid M] (f : V → M), (∀ v, v ≠ x → v ≠ y → f v = 0) → ∑ v, f v = f x + f y := fun f hf => by
    rw [← Finset.sum_pair hxy]
    refine (Finset.sum_subset (Finset.subset_univ _) fun v _ hv => ?_).symm
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hv
    exact hf v hv.1 hv.2
  refine ⟨t x, t y, h0 x, h0 y, by rw [← h1 t h, ht], ?_⟩
  rw [realize, h1 _ fun v h2 h3 => by rw [h v h2 h3, zero_smul]]

omit [DecidableEq V] in
lemma realize_eq_of_single {t : V → ℝ} (ht : ∑ v, t v = 1) {x : V} (h : ∀ v, v ≠ x → t v = 0) : realize pos t = pos x := by
  have h1 : t x = 1 := by rw [← ht, Finset.sum_eq_single x (fun v _ hv => h v hv) (by simp)]
  rw [realize, Finset.sum_eq_single x (fun v _ hv => by rw [h v hv, zero_smul]) (by simp), h1, one_smul]

/-- A triangle that is embedded is not degenerate. -/
lemma frame_of_meets {A : Finset V} (h : MeetsProperly pos A A) {a b c : V} (ha : a ∈ A) (hb : b ∈ A) (hc : c ∈ A)
    (hab : a ≠ b) (hbc : b ≠ c) (hca : c ≠ a) : Frame ℝ (pos a) (pos b) (pos c) := by
  intro u v e
  -- a small multiple
  obtain ⟨k, hk, hku, hkv, hkw⟩ : ∃ k : ℝ, 0 < k ∧ 0 ≤ 1 / 3 + k * u ∧ 0 ≤ 1 / 3 + k * v ∧ 0 ≤ 1 / 3 - k * (u + v) := by
    have h0 : 0 < 1 + |u| + |v| := by positivity
    refine ⟨1 / (3 * (1 + |u| + |v|)), by positivity, ?_, ?_, ?_⟩
    all_goals
      have e : ∀ x : ℝ, 1 / 3 + 1 / (3 * (1 + |u| + |v|)) * x = (1 + |u| + |v| + x) / (3 * (1 + |u| + |v|)) := fun x => by
        rw [eq_div_iff (by positivity), add_mul, mul_right_comm (1 / _) x, one_div_mul_cancel (by positivity)]; ring
    · rw [e]; exact div_nonneg (by linarith [neg_abs_le u, abs_nonneg v]) (by positivity)
    · rw [e]; exact div_nonneg (by linarith [neg_abs_le v, abs_nonneg u]) (by positivity)
    · rw [sub_eq_add_neg, ← mul_neg, e]
      exact div_nonneg (by linarith [le_abs_self v, le_abs_self u]) (by positivity)
  let w : ℝ → ℝ → ℝ → V → ℝ := fun x y z => Pi.single a x + Pi.single b y + Pi.single c z
  have hw : ∀ x y z : ℝ, 0 ≤ x → 0 ≤ y → 0 ≤ z → x + y + z = 1 → IsBaryOn A (w x y z) := fun x y z hx hy hz hs => by
    refine ⟨fun v => ?_, by simp [w, Finset.sum_add_distrib, hs], fun v hv => ?_⟩
    · have : ∀ (p : V) (r : ℝ), 0 ≤ r → 0 ≤ (Pi.single p r : V → ℝ) v := fun p r hr => by
        by_cases e : v = p
        · subst e; simpa using hr
        · rw [Pi.single_eq_of_ne e]
      exact add_nonneg (add_nonneg (this _ _ hx) (this _ _ hy)) (this _ _ hz)
    · simp only [w, Pi.add_apply]
      rw [Pi.single_eq_of_ne (ne_of_mem_of_not_mem ha hv).symm, Pi.single_eq_of_ne (ne_of_mem_of_not_mem hb hv).symm,
        Pi.single_eq_of_ne (ne_of_mem_of_not_mem hc hv).symm]; simp
  have hr : ∀ x y z : ℝ, realize pos (w x y z) = x • pos a + y • pos b + z • pos c := fun x y z => by
    simp [realize, w, add_smul, Finset.sum_add_distrib, Pi.single_apply, ite_smul]
  have key := h _ _ (hw (1 / 3) (1 / 3) (1 / 3) (by norm_num) (by norm_num) (by norm_num) (by norm_num))
    (hw (1 / 3 - k * (u + v)) (1 / 3 + k * u) (1 / 3 + k * v) hkw hku hkv (by ring)) (by
      rw [hr, hr]
      have e' : k • (u • (pos b - pos a) + v • (pos c - pos a)) = 0 := by rw [e, smul_zero]
      rw [← sub_eq_zero, ← neg_eq_zero, ← e']; module)
  have h1 := congrFun key b
  have h2 := congrFun key c
  simp only [w, Pi.add_apply, Pi.single_eq_same, Pi.single_eq_of_ne hab.symm, Pi.single_eq_of_ne hbc,
    Pi.single_eq_of_ne hca, Pi.single_eq_of_ne hbc.symm] at h1 h2
  constructor
  · have : k * u = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left hk.ne'
  · have : k * v = 0 := by linarith
    exact (mul_eq_zero.1 this).resolve_left hk.ne'

end points

/-! ## The boundary of a disc -/

section shell

open Shelling

variable {V T : Type} [Fintype V] [DecidableEq V] [DecidableEq T] {tri : T → Fin 3 → V} {pos : V → Fin 3 → ℝ}

/-- **Adding an ear or filling a corner is one Δ-move of the boundary.** -/
theorem exists_of_step (hinj : ∀ i, Function.Injective (tri i))
    (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))
    (hmeet : ∀ i j, MeetsProperly pos (Finset.univ.image (tri i)) (Finset.univ.image (tri j)))
    (hpos : Function.Injective pos) {X : Finset T} {t : T} (hX : Step tri X t) {M : PolygonalLink ℝ (Fin 3 → ℝ)}
    (h1 : M.dedges = Prod.map pos pos '' (bd tri X : Set (V × V))) :
    ∃ M' : PolygonalLink ℝ (Fin 3 → ℝ), M'.dedges = Prod.map pos pos '' (bd tri (insert t X) : Set (V × V)) ∧ DeltaEquiv M M' := by
  have hP : Function.Injective (Prod.map pos pos) := hpos.prodMap hpos
  have hA : ∀ {t : T} {a b c : V}, Is tri t a b c → Finset.univ.image (tri t) = {a, b, c} := by
    rintro t a b c ⟨k, rfl, rfl, rfl⟩
    ext x
    simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro ⟨l, rfl⟩
      have : l = k ∨ l = k + 1 ∨ l = k + 2 := by revert k l; decide
      rcases this with rfl | rfl | rfl <;> simp
    · rintro (h | h | h) <;> exact ⟨_, h.symm⟩
  -- a common point of a triangle and an edge of `X`
  have key : ∀ {t : T} {a b c x y : V} {Y : Finset T}, Is tri t a b c → (x, y) ∈ dirs tri Y → ∀ z,
      z ∈ convexHull ℝ {pos a, pos b, pos c} → z ∈ segment ℝ (pos x) (pos y) →
      ∃ w : V → ℝ, (∀ v, 0 ≤ w v) ∧ ∑ v, w v = 1 ∧ realize pos w = z ∧ (∀ v, v ≠ x → v ≠ y → w v = 0) ∧
        ∀ v, v ≠ a → v ≠ b → v ≠ c → w v = 0 := by
    intro t a b c x y Y ht hxy z hz hz'
    obtain ⟨u, hu, d, hd⟩ := exists_is hxy
    obtain ⟨w, h1, h2⟩ := exists_weight_hull (A := {a, b, c}) (by simp) (by simp) (by simp) hz
    obtain ⟨w', h3, h4, h5⟩ := exists_weight_segment (A := {x, y, d}) (by simp) (by simp) hz'
    have hm := hmeet t u
    rw [hA ht, hA hd] at hm
    obtain rfl := hm w w' h1 h3 (h2.trans h4.symm)
    exact ⟨w, h1.1, h1.2.1, h2, h5, fun v g1 g2 g3 => h1.2.2 v (by simp [g1, g2, g3])⟩
  cases hX with
  | ear a b c ht htX hba hc hbd =>
    have hab := ht.ne hinj
    have hbc := ht.rot.ne hinj
    have hca := ht.rot.rot.ne hinj
    have hm : (pos b, pos a) ∈ M.dedges := by rw [h1]; exact ⟨(b, a), hba, rfl⟩
    have hself := hmeet t t
    rw [hA ht] at hself
    have hF : Frame ℝ (pos b) (pos a) (pos c) :=
      frame_of_meets hself (by simp) (by simp) (by simp) hab.symm hca.symm hbc.symm
    obtain ⟨L', h3⟩ := exists_isDelta_of_frame hm hF (by
      rintro e he z ⟨hz, hz'⟩
      rw [h1] at he
      obtain ⟨⟨x, y⟩, hxy, rfl⟩ := he
      have hd := (mem_bd.1 hxy).1
      rw [insert_comm] at hz
      obtain ⟨w, w0, w1, rfl, w2, w3⟩ := key ht hd z hz hz'
      refine realize_pair w1 w0 hab.symm fun v g1 g2 => ?_
      by_cases hvc : v = c
      · subst hvc
        refine w2 v (fun e => hc ?_) (fun e => hc ?_)
        · rw [e]; exact fst_mem_verts hd
        · rw [e]; exact snd_mem_verts hd
      · exact w3 v g2 g1 hvc)
    refine ⟨L', ?_, h3.deltaEquiv⟩
    rw [h3.eq, h1, hbd]
    rw [Finset.coe_insert, Finset.coe_insert, Finset.coe_erase, image_insert_eq, image_insert_eq, image_diff hP, image_singleton]
    simp only [Prod.map]
    rw [union_comm, insert_union, singleton_union]
  | fill a b c ht htX hba hcb hbd =>
    have hab := ht.ne hinj
    have hbc := ht.rot.ne hinj
    have hca := ht.rot.rot.ne hinj
    have hne : (c, b) ≠ (b, a) := fun e => hbc (congrArg Prod.fst e).symm
    set S : Set (V × V) := ↑(((bd tri X).erase (b, a)).erase (c, b)) with hS
    have hac : (a, c) ∉ dirs tri (insert t X) := by
      have : (c, a) ∈ bd tri (insert t X) := by rw [hbd]; exact Finset.mem_insert_self _ _
      exact (mem_bd.1 this).2
    have hSd : ∀ {x y : V}, (x, y) ∈ S → (x, y) ∈ bd tri X ∧ (x, y) ≠ (b, a) ∧ (x, y) ≠ (c, b) := fun h => by
      rw [hS, Finset.mem_coe, Finset.mem_erase, Finset.mem_erase] at h
      exact ⟨h.2.2, h.2.1, h.1⟩
    have hMS : M.dedges = insert (pos c, pos b) (insert (pos b, pos a) (Prod.map pos pos '' S)) := by
      rw [h1]
      have : (bd tri X : Set (V × V)) = insert (c, b) (insert (b, a) S) := by
        ext e
        rw [hS]
        simp only [mem_insert_iff, Finset.mem_coe, Finset.mem_erase]
        constructor
        · intro h; tauto
        · rintro (rfl | rfl | h)
          exacts [hcb, hba, h.2.2]
      rw [this, image_insert_eq, image_insert_eq]; rfl
    have mem : ∀ {x y : V}, (x, y) ∈ bd tri X → (pos x, pos y) ∈ M.dedges := fun h => by rw [h1]; exact ⟨_, h, rfl⟩
    obtain ⟨L, h3, h4⟩ := exists_remove hMS (fun e => hca (hpos e)) (by
      rintro e ⟨⟨x, y⟩, hxy, rfl⟩ z hz hz'
      obtain ⟨g1, g2, g3⟩ := hSd hxy
      have hd := (mem_bd.1 g1).1
      have hz2 : z ∈ convexHull ℝ {pos a, pos b, pos c} := by
        have : ({pos c, pos a, pos b} : Set (Fin 3 → ℝ)) = {pos a, pos b, pos c} := by
          ext p; simp only [mem_insert_iff, mem_singleton_iff]; tauto
        rwa [this] at hz
      obtain ⟨w, w0, w1, rfl, w2, w3⟩ := key ht hd z hz2 hz'
      -- `b` is not an end
      have hxb : x ≠ b := by
        rintro rfl
        exact g2 (Prod.ext rfl (hpos (dedges_fst_unique (mem g1) (mem hba))))
      have hyb : y ≠ b := by
        rintro rfl
        exact g3 (Prod.ext (hpos (dedges_snd_unique (mem g1) (mem hcb))) rfl)
      have hwb : w b = 0 := w2 b hxb.symm hyb.symm
      by_cases hwa : w a = 0
      · refine Or.inl (realize_eq_of_single w1 fun v hv => ?_)
        by_cases e : v = a
        · rw [e, hwa]
        · by_cases e' : v = b
          · rw [e', hwb]
          · exact w3 v e e' hv
      · refine Or.inr (realize_eq_of_single w1 fun v hv => ?_)
        by_cases e' : v = b
        · rw [e', hwb]
        · by_cases e : v = c
          · subst e
            by_contra hwc
            have ha : a = x ∨ a = y := by by_contra h; push_neg at h; exact hwa (w2 a h.1 h.2)
            have hc : v = x ∨ v = y := by by_contra h; push_neg at h; exact hwc (w2 v h.1 h.2)
            have hsub : dirs tri X ⊆ dirs tri (insert t X) := fun e he => by
              rw [dirs_insert ht]; simp [he]
            rcases ha with rfl | rfl <;> rcases hc with hc | hc
            · exact hca hc
            · exact hac (hsub (hc ▸ hd))
            · exact ht.rot.rot.not_mem hcoh htX (hc ▸ hd)
            · exact hca hc
          · exact w3 v hv e' e)
    refine ⟨L, ?_, h3.deltaEquiv.symm _ _⟩
    rw [h4, hbd, Finset.coe_insert, image_insert_eq]; rfl

/-- **The boundary of an embedded disc is a trivial knot.** -/
theorem exists_of_shell (hinj : ∀ i, Function.Injective (tri i))
    (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))
    (hmeet : ∀ i j, MeetsProperly pos (Finset.univ.image (tri i)) (Finset.univ.image (tri j)))
    (hpos : Function.Injective pos) {X : Finset T} (hX : Shell tri X) :
    ∃ M : PolygonalLink ℝ (Fin 3 → ℝ), M.dedges = Prod.map pos pos '' (bd tri X : Set (V × V)) ∧ DeltaEquiv unknot M := by
  have hA : ∀ {t : T} {a b c : V}, Is tri t a b c → Finset.univ.image (tri t) = {a, b, c} := by
    rintro t a b c ⟨k, rfl, rfl, rfl⟩
    ext x
    simp only [Finset.mem_image, Finset.mem_univ, true_and, Finset.mem_insert, Finset.mem_singleton]
    constructor
    · rintro ⟨l, rfl⟩
      have : l = k ∨ l = k + 1 ∨ l = k + 2 := by revert k l; decide
      rcases this with rfl | rfl | rfl <;> simp
    · rintro (h | h | h) <;> exact ⟨_, h.symm⟩
  induction hX with
  | one t =>
    have ht : Is tri t (tri t 0) (tri t 1) (tri t 2) := ⟨0, rfl, rfl, rfl⟩
    have e1 := ht.ne hinj
    have e2 := ht.rot.ne hinj
    have e3 := ht.rot.rot.ne hinj
    have hd : dirs tri {t} = {(tri t 0, tri t 1), (tri t 1, tri t 2), (tri t 2, tri t 0)} := by
      have := dirs_insert (X := ∅) ht
      simpa [dirs] using this
    have hb : bd tri {t} = dirs tri {t} := by
      refine Finset.filter_true_of_mem ?_
      rw [hd]
      simp only [Finset.mem_insert, Finset.mem_singleton]
      rintro e (rfl | rfl | rfl) <;> simp [e1, e2, e3, e1.symm, e2.symm, e3.symm]
    have hm := hmeet t t
    rw [hA ht] at hm
    obtain ⟨M, h1, h2⟩ := exists_triangle (frame_of_meets hm (by simp) (by simp) (by simp) e1 e2 e3)
    refine ⟨M, ?_, h2⟩
    rw [h1, hb, hd]
    simp only [Finset.coe_insert, Finset.coe_singleton, image_insert_eq, image_singleton, Prod.map]
  | ear X t a b c hX ht htX hba hc hbd ih =>
    obtain ⟨M, h1, h2⟩ := ih
    obtain ⟨M', h3, h4⟩ := exists_of_step hinj hcoh hmeet hpos (.ear a b c ht htX hba hc hbd) h1
    exact ⟨M', h3, h2.trans _ _ _ h4⟩
  | fill X t a b c hX ht htX hba hcb hbd ih =>
    obtain ⟨M, h1, h2⟩ := ih
    obtain ⟨M', h3, h4⟩ := exists_of_step hinj hcoh hmeet hpos (.fill a b c ht htX hba hcb hbd) h1
    exact ⟨M', h3, h2.trans _ _ _ h4⟩

/-- **The boundary slides over the triangles** of a set built from `X₀`. -/
theorem exists_of_relShell (hinj : ∀ i, Function.Injective (tri i))
    (hcoh : Function.Injective fun x : T × Fin 3 => (tri x.1 x.2, tri x.1 (x.2 + 1)))
    (hmeet : ∀ i j, MeetsProperly pos (Finset.univ.image (tri i)) (Finset.univ.image (tri j)))
    (hpos : Function.Injective pos) {X₀ X : Finset T} (hX : RelShell tri X₀ X) {M : PolygonalLink ℝ (Fin 3 → ℝ)}
    (h1 : M.dedges = Prod.map pos pos '' (bd tri X₀ : Set (V × V))) :
    ∃ M' : PolygonalLink ℝ (Fin 3 → ℝ), M'.dedges = Prod.map pos pos '' (bd tri X : Set (V × V)) ∧ DeltaEquiv M M' := by
  induction hX with
  | base => exact ⟨M, h1, Relation.EqvGen.refl _⟩
  | step X t _ ht ih =>
    obtain ⟨M₁, h2, h3⟩ := ih
    obtain ⟨M₂, h4, h5⟩ := exists_of_step hinj hcoh hmeet hpos ht h2
    exact ⟨M₂, h4, h3.trans _ _ _ h5⟩

end shell

namespace SeifertSurface

open Shelling

variable {L : PolygonalLink ℝ (Fin 3 → ℝ)} (S : SeifertSurface L)

lemma dirs_univ : dirs S.tri Finset.univ = S.dir := by
  ext e; simp [dirs, dir]

lemma bd_univ : bd S.tri Finset.univ = S.bdry := by
  unfold bd bdry; rw [dirs_univ]

lemma verts_univ : verts S.tri Finset.univ = Finset.univ := by
  ext v
  obtain ⟨i, k, h⟩ := S.used v
  simp only [Finset.mem_univ, iff_true]
  exact mem_verts.2 ⟨i, Finset.mem_univ _, k, h⟩

lemma eul_univ : eul S.tri Finset.univ = 2 * S.euler := by
  rw [S.two_mul_euler, eul, verts_univ, bd_univ, Finset.card_univ, Finset.card_univ]

/-- The boundary link consists of the boundary edges. -/
lemma dedges_eq_image : L.dedges = Prod.map S.pos S.pos '' (bd S.tri Finset.univ : Set (S.V × S.V)) := by
  rw [S.boundary]
  ext e
  constructor
  · rintro ⟨i, k, rfl, h⟩
    refine ⟨(S.tri i k, S.tri i (k + 1)), mem_bd.2 ⟨mem_dirs.2 ⟨i, Finset.mem_univ _, k, rfl⟩, fun h' => ?_⟩, rfl⟩
    obtain ⟨j, -, l, e⟩ := mem_dirs.1 h'
    exact h j l e
  · rintro ⟨⟨a, b⟩, hab, rfl⟩
    obtain ⟨h1, h2⟩ := mem_bd.1 hab
    obtain ⟨i, -, k, e⟩ := mem_dirs.1 h1
    rw [Prod.mk.injEq] at e
    obtain ⟨rfl, rfl⟩ := e
    exact ⟨i, k, rfl, fun j l h => h2 (mem_dirs.2 ⟨j, Finset.mem_univ _, l, h⟩)⟩

variable {S}

/-- A connected surface is connected through its interior edges. -/
lemma Connected.conn (hc : S.Connected) : Conn S.tri Finset.univ := by
  obtain ⟨⟨T₀⟩, -⟩ := id hc
  refine ⟨⟨T₀, Finset.mem_univ _⟩, fun C _ ⟨T₁, h1⟩ hC => Finset.eq_univ_of_forall ?_⟩
  refine hc.all (p := fun T => T ∈ C) (fun T T' k l h hT => ?_) h1
  exact hC T hT T' (Finset.mem_univ _) ⟨k, l, Prod.ext h.2.symm h.1.symm⟩

/-- The Euler characteristic of a connected surface with a boundary is at most one. -/
theorem Connected.euler_le_one (hc : S.Connected) (hL : L.dedges.Nonempty) : S.euler ≤ 1 := by
  have h : (bd S.tri Finset.univ).Nonempty := by
    rw [S.dedges_eq_image] at hL
    exact Finset.coe_nonempty.1 hL.of_image
  have := (eul_le_two S.tri_injective S.coherent hc.conn (free_of_bd h)).1
  rw [eul_univ] at this; linarith

/-- **A link with a connected Seifert surface of Euler characteristic one is a trivial knot.** -/
theorem deltaEquiv_unknot (hc : S.Connected) (hL : L.dedges.Nonempty) (he : S.euler = 1) : DeltaEquiv unknot L := by
  have h : (bd S.tri Finset.univ).Nonempty := by
    rw [S.dedges_eq_image] at hL
    exact Finset.coe_nonempty.1 hL.of_image
  obtain ⟨M, h1, h2⟩ := exists_of_shell S.tri_injective S.coherent S.meets S.pos_injective
    ((eul_le_two S.tri_injective S.coherent hc.conn (free_of_bd h)).2 (by rw [eul_univ, he]; norm_num))
  exact h2.trans _ _ _ (deltaEquiv_of_dedges_eq (h1.trans S.dedges_eq_image.symm))

end SeifertSurface

lemma dedges_nonempty {L : PolygonalLink ℝ (Fin 3 → ℝ)} (h : L.k = 1) : L.dedges.Nonempty :=
  ⟨_, ⟨0, by omega⟩, 0, rfl⟩

/-- **A knot with a connected Seifert surface of genus zero is trivial.** -/
theorem deltaEquiv_unknot_of_hasGenus_zero {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.k = 1) (h : DeltaEquiv L L')
    {S : SeifertSurface L'} (hS : S.HasGenus 0) : DeltaEquiv unknot L := by
  have hk : L'.k = 1 := h.card_eq.symm.trans hL
  refine (SeifertSurface.deltaEquiv_unknot hS.1 (dedges_nonempty hk) ?_).trans _ _ _ (h.symm _ _)
  rw [hS.2, hk]; norm_num

/-- The triangle with boundary the unknot. -/
noncomputable def unknotDisc : SeifertSurface unknot where
  V := Fin 3
  T := Unit
  pos := ![![0, 0, 0], ![1, 0, 0], ![0, 1, 0]]
  tri _ := id
  tri_injective _ := Function.injective_id
  meets _ _ := by
    refine meetsProperly_of_affInd (S := Finset.univ) ?_ (Finset.subset_univ _) (Finset.subset_univ _)
    intro w _ h1 h2
    have e1 := congrFun h2 0
    have e2 := congrFun h2 1
    simp [Fin.sum_univ_three] at h1 e1 e2
    funext i
    fin_cases i
    · change w 0 = 0; linarith
    · exact e1
    · exact e2
  coherent := by
    rintro ⟨_, i⟩ ⟨_, j⟩ h
    exact Prod.ext rfl (congrArg Prod.fst h)
  used v := ⟨(), v, rfl⟩
  fan _ _ _ _ _ := Relation.ReflTransGen.refl
  boundary := by
    rw [dedges_unknot]
    ext e
    constructor
    · rintro (rfl | rfl | rfl)
      · exact ⟨(), 0, rfl, fun _ l h => by revert l; decide⟩
      · exact ⟨(), 1, rfl, fun _ l h => by revert l; decide⟩
      · exact ⟨(), 2, rfl, fun _ l h => by revert l; decide⟩
    · rintro ⟨-, i, rfl, -⟩
      fin_cases i
      exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr rfl)]

theorem unknotDisc_hasGenus : unknotDisc.HasGenus 0 := by
  refine ⟨⟨⟨()⟩, fun _ _ => Relation.ReflTransGen.refl⟩, ?_⟩
  have h1 := unknotDisc.two_mul_euler
  have h2 : unknotDisc.bdry.card = 3 := by decide
  have h3 : Fintype.card unknotDisc.V = 3 := rfl
  have h4 : Fintype.card unknotDisc.T = 1 := rfl
  have h5 : (unknot.k : ℤ) = 1 := rfl
  rw [h2, h3, h4] at h1
  rw [h5]; push_cast at h1 ⊢; linarith

/-- **A knot that has a connected Seifert surface has genus zero if and only if it is trivial.** -/
theorem seifertGenus_eq_zero_iff {L : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : L.k = 1)
    (hex : ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L') (g : ℕ), DeltaEquiv L L' ∧ S.HasGenus g) :
    seifertGenus L = 0 ↔ DeltaEquiv unknot L := by
  refine ⟨fun h => ?_, fun h => Nat.le_zero.1 (seifertGenus_le (h.symm _ _) unknotDisc unknotDisc_hasGenus)⟩
  obtain ⟨L', S, g, h1, h2⟩ := hex
  have hne : {g | ∃ (L' : PolygonalLink ℝ (Fin 3 → ℝ)) (S : SeifertSurface L'), DeltaEquiv L L' ∧ S.HasGenus g}.Nonempty :=
    ⟨g, L', S, h1, h2⟩
  have := Nat.sInf_mem hne
  obtain ⟨M, S', h3, h4⟩ := this
  change S'.HasGenus (seifertGenus L) at h4
  rw [h] at h4
  exact deltaEquiv_unknot_of_hasGenus_zero hL h3 h4

end QOU.MathlibExt.PL
