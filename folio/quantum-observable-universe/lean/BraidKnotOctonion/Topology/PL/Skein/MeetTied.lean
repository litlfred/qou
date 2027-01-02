/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.MeetClean

set_option autoImplicit false

/-!
# A crossing on a half-plane gives a skein triple

`Meets.exists_tied`: let two strands of a closed braid cross on half-plane `0`, straight there, and let no
other strand have the same distance from the axis on it. With half-planes added close to half-plane `0`
the crossing carries a skein triple of closed braids.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead

variable {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

lemma cutAt_zero (x y : ℝ × ℝ) : cutAt 0 x y = 0 := by simp [cutAt]

lemma cutAt_cont {x y : ℝ × ℝ} (hx : 0 < x.1) (u v : Fin 3 → ℝ) :
    ContinuousAt (fun τ => pt u v (cutAt τ x y)) 0 := by
  have h : ContinuousAt (fun τ => cutAt τ x y) 0 := by
    unfold cutAt
    exact ContinuousAt.div (by fun_prop) (by fun_prop) (by simpa using hx.ne')
  unfold pt
  exact continuousAt_const.add (h.smul continuousAt_const)

/-- **Half-planes close to half-plane `0` keep the order of the strands.** -/
lemma eventually_thin (hM : 3 ≤ M)
    (hi : ∀ p q, (D p 0).1 = (D q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t)) :
    ∀ᶠ τ in 𝓝 (0 : ℝ), Thin (M + 2) σ (slim M τ σ D) s t := by
  have ev : ∀ x y z w : ℝ, x < y → ∀ᶠ τ in 𝓝 (0 : ℝ), (1 - τ) * x + τ * z < (1 - τ) * y + τ * w := by
    intro x y z w hxy
    have c0 : ContinuousAt (fun τ : ℝ => (1 - τ) * x + τ * z) 0 := by fun_prop
    have c1 : ContinuousAt (fun τ : ℝ => (1 - τ) * y + τ * w) 0 := by fun_prop
    exact c0.eventually_lt c1 (by simpa using hxy)
  have ev1 : ∀ᶠ τ in 𝓝 (0 : ℝ), ∀ p q : Fin (n + 1), (D p 0).1 < (D q 0).1 →
      (1 - τ) * (D p 0).1 + τ * (D p 1).1 < (1 - τ) * (D q 0).1 + τ * (D q 1).1 :=
    Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun q => by
      by_cases hpq : (D p 0).1 < (D q 0).1
      · exact (ev _ _ _ _ hpq).mono fun _ h _ => h
      · exact Filter.Eventually.of_forall fun _ h => absurd h hpq
  have ev2 : ∀ᶠ τ in 𝓝 (0 : ℝ), ∀ p q : Fin (n + 1), (D (σ p) 0).1 < (D (σ q) 0).1 →
      (1 - τ) * (D (σ p) 0).1 + τ * (D p (M - 1)).1 < (1 - τ) * (D (σ q) 0).1 + τ * (D q (M - 1)).1 :=
    Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun q => by
      by_cases hpq : (D (σ p) 0).1 < (D (σ q) 0).1
      · exact (ev _ _ _ _ hpq).mono fun _ h _ => h
      · exact Filter.Eventually.of_forall fun _ h => absurd h hpq
  refine (ev1.and ev2).mono fun τ h => ⟨fun p q e => hi p q ?_, fun p q e => ?_, fun p q e => ?_⟩
  · rwa [slim_zero, slim_zero] at e
  · rw [slim_zero, slim_zero] at e; rw [slim_fst_one, slim_fst_one]; exact h.1 p q e
  · rw [slim_zero, slim_zero] at e
    rw [slim_fst_last (by omega), slim_fst_last (by omega)]; exact h.2 p q e

section Main

variable (A : AngData M σ d D) (hX : Meets M σ D s t)
  (hi : ∀ p q, (D p 0).1 = (D q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t))
include A hX hi

/-- The hull of the crossing between two close half-planes meets no other piece. -/
lemma Meets.eventually_clear : ∀ᶠ τ in 𝓝 (0 : ℝ), ∀ (p : Fin (n + 1)) (k : Fin M), ¬ NearPass M σ s t p k →
    Disjoint (convexHull ℝ {(pt (angVert d D s 0) (angVert d D (σ.symm s) (M - 1))
          (cutAt τ (D s 0) (D (σ.symm s) (M - 1)))),
        pt (angVert d D s 0) (angVert d D s 1) (cutAt τ (D s 0) (D s 1)),
        pt (angVert d D t 0) (angVert d D (σ.symm t) (M - 1)) (cutAt τ (D t 0) (D (σ.symm t) (M - 1))),
        pt (angVert d D t 0) (angVert d D t 1) (cutAt τ (D t 0) (D t 1)),
        apexPt (angVert d D s 0) (angVert d D t 0)})
      (segment ℝ (angVert d D p k) (passNext M σ (angVert d D) p k)) := by
  have hM := A.three
  refine Filter.eventually_all.2 fun p => Filter.eventually_all.2 fun k => ?_
  by_cases hn : NearPass M σ s t p k
  · exact Filter.Eventually.of_forall fun _ h => absurd hn h
  have ys := A.pos s 0 (by omega)
  have yt := A.pos t 0 (by omega)
  have m1 : angVert d D s 0 ∈ segment ℝ (angVert d D s 0) (apexPt (angVert d D s 0) (angVert d D t 0)) :=
    left_mem_segment ℝ _ _
  have m2 : angVert d D t 0 ∈ segment ℝ (angVert d D s 0) (apexPt (angVert d D s 0) (angVert d D t 0)) :=
    ⟨1 / 2, 1 / 2, by norm_num, by norm_num, by norm_num, by unfold apexPt; module⟩
  have z : ∀ {T : Set (Fin 3 → ℝ)} {u v : Fin 3 → ℝ} {x y : ℝ × ℝ}, u ∈ T → pt u v (cutAt 0 x y) ∈ T :=
    fun {T u v x y} h => by
      rw [cutAt_zero, show pt u v 0 = u by unfold pt; module]; exact h
  refine (eventually_disjoint (hX.vertical A hi k.2 hn) (F := ![
    fun τ => pt (angVert d D s 0) (angVert d D (σ.symm s) (M - 1)) (cutAt τ (D s 0) (D (σ.symm s) (M - 1))),
    fun τ => pt (angVert d D s 0) (angVert d D s 1) (cutAt τ (D s 0) (D s 1)),
    fun τ => pt (angVert d D t 0) (angVert d D (σ.symm t) (M - 1)) (cutAt τ (D t 0) (D (σ.symm t) (M - 1))),
    fun τ => pt (angVert d D t 0) (angVert d D t 1) (cutAt τ (D t 0) (D t 1))]) ?_ ?_).mono fun _ h _ => h
  · intro i; fin_cases i
    exacts [cutAt_cont ys _ _, cutAt_cont ys _ _, cutAt_cont yt _ _, cutAt_cont yt _ _]
  · intro i; fin_cases i
    exacts [z m1, z m1, z m2, z m2]

/-- **A crossing on a half-plane gives a skein triple.** -/
theorem Meets.exists_tied {μ₀ κ₀ : ℝ} (μ0 : 0 < μ₀) (μ1 : μ₀ < 1) (κ0 : 0 < κ₀) (κ1 : κ₀ < 1)
    (h₁ : pt (angVert d D (σ.symm s) (M - 1)) (angVert d D s 1) μ₀ = angVert d D s 0)
    (h₂ : pt (angVert d D (σ.symm t) (M - 1)) (angVert d D t 1) κ₀ = angVert d D t 0) :
    ∃ (τ : ℝ) (m : Fin 3 → ℝ) (S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))) (a b c e : Fin 3 → ℝ) (μ κ ν : ℝ)
      (P N O : PolygonalLink ℝ (Fin 3 → ℝ)), 0 < τ ∧ τ < 1 ∧ Thin (M + 2) σ (slim M τ σ D) s t ∧
      Tied (M + 2) σ (slimDir M τ d) (slim M τ σ D) s t m S a b c e μ κ ν P N O := by
  have hM := A.three
  obtain ⟨τ, ⟨hT, hF, τ1⟩, τ0 : 0 < τ⟩ := ((((eventually_thin (σ := σ) hM hi).and
    ((hX.eventually_clear A hi).and (gt_mem_nhds (zero_lt_one' ℝ)))).filter_mono
    nhdsWithin_le_nhds).and (self_mem_nhdsWithin (s := Ioi (0 : ℝ)))).exists
  have A' : AngData (M + 2) σ (slimDir M τ d) (slim M τ σ D) := A.slimmed τ0 τ1
  have X' : Meets (M + 2) σ (slim M τ σ D) s t := hX.slimmed hM τ0
  -- the vertices
  have v0 := fun p => slim_vert_zero (M := M) (τ := τ) (σ := σ) (d := d) (D := D) p
  have v1 := fun p => slim_vert_one (σ := σ) (d := d) hM A.pos τ0.le τ1.le p
  have vm := fun p k h h' => slim_vert_mid (M := M) (τ := τ) (σ := σ) (d := d) (D := D) p (k := k) h h'
  have vl := fun p => slim_vert_last (σ := σ) (d := d) hM A.pos τ0.le τ1.le p
  have cut : ∀ p k q l, k < M → l < M → 0 < cutAt τ (D p k) (D q l) ∧ cutAt τ (D p k) (D q l) < 1 :=
    fun p k q l hk hl => cutAt_mem (A.pos p k hk) (A.pos q l hl) τ0 τ1
  -- the ends of the crossing
  have ea := vl (σ.symm s); have ec := vl (σ.symm t)
  rw [Equiv.apply_symm_apply] at ea ec
  have eb := v1 s; have ee := v1 t
  obtain ⟨μ, m0, m1, k₁⟩ := exists_between μ0 μ1 h₁ (cut s 0 (σ.symm s) (M - 1) (by omega) (by omega)).1
    (cut s 0 s 1 (by omega) (by omega)).1
  obtain ⟨κ, n0, n1, k₂⟩ := exists_between κ0 κ1 h₂ (cut t 0 (σ.symm t) (M - 1) (by omega) (by omega)).1
    (cut t 0 t 1 (by omega) (by omega)).1
  have hX' : Crossing _ _ _ _ _ μ κ (1 / 2) := X'.crossing A' rfl rfl m1 n1
    (a := angVert (slimDir M τ d) (slim M τ σ D) (σ.symm s) (M + 1))
    (c := angVert (slimDir M τ d) (slim M τ σ D) (σ.symm t) (M + 1))
    (by rw [ea, eb, v0]; exact k₁) (by rw [ec, ee, v0]; exact k₂) m0 n0
  have hS := X'.stand A' rfl rfl m1 n1
    (a := angVert (slimDir M τ d) (slim M τ σ D) (σ.symm s) (M + 1))
    (c := angVert (slimDir M τ d) (slim M τ σ D) (σ.symm t) (M + 1))
    (by rw [ea, eb, v0]; exact k₁) (by rw [ec, ee, v0]; exact k₂)
  obtain ⟨P, N, O, T⟩ := Tied.of_data A' (A'.lift_data hT X' (X'.apex_lt A')) (A'.swap_data hT X') X'.ne
    hX' rfl rfl rfl rfl (by rw [ea, eb, v0]; exact k₁) (by rw [ec, ee, v0]; exact k₂) hS (by
      rintro f ⟨p, k, hk, hn, rfl⟩ z hz hz'
      have far : ∀ (q : Fin (n + 1)) (j : ℕ) (hj : j < M), ¬ NearPass M σ s t q j →
          z ∉ segment ℝ (angVert d D q j) (passNext M σ (angVert d D) q j) := fun q j hj h3 h4 => by
        refine Set.disjoint_left.1 (hF q ⟨j, hj⟩ h3) ?_ h4
        rw [ea, eb, ec, ee, v0, v0] at hz; exact hz
      have on : ∀ {x y : Fin 3 → ℝ} {r : ℝ}, 0 < r ∧ r < 1 → pt x y r ∈ segment ℝ x y := fun h =>
        ⟨_, _, (sub_pos.2 h.2).le, h.1.le, sub_add_cancel _ _, by unfold pt; module⟩
      have sub : ∀ {x y u v : Fin 3 → ℝ}, u ∈ segment ℝ x y → v ∈ segment ℝ x y → z ∈ segment ℝ u v →
          z ∈ segment ℝ x y := fun h1 h2 h3 => (convex_segment _ _).segment_subset h1 h2 h3
      dsimp only at hz'
      rcases Nat.eq_zero_or_pos k with rfl | k0
      · -- behind half-plane `0`
        have hp : ¬ (p = s ∨ p = t) := fun h => hn (Or.inl ⟨rfl, h⟩)
        rw [passNext_zero (by omega), v0, v1] at hz'
        refine absurd (sub (left_mem_segment ℝ _ _) (on (cut p 0 p 1 (by omega) (by omega))) hz') ?_
        have := far p 0 (by omega) (by unfold NearPass; omega)
        rwa [passNext_zero hM] at this
      by_cases k1 : k = 1
      · subst k1
        have e2 : passNext (M + 2) σ (angVert (slimDir M τ d) (slim M τ σ D)) p 1 =
            angVert (slimDir M τ d) (slim M τ σ D) p 2 := by unfold passNext; rw [if_pos (by omega)]
        rw [e2] at hz'
        by_cases hp : p = s ∨ p = t
        · have := X'.corner_next A' m1 n1 rfl rfl (by rw [ea, eb, v0]; exact k₁)
            (by rw [ec, ee, v0]; exact k₂) (by omega) hz hz'
          rcases hp with rfl | rfl
          · exact Or.inr (Or.inl this)
          · exact Or.inr (Or.inr (Or.inr this))
        · rw [v1, vm p 1 le_rfl (by omega)] at hz'
          refine absurd (sub (on (cut p 0 p 1 (by omega) (by omega))) (right_mem_segment ℝ _ _) hz') ?_
          have := far p 0 (by omega) (by unfold NearPass; omega)
          rwa [passNext_zero hM] at this
      by_cases k2 : k < M
      · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
        have e2 : passNext (M + 2) σ (angVert (slimDir M τ d) (slim M τ σ D)) p (j + 1) =
            angVert d D p (j + 1) := by
          unfold passNext; rw [if_pos (by omega), vm p (j + 1) (by omega) (by omega)]
        rw [e2, vm p j (by omega) (by omega)] at hz'
        have := far p j (by omega) (by unfold NearPass; omega)
        unfold passNext at this
        rw [if_pos (by omega)] at this
        exact absurd hz' this
      by_cases k3 : k = M
      · subst k3
        have e2 : passNext (k + 2) σ (angVert (slimDir k τ d) (slim k τ σ D)) p k =
            angVert (slimDir k τ d) (slim k τ σ D) p (k + 1) := by
          unfold passNext; rw [if_pos (by omega)]
        rw [e2] at hz'
        by_cases hp : σ p = s ∨ σ p = t
        · have := X'.corner_prev A' m0 n0 (b := angVert (slimDir k τ d) (slim k τ σ D) s 1)
            (e := angVert (slimDir k τ d) (slim k τ σ D) t 1) rfl rfl (by
              rw [show k + 2 - 1 = k + 1 from rfl, ea, eb, v0]; exact k₁)
            (by rw [show k + 2 - 1 = k + 1 from rfl, ec, ee, v0]; exact k₂) (by omega) hz hz'
          rcases hp with rfl | rfl
          · rw [Equiv.symm_apply_apply]; exact Or.inl this
          · rw [Equiv.symm_apply_apply]; exact Or.inr (Or.inr (Or.inl this))
        · obtain ⟨j, rfl⟩ : ∃ j, k = j + 1 := ⟨k - 1, by omega⟩
          rw [vl, vm p j (by omega) (by omega)] at hz'
          rw [Nat.add_sub_cancel] at hz'
          have h5 := on (x := angVert d D (σ p) 0) (y := angVert d D p j) (cut (σ p) 0 p j (by omega) (by omega))
          rw [segment_symm] at h5
          refine absurd (sub (left_mem_segment ℝ _ _) h5 hz') ?_
          have := far p j (by omega) (by unfold NearPass; rw [Nat.add_sub_cancel]; omega)
          have e3 := passNext_last (M := j + 1) (σ := σ) (V := angVert d D) hM p
          rw [Nat.add_sub_cancel] at e3
          rwa [e3] at this
      · obtain rfl : k = M + 1 := by omega
        have hp : ¬ (σ p = s ∨ σ p = t) := fun h => hn (Or.inr ⟨rfl, h⟩)
        have e3 := passNext_last (M := M + 2) (σ := σ) (V := angVert (slimDir M τ d) (slim M τ σ D))
          (by omega) p
        rw [show M + 2 - 1 = M + 1 from rfl] at e3
        rw [e3, v0, vl] at hz'
        have h5 := on (cut (σ p) 0 p (M - 1) (by omega) (by omega)) (x := angVert d D (σ p) 0)
          (y := angVert d D p (M - 1))
        have h6 := sub h5 (left_mem_segment ℝ _ _) hz'
        rw [segment_symm] at h6
        refine absurd h6 ?_
        have := far p (M - 1) (by omega) (by unfold NearPass; omega)
        rwa [passNext_last hM] at this)
  exact ⟨τ, _, _, _, _, _, _, μ, κ, _, P, N, O, τ0, τ1, hT, T⟩

end Main

end QOU.MathlibExt.PL
