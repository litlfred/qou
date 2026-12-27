/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Chords
import BraidKnotOctonion.Topology.PL.Seifert.Band
import BraidKnotOctonion.Topology.PL.Seifert.ThreeArcs
import Mathlib.LinearAlgebra.Basis.VectorSpace

set_option autoImplicit false

/-!
# The curve near a flat triangle on the boundary of a surface is a band

* `exists_functional` : a linear function that is positive on two directions and vanishes on a third,
* `SeifertSurface.Flat` : a surface with a flat triangle on the boundary,
* `SeifertSurface.Ready` : such a surface with good corners,
* `SeifertSurface.Ready.exists_band` : **the edges from this triangle into the surface, in their cyclic order, are a `PlaneBand`.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Shelling

/-- **A linear function that vanishes on `e` and is positive on `q` and `q'`.** -/
theorem exists_functional {V : Type*} [AddCommGroup V] [Module ℝ V] {e q q' : V}
    (h : ∀ α β γ : ℝ, 0 ≤ α → 0 ≤ β → α • q + β • q' = γ • e → α = 0 ∧ β = 0) : ∃ f : V →ₗ[ℝ] ℝ, f e = 0 ∧ 0 < f q ∧ 0 < f q' := by
  have hq : q ∉ Submodule.span ℝ {e} := fun hq => by
    obtain ⟨c, hc⟩ := Submodule.mem_span_singleton.1 hq
    exact one_ne_zero (h 1 0 c zero_le_one le_rfl (by rw [hc]; simp)).1
  obtain ⟨f, f1, f2⟩ := Submodule.exists_le_ker_of_notMem hq
  have fe : f e = 0 := f2 (Submodule.mem_span_singleton_self e)
  by_cases hq' : q' ∈ Submodule.span ℝ {e, q}
  · obtain ⟨a, b, hab⟩ := Submodule.mem_span_pair.1 hq'
    have hb : 0 < b := by
      by_contra hb
      exact one_ne_zero (h (-b) 1 a (by linarith) zero_le_one (by rw [← hab]; module)).2
    refine ⟨(f q)⁻¹ • f, by simp [fe], by simp [f1], ?_⟩
    rw [← hab, map_add, LinearMap.smul_apply, LinearMap.smul_apply, map_smul, map_smul, fe]
    simp only [smul_eq_mul, mul_zero, zero_add]
    rwa [mul_left_comm, inv_mul_cancel₀ f1, mul_one]
  · obtain ⟨k, k1, k2⟩ := Submodule.exists_le_ker_of_notMem hq'
    have ke : k e = 0 := k2 (Submodule.subset_span (by simp))
    have kq : k q = 0 := k2 (Submodule.subset_span (by simp))
    refine ⟨(f q)⁻¹ • f + ((1 - (f q)⁻¹ * f q') * (k q')⁻¹) • k, by simp [fe, ke], by simp [f1, kq], ?_⟩
    simp [k1]

namespace SeifertSurface

variable {K : PolygonalLink ℝ (Fin 3 → ℝ)} {S : SeifertSurface K}

/-- Weights on three vertices. -/
lemma isBaryOn_three {A : Finset S.V} {x y z : S.V} (hx : x ∈ A) (hy : y ∈ A) (hz : z ∈ A) {a b c : ℝ} (ha : 0 ≤ a) (hb : 0 ≤ b) (hc : 0 ≤ c)
    (h : a + b + c = 1) : IsBaryOn A (Pi.single x a + Pi.single y b + Pi.single z c) ∧
      realize S.pos (Pi.single x a + Pi.single y b + Pi.single z c) = a • S.pos x + b • S.pos y + c • S.pos z := by
  have nn : ∀ (x : S.V) {a : ℝ}, 0 ≤ a → ∀ v, 0 ≤ (Pi.single x a : S.V → ℝ) v := fun x a ha v => by
    rw [Pi.single_apply]; split_ifs; exacts [ha, le_rfl]
  have zz : ∀ {x : S.V}, x ∈ A → ∀ (a : ℝ) {v}, v ∉ A → (Pi.single x a : S.V → ℝ) v = 0 := fun hx a v hv =>
    Pi.single_eq_of_ne (fun e => hv (by rw [e]; exact hx)) _
  refine ⟨⟨fun v => add_nonneg (add_nonneg (nn x ha v) (nn y hb v)) (nn z hc v), by simp [Finset.sum_add_distrib, h], fun v hv => ?_⟩, ?_⟩
  · simp only [Pi.add_apply]; rw [zz hx a hv, zz hy b hv, zz hz c hv]; simp
  · simp only [realize, Pi.add_apply, add_smul, Finset.sum_add_distrib]
    congr 1
    · congr 1 <;> simp [Pi.single_apply, ite_smul]
    · simp [Pi.single_apply, ite_smul]

/-- **A triangle and an edge at the same vertex go in different directions.** -/
lemma cone {t s : S.T} {v x y v' : S.V} (hv : ∃ k, S.tri t k = v) (hx : ∃ k, S.tri t k = x) (hy : ∃ k, S.tri t k = y)
    (sv : ∃ k, S.tri s k = v) (sv' : ∃ k, S.tri s k = v') (h1 : x ≠ v) (h2 : x ≠ y) (h3 : x ≠ v') {α β γ : ℝ} (hα : 0 ≤ α) (hβ : 0 ≤ β) (hγ : 0 ≤ γ)
    (h : α • (S.pos x - S.pos v) + β • (S.pos y - S.pos v) = γ • (S.pos v' - S.pos v)) : α = 0 := by
  have im : ∀ {t v}, (∃ k, S.tri t k = v) → v ∈ Finset.univ.image (S.tri t) := by simp
  set ε := (1 + α + β + γ)⁻¹ with hε
  have ε0 : 0 < ε := by positivity
  have e1 : ε * (1 + α + β + γ) = 1 := inv_mul_cancel₀ (by positivity)
  have p1 := mul_nonneg ε0.le hα
  have p2 := mul_nonneg ε0.le hβ
  have p3 := mul_nonneg ε0.le hγ
  obtain ⟨a1, a2⟩ := isBaryOn_three (S := S) (im hv) (im hx) (im hy) (a := 1 - ε * α - ε * β) (by nlinarith) p1 p2 (by ring)
  obtain ⟨b1, b2⟩ := isBaryOn_three (S := S) (im sv) (im sv') (im sv') (a := 1 - ε * γ) (c := 0) (by nlinarith) p3 le_rfl (by ring)
  have h5 := S.meets t s _ _ a1 b1 (by
    rw [a2, b2]
    calc _ = S.pos v + ε • (α • (S.pos x - S.pos v) + β • (S.pos y - S.pos v)) := by module
      _ = _ := by rw [h]; module)
  have := congrFun h5 x
  simp [h1, h2, h3] at this
  exact this.resolve_left ε0.ne'

/-- The component `M` of the boundary runs around the triangle with the corners `c i`, and no other edge joins two of its vertices. -/
structure Flat (S : SeifertSurface K) (M : PolygonalLink ℝ (Fin 3 → ℝ)) (c : Fin 3 → Fin 3 → ℝ) : Prop where
  sub : M.dedges ⊆ K.dedges
  rim : Rim S.tri (S.on M)
  uniq : ∀ {i j : Fin 3} {τ τ' : ℝ}, 0 ≤ τ → τ < 1 → 0 ≤ τ' → τ' < 1 → pt (c i) (c (i + 1)) τ = pt (c j) (c (j + 1)) τ' → i = j ∧ τ = τ'
  edge : ∀ e ∈ M.dedges, ∃ (i : Fin 3) (τ τ' : ℝ), 0 ≤ τ ∧ τ < τ' ∧ τ' ≤ 1 ∧ e.1 = pt (c i) (c (i + 1)) τ ∧ e.2 = pt (c i) (c (i + 1)) τ'
  corner : ∀ i, c i ∈ vset M

/-- A surface with a flat triangle on its boundary. The plane `g i` at the corner `c i` separates the two sides and cuts the surface near the
corner in one ray. -/
structure Ready (S : SeifertSurface K) (M : PolygonalLink ℝ (Fin 3 → ℝ)) (c : Fin 3 → Fin 3 → ℝ) (g : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ) : Prop
    extends S.Flat M c where
  wall : ∀ i, g i (c i) < g i (c (i + 1)) ∧ g (i + 1) (c i) < g (i + 1) (c (i + 1))
  ray : ∀ i, S.Wall (c i) (g i)
  one : ∀ i t, (∀ x ∈ S.hl t, g i x ≤ g i (c i)) ∨ ∀ x ∈ S.hl t, g i (c i) ≤ g i x
  out : ∀ {i t a v x}, Is S.tri t a v x → v ∈ S.on M → S.pos a = c i → g i (c i) < g i (S.pos x)
  into : ∀ {i t a v x}, Is S.tri t v a x → v ∈ S.on M → S.pos a = c i → g i (S.pos x) < g i (c i)

namespace Flat

variable {M : PolygonalLink ℝ (Fin 3 → ℝ)} {c : Fin 3 → Fin 3 → ℝ} (h : S.Flat M c)
include h

lemma on_iff {v : S.V} (hv : v ∈ S.on M) : ∃ (i : Fin 3) (τ : ℝ), 0 ≤ τ ∧ τ < 1 ∧ S.pos v = pt (c i) (c (i + 1)) τ := by
  obtain ⟨e, he, e1⟩ := mem_on.1 hv
  obtain ⟨i, τ, τ', t0, t1, t2, h1, -⟩ := h.edge e he
  exact ⟨i, τ, t0, t1.trans_le t2, e1.symm.trans h1⟩

/-- An edge of the surface between two vertices of the triangle. -/
lemma mem_of_is {t : S.T} {v y x : S.V} (ht : Is S.tri t v y x) (hv : v ∈ S.on M) (hy : y ∈ S.on M) : (S.pos v, S.pos y) ∈ M.dedges := by
  have h1 : (S.pos v, S.pos y) ∈ K.dedges := mem_bd_iff.1 (mem_bd.2 ⟨ht.edge (Finset.mem_univ t), (h.rim.edge ht hv hy).1⟩)
  obtain ⟨⟨z, z'⟩, he, e1⟩ := mem_on.1 hv
  simp only at e1
  subst e1
  rw [← dedges_fst_unique (h.sub he) h1]; exact he

lemma is_of_mem {p p' : Fin 3 → ℝ} (he : (p, p') ∈ M.dedges) : ∃ t v y x, Is S.tri t v y x ∧ S.pos v = p ∧ S.pos y = p' ∧ v ∈ S.on M ∧ y ∈ S.on M := by
  have h1 := h.sub he
  rw [S.dedges_eq_image] at h1
  obtain ⟨⟨v, y⟩, h2, e⟩ := h1
  obtain ⟨rfl, rfl⟩ := Prod.mk.inj e
  obtain ⟨t, -, x, ht⟩ := exists_is (mem_bd.1 h2).1
  obtain ⟨z, hz⟩ := PolygonalLink.exists_next he
  exact ⟨t, v, y, x, ht, rfl, rfl, mem_on.2 ⟨_, he, rfl⟩, mem_on.2 ⟨_, hz, rfl⟩⟩

/-- The next vertex on the triangle. -/
lemma next_edge {v : S.V} (hv : v ∈ S.on M) {i : Fin 3} {τ : ℝ} (t0 : 0 ≤ τ) (t1 : τ < 1) (e : S.pos v = pt (c i) (c (i + 1)) τ) :
    ∃ t y x τ', Is S.tri t v y x ∧ y ∈ S.on M ∧ τ < τ' ∧ τ' ≤ 1 ∧ S.pos y = pt (c i) (c (i + 1)) τ' := by
  obtain ⟨⟨p, p'⟩, he, e1⟩ := mem_on.1 hv
  obtain ⟨j, σ, σ', s0, s1, s2, h1, h2⟩ := h.edge _ he
  obtain ⟨t, v', y, x, ht, e3, e4, -, hy⟩ := h.is_of_mem he
  simp only at e1 h1 h2
  obtain rfl := S.pos_injective (e3.trans e1)
  obtain ⟨rfl, rfl⟩ := h.uniq s0 (s1.trans_le s2) t0 t1 (h1.symm.trans (e1.trans e))
  exact ⟨t, y, x, σ', ht, hy, s1, s2, e4.trans h2⟩

/-- The previous vertex on the triangle. -/
lemma prev_edge {v : S.V} (hv : v ∈ S.on M) {i : Fin 3} {τ : ℝ} (t0 : 0 < τ) (t1 : τ ≤ 1) (e : S.pos v = pt (c i) (c (i + 1)) τ) :
    ∃ t y x τ', Is S.tri t y v x ∧ y ∈ S.on M ∧ 0 ≤ τ' ∧ τ' < τ ∧ S.pos y = pt (c i) (c (i + 1)) τ' := by
  obtain ⟨p, he⟩ := exists_prev_edge (mem_on.1 hv)
  obtain ⟨j, σ, σ', s0, s1, s2, h1, h2⟩ := h.edge _ he
  obtain ⟨t, y, v', x, ht, e3, e4, hy, -⟩ := h.is_of_mem he
  obtain rfl := S.pos_injective e4
  simp only at h1 h2
  have one : ∀ i, pt (c i) (c (i + 1)) 1 = pt (c (i + 1)) (c (i + 1 + 1)) 0 := fun i => by rw [pt_one, pt_zero]
  have hh := h2.symm.trans e
  have key : j = i ∧ σ' = τ := by
    rcases s2.lt_or_eq with s2 | rfl <;> rcases t1.lt_or_eq with t1 | rfl
    · exact h.uniq (s0.trans s1.le) s2 t0.le t1 hh
    · rw [one] at hh
      have := (h.uniq (s0.trans s1.le) s2 le_rfl one_pos hh).2
      linarith
    · rw [one] at hh
      have := (h.uniq le_rfl one_pos t0.le t1 hh).2
      linarith
    · rw [one, one] at hh
      exact ⟨add_right_cancel (h.uniq le_rfl one_pos le_rfl one_pos hh).1, rfl⟩
  obtain ⟨rfl, rfl⟩ := key
  exact ⟨t, y, x, σ, ht, hy, s0, s1, e3.trans h1⟩

end Flat

namespace Ready

variable {M : PolygonalLink ℝ (Fin 3 → ℝ)} {c : Fin 3 → Fin 3 → ℝ} {g : Fin 3 → (Fin 3 → ℝ) →ₗ[ℝ] ℝ} (h : S.Ready M c g)
include h

omit h in
variable (c g) in
/-- The side to which an edge into the surface belongs: `b = true` over the first corner of the side `i`, on the inner side of the plane. -/
def Loc (r : Rung S.tri (S.on M)) (b : Bool) (i : Fin 3) (l : ℝ) : Prop :=
  (b = true ∧ S.pos r.1.1 = c i ∧ l = 0 ∧ g i (c i) ≤ g i (S.pos r.1.2)) ∨
    (b = false ∧ S.pos r.1.1 = pt (c i) (c (i + 1)) (1 - l) ∧ 0 ≤ l ∧ l < 1 ∧ (l = 0 → g (i + 1) (S.pos r.1.2) < g (i + 1) (c (i + 1))))

lemma exists_loc (r : Rung S.tri (S.on M)) : ∃ b i l, Loc c g r b i l := by
  obtain ⟨i, τ, t0, t1, e⟩ := h.on_iff r.2.1
  rcases t0.lt_or_eq with t0 | rfl
  · exact ⟨false, i, 1 - τ, .inr ⟨rfl, by rw [sub_sub_cancel]; exact e, by linarith, by linarith, fun h => by linarith⟩⟩
  · rw [pt_zero] at e
    rcases le_or_gt (g i (c i)) (g i (S.pos r.1.2)) with h1 | h1
    · exact ⟨true, i, 0, .inl ⟨rfl, e, rfl, h1⟩⟩
    · have e3 : i + 2 + 1 = i := (by decide : ∀ i : Fin 3, i + 2 + 1 = i) i
      exact ⟨false, i + 2, 0, .inr ⟨rfl, by rw [sub_zero, pt_one, e3]; exact e, le_rfl, one_pos, fun _ => by rw [e3]; exact h1⟩⟩

lemma corner_eq {i j : Fin 3} (e : c i = c j) : i = j :=
  (h.uniq le_rfl one_pos le_rfl one_pos (by rw [pt_zero, pt_zero]; exact e)).1

/-- An inner point of a side is not a corner. -/
lemma pt_ne {i j : Fin 3} {τ : ℝ} (t0 : 0 < τ) (t1 : τ < 1) : pt (c i) (c (i + 1)) τ ≠ c j := fun e =>
  t0.ne' (h.uniq t0.le t1 le_rfl one_pos (e.trans pt_zero.symm)).2

lemma loc_unique {r : Rung S.tri (S.on M)} {b b' : Bool} {i i' : Fin 3} {l l' : ℝ} (h1 : Loc c g r b i l) (h2 : Loc c g r b' i' l') :
    b = b' ∧ i = i' ∧ l = l' := by
  have mix : ∀ {i i' l'}, S.pos r.1.1 = c i → g i (c i) ≤ g i (S.pos r.1.2) → S.pos r.1.1 = pt (c i') (c (i' + 1)) (1 - l') → 0 ≤ l' → l' < 1 →
      (l' = 0 → g (i' + 1) (S.pos r.1.2) < g (i' + 1) (c (i' + 1))) → False := by
    intro i i' l' a1 a2 b1 b2 b3 b4
    rcases b2.lt_or_eq with b2 | rfl
    · exact h.pt_ne (by linarith) (by linarith) (b1.symm.trans a1)
    · rw [sub_zero, pt_one] at b1
      obtain rfl := h.corner_eq (a1.symm.trans b1)
      exact (b4 rfl).not_ge a2
  rcases h1 with ⟨rfl, a1, rfl, a2⟩ | ⟨rfl, a1, a2, a3, a4⟩ <;> rcases h2 with ⟨rfl, b1, rfl, b2⟩ | ⟨rfl, b1, b2, b3, b4⟩
  · exact ⟨rfl, h.corner_eq (a1.symm.trans b1), rfl⟩
  · exact (mix a1 a2 b1 b2 b3 b4).elim
  · exact (mix b1 b2 a1 a2 a3 a4).elim
  · have e := a1.symm.trans b1
    refine ⟨rfl, ?_⟩
    rcases a2.lt_or_eq with a2 | rfl <;> rcases b2.lt_or_eq with b2 | rfl
    · have := h.uniq (by linarith) (by linarith) (by linarith) (by linarith) e
      exact ⟨this.1, by linarith [this.2]⟩
    · rw [sub_zero, pt_one] at e; exact absurd e (h.pt_ne (by linarith) (by linarith))
    · rw [sub_zero, pt_one] at e; exact absurd e.symm (h.pt_ne (by linarith) (by linarith))
    · rw [sub_zero, pt_one, pt_one] at e
      exact ⟨add_right_cancel (h.corner_eq e), rfl⟩

/-- **A step along the triangle.** -/
lemma step_side {r r' : Rung S.tri (S.on M)} {t : S.T} {y : S.V} (hl : Leads S.tri (S.on M) r r' t y) (hy : y ∈ S.on M) {b : Bool} {i : Fin 3} {l : ℝ}
    (h1 : Loc c g r b i l) : r'.1 = (y, r.1.2) ∧ (∃ l', Loc c g r' false i l') ∧ (b = true → g i (c i) < g i (S.pos r.1.2)) ∧ (l = 0 → b = true) ∧
      ∃ k > (0 : ℝ), S.pos y - S.pos r.1.1 = k • (c (i + 1) - c i) := by
  have e' : r'.1 = (y, r.1.2) := by
    rcases hl.2 with ⟨-, e⟩ | ⟨h2, -⟩
    exacts [e, absurd hy h2]
  have ht := hl.1.rot
  have go : ∀ {τ : ℝ}, 0 ≤ τ → τ < 1 → S.pos r.1.1 = pt (c i) (c (i + 1)) τ → (∃ l', Loc c g r' false i l') ∧
      ∃ k > (0 : ℝ), S.pos y - S.pos r.1.1 = k • (c (i + 1) - c i) := by
    intro τ t0 t1 e
    obtain ⟨t', y', x', τ', ht', hy', s0, s1, e2⟩ := h.next_edge r.2.1 t0 t1 e
    obtain rfl : y' = y := by
      have a1 := h.mem_of_is ht' r.2.1 hy'
      have a2 := h.mem_of_is ht r.2.1 hy
      exact S.pos_injective (dedges_fst_unique a1 a2)
    refine ⟨⟨1 - τ', .inr ⟨rfl, by rw [e', sub_sub_cancel]; exact e2, by linarith, by linarith, fun h0 => ?_⟩⟩, τ' - τ, by linarith, ?_⟩
    · rw [e']
      exact h.into ht r.2.1 (by rw [e2, show τ' = 1 by linarith, pt_one])
    · rw [e2, e]; unfold pt; module
  rcases h1 with ⟨rfl, a1, rfl, a2⟩ | ⟨rfl, a1, a2, a3, a4⟩
  · obtain ⟨g1, g2⟩ := go le_rfl one_pos (by rw [pt_zero]; exact a1)
    exact ⟨e', g1, fun _ => h.out ht hy a1, fun _ => rfl, g2⟩
  · have l0 : l ≠ 0 := fun h0 => by
      have b1 : S.pos r.1.1 = c (i + 1) := by rw [a1, h0, sub_zero, pt_one]
      exact (a4 h0).not_gt (h.out ht hy b1)
    have := lt_of_le_of_ne a2 l0.symm
    obtain ⟨g1, g2⟩ := go (by linarith) (by linarith) a1
    exact ⟨e', g1, fun h => absurd h (by decide), fun h => absurd h l0, g2⟩

/-- **The shadow of an edge along its side.** -/
lemma exists_fun {r r' : Rung S.tri (S.on M)} {t : S.T} {y : S.V} (hl : Leads S.tri (S.on M) r r' t y) {b : Bool} {i : Fin 3} {l : ℝ}
    (h1 : Loc c g r b i l) (hs : y ∉ S.on M → b = true → g i (c i) ≤ g i (S.pos y)) (hs' : y ∉ S.on M → l = 0 → b = false →
      g (i + 1) (S.pos y) ≤ g (i + 1) (c (i + 1))) :
    ∃ f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, f (c (i + 1) - c i) = 0 ∧ 0 < f (S.pos r.1.2 - S.pos r.1.1) ∧ 0 < f (S.pos r'.1.2 - S.pos r'.1.1) := by
  have nx := (hl.1.ne S.tri_injective)
  have nxy := (hl.1.rot.rot.ne S.tri_injective).symm
  have nvy := (hl.1.rot.ne S.tri_injective)
  obtain ⟨a1, a2, a3⟩ := hl.1.at
  by_cases hy : y ∈ S.on M
  · obtain ⟨e', -, -, -, k, k0, hk⟩ := h.step_side hl hy h1
    refine exists_functional fun α β γ hα hβ he => ?_
    rw [e'] at he
    have e1 : (α + β) • (S.pos r.1.2 - S.pos r.1.1) = (γ + β * k) • (c (i + 1) - c i) := by
      rw [add_smul γ, ← he, mul_smul, ← hk]; module
    have key : α + β = 0 := by
      have hk' : c (i + 1) - c i = k⁻¹ • (S.pos y - S.pos r.1.1) := by rw [hk, smul_smul, inv_mul_cancel₀ k0.ne', one_smul]
      rcases le_total 0 (γ + β * k) with h3 | h3
      · refine cone a2 a1 a3 a2 a3 nx nxy nxy (add_nonneg hα hβ) le_rfl (mul_nonneg h3 (inv_nonneg.2 k0.le)) ?_
        rw [e1, hk']; module
      · refine cone (β := -((γ + β * k) * k⁻¹)) a2 a1 a3 a2 a3 nx nxy nxy (add_nonneg hα hβ) ?_ le_rfl ?_
        · have := mul_nonneg (neg_nonneg.2 h3) (inv_nonneg.2 k0.le); linarith
        · rw [e1, hk']; module
    constructor <;> linarith
  · have e' : r'.1 = (r.1.1, y) := by
      rcases hl.2 with ⟨h2, -⟩ | ⟨-, e⟩
      exacts [absurd h2 hy, e]
    rw [e']
    have hx := r.2.2.1
    have hv := r.2.1
    -- the edges of the triangle at the vertex
    have both : ∀ {s : S.T} {v' : S.V} {α β γ : ℝ}, (∃ k, S.tri s k = r.1.1) → (∃ k, S.tri s k = v') → v' ∈ S.on M → 0 ≤ α → 0 ≤ β → 0 ≤ γ →
        α • (S.pos r.1.2 - S.pos r.1.1) + β • (S.pos y - S.pos r.1.1) = γ • (S.pos v' - S.pos r.1.1) → α = 0 ∧ β = 0 := by
      intro s v' α β γ s1 s2 hv' hα hβ hγ he
      exact ⟨cone a2 a1 a3 s1 s2 nx nxy (fun e => hx (e ▸ hv')) hα hβ hγ he,
        cone a2 a3 a1 s1 s2 nvy.symm nxy.symm (fun e => hy (e ▸ hv')) hβ hα hγ (by rw [add_comm]; exact he)⟩
    have fwd : ∀ {τ : ℝ}, 0 ≤ τ → τ < 1 → S.pos r.1.1 = pt (c i) (c (i + 1)) τ → ∀ {α β γ : ℝ}, 0 ≤ α → 0 ≤ β → 0 ≤ γ →
        α • (S.pos r.1.2 - S.pos r.1.1) + β • (S.pos y - S.pos r.1.1) = γ • (c (i + 1) - c i) → α = 0 ∧ β = 0 := by
      intro τ t0 t1 e α β γ hα hβ hγ he
      obtain ⟨s, v', x', τ', hs, hv', s0, s1, e2⟩ := h.next_edge hv t0 t1 e
      obtain ⟨b1, b2, -⟩ := hs.at
      have p := sub_pos.2 s0
      refine both b1 b2 hv' hα hβ (mul_nonneg hγ (inv_nonneg.2 p.le)) (he.trans ?_)
      have : S.pos v' - S.pos r.1.1 = (τ' - τ) • (c (i + 1) - c i) := by rw [e2, e]; unfold pt; module
      rw [this, smul_smul, mul_assoc, inv_mul_cancel₀ p.ne', mul_one]
    have bwd : ∀ {τ : ℝ}, 0 < τ → τ ≤ 1 → S.pos r.1.1 = pt (c i) (c (i + 1)) τ → ∀ {α β γ : ℝ}, 0 ≤ α → 0 ≤ β → γ ≤ 0 →
        α • (S.pos r.1.2 - S.pos r.1.1) + β • (S.pos y - S.pos r.1.1) = γ • (c (i + 1) - c i) → α = 0 ∧ β = 0 := by
      intro τ t0 t1 e α β γ hα hβ hγ he
      obtain ⟨s, v', x', τ', hs, hv', s0, s1, e2⟩ := h.prev_edge hv t0 t1 e
      obtain ⟨b1, b2, -⟩ := hs.at
      have p := sub_pos.2 s1
      refine both b2 b1 hv' hα hβ (mul_nonneg (neg_nonneg.2 hγ) (inv_nonneg.2 p.le)) (he.trans ?_)
      have : S.pos v' - S.pos r.1.1 = -(τ - τ') • (c (i + 1) - c i) := by rw [e2, e]; unfold pt; module
      rw [this, smul_smul]
      congr 1
      rw [mul_neg, mul_assoc, inv_mul_cancel₀ p.ne']; ring
    refine exists_functional fun α β γ hα hβ he => ?_
    rcases h1 with ⟨rfl, b1, rfl, b2⟩ | ⟨rfl, b1, b2, b3, b4⟩
    · refine fwd le_rfl one_pos (by rw [pt_zero]; exact b1) hα hβ ?_ he
      have h3 := congrArg (g i) he
      have h4 := hs hy rfl
      simp only [map_add, map_smul, map_sub, smul_eq_mul, b1] at h3
      by_contra hγ
      nlinarith [mul_nonneg hα (sub_nonneg.2 b2), mul_nonneg hβ (sub_nonneg.2 h4), mul_pos (neg_pos.2 (not_le.1 hγ)) (sub_pos.2 (h.wall i).1)]
    · rcases le_total γ 0 with hγ | hγ
      · exact bwd (by linarith) (by linarith) b1 hα hβ hγ he
      · rcases b2.lt_or_eq with b2 | rfl
        · exact fwd (by linarith) (by linarith) b1 hα hβ hγ he
        · refine bwd (by linarith) (by linarith) b1 hα hβ ?_ he
          rw [sub_zero, pt_one] at b1
          have h3 := congrArg (g (i + 1)) he
          have h4 := hs' hy rfl rfl
          have h5 := b4 rfl
          simp only [map_add, map_smul, map_sub, smul_eq_mul, b1] at h3
          by_contra hγ
          nlinarith [mul_nonneg hα (sub_pos.2 h5).le, mul_nonneg hβ (sub_nonneg.2 h4), mul_pos (not_le.1 hγ) (sub_pos.2 (h.wall i).2)]

/-- **The edges into the surface at a corner cross its plane once.** -/
theorem crossing {nx : Rung S.tri (S.on M) → Rung S.tri (S.on M)} {t : Rung S.tri (S.on M) → S.T} {y : Rung S.tri (S.on M) → S.V}
    (hl : ∀ r, Leads S.tri (S.on M) r (nx r) (t r) (y r)) (hinj : Function.Injective nx)
    (orbit : ∀ O : Set (Rung S.tri (S.on M)), O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ) (i : Fin 3) :
    ∃ w, S.pos w.1.1 = c i ∧ g i (S.pos w.1.2) = g i (c i) ∧ (S.pos (nx w).1.1 = c i ∧ g i (c i) < g i (S.pos (nx w).1.2)) ∧
      (∀ r, S.pos r.1.1 = c i → g i (c i) < g i (S.pos r.1.2) → S.pos (nx r).1.1 = c i → g i (c i) < g i (S.pos (nx r).1.2)) ∧
      (∀ r, S.pos r.1.1 = c i → g i (S.pos r.1.2) < g i (c i) → S.pos (nx r).1.1 = c i ∧ g i (S.pos (nx r).1.2) ≤ g i (c i)) ∧
      ∀ r, S.pos r.1.1 = c i → g i (S.pos r.1.2) = g i (c i) → r = w := by
  have ex : ∀ i, ∃ r : Rung S.tri (S.on M), S.pos r.1.1 = c i := by
    intro i
    obtain ⟨⟨p, p'⟩, he, e⟩ := h.corner i
    obtain ⟨t, v, y, x, ht, e1, -, hv, hy⟩ := h.is_of_mem he
    have hx := (h.rim.edge ht hv hy).2
    exact ⟨⟨(v, x), hv, hx, (h.rim.rung hv hx).2 (ht.rot.rot.edge (Finset.mem_univ t))⟩, e1.trans e⟩
  have stay : ∀ r, S.pos r.1.1 = c i → S.pos (nx r).1.1 = c i → y r ∉ S.on M ∧ (nx r).1 = (r.1.1, y r) := by
    intro r h1 h2
    rcases (hl r).2 with ⟨h3, h4⟩ | h3
    · rw [h4] at h2
      exact absurd (S.pos_injective (h1.trans h2.symm)) ((hl r).1.rot.ne S.tri_injective)
    · exact h3
  have im : ∀ {t v}, (∃ k, S.tri t k = v) → S.pos v ∈ S.hl t := by
    rintro t v ⟨k, rfl⟩; exact subset_convexHull ℝ _ ⟨k, rfl⟩
  obtain ⟨w, w1, w2, w3, w4, w5, w6⟩ := exists_crossing hinj orbit (A := {r | S.pos r.1.1 = c i}) (val := fun r => g i (S.pos r.1.2) - g i (c i))
    (ex i) (fun h1 => by
      obtain ⟨r, hr⟩ := ex (i + 1)
      have h2 : S.pos r.1.1 = c i := h1.ge (Set.mem_univ r)
      exact (by decide : ∀ i : Fin 3, i + 1 ≠ i) i (h.corner_eq (hr.symm.trans h2)))
    (fun r h1 h2 => by
      rcases (hl r).2 with ⟨h3, h4⟩ | ⟨-, h4⟩
      · simp only [Set.mem_setOf_eq, h4] at h2 ⊢
        exact sub_neg.2 (h.into (hl r).1.rot r.2.1 h2)
      · simp only [Set.mem_setOf_eq, h4] at h1 h2; exact absurd h2 h1)
    (fun r h1 h2 => by
      rcases (hl r).2 with ⟨h3, h4⟩ | ⟨-, h4⟩
      · exact sub_pos.2 (h.out (hl r).1.rot h3 h1)
      · simp only [Set.mem_setOf_eq, h4] at h1 h2; exact absurd h1 h2)
    (fun r h1 h2 => by
      obtain ⟨-, h4⟩ := stay r h1 h2
      obtain ⟨a1, -, a3⟩ := (hl r).1.at
      simp only [h4]
      rcases h.one i (t r) with h5 | h5
      · have b1 := h5 _ (im a1); have b3 := h5 _ (im a3)
        constructor <;> rintro ⟨h6, h7⟩ <;> linarith
      · have b1 := h5 _ (im a1); have b3 := h5 _ (im a3)
        constructor <;> rintro ⟨h6, h7⟩ <;> linarith)
    (fun r h1 s h2 h3 h4 => by
      obtain ⟨a1, a2, -⟩ := (hl r).1.at
      obtain ⟨b1, b2, -⟩ := (hl s).1.at
      have ev : r.1.1 = s.1.1 := S.pos_injective (h1.trans h2.symm)
      by_contra hne
      have ex : r.1.2 ≠ s.1.2 := fun e => hne (Subtype.ext (Prod.ext ev e))
      obtain ⟨d, hd⟩ := h.ray i
      obtain ⟨σ, s0, s1⟩ := hd (t r) (h1 ▸ im a2) _ (im a1) (sub_eq_zero.1 h3)
      obtain ⟨σ', s0', s1'⟩ := hd (t s) (h2 ▸ im b2) _ (im b1) (sub_eq_zero.1 h4)
      have nr := (hl r).1.ne S.tri_injective
      have ns := (hl s).1.ne S.tri_injective
      have h5 : σ' = 0 := cone a2 a1 a2 (ev ▸ b2) b1 nr nr ex s0' le_rfl s0 (β := 0) (by
        have h1' : S.pos r.1.1 = c i := h1
        rw [s1, s1', h1']; module)
      rw [h5, zero_smul, add_zero] at s1'
      exact ns (S.pos_injective (s1'.trans (Eq.symm h2))))
  refine ⟨w, w1, sub_eq_zero.1 w2, ⟨w3.1, sub_pos.1 w3.2⟩, fun r h1 h2 h3 => sub_pos.1 (w4 r h1 (sub_pos.2 h2) h3), fun r h1 h2 => ?_,
    fun r h1 h2 => w6 r h1 (sub_eq_zero.2 h2)⟩
  obtain ⟨h3, h4⟩ := w5 r h1 (sub_neg.2 h2)
  exact ⟨h3, sub_nonpos.1 h4⟩

/-- **The edges into the surface, in their cyclic order, are a band along the triangle.** -/
theorem exists_band {nx : Rung S.tri (S.on M) → Rung S.tri (S.on M)} (hnx : ∀ r, ∃ t y, Leads S.tri (S.on M) r (nx r) t y)
    (hinj : Function.Injective nx) (orbit : ∀ O : Set (Rung S.tri (S.on M)), O.Nonempty → (∀ r ∈ O, nx r ∈ O) → O = Set.univ) :
    ∃ (sd : Rung S.tri (S.on M) → Fin 3) (u : Rung S.tri (S.on M) → Bool) (E : Rung S.tri (S.on M) → ℕ) (lam : Rung S.tri (S.on M) → ℝ)
      (f : Rung S.tri (S.on M) → (Fin 3 → ℝ) →ₗ[ℝ] ℝ),
      PlaneBand nx c g sd u E (fun r => S.pos r.1.1) (fun r => S.pos r.1.2 - S.pos r.1.1) lam f := by
  choose t y hl using hnx
  choose u sd lam hloc using h.exists_loc
  choose w w1 w2 w3 w4 w5 w6 using h.crossing hl hinj orbit
  have cs : ∀ b : Bool, b = true ∨ b = false := by decide
  have eqs : ∀ {r b i l}, Loc c g r b i l → u r = b ∧ sd r = i ∧ lam r = l := fun h1 => h.loc_unique (hloc _) h1
  have lw : ∀ i, Loc c g (w i) true i 0 := fun i => .inl ⟨rfl, w1 i, rfl, (w2 i).ge⟩
  -- the steps
  have up : ∀ {r}, u r = true → S.pos r.1.1 = c (sd r) ∧ g (sd r) (c (sd r)) ≤ g (sd r) (S.pos r.1.2) ∧ lam r = 0 := by
    intro r hu
    rcases hloc r with ⟨-, a1, a2, a3⟩ | ⟨h1, -⟩
    · exact ⟨a1, a3, a2⟩
    · rw [hu] at h1; exact absurd h1 (by decide)
  have down : ∀ {r}, u r = false → S.pos r.1.1 = pt (c (sd r)) (c (sd r + 1)) (1 - lam r) ∧ 0 ≤ lam r ∧ lam r < 1 ∧
      (lam r = 0 → g (sd r + 1) (S.pos r.1.2) < g (sd r + 1) (c (sd r + 1))) := by
    intro r hu
    rcases hloc r with ⟨h1, -⟩ | ⟨-, a⟩
    · rw [hu] at h1; exact absurd h1 (by decide)
    · exact a
  have side : ∀ {r}, y r ∈ S.on M → u (nx r) = false ∧ sd (nx r) = sd r := by
    intro r hy
    obtain ⟨-, ⟨l', h1⟩, -⟩ := h.step_side (hl r) hy (hloc r)
    exact ⟨(eqs h1).1, (eqs h1).2.1⟩
  have same : ∀ {r}, y r ∉ S.on M → (nx r).1 = (r.1.1, y r) := by
    intro r hy
    rcases (hl r).2 with ⟨h2, -⟩ | ⟨-, e⟩
    exacts [absurd h2 hy, e]
  have fan_up : ∀ {r}, y r ∉ S.on M → u r = true → S.pos (nx r).1.1 = c (sd r) ∧ g (sd r) (c (sd r)) < g (sd r) (S.pos (nx r).1.2) := by
    intro r hy hu
    obtain ⟨a1, a2, -⟩ := up hu
    have b1 : S.pos (nx r).1.1 = c (sd r) := by rw [same hy]; exact a1
    refine ⟨b1, ?_⟩
    rcases a2.lt_or_eq with a2 | a2
    · exact w4 _ r a1 a2 b1
    · have := w6 _ r a1 a2.symm
      have h3 := (w3 (sd r)).2
      rwa [← this] at h3
  have fan_down : ∀ {r}, y r ∉ S.on M → u r = false → lam r = 0 → S.pos (nx r).1.1 = c (sd r + 1) ∧
      g (sd r + 1) (S.pos (nx r).1.2) ≤ g (sd r + 1) (c (sd r + 1)) := by
    intro r hy hu h0
    obtain ⟨a1, -, -, a4⟩ := down hu
    exact w5 _ r (by rw [a1, h0, sub_zero, pt_one]) (a4 h0)
  have arcs : ThreeArcs nx w sd u := by
    refine ⟨hinj, orbit, fun i => ⟨(eqs (lw i)).1, (eqs (lw i)).2.1, ?_⟩, fun {r} hu => ?_, fun {r} hu => ?_⟩
    · exact (eqs (r := nx (w i)) (.inl ⟨rfl, (w3 i).1, rfl, (w3 i).2.le⟩)).1
    · by_cases hy : y r ∈ S.on M
      · obtain ⟨h1, h2⟩ := side hy
        exact ⟨h2, fun e => by rw [e, (eqs (lw _)).1] at h1; exact absurd h1 (by decide)⟩
      · obtain ⟨h1, h2⟩ := fan_up hy hu
        exact ⟨(eqs (r := nx r) (.inl ⟨rfl, h1, rfl, h2.le⟩)).2.1, fun e => by rw [e, w2] at h2; exact lt_irrefl _ h2⟩
    · by_cases hy : y r ∈ S.on M
      · exact .inl (side hy)
      · obtain ⟨a1, a2, a3, a4⟩ := down hu
        rcases a2.lt_or_eq with a2 | a2
        · obtain ⟨h1, h2, -⟩ := eqs (r := nx r) (b := false) (i := sd r) (l := lam r)
            (.inr ⟨rfl, by rw [same hy]; exact a1, a2.le, a3, fun h0 => absurd h0 a2.ne'⟩)
          exact .inl ⟨h1, h2⟩
        · obtain ⟨h1, h2⟩ := fan_down hy hu a2.symm
          rcases h2.lt_or_eq with h2 | h2
          · obtain ⟨h1, h2, -⟩ := eqs (r := nx r) (b := false) (i := sd r) (l := 0)
              (.inr ⟨rfl, by rw [sub_zero, pt_one]; exact h1, le_rfl, one_pos, fun _ => h2⟩)
            exact .inl ⟨h1, h2⟩
          · exact .inr (w6 _ _ h1 h2)
  obtain ⟨E, E0, E1, E2, E3, E4, E5, E6, E7, E8, E9⟩ := arcs.exists_exponent
  have hf : ∀ r, ∃ f : (Fin 3 → ℝ) →ₗ[ℝ] ℝ, f (c (sd r + 1) - c (sd r)) = 0 ∧ 0 < f (S.pos r.1.2 - S.pos r.1.1) ∧
      0 < f (S.pos (nx r).1.2 - S.pos (nx r).1.1) := fun r => by
    refine h.exists_fun (hl r) (hloc r) (fun hy hu => ?_) (fun hy h0 hu => ?_)
    · have := (fan_up hy hu).2.le
      rwa [same hy] at this
    · have := (fan_down hy hu h0).2
      rwa [same hy] at this
  choose f f1 f2 f3 using hf
  refine ⟨sd, u, E, lam, f, ⟨h.wall, fun {r} hu => ?_, fun {r} hu => ?_, fun hu => (arcs.up hu).1, fun {r} hu => ?_, fun i => ?_⟩⟩
  · obtain ⟨a1, a2, a3⟩ := up hu
    refine ⟨a1, by rw [map_sub, a1]; exact sub_nonneg.2 a2, fun h0 => ?_, a3⟩
    have h1 := w2 (sd r)
    rw [← E1 r hu h0] at h1
    rw [map_sub, a1, h1, sub_self]
  · obtain ⟨a1, a2, a3, a4⟩ := down hu
    refine ⟨a1.trans (by unfold pt; module), a2, a3, fun h0 => ?_, E2 r hu⟩
    have h1 : S.pos r.1.1 = c (sd r + 1) := by rw [a1, h0, sub_zero, pt_one]
    rw [map_sub, h1]; exact sub_neg.2 (a4 h0)
  · rcases arcs.down hu with h1 | h1
    · exact .inl h1
    · rw [h1]; exact .inr ⟨(arcs.start _).1, (arcs.start _).2.1, E0 _⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · rintro r ⟨hu, rfl⟩
      rcases cs (u (nx r)) with h1 | h1
      · exact .inl ⟨⟨h1, (arcs.up hu).1⟩, E3 hu h1⟩
      · refine .inr ⟨⟨h1, (arcs.up hu).1⟩, E4 hu h1, ?_⟩
        have hy : y r ∈ S.on M := by
          by_contra hy
          obtain ⟨h2, h3⟩ := fan_up hy hu
          have := (eqs (r := nx r) (.inl ⟨rfl, h2, rfl, h3.le⟩)).1
          rw [h1] at this; exact absurd this (by decide)
        obtain ⟨e', -, -, -, k, -, hk⟩ := h.step_side (hl r) hy (hloc r)
        refine ⟨-k, ?_⟩
        rw [e', neg_smul, ← hk]; module
    · rintro r s ⟨h1, h2⟩ ⟨h3, h4⟩ h5; exact E6 (h1.trans h3.symm) (h2.trans h4.symm) h5
    · rintro r s ⟨h1, h2⟩ ⟨h3, h4⟩ h5; exact E7 h1 h3 (h2.trans h4.symm) h5
    · rintro r s ⟨h1, h2⟩ ⟨h3, h4⟩ h5; exact E6 (h1.trans h3.symm) (h2.trans h4.symm) h5
    · rintro r ⟨h1, -⟩; exact E5 h1
    · rintro r s ⟨h1, h2⟩ ⟨h3, h4⟩ h5; exact E8 h1 h3 (h2.trans h4.symm) h5
    · rintro r s ⟨h1, h2⟩ ⟨h3, h3'⟩ ⟨h4, h5⟩; exact E9 h1 h3 h4 (h2.trans h5.symm)
    · rintro r hr
      obtain rfl : sd r = i := by rcases hr with hr | hr <;> exact hr.2
      exact ⟨f1 r, f2 r, f3 r⟩

end Ready

end SeifertSurface

end QOU.MathlibExt.PL
