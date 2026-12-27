/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Prism

set_option autoImplicit false

/-!
# Drums: two flat discs joined by a wall

A triangulated surface with labelled vertices has two positions `p` and `q` in space. The **drum**
The drum consists of the triangles of `X` in both positions, and of a wall
`conv {p a, p b, q a, q b}` over each boundary edge `(a, b)`.

`exists_drum_move`: let the first position be flat and let the second one be the same, one level higher.
Move the vertices by small amounts such that each upper boundary edge stays parallel to the lower one. Then a
piecewise-linear homeomorphism of space carries the drum to the new one.

**Why.** A wall is a trapezoid, and a diagonal cuts it into two triangles (`hull_trapezoid`). These, and the
lower and upper triangles, are faces of staircase simplices of the prism.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling

lemma mem_hull_three {a b c : Fin 3 → ℝ} {i j k : ℝ} (hi : 0 ≤ i) (hj : 0 ≤ j) (hk : 0 ≤ k)
    (h : i + j + k = 1) : i • a + j • b + k • c ∈ convexHull ℝ {a, b, c} := by
  have := (convex_convexHull ℝ {a, b, c}).sum_mem (t := (univ : Finset (Fin 3))) (w := ![i, j, k]) (z := ![a, b, c])
    (by intro l _; fin_cases l <;> assumption) (by rw [Fin.sum_univ_three]; exact h)
    (by intro l _; apply subset_convexHull; fin_cases l <;> simp)
  rwa [Fin.sum_univ_three] at this

lemma exists_of_mem_hull_four {a b c d x : Fin 3 → ℝ} (h : x ∈ convexHull ℝ {a, b, c, d}) :
    ∃ i j k l : ℝ, 0 ≤ i ∧ 0 ≤ j ∧ 0 ≤ k ∧ 0 ≤ l ∧ i + j + k + l = 1 ∧ i • a + j • b + k • c + l • d = x := by
  have hs : ({a, b, c, d} : Set (Fin 3 → ℝ)) = ![a, b, c, d] '' ((univ : Finset (Fin 4)) : Set (Fin 4)) := by
    rw [coe_univ, Set.image_univ]
    ext y
    constructor
    · rintro (rfl | rfl | rfl | rfl)
      exacts [⟨0, rfl⟩, ⟨1, rfl⟩, ⟨2, rfl⟩, ⟨3, rfl⟩]
    · rintro ⟨i, rfl⟩
      fin_cases i <;> simp
  rw [hs, mem_hull_iff] at h
  obtain ⟨w, hw, rfl⟩ := h
  refine ⟨w 0, w 1, w 2, w 3, hw.1 _, hw.1 _, hw.1 _, hw.1 _, ?_, ?_⟩
  · rw [← hw.2.1, Fin.sum_univ_four]
  · unfold realize; rw [Fin.sum_univ_four]; rfl

/-- **A diagonal cuts a trapezoid into two triangles.** -/
lemma hull_trapezoid {a b c d : Fin 3 → ℝ} {r : ℝ} (hr : 0 ≤ r) (h : d - c = r • (b - a)) :
    convexHull ℝ {a, b, c, d} = convexHull ℝ {a, b, d} ∪ convexHull ℝ {a, c, d} := by
  apply Set.Subset.antisymm
  · intro x hx
    obtain ⟨i, j, k, l, hi, hj, hk, hl, h1, rfl⟩ := exists_of_mem_hull_four hx
    have hc : c = d - r • (b - a) := by rw [← h]; module
    rcases le_total (k * r) j with hkj | hkj
    · left
      have := mem_hull_three (a := a) (b := b) (c := d) (i := i + k * r) (j := j - k * r) (k := l + k)
        (by positivity) (by linarith) (by positivity) (by linarith)
      convert this using 1
      rw [hc]; module
    · right
      have hr0 : 0 < r ∨ j = 0 := by
        rcases hr.lt_or_eq with h | h
        · exact Or.inl h
        · right; rw [← h, mul_zero] at hkj; linarith
      rcases hr0 with hr0 | rfl
      · have hjr : j / r ≤ k := (div_le_iff₀ hr0).2 hkj
        have := mem_hull_three (a := a) (b := c) (c := d) (i := i + j) (j := k - j / r) (k := l + j / r)
          (by positivity) (by linarith) (by positivity) (by linarith)
        convert this using 1
        have e : j • (b - a) = (j / r) • (d - c) := by rw [h, smul_smul, div_mul_cancel₀ _ hr0.ne']
        have e2 : j • b = j • a + (j / r) • (d - c) := by rw [← e]; module
        rw [e2]; module
      · have := mem_hull_three (a := a) (b := c) (c := d) hi hk hl (by linarith)
        convert this using 1
        module
  · exact Set.union_subset (convexHull_mono (by intro y; simp; tauto)) (convexHull_mono (by intro y; simp; tauto))

variable {V T : Type} [DecidableEq V]

variable [Fintype V] [DecidableEq T] {tri : T → Fin 3 → V} {X : Finset T} {p : V → Fin 3 → ℝ}
  {e : Fin 3 → ℝ} {φ : (Fin 3 → ℝ) →ₗ[ℝ] ℝ}

/-- **Small moves of a prism that keep its walls flat.** -/
theorem exists_drum_move (hφ : φ e = 1) (hp : ∀ v, φ (p v) = 0)
    (h : ∀ t ∈ X, ∀ u ∈ X, MeetsProperly p (univ.image (tri t)) (univ.image (tri u))) (d₀ d₁ : V → Fin 3 → ℝ) :
    ∃ δ > 0, ∀ t : ℝ, 0 ≤ t → t < δ →
      (∀ a b, (a, b) ∈ bd tri X → ∃ r : ℝ, 0 ≤ r ∧
        (p b + e + t • d₁ b) - (p a + e + t • d₁ a) = r • ((p b + t • d₀ b) - (p a + t • d₀ a))) →
      ∃ H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ), IsPLHomeo ℝ H ∧
        (∀ s ∈ X, H '' convexHull ℝ (Set.range fun k => p (tri s k)) =
          convexHull ℝ (Set.range fun k => p (tri s k) + t • d₀ (tri s k))) ∧
        (∀ s ∈ X, H '' convexHull ℝ (Set.range fun k => p (tri s k) + e) =
          convexHull ℝ (Set.range fun k => p (tri s k) + e + t • d₁ (tri s k))) ∧
        ∀ a b, (a, b) ∈ bd tri X → H '' convexHull ℝ {p a, p b, p a + e, p b + e} =
          convexHull ℝ {p a + t • d₀ a, p b + t • d₀ b, p a + e + t • d₁ a, p b + e + t • d₁ b} := by
  rcases X.eq_empty_or_nonempty with rfl | ⟨t₀, ht₀⟩
  · exact ⟨1, one_pos, fun t _ _ _ => ⟨Equiv.refl _, ⟨IsPL.id ℝ, IsPL.id ℝ⟩, by simp, by simp, by simp [bd, dirs]⟩⟩
  haveI : Nonempty {t // t ∈ X} := ⟨⟨t₀, ht₀⟩⟩
  letI : LinearOrder V := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  let d : V × Fin 2 → Fin 3 → ℝ := fun v => if v.2 = 0 then d₀ v.1 else d₁ v.1
  obtain ⟨δ, h0, hδ⟩ := exists_prism_move (A := fun t : {t // t ∈ X} => univ.image (tri t)) hφ hp
    (fun t u => h t t.2 u u.2) d
  refine ⟨δ, h0, fun t ht0 ht hr => ?_⟩
  obtain ⟨H, hH, hF⟩ := hδ t ht0 ht
  suffices hall : _ ∧ _ ∧ _ from ⟨H, hH, hall⟩
  set p' : V → Fin 3 → ℝ := fun v => p v + t • d₀ v with hp'
  set q' : V → Fin 3 → ℝ := fun v => p v + e + t • d₁ v with hq'
  have pos0 : ∀ v, prismPos p e (v, 0) = p v := fun v => rfl
  have pos1 : ∀ v, prismPos p e (v, 1) = p v + e := fun v => rfl
  have mv0 : ∀ v, prismPos p e (v, 0) + t • d (v, 0) = p' v := fun v => rfl
  have mv1 : ∀ v, prismPos p e (v, 1) + t • d (v, 1) = q' v := fun v => rfl
  have mem0 : ∀ {s x v}, (v, 0) ∈ stair (univ.image (tri s)) x ↔ v ∈ univ.image (tri s) ∧ v ≤ x := fun {s x v} => by
    simp [stair]
  have mem1 : ∀ {s x v}, (v, 1) ∈ stair (univ.image (tri s)) x ↔ v ∈ univ.image (tri s) ∧ x ≤ v := fun {s x v} => by
    simp [stair]
  -- the lower and the upper triangles
  have hlow : ∀ s ∈ X, H '' convexHull ℝ (Set.range (p ∘ tri s)) = convexHull ℝ (Set.range (p' ∘ tri s)) := fun s hs => by
    obtain ⟨x, hx⟩ : ∃ x, ∀ k, tri s k ≤ x := ⟨univ.sup' univ_nonempty (tri s), fun k => le_sup' (tri s) (mem_univ k)⟩
    have := hF ⟨s, hs⟩ x (univ.image fun k => (tri s k, 0)) fun v hv => by
      obtain ⟨k, -, rfl⟩ := mem_image.1 hv
      exact mem0.2 ⟨mem_image_of_mem _ (mem_univ k), hx k⟩
    rw [coe_image, coe_univ, Set.image_univ, ← Set.range_comp, ← Set.range_comp] at this
    exact this
  have hup : ∀ s ∈ X, H '' convexHull ℝ (Set.range ((fun v => p v + e) ∘ tri s)) =
      convexHull ℝ (Set.range (q' ∘ tri s)) := fun s hs => by
    obtain ⟨x, hx⟩ : ∃ x, ∀ k, x ≤ tri s k := ⟨univ.inf' univ_nonempty (tri s), fun k => inf'_le (tri s) (mem_univ k)⟩
    have := hF ⟨s, hs⟩ x (univ.image fun k => (tri s k, 1)) fun v hv => by
      obtain ⟨k, -, rfl⟩ := mem_image.1 hv
      exact mem1.2 ⟨mem_image_of_mem _ (mem_univ k), hx k⟩
    rw [coe_image, coe_univ, Set.image_univ, ← Set.range_comp, ← Set.range_comp] at this
    exact this
  -- a wall
  have wall : ∀ s ∈ X, ∀ a b, a ∈ univ.image (tri s) → b ∈ univ.image (tri s) → a ≤ b →
      (∃ r : ℝ, 0 ≤ r ∧ q' b - q' a = r • (p' b - p' a)) →
      H '' convexHull ℝ {p a, p b, p a + e, p b + e} = convexHull ℝ {p' a, p' b, q' a, q' b} := by
    rintro s hs a b ha hb hab ⟨r, hr0, hr⟩
    have f1 := hF ⟨s, hs⟩ b {(a, 0), (b, 0), (b, 1)} fun v hv => by
      simp only [mem_insert, mem_singleton] at hv
      rcases hv with rfl | rfl | rfl
      exacts [mem0.2 ⟨ha, hab⟩, mem0.2 ⟨hb, le_rfl⟩, mem1.2 ⟨hb, le_rfl⟩]
    have f2 := hF ⟨s, hs⟩ a {(a, 0), (a, 1), (b, 1)} fun v hv => by
      simp only [mem_insert, mem_singleton] at hv
      rcases hv with rfl | rfl | rfl
      exacts [mem0.2 ⟨ha, le_rfl⟩, mem1.2 ⟨ha, le_rfl⟩, mem1.2 ⟨hb, hab⟩]
    simp only [coe_insert, coe_singleton, Set.image_insert_eq, Set.image_singleton, pos0, pos1] at f1 f2
    rw [hull_trapezoid zero_le_one (by module : p b + e - (p a + e) = (1 : ℝ) • (p b - p a)), Set.image_union,
      hull_trapezoid hr0 hr]
    exact congrArg₂ _ f1 f2
  have hwall : ∀ a b, (a, b) ∈ bd tri X →
      H '' convexHull ℝ {p a, p b, p a + e, p b + e} = convexHull ℝ {p' a, p' b, q' a, q' b} := by
    intro a b hab
    obtain ⟨s, hs, k, hk⟩ := mem_dirs.1 (mem_bd.1 hab).1
    obtain ⟨rfl, rfl⟩ := Prod.ext_iff.1 hk
    have ha := mem_image_of_mem (tri s) (mem_univ k)
    have hb := mem_image_of_mem (tri s) (mem_univ (k + 1))
    obtain ⟨r, hr0, hr⟩ := hr _ _ hab
    rcases le_total (tri s k) (tri s (k + 1)) with hle | hle
    · exact wall s hs _ _ ha hb hle ⟨r, hr0, hr⟩
    · have := wall s hs _ _ hb ha hle ⟨r, hr0, by
        rw [← neg_sub, ← neg_sub (p' (tri s (k + 1)))]
        change -(p (tri s (k + 1)) + e + t • d₁ (tri s (k + 1)) - (p (tri s k) + e + t • d₁ (tri s k))) = _
        rw [hr, smul_neg]⟩
      have sw : ∀ a b c d : Fin 3 → ℝ, ({a, b, c, d} : Set (Fin 3 → ℝ)) = {b, a, d, c} := fun a b c d => by
        rw [Set.insert_comm, Set.pair_comm]
      rw [sw, this, sw]
  exact ⟨hlow, hup, hwall⟩

end QOU.MathlibExt.PL
