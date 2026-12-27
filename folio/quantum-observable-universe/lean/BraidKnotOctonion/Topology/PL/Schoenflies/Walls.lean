/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Schoenflies.Rim

set_option autoImplicit false

/-!
# Walls over the edges of a moving polygon

* `Triangles.exists_moved` : for a short time a triangulation with moving vertices stays a triangulation, and a homeomorphism
  of space carries the old triangles to the new ones.
* `hull_eq_wall` : when an edge stays parallel, the wall over it is the convex hull of its four corners.
* `Triangles.disjoint_edges` : edges of a triangulation without a common vertex are disjoint.
-/

namespace QOU.MathlibExt.PL

open Finset Shelling Topology

variable {T : Type} [Fintype T] [DecidableEq T]

omit [DecidableEq T] in
/-- **Moving the vertices of a triangulation.** -/
theorem Triangles.exists_moved (Δ : Triangles T) (d : (Fin 3 → ℝ) → Fin 3 → ℝ) : ∃ δ > 0, ∀ τ : ℝ, 0 ≤ τ → τ < δ →
    ∃ (H : (Fin 3 → ℝ) ≃ (Fin 3 → ℝ)) (Δ' : Triangles T), Δ'.P = (fun t k => Δ.P t k + τ • d (Δ.P t k)) ∧
      (∀ t, H '' convexHull ℝ (Set.range (Δ.P t)) = convexHull ℝ (Set.range (Δ'.P t))) ∧
        ∀ t k u l, Δ'.P t k = Δ'.P u l → Δ.P t k = Δ.P u l := by
  rcases isEmpty_or_nonempty T with hT | hT
  · exact ⟨1, one_pos, fun τ _ _ => ⟨Equiv.refl _, Δ, funext fun t => isEmptyElim t, fun t => isEmptyElim t, fun t => isEmptyElim t⟩⟩
  obtain ⟨δ₁, h1, hδ₁⟩ := Δ.exists_move d
  obtain ⟨δ₂, h2, hδ₂⟩ := exists_vector_move (s := fun t => univ.image (Δ.tri t)) Δ.meets fun v => d v.1
  refine ⟨min δ₁ δ₂, lt_min h1 h2, fun τ hτ hτ' => ?_⟩
  obtain ⟨H, -, hH⟩ := hδ₁ τ hτ (hτ'.trans_le (min_le_left _ _))
  obtain ⟨K, -, hK⟩ := hδ₂ τ hτ (hτ'.trans_le (min_le_right _ _))
  obtain ⟨Δ', hP, hin⟩ := exists_triangles (f := fun v : {x // x ∈ Δ.vts} => v.1 + τ • d v.1) (tri := Δ.tri)
    (fun t k l h => Δ.injective t (congrArg Subtype.val h)) (fun x y h => Δ.coh (Prod.ext
      (congrArg (fun e => e.1.1) h) (congrArg (fun e => e.2.1) h))) fun t u w w' hw hw' h =>
        Δ.meets t u w w' hw hw' (K.injective (by rw [hK t w hw, hK u w' hw']; exact h))
  refine ⟨H, Δ', hP, fun t => by rw [hH, hP]; rfl, fun t k u l h => ?_⟩
  rw [hP] at h
  exact congrArg Subtype.val (hin t k u l h)

omit [Fintype T] [DecidableEq T] in
/-- **Edges without a common vertex are disjoint.** -/
lemma Triangles.disjoint_edges [Fintype T] (Q : Triangles T) {a b a' b' : Fin 3 → ℝ}
    (h : ∃ t, a ∈ Set.range (Q.P t) ∧ b ∈ Set.range (Q.P t)) (h' : ∃ t, a' ∈ Set.range (Q.P t) ∧ b' ∈ Set.range (Q.P t))
    (hd : ({a, b} ∩ {a', b'} : Set (Fin 3 → ℝ)) = ∅) : Disjoint (segment ℝ a b) (segment ℝ a' b') := by
  rw [Set.disjoint_left]
  intro x hx hx'
  rw [← convexHull_pair] at hx hx'
  obtain ⟨t, h1, h2⟩ := h
  obtain ⟨u, h1', h2'⟩ := h'
  have s1 : ({a, b} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P t) := by rintro _ (rfl | rfl) <;> assumption
  have s2 : ({a', b'} : Set (Fin 3 → ℝ)) ⊆ Set.range (Q.P u) := by rintro _ (rfl | rfl) <;> assumption
  have m1 := Q.meet t u x (convexHull_mono s1 hx) (convexHull_mono s2 hx')
  have m2 := inter_hull (Q.frame t) Set.inter_subset_left s1 m1 hx
  have m3 := inter_hull (Q.frame u) (fun y hy => hy.1.2) s2 m2 hx'
  have : (Set.range (Q.P t) ∩ Set.range (Q.P u) ∩ {a, b} ∩ {a', b'} : Set (Fin 3 → ℝ)) = ∅ := by
    rw [Set.inter_assoc, hd, Set.inter_empty]
  rw [this, convexHull_empty] at m3
  exact m3

variable {d : (Fin 3 → ℝ) → Fin 3 → ℝ} {a b y : Fin 3 → ℝ} {τ k : ℝ}

lemma wall_swap (a b : Fin 3 → ℝ) (τ : ℝ) : wall d b a τ = wall d a b τ := by
  have : ∀ a b, wall d b a τ ⊆ wall d a b τ := by
    rintro a b _ ⟨t, s, h1, h2, h3, h4, rfl⟩
    exact ⟨1 - t, s, by linarith, by linarith, h3, h4, by module⟩
  exact (this a b).antisymm (this b a)

/-- **The wall over an edge that stays parallel is a trapezoid.** -/
theorem hull_eq_wall (hτ : 0 < τ) (hk : d b - d a = k • (b - a)) (h1 : 0 < 1 + τ * k) :
    convexHull ℝ {a, b, a + τ • d a, b + τ • d b} = wall d a b τ := by
  have hdb : d b = d a + k • (b - a) := by rw [← hk]; abel
  ext y
  constructor
  · intro hy
    obtain ⟨i, j, m, l, i0, j0, m0, l0, hs, rfl⟩ := exists_of_mem_hull_four hy
    have hp : 0 < 1 + (m + l) * τ * k := by
      rcases le_total 0 k with hk0 | hk0
      · have := mul_nonneg (mul_nonneg (add_nonneg m0 l0) hτ.le) hk0; linarith
      · have : (m + l) * (τ * (-k)) ≤ 1 * (τ * (-k)) := mul_le_mul_of_nonneg_right (by linarith) (mul_nonneg hτ.le (neg_nonneg.2 hk0))
        nlinarith
    have e : ((j + l + τ * l * k) / (1 + (m + l) * τ * k)) * (1 + (m + l) * τ * k) = j + l + τ * l * k := div_mul_cancel₀ _ hp.ne'
    refine ⟨(j + l + τ * l * k) / (1 + (m + l) * τ * k), (m + l) * τ, div_nonneg ?_ hp.le, (div_le_one hp).2 ?_,
      mul_nonneg (add_nonneg m0 l0) hτ.le, mul_le_of_le_one_left hτ.le (by linarith), ?_⟩
    · have := mul_nonneg l0 h1.le; nlinarith
    · have := mul_nonneg m0 h1.le; nlinarith
    · set t := (j + l + τ * l * k) / (1 + (m + l) * τ * k)
      have hi : i = 1 - j - m - l := by linarith
      calc _ = a + (j + l + τ * l * k) • (b - a) + ((m + l) * τ) • d a := by rw [hdb, hi]; module
        _ = a + (t * (1 + (m + l) * τ * k)) • (b - a) + ((m + l) * τ) • d a := by rw [e]
        _ = _ := by rw [hdb]; module
  · rintro ⟨t, s, t0, t1, s0, s1, rfl⟩
    have e : s / τ * τ = s := div_mul_cancel₀ _ hτ.ne'
    have q0 : 0 ≤ s / τ := div_nonneg s0 hτ.le
    have q1 : s / τ ≤ 1 := (div_le_one hτ).2 s1
    set σ := s / τ
    have mem : ∀ z ∈ ({a, b, a + τ • d a, b + τ • d b} : Set (Fin 3 → ℝ)), z ∈ convexHull ℝ {a, b, a + τ • d a, b + τ • d b} :=
      fun z hz => subset_convexHull ℝ _ hz
    have hc := convex_convexHull ℝ ({a, b, a + τ • d a, b + τ • d b} : Set (Fin 3 → ℝ))
    have m1 := hc (mem a (by simp)) (mem b (by simp)) (by linarith : 0 ≤ 1 - t) t0 (by ring)
    have m2 := hc (mem (a + τ • d a) (by simp)) (mem (b + τ • d b) (by simp)) (by linarith : 0 ≤ 1 - t) t0 (by ring)
    have := hc m1 m2 (by linarith : 0 ≤ 1 - σ) q0 (by ring)
    rw [← e]
    convert this using 1
    module

end QOU.MathlibExt.PL
