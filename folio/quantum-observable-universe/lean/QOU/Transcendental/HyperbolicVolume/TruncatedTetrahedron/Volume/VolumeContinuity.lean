import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.FrameSchlaefli
import QOU.Transcendental.HyperbolicVolume.TruncatedTetrahedron.Volume.TriangleTerm
import QOU.Transcendental.ConeJacksonLimit.ContinuousBlochD

/-!
# The volume is continuous up to dihedral angle zero

When a dihedral angle tends to zero, the two ideal points on that edge come together and no others
do. So in each triangle two of the three points stay apart, and its term is continuous.

Archimedean step: T3 tendsto_twoVol
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.TruncatedTetrahedron

open Filter Topology TruncatedChain QOU.Archimedean.FiveTermProof

variable {x : Fin 6 → ℝ}

/-- Points on different edges are different. -/
theorem zpt_ne (h : Signs x) {a b : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) (hb : b.1 ≠ b.2)
    (hab : a ≠ b) (hab' : ¬(b.1 = a.2 ∧ b.2 = a.1)) : zpt x a ≠ zpt x b := by
  intro hz
  obtain ⟨w, -, hw⟩ := exists_dual (det4_vert_ne_zero h)
  have ea := edgePt_eq h ha
  have eb := edgePt_eq h hb
  have rb : 0 < height x b := (edgePt_snd_pos h hb).2
  have hu : height x b • edgePt (vert x) (expNeg x) a = height x a • edgePt (vert x) (expNeg x) b := by
    rw [ea, eb, ← hz, smul_smul, smul_smul]
    exact congrArg (· • _) (mul_comm _ _)
  have sa := (expNeg_eq h ha).1
  have hm : ∀ m, height x b * ((if a.1 = m then 1 else 0) + expNeg x a.1 a.2 *
      if a.2 = m then 1 else 0) = height x a * ((if b.1 = m then 1 else 0) + expNeg x b.1 b.2 *
        if b.2 = m then 1 else 0) := by
    intro m
    have := congrArg (lin (w m)) hu
    simpa only [lin_smul, edgePt, lin_add, hw] using this
  have m1 := hm a.1
  have m2 := hm a.2
  rw [if_pos rfl, if_neg ha.symm, mul_zero, add_zero, mul_one] at m1
  rw [if_neg ha, if_pos rfl, zero_add, mul_one] at m2
  by_cases h1 : b.1 = a.1
  · have h2 : b.1 ≠ a.2 := fun h2 => ha (h1.symm.trans h2)
    rw [if_neg h2, zero_add] at m2
    by_cases h3 : b.2 = a.2
    · exact hab (Prod.ext h1.symm h3.symm)
    · rw [if_neg h3, mul_zero, mul_zero] at m2
      exact (mul_pos rb sa).ne' m2
  · rw [if_neg h1, zero_add] at m1
    by_cases h3 : b.2 = a.1
    · have h4 : b.2 ≠ a.2 := fun h4 => ha (h3.symm.trans h4)
      rw [if_neg h4, mul_zero, add_zero, if_neg fun h5 => hab' ⟨h5, h3⟩, mul_zero] at m2
      exact (mul_pos rb sa).ne' m2
    · rw [if_neg h3, mul_zero, mul_zero] at m1
      exact rb.ne' m1

/-- The term of a triangle is continuous. -/
theorem continuousAt_term (h : Signs x) {a b c : Fin 4 × Fin 4} (ha : a.1 ≠ a.2) (hb : b.1 ≠ b.2)
    (hc : c.1 ≠ c.2) (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) : ContinuousAt
      (fun x => blochD ((zpt x c - zpt x a) / (zpt x b - zpt x a))) x := by
  have ca := continuousAt_zpt h ha
  have cb := continuousAt_zpt h hb
  have cc := continuousAt_zpt h hc
  have hD := continuous_blochD
  by_cases h1 : b.1 = a.2 ∧ b.2 = a.1
  · have h2 : zpt x a ≠ zpt x c := zpt_ne h ha hc hac fun h3 =>
      hbc (Prod.ext (h1.1.trans h3.1.symm) (h1.2.trans h3.2.symm))
    have e : (fun x => blochD ((zpt x c - zpt x a) / (zpt x b - zpt x a))) =
        fun x => -blochD ((zpt x b - zpt x a) / (zpt x c - zpt x a)) := funext fun y => by
      rw [← blochD_inv, inv_div]
    rw [e]
    exact (hD.continuousAt.comp ((cb.sub ca).div (cc.sub ca) (sub_ne_zero.2 h2.symm))).neg
  · exact hD.continuousAt.comp ((cc.sub ca).div (cb.sub ca)
      (sub_ne_zero.2 (zpt_ne h ha hb hab h1).symm))

/-- The three points lie on edges and are different. -/
abbrev Tame (a b c : Fin 4 × Fin 4) : Prop :=
  a.1 ≠ a.2 ∧ b.1 ≠ b.2 ∧ c.1 ≠ c.2 ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c

/-- A surface sum of continuous terms is continuous. -/
theorem continuousAt_surface {X : Type*} [TopologicalSpace X] {t : X}
    {F : Fin 4 × Fin 4 → Fin 4 × Fin 4 → Fin 4 × Fin 4 → X → ℝ}
    (H : ∀ a b c, Tame a b c → ContinuousAt (F a b c) t) : ContinuousAt (surface F) t := by
  have h2 : ∀ {f : X → ℝ}, ContinuousAt f t → ContinuousAt (2 * f) t := fun h =>
    continuousAt_const.mul h
  have hx : ∀ a b c d e f, Tame a b c ∧ Tame a c d ∧ Tame a d e ∧ Tame a e f →
      ContinuousAt (hexagon F a b c d e f) t := fun a b c d e f h =>
    (((H _ _ _ h.1).add (H _ _ _ h.2.1)).add (H _ _ _ h.2.2.1)).add (H _ _ _ h.2.2.2)
  have hq : ∀ a b c d, Tame a b c ∧ Tame a c d → ContinuousAt (quad F a b c d) t :=
    fun a b c d h => (H _ _ _ h.1).add (H _ _ _ h.2)
  exact
    (((((((H (0, 1) (0, 2) (0, 3) (by decide)).add (H (1, 0) (1, 3) (1, 2) (by decide))).add (H
      (2, 3) (2, 0) (2, 1) (by decide))).add (H (3, 2) (3, 1) (3, 0) (by decide))).neg.sub ((((H
      (1, 0) (2, 0) (3, 0) (by decide)).add (H (0, 1) (3, 1) (2, 1) (by decide))).add (H (3, 2)
      (0, 2) (1, 2) (by decide))).add (H (2, 3) (1, 3) (0, 3) (by decide)))).add (h2 ((((hx (1,
      2) (2, 1) (2, 3) (3, 2) (3, 1) (1, 3) (by decide)).sub (hx (0, 2) (2, 0) (2, 3) (3, 2) (3,
      0) (0, 3) (by decide))).add (hx (0, 1) (1, 0) (1, 3) (3, 1) (3, 0) (0, 3) (by decide))).sub
      (hx (0, 1) (1, 0) (1, 2) (2, 1) (2, 0) (0, 2) (by decide))))).add ((((((hq (0, 2) (2, 0)
      (3, 0) (0, 3) (by decide)).sub (hq (0, 1) (1, 0) (3, 0) (0, 3) (by decide))).add (hq (0, 1)
      (1, 0) (2, 0) (0, 2) (by decide))).add (((hq (1, 3) (3, 1) (2, 1) (1, 2) (by decide)).sub
      (hq (1, 0) (0, 1) (2, 1) (1, 2) (by decide))).add (hq (1, 0) (0, 1) (3, 1) (1, 3) (by
      decide)))).add (((hq (2, 0) (0, 2) (1, 2) (2, 1) (by decide)).sub (hq (2, 3) (3, 2) (1, 2)
      (2, 1) (by decide))).add (hq (2, 3) (3, 2) (0, 2) (2, 0) (by decide)))).add (((hq (3, 1)
      (1, 3) (0, 3) (3, 0) (by decide)).sub (hq (3, 2) (2, 3) (0, 3) (3, 0) (by decide))).add (hq
      (3, 2) (2, 3) (1, 3) (3, 1) (by decide)))))

theorem continuousAt_triangles (h : Signs x) : ContinuousAt (fun x => triangles (zpt x)) x := by
  have e : (fun x => triangles (zpt x)) = surface fun a b c x =>
      blochD ((zpt x c - zpt x a) / (zpt x b - zpt x a)) := by
    funext y
    simp only [triangles, surface, hexagon, quad, Pi.add_apply, Pi.sub_apply, Pi.neg_apply,
      Pi.mul_apply, Pi.ofNat_apply]
  rw [e]
  exact continuousAt_surface fun a b c ⟨h1, h2, h3, h4, h5, h6⟩ =>
    continuousAt_term h h1 h2 h3 h4 h5 h6

/-- **The volume is continuous in the dihedral angles.** -/
theorem tendsto_twoVol {ι : Type*} {l : Filter ι} {β : ι → Fin 6 → ℝ} {α : Fin 6 → ℝ}
    (hβ : Tendsto β l (𝓝 α)) (hα : IsAngles α) (h : ∀ᶠ n in l, IsAngles (β n)) :
    Tendsto (fun n => twoVol (β n)) l (𝓝 (twoVol α)) := by
  have hS : Signs (cosv α) := signs_cos hα
  have hc : Tendsto (fun n => cosv (β n)) l (𝓝 (cosv α)) :=
    tendsto_pi_nhds.2 fun e => (Real.continuous_cos.tendsto _).comp (tendsto_pi_nhds.1 hβ e)
  rw [twoVol_eq hα]
  refine (((continuousAt_triangles hS).tendsto.comp hc).const_mul (orient (cosv α))).congr' ?_
  filter_upwards [h, hc.eventually (orient_eventually hS)] with n h1 h2
  rw [twoVol_eq h1, h2]; rfl

end QOU.HyperbolicVolume.TruncatedTetrahedron
