/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.TriangleComplex
import BraidKnotOctonion.Topology.PL.GenBraid.WordBridge

set_option autoImplicit false

/-!
# Nested cones over the circles of a closed braid

When all crossings of a closed braid on `n` strands are smoothed, `n` nested rectangles in the plane `z = 0` remain, one for each level.
Over the rectangle of level `a` put the cone with apex under the centre, at depth `(m + 3) a`. The cones are
disjoint: `cone_injective` says that a point of a cone determines its level and its barycentric weights.

* `realize_add`, `realize_smul`, `realize_single`, `IsBaryOn.eq_single`: weights as combinations of vertices.
* `flat n m`: the braid with `n` parallel strands and `2 m` pieces.
* `V n m`: the vertices of the surface: an apex and `2 m + 5` rim vertices for each level, and two vertices for each of `m` crossings.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set
open GeomBraid (closureRect lvl one_le_lvl lvl_injective)

section weights

variable {V E : Type*} [Fintype V] [AddCommGroup E] [Module ℝ E] {f : V → E}

lemma realize_add (t t' : V → ℝ) : realize f (t + t') = realize f t + realize f t' := by
  simp [realize, add_smul, Finset.sum_add_distrib]

lemma realize_smul (c : ℝ) (t : V → ℝ) : realize f (c • t) = c • realize f t := by
  simp [realize, mul_smul, Finset.smul_sum]

variable [DecidableEq V]

/-- The weight of a vertex. -/
def dl (v : V) : V → ℝ := Pi.single v 1

lemma realize_single (v : V) : realize f (dl v) = f v := by
  unfold realize dl
  rw [Finset.sum_eq_single v]
  · simp
  · intro b _ hb; simp [Pi.single_eq_of_ne hb]
  · simp

/-- A weight on a triangle is the combination of its three vertices. -/
lemma IsBaryOn.eq_single {t : V → ℝ} {p : Fin 3 → V} (hp : Function.Injective p)
    (h : IsBaryOn (Finset.univ.image p) t) :
    t = t (p 0) • dl (p 0) + t (p 1) • dl (p 1) + t (p 2) • dl (p 2) ∧
      t (p 0) + t (p 1) + t (p 2) = 1 := by
  have h01 : p 0 ≠ p 1 := fun e => absurd (hp e) (by decide)
  have h02 : p 0 ≠ p 2 := fun e => absurd (hp e) (by decide)
  have h12 : p 1 ≠ p 2 := fun e => absurd (hp e) (by decide)
  constructor
  · funext v
    simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
    by_cases hv : v ∈ Finset.univ.image p
    · obtain ⟨k, -, rfl⟩ := Finset.mem_image.1 hv
      fin_cases k <;> simp [dl, h01, h02, h12, h01.symm, h02.symm, h12.symm]
    · have : ∀ k, v ≠ p k := fun k e => hv (Finset.mem_image.2 ⟨k, Finset.mem_univ _, e.symm⟩)
      rw [h.2.2 v hv]
      simp [dl, this]
  · rw [← h.2.1, ← Finset.sum_subset (Finset.subset_univ (Finset.univ.image p)) fun v _ hv => h.2.2 v hv,
      Finset.sum_image fun a _ b _ e => hp e, Fin.sum_univ_three]

end weights

namespace Seifert

/-- The braid with `n` parallel strands in the plane `z = 0`, with `2 m` pieces. -/
noncomputable def flat (n m : ℕ) : GenBraid n (2 * m) where
  x j := (j.val : ℝ) / 2
  x_strictMono := fun a b h => by
    have : (a.val : ℝ) < b.val := by exact_mod_cast h
    simp only; linarith
  x_zero := by simp
  pos p _ := (-lvl p, 0)
  perm := 1
  pos_zero _ := rfl
  pos_last _ := rfl
  pos_fst_le p _ := by simp only; linarith [one_le_lvl p]

variable {n m : ℕ}

lemma flat_distinct : (flat n m).Distinct := by
  intro j u _ p p' h
  have h1 := congrArg Prod.fst h
  simp only [GenBraid.lerpYZ, flat] at h1
  exact lvl_injective (by linarith)

/-- The vertices: an apex for each level, the rim vertices, and two for each crossing. -/
abbrev V (n m : ℕ) : Type := Fin n ⊕ (Fin n × Fin (2 * m + 5)) ⊕ (Fin m × Bool)

/-- The apex of a level. -/
abbrev ap (l : Fin n) : V n m := Sum.inl l

/-- The rim vertices. -/
abbrev rim (l : Fin n) (k : Fin (2 * m + 5)) : V n m := Sum.inr (Sum.inl (l, k))

/-- The vertices of the crossings. -/
abbrev mid (s : Fin m) (b : Bool) : V n m := Sum.inr (Sum.inr (s, b))

/-- The point of the rim. -/
noncomputable def rimPt (l : Fin n) (k : Fin (2 * m + 5)) : Fin 3 → ℝ := (flat n m).pt l k.val 0

/-- The apex. -/
noncomputable def apex (m : ℕ) (l : Fin n) : Fin 3 → ℝ := ![(m : ℝ) / 2, 0, -((m + 3) * lvl l)]

/-- The positions, for given positions of the vertices of the crossings. -/
noncomputable def posOf (M : Fin m × Bool → Fin 3 → ℝ) : V n m → Fin 3 → ℝ
  | Sum.inl l => apex m l
  | Sum.inr (Sum.inl x) => rimPt x.1 x.2
  | Sum.inr (Sum.inr x) => M x

lemma rimPt_succ (l : Fin n) (k : Fin (2 * m + 5)) : rimPt l (k + 1) = (flat n m).pt l k.val 1 := by
  unfold rimPt
  by_cases hk : k.val + 1 < 2 * m + 5
  · rw [(flat n m).pt_one_succ l hk, Fin.val_add_one_of_lt' (by omega)]
  · have e : k.val = 2 * m + 4 := by omega
    rw [e, (flat n m).pt_one_last]
    have : k + 1 = 0 := by
      rw [show k = Fin.last (2 * m + 4) from Fin.ext (by simp [e])]
      exact Fin.last_add_one _
    rw [this]; rfl

/-- A rim point has gauge its level. -/
lemma gauge (l : Fin n) {k : ℕ} (hk : k < 2 * m + 5) {u : ℝ} (hu : u ∈ Ico (0 : ℝ) 1) :
    (flat n m).pt l k u 2 = 0 ∧ |(flat n m).pt l k u 1| ≤ lvl l ∧
      |(flat n m).pt l k u 0 - m / 2| ≤ lvl l + m / 2 ∧
      (|(flat n m).pt l k u 1| = lvl l ∨ |(flat n m).pt l k u 0 - m / 2| = lvl l + m / 2) := by
  obtain ⟨u0, u1⟩ := hu
  have hl := one_le_lvl l
  have hm : (0 : ℝ) ≤ m := Nat.cast_nonneg _
  by_cases h : k < 2 * m
  · rw [(flat n m).pt_strip l h]
    simp only [GenBraid.xlerp, GenBraid.lerpYZ, flat, Fin.coe_castSucc, Fin.val_succ, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.head_cons, Matrix.cons_val_two, Matrix.tail_cons]
    have h1 : ((k : ℝ)) + 1 ≤ 2 * m := by exact_mod_cast h
    have h2 : (0 : ℝ) ≤ k := Nat.cast_nonneg _
    have e : (1 - u) * -lvl l + u * -lvl l = -lvl l := by ring
    rw [e, abs_neg, abs_of_pos (by linarith)]
    refine ⟨by ring, le_rfl, ?_, Or.inl rfl⟩
    push_cast
    rw [abs_le]; constructor <;> nlinarith
  · rw [(flat n m).pt_arc l h]
    have e1 : (flat n m).x (Fin.last (2 * m)) = m := by simp [flat]
    have e2 : (flat n m).perm l = l := rfl
    rw [e1, e2]
    have hj : k - 2 * m < 5 := by omega
    generalize k - 2 * m = j at hj
    generalize lvl l = a at hl
    refine ⟨rfl, ?_⟩
    have a1 : 0 ≤ a * u := by nlinarith
    have a2 : a * u < a := by nlinarith
    have a3 : 0 ≤ (m : ℝ) * u := by nlinarith
    have a4 : (m : ℝ) * u ≤ m := by nlinarith
    interval_cases j <;> simp only [closureRect, Matrix.cons_val_zero, Matrix.cons_val_one]
    · refine ⟨by rw [abs_neg, abs_of_pos (by linarith)], by rw [abs_le]; constructor <;> linarith, Or.inl ?_⟩
      rw [abs_neg, abs_of_pos (by linarith)]
    · refine ⟨by rw [abs_le]; constructor <;> linarith, ?_, Or.inr ?_⟩ <;>
        rw [show (m : ℝ) + a - m / 2 = a + m / 2 by ring, abs_of_pos (by linarith)]
    · refine ⟨by rw [abs_of_pos (by linarith)], by rw [abs_le]; constructor <;> linarith, Or.inl ?_⟩
      rw [abs_of_pos (by linarith)]
    · refine ⟨by rw [abs_le]; constructor <;> linarith, ?_, Or.inr ?_⟩ <;>
        rw [show -a - (m : ℝ) / 2 = -(a + m / 2) by ring, abs_neg, abs_of_pos (by linarith)]
    · refine ⟨by rw [abs_neg, abs_of_pos (by linarith)], by rw [abs_le]; constructor <;> linarith, Or.inl ?_⟩
      rw [abs_neg, abs_of_pos (by linarith)]

/-- The weight on the cone of level `l`: `α` at the apex, the rest at the parameter `u` of the rim edge `k`. -/
noncomputable def cw (l : Fin n) (k : Fin (2 * m + 5)) (u α : ℝ) : V n m → ℝ :=
  α • dl (ap l) + (1 - α) • ((1 - u) • dl (rim l k) + u • dl (rim l (k + 1)))

/-- The triangles of the cones. -/
def coneTri (l : Fin n) (k : Fin (2 * m + 5)) : Fin 3 → V n m := ![ap l, rim l k, rim l (k + 1)]

lemma succ_ne (k : Fin (2 * m + 5)) : k + 1 ≠ k := by
  intro h
  have : (1 : Fin (2 * m + 5)) = 0 := by simp at h
  exact absurd (congrArg Fin.val this) (by simp)

lemma coneTri_injective (l : Fin n) (k : Fin (2 * m + 5)) : Function.Injective (coneTri (m := m) l k) := by
  intro a b h
  have h1 := succ_ne k
  fin_cases a <;> fin_cases b <;> simp_all [coneTri, h1.symm]

lemma realize_cw (M : Fin m × Bool → Fin 3 → ℝ) (l : Fin n) (k : Fin (2 * m + 5)) (u α : ℝ) :
    realize (posOf M) (cw l k u α) = α • apex m l + (1 - α) • (flat n m).pt l k.val u := by
  rw [cw, realize_add, realize_smul, realize_smul, realize_add, realize_smul, realize_smul, realize_single, realize_single,
    realize_single, (flat n m).pt_affine l k.val u, ← rimPt_succ]
  rfl

lemma exists_cw {l : Fin n} {k : Fin (2 * m + 5)} {t : V n m → ℝ}
    (ht : IsBaryOn (Finset.univ.image (coneTri l k)) t) :
    ∃ (k' : Fin (2 * m + 5)) (u α : ℝ), u ∈ Ico (0 : ℝ) 1 ∧ 0 ≤ α ∧ α ≤ 1 ∧ t = cw l k' u α := by
  obtain ⟨e, hs⟩ := ht.eq_single (coneTri_injective l k)
  have a0 := ht.1 (coneTri l k 0)
  have a1 := ht.1 (coneTri l k 1)
  have a2 := ht.1 (coneTri l k 2)
  generalize t (coneTri l k 0) = α at *
  generalize t (coneTri l k 1) = b at *
  generalize t (coneTri l k 2) = c at *
  rcases a1.eq_or_lt with rfl | hb
  · refine ⟨k + 1, 0, α, ⟨le_rfl, one_pos⟩, a0, by linarith, ?_⟩
    rw [e, cw, show c = 1 - α by linarith]
    simp [coneTri]
  · have hbc : 0 < b + c := by linarith
    have hd : (b + c) * (c / (b + c)) = c := by rw [← mul_div_assoc, mul_comm, mul_div_assoc, div_self hbc.ne', mul_one]
    refine ⟨k, c / (b + c), α, ⟨by positivity, (div_lt_one hbc).2 (by linarith)⟩, a0, by linarith, ?_⟩
    rw [e, cw, smul_add, smul_smul, smul_smul, show (1 - α) = b + c by linarith,
      show (b + c) * (1 - c / (b + c)) = b by rw [mul_sub, hd]; ring, hd, add_assoc]
    rfl

lemma level_aux {a a' h α α' x y rx ry rx' ry' κ : ℝ} (ha : 0 < a) (hh : 0 ≤ h) (hκ : 0 < κ) (h0 : 0 ≤ α) (h1 : α ≤ 1)
    (h1' : α' ≤ 1) (hz : α * (κ * a) = α' * (κ * a')) (e1 : x = (1 - α) * rx) (e2 : y = (1 - α) * ry)
    (e1' : x = (1 - α') * rx') (e2' : y = (1 - α') * ry') (g1 : |ry| ≤ a) (g2 : |rx| ≤ a + h)
    (g : |ry'| = a' ∨ |rx'| = a' + h) (hlt : a < a') : False := by
  have hz' : α * a = α' * a' := by
    have : κ * (α * a) = κ * (α' * a') := by linarith
    exact mul_left_cancel₀ hκ.ne' this
  have b1 : |y| ≤ (1 - α) * a := by
    rw [e2, abs_mul, abs_of_nonneg (by linarith)]; exact mul_le_mul_of_nonneg_left g1 (by linarith)
  have b2 : |x| ≤ (1 - α) * (a + h) := by
    rw [e1, abs_mul, abs_of_nonneg (by linarith)]; exact mul_le_mul_of_nonneg_left g2 (by linarith)
  have hα : α' ≤ α := by
    by_contra hc
    push_neg at hc
    nlinarith
  rcases g with g | g
  · have : |y| = (1 - α') * a' := by rw [e2', abs_mul, abs_of_nonneg (by linarith), g]
    nlinarith
  · have : |x| = (1 - α') * (a' + h) := by rw [e1', abs_mul, abs_of_nonneg (by linarith), g]
    nlinarith [mul_nonneg hh (sub_nonneg.2 hα)]

/-- **The cones are disjoint and embedded**: a point determines its weights. -/
theorem cone_injective {l l' : Fin n} {k k' : Fin (2 * m + 5)} {t t' : V n m → ℝ} (M : Fin m × Bool → Fin 3 → ℝ)
    (ht : IsBaryOn (Finset.univ.image (coneTri l k)) t) (ht' : IsBaryOn (Finset.univ.image (coneTri l' k')) t')
    (h : realize (posOf M) t = realize (posOf M) t') : t = t' := by
  obtain ⟨k, u, α, hu, h0, h1, rfl⟩ := exists_cw ht
  obtain ⟨k', u', α', hu', h0', h1', rfl⟩ := exists_cw ht'
  rw [realize_cw, realize_cw] at h
  obtain ⟨gz, g1, g2, g3⟩ := gauge (m := m) l k.isLt hu
  obtain ⟨gz', g1', g2', g3'⟩ := gauge (m := m) l' k'.isLt hu'
  have hx := congrFun h 0
  have hy := congrFun h 1
  have hz := congrFun h 2
  simp only [apex, Pi.add_apply, Pi.smul_apply, smul_eq_mul, Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.head_cons,
    Matrix.cons_val_two, Matrix.tail_cons, gz, gz', mul_zero, zero_add, add_zero] at hx hy hz
  have hl := one_le_lvl l
  have hl' := one_le_lvl l'
  have hκ : (0 : ℝ) < m + 3 := by positivity
  have hm : (0 : ℝ) ≤ m / 2 := by positivity
  have hz' : α * ((m + 3) * lvl l) = α' * ((m + 3) * lvl l') := by linarith
  obtain rfl : l = l' := by
    rcases lt_trichotomy (lvl l) (lvl l') with hlt | he | hlt
    · exact (level_aux (x := (1 - α) * ((flat n m).pt l k.val u 0 - m / 2)) (by linarith) hm hκ h0 h1 h1' hz' rfl rfl
        (by linarith) hy g1 g2 g3' hlt).elim
    · exact lvl_injective he
    · exact (level_aux (x := (1 - α') * ((flat n m).pt l' k'.val u' 0 - m / 2)) (by linarith) hm hκ h0' h1' h1 hz'.symm rfl
        rfl (by linarith) hy.symm g1' g2' g3 hlt).elim
  obtain rfl : α = α' := mul_right_cancel₀ (by positivity) hz'
  rcases h1.eq_or_lt with rfl | hα
  · simp [cw]
  · have hne : (1 - α) ≠ 0 := by linarith
    have hp : (flat n m).pt l k.val u = (flat n m).pt l k'.val u' := by
      have := add_left_cancel h
      exact smul_right_injective _ hne this
    obtain ⟨-, hk, rfl⟩ := (flat n m).pt_injective flat_distinct k.isLt k'.isLt hu hu' hp
    rw [Fin.ext hk]

end Seifert

end QOU.MathlibExt.PL
