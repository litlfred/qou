/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.LinkDiagram.Shadow
import BraidKnotOctonion.Topology.PL.ConnectedSum.Reverse
import BraidKnotOctonion.Topology.PL.RegularProjection
import QOU.Transcendental.BraidKnotOctonion.ConnectedSum.EdgeSystemFamily

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The links of a shadow

Heights `h` of the vertices of a shadow lift it to space. Keep the crossings in `A` and smooth the others. The
heights fit the signs `ε` (`Fits`) if at each crossing in `A` both ends of one strand lie above both ends of the
other one, the strand from `a x` on top when `ε x` is true; this is the positive crossing.

* `Shadow.edgeSystem_lift`: then the lifted edges form a link (`Shadow.IsLift`, `Shadow.exists_isLift`).
* `Shadow.IsLift.deltaEquiv`: its type depends on `A` and `ε` only, not on the heights.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Equiv

/-- The point of space over the point `p` of the plane at the height `t`. -/
def above (p : ℝ × ℝ) (t : ℝ) : Fin 3 → ℝ := ![p.1, p.2, t]

@[simp] lemma pr_above (p : ℝ × ℝ) (t : ℝ) : pr (above p t) = p := rfl
@[simp] lemma above_zero (p : ℝ × ℝ) (t : ℝ) : above p t 0 = p.1 := rfl
@[simp] lemma above_one (p : ℝ × ℝ) (t : ℝ) : above p t 1 = p.2 := rfl
@[simp] lemma above_two (p : ℝ × ℝ) (t : ℝ) : above p t 2 = t := rfl

lemma above_pr (z : Fin 3 → ℝ) : above (pr z) (z 2) = z := by ext i; fin_cases i <;> rfl

lemma height_mem {u v z : Fin 3 → ℝ} (h : z ∈ segment ℝ u v) : z 2 ∈ segment ℝ (u 2) (v 2) := by
  obtain ⟨s, t, hs, ht, h, rfl⟩ := h
  exact ⟨s, t, hs, ht, h, rfl⟩

lemma height_lt {u v z : Fin 3 → ℝ} {m : ℝ} (h : z ∈ segment ℝ u v) (hu : u 2 < m) (hv : v 2 < m) : z 2 < m :=
  (convex_Iio m).segment_subset hu hv (height_mem h)

lemma height_gt {u v z : Fin 3 → ℝ} {m : ℝ} (h : z ∈ segment ℝ u v) (hu : m < u 2) (hv : m < v 2) : m < z 2 :=
  (convex_Ioi m).segment_subset hu hv (height_mem h)

namespace Shadow

variable {V X : Type*} [Fintype V] [DecidableEq V] [Fintype X] [DecidableEq X] (D : Shadow V X)

/-- All of `s`, `t` lies below all of `u`, `v`. -/
def Under (s t u v : ℝ) : Prop := s < u ∧ s < v ∧ t < u ∧ t < v

/-- **The heights fit the signs**: at a kept crossing one strand lies above the other one. -/
def Fits (A : Finset X) (ε : X → Bool) (h : V → ℝ) : Prop := ∀ x ∈ A,
  (ε x = true → Under (h (D.c x)) (h (D.σ (D.c x))) (h (D.a x)) (h (D.σ (D.a x)))) ∧
  (ε x = false → Under (h (D.a x)) (h (D.σ (D.a x))) (h (D.c x)) (h (D.σ (D.c x))))

/-- The vertices in space. -/
def lift (h : V → ℝ) (v : V) : Fin 3 → ℝ := above (D.r v) (h v)

@[simp] lemma pr_lift (h : V → ℝ) (v : V) : pr (D.lift h v) = D.r v := rfl
@[simp] lemma lift_zero (h : V → ℝ) (v : V) : D.lift h v 0 = (D.r v).1 := rfl
@[simp] lemma lift_one (h : V → ℝ) (v : V) : D.lift h v 1 = (D.r v).2 := rfl
@[simp] lemma lift_two (h : V → ℝ) (v : V) : D.lift h v 2 = h v := rfl

variable {D} {A : Finset X} {ε : X → Bool} {h h' : V → ℝ}

lemma under_segment {u v u' v' z : Fin 3 → ℝ} (hu : Under (u 2) (v 2) (u' 2) (v' 2))
    (h1 : z ∈ segment ℝ u v) (h2 : z ∈ segment ℝ u' v') : False := by
  obtain ⟨a1, a2, a3, a4⟩ := hu
  have k1 : z 2 < min (u' 2) (v' 2) := height_lt h1 (lt_min a1 a2) (lt_min a3 a4)
  have k2 : min (u' 2) (v' 2) ≤ z 2 :=
    (convex_Ici (min (u' 2) (v' 2))).segment_subset (mem_Ici.2 (min_le_left _ _))
      (mem_Ici.2 (min_le_right _ _)) (height_mem h2)
  exact absurd k1 (not_lt.2 k2)

/-- The two strands of a kept crossing do not meet in space. -/
lemma Fits.not_meet (hf : D.Fits A ε h) {x : X} (hx : x ∈ A) {z : Fin 3 → ℝ}
    (h1 : z ∈ segment ℝ (D.lift h (D.a x)) (D.lift h (D.σ (D.a x))))
    (h2 : z ∈ segment ℝ (D.lift h (D.c x)) (D.lift h (D.σ (D.c x)))) : False := by
  cases he : ε x
  · exact under_segment ((hf x hx).2 he) h1 h2
  · exact under_segment ((hf x hx).1 he) h2 h1

/-- Lifted edges that are not the two strands of a kept crossing meet only in a common vertex. -/
lemma lift_meet {v w : V} (hvw : v ≠ w)
    (hp : ∀ x ∈ A, ¬ (v = D.a x ∧ w = D.c x) ∧ ¬ (v = D.c x ∧ w = D.a x)) {z : Fin 3 → ℝ}
    (h1 : z ∈ segment ℝ (D.lift h v) (D.lift h (D.next A v)))
    (h2 : z ∈ segment ℝ (D.lift h w) (D.lift h (D.next A w))) :
    (w = D.next A v ∧ z = D.lift h w) ∨ (v = D.next A w ∧ z = D.lift h v) := by
  have p1 : pr z ∈ D.edge A v := pr_mem_segment h1
  have p2 : pr z ∈ D.edge A w := pr_mem_segment h2
  rcases meet_next hvw hp p1 p2 with ⟨e, e'⟩ | ⟨e, e'⟩
  · exact Or.inl ⟨e, eq_of_pr_eq_of_mem_segment (edge_ne (D := D) (A := A) w) h2 (left_mem_segment ℝ _ _) e'⟩
  · exact Or.inr ⟨e, eq_of_pr_eq_of_mem_segment (edge_ne (D := D) (A := A) v) h1 (left_mem_segment ℝ _ _) e'⟩

/-- Edges in space meet only in a common vertex. -/
lemma Fits.meet (hf : D.Fits A ε h) {v w : V} (hvw : v ≠ w) {z : Fin 3 → ℝ}
    (h1 : z ∈ segment ℝ (D.lift h v) (D.lift h (D.next A v)))
    (h2 : z ∈ segment ℝ (D.lift h w) (D.lift h (D.next A w))) :
    (w = D.next A v ∧ z = D.lift h w) ∨ (v = D.next A w ∧ z = D.lift h v) := by
  refine lift_meet hvw (fun x hx => ⟨?_, ?_⟩) h1 h2
  · rintro ⟨rfl, rfl⟩
    rw [next_a hx] at h1; rw [next_c hx] at h2; exact hf.not_meet hx h1 h2
  · rintro ⟨rfl, rfl⟩
    rw [next_c hx] at h1; rw [next_a hx] at h2; exact hf.not_meet hx h2 h1

/-- **The lifted edges close up to a link.** -/
theorem edgeSystem_lift (hf : D.Fits A ε h) : EdgeSystem (D.lift h) (fun v => D.lift h (D.next A v)) :=
  EdgeSystem.of_closed (fun v e => edge_ne (D := D) (A := A) v (congrArg pr e))
    (fun v w hvw z h1 h2 => by
      rcases hf.meet hvw h1 h2 with ⟨e, e'⟩ | ⟨e, e'⟩
      · exact Or.inl ⟨by rw [e', e], e'⟩
      · exact Or.inr ⟨e', by rw [e', ← e]⟩)
    (fun v => ⟨D.next A v, rfl⟩) (fun v => ⟨(D.next A).symm v, by rw [apply_symm_apply]⟩)

variable (D) in
/-- `L` is the link with the crossings in `A` kept and the vertices at the heights `h`. -/
def IsLift (A : Finset X) (h : V → ℝ) (L : PolygonalLink ℝ (Fin 3 → ℝ)) : Prop :=
  L.dedges = edgeSet (D.lift h) (fun v => D.lift h (D.next A v))

theorem exists_isLift (hf : D.Fits A ε h) : ∃ L, D.IsLift A h L := (edgeSystem_lift hf).exists_link

lemma Under.convex {s t u v s' t' u' v' : ℝ} (h : Under s t u v) (h' : Under s' t' u' v') {x : ℝ} (h0 : 0 ≤ x)
    (h1 : x ≤ 1) : Under ((1 - x) * s + x * s') ((1 - x) * t + x * t') ((1 - x) * u + x * u')
      ((1 - x) * v + x * v') := by
  have key : ∀ {p q p' q' : ℝ}, p < q → p' < q' → (1 - x) * p + x * p' < (1 - x) * q + x * q' := by
    intro p q p' q' hp hp'
    rcases h0.eq_or_lt with rfl | h0
    · linarith
    · nlinarith [mul_pos h0 (sub_pos.2 hp'), mul_nonneg (sub_nonneg.2 h1) (sub_pos.2 hp).le]
  exact ⟨key h.1 h'.1, key h.2.1 h'.2.1, key h.2.2.1 h'.2.2.1, key h.2.2.2 h'.2.2.2⟩

lemma Fits.convex (hf : D.Fits A ε h) (hf' : D.Fits A ε h') {x : ℝ} (h0 : 0 ≤ x) (h1 : x ≤ 1) :
    D.Fits A ε fun v => (1 - x) * h v + x * h' v := fun y hy =>
  ⟨fun e => ((hf y hy).1 e).convex ((hf' y hy).1 e) h0 h1, fun e => ((hf y hy).2 e).convex ((hf' y hy).2 e) h0 h1⟩

lemma continuous_lift (v : V) : Continuous fun x : unitInterval => D.lift (fun v => (1 - x.1) * h v + x.1 * h' v) v := by
  refine continuous_pi fun i => ?_
  fin_cases i
  · exact continuous_const
  · exact continuous_const
  · change Continuous fun x : unitInterval => (1 - x.1) * h v + x.1 * h' v
    fun_prop

/-- **The type of the link does not depend on the heights.** -/
theorem IsLift.deltaEquiv {L L' : PolygonalLink ℝ (Fin 3 → ℝ)} (hL : D.IsLift A h L) (hL' : D.IsLift A h' L')
    (hf : D.Fits A ε h) (hf' : D.Fits A ε h') : DeltaEquiv L L' := by
  refine EdgeSystem.deltaEquiv_of_family (I := V) (fun x => D.lift fun v => (1 - x.1) * h v + x.1 * h' v)
    (fun x v => D.lift (fun v => (1 - x.1) * h v + x.1 * h' v) (D.next A v))
    (fun v => continuous_lift v) (fun v => continuous_lift _)
    (fun x => edgeSystem_lift (hf.convex hf' x.2.1 x.2.2)) ?_ ?_
  · simpa using hL
  · simpa using hL'

/-! ## Heights for given signs -/

lemma a_ne_b (x y : X) : D.a x ≠ D.σ (D.a y) := fun h => by
  obtain rfl := D.eq_of_hull (D.a_mem x) (h ▸ D.b_mem y)
  exact D.ne _ (congrArg D.r h)

lemma c_ne_d (x y : X) : D.c x ≠ D.σ (D.c y) := fun h => by
  obtain rfl := D.eq_of_hull (D.c_mem x) (h ▸ D.d_mem y)
  exact D.ne _ (congrArg D.r h)

lemma a_ne_d (x y : X) : D.a x ≠ D.σ (D.c y) := fun h => by
  obtain rfl := D.eq_of_hull (D.a_mem x) (h ▸ D.d_mem y)
  exact (D.cross x).ad (congrArg D.r h)

lemma c_ne_b (x y : X) : D.c x ≠ D.σ (D.a y) := fun h => by
  obtain rfl := D.eq_of_hull (D.c_mem x) (h ▸ D.b_mem y)
  exact (D.cross x).cb (congrArg D.r h)

variable (D) in
/-- `v` is an end of the strand that is on top for the signs `ε`. -/
def Top (ε : X → Bool) (v : V) : Prop := ∃ x, (ε x = true ∧ (v = D.a x ∨ v = D.σ (D.a x))) ∨
  (ε x = false ∧ (v = D.c x ∨ v = D.σ (D.c x)))

instance (ε : X → Bool) (v : V) : Decidable (D.Top ε v) := by unfold Top; infer_instance

variable (D) in
/-- The height `1` on the strands on top, and `-1` elsewhere. -/
noncomputable def signHeight (ε : X → Bool) (v : V) : ℝ := if D.Top ε v then 1 else -1

lemma top_ab_iff (x : X) : (D.Top ε (D.a x) ↔ ε x = true) ∧ (D.Top ε (D.σ (D.a x)) ↔ ε x = true) := by
  refine ⟨⟨?_, fun h => ⟨x, Or.inl ⟨h, Or.inl rfl⟩⟩⟩, ⟨?_, fun h => ⟨x, Or.inl ⟨h, Or.inr rfl⟩⟩⟩⟩
  · rintro ⟨y, ⟨h, e | e⟩ | ⟨-, e | e⟩⟩
    exacts [D.a_injective e ▸ h, (a_ne_b _ _ e).elim, (D.ac_ne' _ _ e).elim, (a_ne_d _ _ e).elim]
  · rintro ⟨y, ⟨h, e | e⟩ | ⟨-, e | e⟩⟩
    exacts [(a_ne_b _ _ e.symm).elim, D.a_injective (D.σ.injective e) ▸ h, (c_ne_b _ _ e.symm).elim,
      (D.ac_ne' _ _ (D.σ.injective e)).elim]

lemma top_cd_iff (x : X) : (D.Top ε (D.c x) ↔ ε x = false) ∧ (D.Top ε (D.σ (D.c x)) ↔ ε x = false) := by
  refine ⟨⟨?_, fun h => ⟨x, Or.inr ⟨h, Or.inl rfl⟩⟩⟩, ⟨?_, fun h => ⟨x, Or.inr ⟨h, Or.inr rfl⟩⟩⟩⟩
  · rintro ⟨y, ⟨-, e | e⟩ | ⟨h, e | e⟩⟩
    exacts [(D.ac_ne' _ _ e.symm).elim, (c_ne_b _ _ e).elim, D.c_injective e ▸ h, (c_ne_d _ _ e).elim]
  · rintro ⟨y, ⟨-, e | e⟩ | ⟨h, e | e⟩⟩
    exacts [(a_ne_d _ _ e.symm).elim, (D.ac_ne' _ _ (D.σ.injective e).symm).elim, (c_ne_d _ _ e.symm).elim,
      D.c_injective (D.σ.injective e) ▸ h]

lemma signHeight_ab (x : X) : D.signHeight ε (D.a x) = (if ε x then 1 else -1) ∧
    D.signHeight ε (D.σ (D.a x)) = if ε x then 1 else -1 := by
  unfold signHeight; simp only [top_ab_iff, and_self]

lemma signHeight_cd (x : X) : D.signHeight ε (D.c x) = (if ε x then -1 else 1) ∧
    D.signHeight ε (D.σ (D.c x)) = if ε x then -1 else 1 := by
  unfold signHeight; simp only [top_cd_iff, and_self]; cases ε x <;> simp

/-- **Every choice of signs has heights.** -/
theorem fits_signHeight (A : Finset X) (ε : X → Bool) : D.Fits A ε (D.signHeight ε) := fun x _ => by
  unfold Under
  rw [(signHeight_ab x).1, (signHeight_ab x).2, (signHeight_cd x).1, (signHeight_cd x).2]
  constructor <;> intro h <;> rw [h] <;> norm_num

lemma Fits.congr {ε' : X → Bool} (hf : D.Fits A ε h) (he : ∀ x ∈ A, ε x = ε' x) : D.Fits A ε' h :=
  fun x hx => he x hx ▸ hf x hx

lemma Fits.subset {B : Finset X} (hf : D.Fits A ε h) (hB : B ⊆ A) : D.Fits B ε h := fun x hx => hf x (hB hx)

end Shadow

end QOU.MathlibExt.PL
