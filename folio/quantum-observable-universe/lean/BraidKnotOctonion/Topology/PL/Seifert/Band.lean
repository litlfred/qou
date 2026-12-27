/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Seifert.Strip
import Mathlib.Data.Real.Basic
import Mathlib.Data.Fintype.Lattice

set_option autoImplicit false

/-!
# The band along a triangle

A closed curve runs near a triangle with the corners `c 0`, `c 1`, `c 2`. Its vertices are `base r + ρ r • q r`, where `base r` is on the
triangle. At each corner a plane separates the two sides. Along each side the curve is a `Strip`: at the first corner it moves away from the
side, then it goes to the other vertices and comes back.

* `PlaneBand` : these data,
* `PlaneBand.pos` : the vertices of the curve during a shear along the sides,
* `PlaneBand.exists_good` : for small radii the vertices stay on the correct sides of the planes,
* `PlaneBand.inj` : **the curve has no double point during the shear,**
* `PlaneBand.off_side` : **and it does not meet the triangle.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

variable {V : Type*} [AddCommGroup V] [Module ℝ V] {I : Type*}

/-- A curve near a triangle. The vertex `r` belongs to the side `sd r`, and `u r` tells if it is over the first corner of this side. -/
structure PlaneBand (nx : I → I) (c : Fin 3 → V) (g : Fin 3 → V →ₗ[ℝ] ℝ) (sd : I → Fin 3) (u : I → Bool) (E : I → ℕ) (base q : I → V)
    (lam : I → ℝ) (f : I → V →ₗ[ℝ] ℝ) : Prop where
  wall : ∀ i, g i (c i) < g i (c (i + 1)) ∧ g (i + 1) (c i) < g (i + 1) (c (i + 1))
  up : ∀ {r}, u r = true → base r = c (sd r) ∧ 0 ≤ g (sd r) (q r) ∧ (E r = 0 → g (sd r) (q r) = 0) ∧ lam r = 0
  down : ∀ {r}, u r = false → base r = c (sd r + 1) - lam r • (c (sd r + 1) - c (sd r)) ∧ 0 ≤ lam r ∧ lam r < 1 ∧
    (lam r = 0 → g (sd r + 1) (q r) < 0) ∧ 0 < E r
  next_up : ∀ {r}, u r = true → sd (nx r) = sd r
  next_down : ∀ {r}, u r = false → (u (nx r) = false ∧ sd (nx r) = sd r) ∨ (u (nx r) = true ∧ sd (nx r) = sd r + 1 ∧ E (nx r) = 0)
  strip : ∀ i, Strip nx (fun r => u r = true ∧ sd r = i) (fun r => u r = false ∧ sd r = i) E q (c (i + 1) - c i) f

namespace PlaneBand

variable {nx : I → I} {c : Fin 3 → V} {g : Fin 3 → V →ₗ[ℝ] ℝ} {sd : I → Fin 3} {u : I → Bool} {E : I → ℕ} {base q : I → V}
  {lam : I → ℝ} {f : I → V →ₗ[ℝ] ℝ}

variable (c g sd u E base q lam) in
/-- The slope of a vertex over its side, for the plane at the corner to which it belongs. -/
noncomputable def slope (r : I) : ℝ :=
  bif u r then g (sd r) (q r) / g (sd r) (c (sd r + 1) - c (sd r)) else g (sd r + 1) (q r) / g (sd r + 1) (c (sd r + 1) - c (sd r))

variable (c g sd u E base q lam) in
/-- The amount of the shear at a vertex. -/
noncomputable def shear (R κ δ : ℝ) (r : I) : ℝ :=
  bif u r then κ * (δ * R ^ E r - δ) - δ * R ^ E r * slope c g sd u q r
  else lam r - κ * (δ * R ^ E r - δ) - δ * R ^ E r * slope c g sd u q r

variable (c g sd u E base q lam) in
/-- The vertices at the time `t` of the shear. -/
noncomputable def pos (R κ δ t : ℝ) (r : I) : V :=
  base r + (δ * R ^ E r) • q r + (t * shear c g sd u E q lam R κ δ r) • (c (sd r + 1) - c (sd r))

/-- The vertices are on the correct sides of the planes. -/
structure Good (nx : I → I) (c : Fin 3 → V) (g : Fin 3 → V →ₗ[ℝ] ℝ) (sd : I → Fin 3) (u : I → Bool) (ε : ℝ) (z : I → V) : Prop where
  low : ∀ r, g (sd r) (c (sd r)) ≤ g (sd r) (z r) ∧ g (sd r) (c (sd r)) ≤ g (sd r) (z (nx r))
  high : ∀ r, g (sd r + 1) (z r) < g (sd r + 1) (c (sd r + 1)) ∧ g (sd r + 1) (z (nx r)) ≤ g (sd r + 1) (c (sd r + 1))
  up : ∀ r, u r = true → g (sd r) (z r) < g (sd r) (c (sd r)) + ε
  down : ∀ r, u r = false → g (sd r) (c (sd r)) + ε < g (sd r) (z r) ∧ g (sd r) (c (sd r)) + ε < g (sd r) (z (nx r))

/-- A finite family of positive numbers has a positive lower bound. -/
lemma exists_below {J : Type*} [Finite J] (a : J → ℝ) (h : ∀ j, 0 < a j) : ∃ ε > 0, ∀ j, ε < a j := by
  obtain ⟨M, hM⟩ := (Set.finite_range fun j => (a j)⁻¹).bddAbove
  refine ⟨(max 1 (M + 1))⁻¹, by positivity, fun j => ?_⟩
  have h1 : (a j)⁻¹ < max 1 (M + 1) := (hM ⟨j, rfl⟩).trans_lt ((lt_add_one M).trans_le (le_max_right _ _))
  exact inv_lt_of_inv_lt₀ (h j) h1

variable (h : PlaneBand nx c g sd u E base q lam f)
include h

variable {R κ δ t : ℝ}

/-- The four estimates give the correct sides. -/
lemma good_of {ε : ℝ} (ε0 : 0 < ε) (m1 : ∀ i, 3 * ε < g i (c (i + 1) - c i) ∧ 3 * ε < g (i + 1) (c (i + 1) - c i)) {z : I → V}
    (hu : ∀ {r}, u r = true → g (sd r) (c (sd r)) ≤ g (sd r) (z r) ∧ (E r = 0 → g (sd r) (z r) = g (sd r) (c (sd r))))
    (hd : ∀ {r}, u r = false → g (sd r + 1) (z r) < g (sd r + 1) (c (sd r + 1)))
    (hdl : ∀ {r}, u r = false → g (sd r) (c (sd r)) + ε < g (sd r) (z r))
    (hw : ∀ {r}, u r = true → ∀ j, |g j (z r) - g j (c (sd r))| < ε) : Good nx c g sd u ε z := by
  refine ⟨fun r => ?_, fun r => ?_, fun r hr => ?_, fun r hr => ?_⟩
  · cases hr : u r
    · refine ⟨(lt_add_of_pos_right _ ε0).le.trans (hdl hr).le, ?_⟩
      rcases h.next_down hr with ⟨n1, n2⟩ | ⟨n1, n2, -⟩
      · exact (lt_add_of_pos_right _ ε0).le.trans (n2 ▸ (hdl n1).le)
      · have h4 := (abs_lt.1 (hw n1 (sd r))).1
        rw [n2] at h4
        have := (m1 (sd r)).1
        rw [map_sub] at this
        linarith
    · refine ⟨(hu hr).1, ?_⟩
      have n2 := h.next_up hr
      cases n1 : u (nx r)
      · exact (lt_add_of_pos_right _ ε0).le.trans (n2 ▸ (hdl n1).le)
      · exact n2 ▸ (hu n1).1
  · have up : ∀ {r}, u r = true → g (sd r + 1) (z r) < g (sd r + 1) (c (sd r + 1)) := by
      intro r hr
      have h4 := (abs_lt.1 (hw hr (sd r + 1))).2
      have := (m1 (sd r)).2
      rw [map_sub] at this
      linarith
    cases hr : u r
    · refine ⟨hd hr, ?_⟩
      rcases h.next_down hr with ⟨n1, n2⟩ | ⟨n1, n2, n3⟩
      · exact n2 ▸ (hd n1).le
      · exact n2 ▸ ((hu n1).2 n3).le
    · refine ⟨up hr, ?_⟩
      have n2 := h.next_up hr
      cases n1 : u (nx r)
      · exact n2 ▸ (hd n1).le
      · exact n2 ▸ (up n1).le
  · have := (abs_lt.1 (hw hr (sd r))).2
    linarith
  · refine ⟨hdl hr, ?_⟩
    rcases h.next_down hr with ⟨n1, n2⟩ | ⟨n1, n2, -⟩
    · exact n2 ▸ hdl n1
    · have h4 := (abs_lt.1 (hw n1 (sd r))).1
      rw [n2] at h4
      have := (m1 (sd r)).1
      rw [map_sub] at this
      linarith

lemma pos₁ (i : Fin 3) : 0 < g i (c (i + 1) - c i) := by rw [map_sub]; exact sub_pos.2 (h.wall i).1

lemma pos₂ (i : Fin 3) : 0 < g (i + 1) (c (i + 1) - c i) := by rw [map_sub]; exact sub_pos.2 (h.wall i).2

/-- The vertices over the first corner of a side are on the correct side of its plane. -/
lemma height_up (hκ : 0 < κ) (d0 : 0 < δ) (t0 : 0 ≤ t) (t1 : t ≤ 1) {r : I} (r1 : δ ≤ δ * R ^ E r) (hr : u r = true) :
    g (sd r) (c (sd r)) ≤ g (sd r) (pos c g sd u E base q lam R κ δ t r) ∧ (E r = 0 → g (sd r) (pos c g sd u E base q lam R κ δ t r) = g (sd r) (c (sd r))) := by
  obtain ⟨b1, b2, b3, b4⟩ := h.up hr
  have hw := h.pos₁ (sd r)
  have e1 : g (sd r) (pos c g sd u E base q lam R κ δ t r) = g (sd r) (c (sd r)) + ((1 - t) * (δ * R ^ E r * g (sd r) (q r)) +
      t * (κ * (δ * R ^ E r - δ)) * g (sd r) (c (sd r + 1) - c (sd r))) := by
    have : slope c g sd u q r * g (sd r) (c (sd r + 1) - c (sd r)) = g (sd r) (q r) := by
      rw [slope, hr, cond_true, div_mul_cancel₀ _ hw.ne']
    rw [pos, map_add, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, b1, shear, hr, cond_true]
    linear_combination -(t * (δ * R ^ E r)) * this
  refine ⟨?_, fun h0 => ?_⟩
  · rw [e1]
    have p1 : 0 ≤ (1 - t) * (δ * R ^ E r * g (sd r) (q r)) := mul_nonneg (sub_nonneg.2 t1) (mul_nonneg (d0.le.trans r1) b2)
    have p2 : 0 ≤ t * (κ * (δ * R ^ E r - δ)) * g (sd r) (c (sd r + 1) - c (sd r)) :=
      mul_nonneg (mul_nonneg t0 (mul_nonneg hκ.le (sub_nonneg.2 r1))) hw.le
    linarith
  · rw [e1, b3 h0, h0]; simp

/-- The other vertices are below the plane at the second corner of the side. -/
lemma height_down (hκ : 0 < κ) (t0 : 0 ≤ t) (t1 : t ≤ 1) {r : I} (r1 : δ < δ * R ^ E r) (hr : u r = false)
    (p1 : δ * R ^ E r * g (sd r + 1) (q r) < lam r * g (sd r + 1) (c (sd r + 1) - c (sd r))) :
    g (sd r + 1) (pos c g sd u E base q lam R κ δ t r) < g (sd r + 1) (c (sd r + 1)) := by
  obtain ⟨b1, b2, b3, b4, b5⟩ := h.down hr
  have hw := h.pos₂ (sd r)
  have e1 : g (sd r + 1) (pos c g sd u E base q lam R κ δ t r) = g (sd r + 1) (c (sd r + 1)) +
      ((1 - t) * (δ * R ^ E r * g (sd r + 1) (q r) - lam r * g (sd r + 1) (c (sd r + 1) - c (sd r))) -
        t * (κ * (δ * R ^ E r - δ) * g (sd r + 1) (c (sd r + 1) - c (sd r)))) := by
    have : slope c g sd u q r * g (sd r + 1) (c (sd r + 1) - c (sd r)) = g (sd r + 1) (q r) := by
      rw [slope, hr, cond_false, div_mul_cancel₀ _ hw.ne']
    rw [pos, map_add, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, b1, map_sub, map_smul, smul_eq_mul, shear, hr, cond_false]
    linear_combination -(t * (δ * R ^ E r)) * this
  have p2 : 0 < κ * (δ * R ^ E r - δ) * g (sd r + 1) (c (sd r + 1) - c (sd r)) := mul_pos (mul_pos hκ (sub_pos.2 r1)) hw
  rw [e1]
  rcases t0.lt_or_eq with t0 | rfl
  · nlinarith [mul_pos t0 p2, mul_nonneg (sub_nonneg.2 t1) (sub_pos.2 p1).le]
  · linarith

/-- The distance of a vertex from its base point, in the direction of a plane. -/
lemma dist_lt (hκ : 0 < κ) (d0 : 0 < δ) (t0 : 0 ≤ t) (t1 : t ≤ 1) {r : I} {j : Fin 3} {C B S ε : ℝ} (r1 : δ ≤ δ * R ^ E r) (hC : |g j (q r)| ≤ C)
    (hB : |g j (c (sd r + 1) - c (sd r))| ≤ B) (hS : |slope c g sd u q r| ≤ S) (hε : δ * R ^ E r * (C + (κ + S) * B) < ε) :
    |g j (pos c g sd u E base q lam R κ δ t r) - g j (base r) - t * lam r * g j (c (sd r + 1) - c (sd r))| < ε := by
  have S0 : 0 ≤ S := (abs_nonneg _).trans hS
  set ρ := δ * R ^ E r with hρ
  have ρ0 : 0 < ρ := d0.trans_le r1
  have hs : |shear c g sd u E q lam R κ δ r - lam r| ≤ ρ * (κ + S) := by
    have k1 : |κ * (ρ - δ)| ≤ ρ * κ := by
      rw [abs_of_nonneg (mul_nonneg hκ.le (sub_nonneg.2 r1))]
      nlinarith [mul_pos hκ d0]
    have k2 : |ρ * slope c g sd u q r| ≤ ρ * S := by
      rw [abs_mul, abs_of_pos ρ0]; exact mul_le_mul_of_nonneg_left hS ρ0.le
    rw [abs_le] at k1 k2 ⊢
    unfold shear
    cases hu : u r
    · simp only [cond_false, ← hρ]; constructor <;> linarith [k1.1, k1.2, k2.1, k2.2]
    · simp only [cond_true, ← hρ, (h.up hu).2.2.2]; constructor <;> linarith [k1.1, k1.2, k2.1, k2.2]
  have e1 : g j (pos c g sd u E base q lam R κ δ t r) - g j (base r) - t * lam r * g j (c (sd r + 1) - c (sd r)) =
      ρ * g j (q r) + t * ((shear c g sd u E q lam R κ δ r - lam r) * g j (c (sd r + 1) - c (sd r))) := by
    rw [pos, map_add, map_add, map_smul, map_smul, smul_eq_mul, smul_eq_mul, ← hρ]; ring
  rw [e1]
  have k3 : |ρ * g j (q r)| ≤ ρ * C := by
    rw [abs_mul, abs_of_pos ρ0]; exact mul_le_mul_of_nonneg_left hC ρ0.le
  have k4 : |t * ((shear c g sd u E q lam R κ δ r - lam r) * g j (c (sd r + 1) - c (sd r)))| ≤ ρ * (κ + S) * B := by
    rw [abs_mul, abs_of_nonneg t0, abs_mul]
    calc _ ≤ 1 * (|shear c g sd u E q lam R κ δ r - lam r| * |g j (c (sd r + 1) - c (sd r))|) :=
          mul_le_mul_of_nonneg_right t1 (by positivity)
      _ ≤ _ := by rw [one_mul]; exact mul_le_mul hs hB (abs_nonneg _) (by positivity)
  exact ((abs_add_le _ _).trans (add_le_add k3 k4)).trans_lt (by linarith)

/-- **For small radii the vertices stay on the correct sides of the planes.** -/
theorem exists_good [Finite I] (hR : 1 < R) (hκ : 0 < κ) : ∃ ε > 0, ∃ δ₀ > 0, ∀ δ, 0 < δ → δ < δ₀ → ∀ t, 0 ≤ t → t ≤ 1 →
    Good nx c g sd u ε (pos c g sd u E base q lam R κ δ t) := by
  have w1 : ∀ i, 0 < g i (c (i + 1) - c i) := fun i => by rw [map_sub]; exact sub_pos.2 (h.wall i).1
  have w2 : ∀ i, 0 < g (i + 1) (c (i + 1) - c i) := fun i => by rw [map_sub]; exact sub_pos.2 (h.wall i).2
  -- the margins
  obtain ⟨ε₁, e1, h1⟩ := exists_below (fun i => min (g i (c (i + 1) - c i)) (g (i + 1) (c (i + 1) - c i))) fun i => lt_min (w1 i) (w2 i)
  obtain ⟨ε₂, e2, h2⟩ := exists_below (fun r : {r // u r = false} => 1 - lam r) fun r => sub_pos.2 (h.down r.2).2.2.1
  obtain ⟨ε₃, e3, h3⟩ := exists_below (fun r : {r // 0 < lam r} => lam r.1) fun r => r.2
  -- the size of the perturbations
  obtain ⟨N, hN⟩ := (Set.finite_range E).bddAbove
  obtain ⟨C, hC⟩ := (Set.finite_range fun x : I × Fin 3 => |g x.2 (q x.1)|).bddAbove
  obtain ⟨B, hB⟩ := (Set.finite_range fun x : Fin 3 × Fin 3 => |g x.1 (c (x.2 + 1) - c x.2)|).bddAbove
  obtain ⟨S, hS⟩ := (Set.finite_range fun r => |slope c g sd u q r|).bddAbove
  replace hC : ∀ r i, |g i (q r)| ≤ max C 0 := fun r i => (hC ⟨(r, i), rfl⟩).trans (le_max_left _ _)
  replace hB : ∀ i j, |g i (c (j + 1) - c j)| ≤ max B 0 := fun i j => (hB ⟨(i, j), rfl⟩).trans (le_max_left _ _)
  replace hS : ∀ r, |slope c g sd u q r| ≤ max S 0 := fun r => (hS ⟨r, rfl⟩).trans (le_max_left _ _)
  set C' := max C 0
  set B' := max B 0
  set S' := max S 0
  have C0 : 0 ≤ C' := le_max_right _ _
  have B0 : 0 ≤ B' := le_max_right _ _
  have S0 : 0 ≤ S' := le_max_right _ _
  set ε := min (ε₁ / 3) (min (ε₁ * ε₂ / 3) (ε₁ * ε₃ / 3)) with hε
  have ε0 : 0 < ε := by positivity
  have l1 : ε ≤ ε₁ / 3 := min_le_left _ _
  have l2 : ε ≤ ε₁ * ε₂ / 3 := (min_le_right _ _).trans (min_le_left _ _)
  have l3 : ε ≤ ε₁ * ε₃ / 3 := (min_le_right _ _).trans (min_le_right _ _)
  set A := R ^ N * (C' + (κ + S') * B') + 1
  have A0 : 0 < A := by positivity
  refine ⟨ε, ε0, ε / A, by positivity, fun δ d0 d1 t t0 t1 => ?_⟩
  have rad : ∀ r, δ ≤ δ * R ^ E r ∧ δ * R ^ E r ≤ δ * R ^ N := fun r =>
    ⟨le_mul_of_one_le_right d0.le (one_le_pow₀ hR.le), mul_le_mul_of_nonneg_left (pow_le_pow_right₀ hR.le (hN ⟨r, rfl⟩)) d0.le⟩
  have dA : δ * A < ε := by rwa [lt_div_iff₀ A0] at d1
  set z := pos c g sd u E base q lam R κ δ t with hz
  have est : ∀ r j, |g j (z r) - g j (base r) - t * lam r * g j (c (sd r + 1) - c (sd r))| < ε := fun r j => by
    refine h.dist_lt hκ d0 t0 t1 (rad r).1 (hC r j) (hB j _) (hS r) ?_
    have k5 : δ * R ^ E r * (C' + (κ + S') * B') ≤ δ * R ^ N * (C' + (κ + S') * B') := mul_le_mul_of_nonneg_right (rad r).2 (by positivity)
    have k6 : δ * A = δ * R ^ N * (C' + (κ + S') * B') + δ := by simp only [A]; ring
    linarith
  have m1 : ∀ i, 3 * ε < g i (c (i + 1) - c i) ∧ 3 * ε < g (i + 1) (c (i + 1) - c i) := fun i => by
    have := h1 i
    rw [lt_min_iff] at this
    constructor <;> linarith [this.1, this.2]
  have hu : ∀ {r}, u r = true → g (sd r) (c (sd r)) ≤ g (sd r) (z r) ∧ (E r = 0 → g (sd r) (z r) = g (sd r) (c (sd r))) :=
    fun hr => h.height_up hκ d0 t0 t1 (rad _).1 hr
  have hd : ∀ {r}, u r = false → g (sd r + 1) (z r) < g (sd r + 1) (c (sd r + 1)) := by
    intro r hr
    obtain ⟨b1, b2, b3, b4, b5⟩ := h.down hr
    have r1 : δ < δ * R ^ E r := lt_mul_of_one_lt_right d0 (one_lt_pow₀ hR b5.ne')
    refine h.height_down hκ t0 t1 r1 hr ?_
    rcases b2.lt_or_eq with b2 | b2
    · have h5 : ε₁ < g (sd r + 1) (c (sd r + 1) - c (sd r)) := (h1 (sd r)).trans_le (min_le_right _ _)
      have h6 : ε₃ < lam r := h3 ⟨r, b2⟩
      have h7 : δ * R ^ E r * g (sd r + 1) (q r) ≤ ε := by
        have k3 := mul_le_mul_of_nonneg_left ((le_abs_self _).trans (hC r (sd r + 1))) (d0.trans r1).le
        have k5 : δ * R ^ E r * C' ≤ δ * A := by
          have k6 : δ * A = δ * R ^ N * C' + δ * R ^ N * ((κ + S') * B') + δ := by simp only [A]; ring
          have k7 := mul_le_mul_of_nonneg_right (rad r).2 C0
          have k8 : 0 ≤ δ * R ^ N * ((κ + S') * B') := by positivity
          linarith
        linarith
      have h8 := mul_lt_mul'' h6 h5 e3.le e1.le
      nlinarith [mul_pos e1 e3]
    · rw [← b2, zero_mul]
      nlinarith [mul_pos (d0.trans r1) (neg_pos.2 (b4 b2.symm))]
  have hdl : ∀ {r}, u r = false → g (sd r) (c (sd r)) + ε < g (sd r) (z r) := by
    intro r hr
    obtain ⟨b1, b2, b3, b4, b5⟩ := h.down hr
    have h4 := (abs_lt.1 (est r (sd r))).1
    rw [b1, map_sub, map_smul, smul_eq_mul] at h4
    have h5 : ε₁ < g (sd r) (c (sd r + 1) - c (sd r)) := (h1 (sd r)).trans_le (min_le_left _ _)
    have h6 : ε₂ < 1 - lam r := h2 ⟨r, hr⟩
    have h8 := mul_lt_mul'' h6 h5 e2.le e1.le
    have h9 := mul_nonneg (mul_nonneg t0 b2) (w1 (sd r)).le
    have h10 := map_sub (g (sd r)) (c (sd r + 1)) (c (sd r))
    nlinarith
  have hw : ∀ {r}, u r = true → ∀ j, |g j (z r) - g j (c (sd r))| < ε := by
    intro r hr j
    have h4 := est r j
    rwa [(h.up hr).2.2.2, (h.up hr).1, mul_zero, zero_mul, sub_zero] at h4
  exact h.good_of ε0 m1 hu hd hdl hw

/-- The vertices of the curve in the two notations of a `Strip`. -/
lemma pos_apply {R κ δ t : ℝ} {i : Fin 3} {r : I} (hr : sd r = i) {φ : V →ₗ[ℝ] ℝ} (hφ : φ (c (i + 1) - c i) = 0) :
    φ (pos c g sd u E base q lam R κ δ t r) = φ (c i) + δ * R ^ E r * φ (q r) ∧
      φ (pos c g sd u E base q lam R κ δ t (nx r)) = φ (c i) + δ * R ^ E (nx r) * φ (q (nx r)) := by
  have h1 : φ (c (i + 1)) = φ (c i) := by rw [map_sub] at hφ; linarith
  have key : ∀ {r}, sd r = i → φ (pos c g sd u E base q lam R κ δ t r) = φ (c i) + δ * R ^ E r * φ (q r) := by
    intro r hr
    have hb : φ (base r) = φ (c i) := by
      cases hu : u r
      · rw [(h.down hu).1, hr, map_sub, map_smul, hφ, h1]; simp
      · rw [(h.up hu).1, hr]
    rw [pos, map_add, map_add, map_smul, map_smul, hr, hφ, hb]; simp
  refine ⟨key hr, ?_⟩
  cases hu : u r
  · rcases h.next_down hu with ⟨-, n2⟩ | ⟨n1, n2, n3⟩
    · exact key (n2.trans hr)
    · have hs : shear c g sd u E q lam R κ δ (nx r) = 0 := by
        rw [shear, n1, cond_true, slope, n1, cond_true, (h.up n1).2.2.1 n3, n3]; simp
      rw [pos, hs, (h.up n1).1, n2, hr, map_add, map_add, map_smul, map_smul, h1]; simp
  · exact key ((h.next_up hu).trans hr)

variable {ε : ℝ} (hR : Strip.Large nx q f (fun _ => True) R) (hδ : 0 < δ) (hg : Good nx c g sd u ε (pos c g sd u E base q lam R κ δ t))
include hR hδ hg

/-- **The curve does not meet the triangle.** -/
theorem off_side (r : I) {v : ℝ} (v0 : 0 ≤ v) (v1 : v < 1) (j : Fin 3) {w : ℝ} (w0 : 0 ≤ w) (w1 : w ≤ 1) :
    (1 - v) • pos c g sd u E base q lam R κ δ t r + v • pos c g sd u E base q lam R κ δ t (nx r) ≠ c j + w • (c (j + 1) - c j) := by
  have hu : (u r = true ∧ sd r = sd r) ∨ (u r = false ∧ sd r = sd r) := by cases u r <;> simp
  have off := (h.strip (sd r)).off_axis (R := R) (z := pos c g sd u E base q lam R κ δ t) ⟨hR.1, fun r _ => hR.2 r trivial⟩ hδ (o := c (sd r))
    (fun s hs φ hφ => h.pos_apply (by rcases hs with hs | hs <;> exact hs.2) hφ) hu v0 v1
  have hj : ∀ i j : Fin 3, j = i ∨ j = i + 1 ∨ j = i + 1 + 1 := by decide
  intro he
  rcases hj (sd r) j with rfl | rfl | rfl
  · exact off w he
  · have h1 := congrArg (g (sd r + 1)) he
    simp only [map_add, map_smul, smul_eq_mul] at h1
    have h2 := Strip.avg_lt v0 v1 (hg.high r).1 (hg.high r).2
    have h3 := mul_nonneg w0 (sub_pos.2 (h.wall (sd r + 1)).1).le
    rw [← map_sub] at h3
    linarith
  · have e3 : ∀ i : Fin 3, i + 1 + 1 + 1 = i := by decide
    have h1 := congrArg (g (sd r)) he
    have h2 := Strip.le_avg v0 v1 (hg.low r).1 (hg.low r).2
    have h3 := (h.wall (sd r + 1 + 1)).2
    simp only [map_add, map_smul, smul_eq_mul, map_sub, e3] at h1 h3
    have h4 : w = 1 := by
      by_contra hne
      nlinarith [mul_pos (sub_pos.2 (lt_of_le_of_ne w1 hne)) (sub_pos.2 h3)]
    refine off 0 (he.trans ?_)
    rw [h4, e3]; module

/-- **The curve has no double point.** -/
theorem inj {r s : I} {v w : ℝ} (v0 : 0 ≤ v) (v1 : v < 1) (w0 : 0 ≤ w) (w1 : w < 1)
    (he : (1 - v) • pos c g sd u E base q lam R κ δ t r + v • pos c g sd u E base q lam R κ δ t (nx r) =
      (1 - w) • pos c g sd u E base q lam R κ δ t s + w • pos c g sd u E base q lam R κ δ t (nx s)) : r = s ∧ v = w := by
  have next : ∀ {r s : I} {v w : ℝ}, 0 ≤ v → v < 1 → 0 ≤ w → w < 1 → sd s = sd r + 1 →
      (1 - v) • pos c g sd u E base q lam R κ δ t r + v • pos c g sd u E base q lam R κ δ t (nx r) ≠
      (1 - w) • pos c g sd u E base q lam R κ δ t s + w • pos c g sd u E base q lam R κ δ t (nx s) := by
    intro r s v w v0 v1 w0 w1 hs he
    have h1 := congrArg (g (sd r + 1)) he
    simp only [map_add, map_smul, smul_eq_mul] at h1
    exact absurd h1 ((Strip.avg_lt v0 v1 (hg.high r).1 (hg.high r).2).trans_le
      (Strip.le_avg w0 w1 (hs ▸ (hg.low s).1) (hs ▸ (hg.low s).2))).ne
  have hj : ∀ i j : Fin 3, j = i ∨ j = i + 1 ∨ i = j + 1 := by decide
  rcases hj (sd r) (sd s) with hs | hs | hs
  · refine (h.strip (sd r)).inj (R := R) (o := c (sd r)) (l := g (sd r)) (θ := g (sd r) (c (sd r)) + ε) ⟨hR.1, fun r _ => hR.2 r trivial⟩ hδ
      (fun s hs φ hφ => h.pos_apply (by rcases hs with hs | hs <;> exact hs.2) hφ) (fun s hs => hs.2 ▸ hg.up s hs.1) (fun s hs => hs.2 ▸ hg.down s hs.1)
      ?_ ?_ v0 v1 w0 w1 he
    · cases u r <;> simp
    · cases u s <;> simp [hs]
  · exact absurd he (next v0 v1 w0 w1 hs)
  · exact absurd he.symm (next w0 w1 v0 v1 hs)

end PlaneBand

end QOU.MathlibExt.PL
