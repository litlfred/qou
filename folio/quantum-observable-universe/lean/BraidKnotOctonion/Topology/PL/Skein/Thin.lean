/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Skein.Spread
import BraidKnotOctonion.Topology.PL.Markov.IndepInsert

set_option autoImplicit false

/-!
# Half-planes close to the crossing

`Tied.order`: at the crossing of a skein triple on half-planes, the strand `t` comes from inside of `s`,
passes above it on half-plane `0`, and goes on outside of it.

`Tied.exists_thin`: with half-planes added close to half-plane `0`, the order of the other strands does not
change between them (`Thin`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set PolygonalLink Topology AngRead

variable {S : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ))} {a b c e m : Fin 3 → ℝ} {μ κ ν : ℝ}
  {P N O : PolygonalLink ℝ (Fin 3 → ℝ)} {n M : ℕ} {σ : Equiv.Perm (Fin (n + 1))} {d : ℕ → ℝ × ℝ}
  {D : Fin (n + 1) → ℕ → ℝ × ℝ} {s t : Fin (n + 1)}

lemma vert_0 (p : Fin (n + 1)) (k : ℕ) : angVert d D p k 0 = (D p k).1⁻¹ * (d k).1 := rfl

lemma vert_1 (p : Fin (n + 1)) (k : ℕ) : angVert d D p k 1 = (D p k).1⁻¹ * (d k).2 := rfl

/-- **The order of the two strands of the crossing.** -/
theorem Tied.order (h : Tied M σ d D s t m S a b c e μ κ ν P N O) :
    (D s 0).1 = (D t 0).1 ∧ (D t 1).1 < (D s 1).1 ∧
      (D (σ.symm s) (M - 1)).1 < (D (σ.symm t) (M - 1)).1 ∧
      (D s 0).2 < (D t 0).2 ∧ (D t 0).2 < (D s 0).1 * m 2 := by
  have hM := h.ang.three
  have hY := h.ang.pos
  obtain ⟨-, μ0, μ1, κ0, κ1, ν0, ν1, heq⟩ := h.held.tri.cross
  obtain ⟨ha, hb, hc, he⟩ := h.ends
  have st := h.held.stand
  have g0 := st.hor0; have g1 := st.hor1; have up := st.up; have cr := st.cr
  have h₁ := h.held.h₁; have h₂ := h.held.h₂
  rw [h₁, h₂] at heq
  rw [h₁] at g0 g1 up
  -- the same point of the horizontal plane
  have e0 : angVert d D t 0 0 = angVert d D s 0 0 := by
    rw [heq]; simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, g0]; ring
  have e1 : angVert d D t 0 1 = angVert d D s 0 1 := by
    rw [heq]; simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul, g1]; ring
  have e2 : angVert d D t 0 2 = angVert d D s 0 2 + ν * (m 2 - angVert d D s 0 2) := by
    rw [heq]; simp only [pt, Pi.add_apply, Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
  have ys := hY s 0 (by omega)
  have yt := hY t 0 (by omega)
  have det0 := h.ang.det 0 (by omega)
  have det1 := h.ang.det (M - 1) (by omega)
  have n0 : angDirNext M d 0 = d 1 := by unfold angDirNext; rw [if_pos (by omega)]
  have n1 : angDirNext M d (M - 1) = d 0 := by unfold angDirNext; rw [if_neg (by omega)]
  rw [n0] at det0; rw [n1] at det1
  simp only [det2] at det0 det1
  have hyy : (D s 0).1 = (D t 0).1 := by
    simp only [vert_0, vert_1] at e0 e1
    have k0 : ((D t 0).1⁻¹ - (D s 0).1⁻¹) * ((d 0).1 * (d 1).2 - (d 0).2 * (d 1).1) = 0 := by
      linear_combination (d 1).2 * e0 - (d 1).1 * e1
    exact (inv_injective (sub_eq_zero.1 ((mul_eq_zero.1 k0).resolve_right det0.ne'))).symm
  have hZ : ∀ p, 0 < (D p 0).1 → (D p 0).2 = (D p 0).1 * angVert d D p 0 2 := by
    intro p hp; simp [angVert, hp.ne']
  -- the directions of the strands
  have ab : ∀ i, angVert d D s 0 i = a i + μ * (b i - a i) := fun i => by rw [← h₁]; simp [pt]
  have ce : ∀ i, angVert d D t 0 i = c i + κ * (e i - c i) := fun i => by rw [← h₂]; simp [pt]
  have cr1 : 0 < turn (fun i => e i - angVert d D t 0 i) (fun i => b i - angVert d D s 0 i) := by
    have : turn (fun i => e i - angVert d D t 0 i) (fun i => b i - angVert d D s 0 i) =
        (1 - κ) * (1 - μ) * turn (e - c) (b - a) := by
      simp only [turn, ab, ce, Pi.sub_apply]; ring
    rw [this]; exact mul_pos (mul_pos (sub_pos.2 κ1) (sub_pos.2 μ1)) cr
  have cr2 : 0 < turn (fun i => angVert d D t 0 i - c i) (fun i => angVert d D s 0 i - a i) := by
    have : turn (fun i => angVert d D t 0 i - c i) (fun i => angVert d D s 0 i - a i) =
        κ * μ * turn (e - c) (b - a) := by
      simp only [turn, ab, ce, Pi.sub_apply]; ring
    rw [this]; exact mul_pos (mul_pos κ0 μ0) cr
  refine ⟨hyy, ?_, ?_, ?_, ?_⟩
  · have y1 := hY s 1 (by omega)
    have y2 := hY t 1 (by omega)
    rw [hb, he] at cr1
    simp only [turn, e0, e1] at cr1
    simp only [vert_0, vert_1] at cr1
    have k : 0 < (D s 0).1⁻¹ * ((D t 1).1⁻¹ - (D s 1).1⁻¹) * ((d 0).1 * (d 1).2 - (d 0).2 * (d 1).1) := by
      refine lt_of_lt_of_eq cr1 ?_; ring
    have k1 := (pos_iff_pos_of_mul_pos k).2 det0
    have k2 := (pos_iff_pos_of_mul_pos k1).1 (inv_pos.2 ys)
    exact (inv_lt_inv₀ y1 y2).1 (by linarith)
  · have y1 := hY (σ.symm s) (M - 1) (by omega)
    have y2 := hY (σ.symm t) (M - 1) (by omega)
    rw [ha, hc] at cr2
    simp only [turn, e0, e1] at cr2
    simp only [vert_0, vert_1] at cr2
    have k : 0 < (D s 0).1⁻¹ * ((D (σ.symm s) (M - 1)).1⁻¹ - (D (σ.symm t) (M - 1)).1⁻¹) *
        ((d (M - 1)).1 * (d 0).2 - (d (M - 1)).2 * (d 0).1) := by
      refine lt_of_lt_of_eq cr2 ?_; ring
    have k1 := (pos_iff_pos_of_mul_pos k).2 det1
    have k2 := (pos_iff_pos_of_mul_pos k1).1 (inv_pos.2 ys)
    exact (inv_lt_inv₀ y2 y1).1 (by linarith)
  · rw [hZ s ys, hZ t yt, ← hyy, e2]
    nlinarith [mul_pos ys (mul_pos ν0 (sub_pos.2 up))]
  · rw [hZ t yt, ← hyy, e2]
    nlinarith [mul_pos ys (mul_pos (sub_pos.2 ν1) (sub_pos.2 up))]

variable (M σ D s t) in
/-- **The neighbours of half-plane `0` are close to it**: on it only the strands `s`, `t` have the same
distance from the axis, and the order of all other pairs is the same on the two neighbours. -/
structure Thin : Prop where
  inj : ∀ p q, (D p 0).1 = (D q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t)
  next : ∀ p q, (D p 0).1 < (D q 0).1 → (D p 1).1 < (D q 1).1
  prev : ∀ p q, (D (σ p) 0).1 < (D (σ q) 0).1 → (D p (M - 1)).1 < (D q (M - 1)).1

/-- **Half-planes can be added close to the crossing.** -/
theorem Tied.exists_thin (h : Tied M σ d D s t m S a b c e μ κ ν P N O)
    (hi : ∀ p q, (D p 0).1 = (D q 0).1 → p = q ∨ (p = s ∨ p = t) ∧ (q = s ∨ q = t)) :
    ∃ (M' : ℕ) (d' : ℕ → ℝ × ℝ) (D' : Fin (n + 1) → ℕ → ℝ × ℝ) (S' : Set ((Fin 3 → ℝ) × (Fin 3 → ℝ)))
      (a' b' c' e' : Fin 3 → ℝ) (μ' κ' : ℝ) (P' N' O' : PolygonalLink ℝ (Fin 3 → ℝ)),
      Tied M' σ d' D' s t m S' a' b' c' e' μ' κ' ν P' N' O' ∧ Thin M' σ D' s t ∧
      DeltaEquiv P P' ∧ DeltaEquiv N N' ∧ DeltaEquiv O O' := by
  have hM := h.ang.three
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
  obtain ⟨τ, ⟨h1, h2, h3⟩, h0 : 0 < τ⟩ := (((ev1.and (ev2.and (gt_mem_nhds (zero_lt_one' ℝ)))).filter_mono
    nhdsWithin_le_nhds).and (self_mem_nhdsWithin (s := Ioi (0 : ℝ)))).exists
  have k1 : M - 1 < M := by omega
  have A₁ := h.ang.insert k1 (sub_pos.2 h3) (sub_lt_self 1 h0)
  have A₂ := A₁.insert (Nat.succ_pos M) h0 h3
  have sK := (h.sub.trans (h.ang.insert_sub k1 (sub_pos.2 h3) (sub_lt_self 1 h0))).trans
    (A₁.insert_sub (Nat.succ_pos M) h0 h3)
  -- the data on the new half-planes
  have D0 : ∀ p, insD (M + 1) 0 τ σ (insD M (M - 1) (1 - τ) σ D) p 0 = D p 0 := fun p => by
    rw [ins_le p le_rfl, ins_le p (Nat.zero_le _)]
  have d0 : insdir (M + 1) 0 τ (insdir M (M - 1) (1 - τ) d) 0 = d 0 := by
    unfold insdir; rw [ins_le _ le_rfl, ins_le _ (Nat.zero_le _)]
  have D1 : ∀ p, (insD (M + 1) 0 τ σ (insD M (M - 1) (1 - τ) σ D) p 1).1 =
      (1 - τ) * (D p 0).1 + τ * (D p 1).1 := fun p => by
    have : angDataNext (M + 1) σ (insD M (M - 1) (1 - τ) σ D) p 0 = D p 1 := by
      unfold angDataNext; rw [if_pos (by omega), zero_add, ins_le p (by omega)]
    rw [show (1 : ℕ) = 0 + 1 from rfl, ins_mid, mid_fst, this, ins_le p (Nat.zero_le _)]
  have D2 : ∀ p, (insD (M + 1) 0 τ σ (insD M (M - 1) (1 - τ) σ D) p (M + 1 + 1 - 1)).1 =
      (1 - τ) * (D (σ p) 0).1 + τ * (D p (M - 1)).1 := fun p => by
    have : angDataNext M σ D p (M - 1) = D (σ p) 0 := by
      unfold angDataNext; rw [if_neg (by omega)]
    rw [ins_gt p (by omega), show M + 1 + 1 - 1 - 1 = M - 1 + 1 by omega, ins_mid, mid_fst, this]
    ring
  have hv : ∀ p, angVert d D p 0 = angVert (insdir (M + 1) 0 τ (insdir M (M - 1) (1 - τ) d))
      (insD (M + 1) 0 τ σ (insD M (M - 1) (1 - τ) σ D)) p 0 := fun p => by
    unfold angVert; rw [D0, d0]
  obtain ⟨S', a', b', c', e', μ', κ', P', N', O', T, E⟩ := h.held.exists_tied_of A₂ sK (hv s) (hv t)
  refine ⟨_, _, _, S', a', b', c', e', μ', κ', P', N', O', T, ⟨?_, ?_, ?_⟩, E⟩
  · intro p q; rw [D0, D0]; exact hi p q
  · intro p q; rw [D0, D0, D1, D1]; exact h1 p q
  · intro p q; rw [D0, D0, D2, D2]; exact h2 p q

end QOU.MathlibExt.PL
