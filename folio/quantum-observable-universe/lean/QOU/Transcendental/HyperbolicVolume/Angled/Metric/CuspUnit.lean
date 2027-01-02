import QOU.Transcendental.HyperbolicVolume.Angled.Metric.Action
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.NoShrink
import QOU.Transcendental.MassTheory.IdealTetSimplex.FrameHomeo
import QOU.Core.HermitianRay
import QOU.Transcendental.HyperbolicVolume.Unknot.NotHyperbolicOfCircleProd

/-!
# In a complete metric a cusp has no scaling

Let `F : ℍ³ → ℍ³ → X` be a covering of a space of glued simplices, in which one simplex is an ideal
tetrahedron with a vertex `v`. If `t ∈ SL₂(ℂ)` fixes the line of `v`, with eigenvalue `κ`, and the covering
does not change under `t`, then `κ² = 1`: the covering maps a neighbourhood of the vertex to a cusp.

For `‖κ‖ = 1`, `t` has a fixed point, so it is the identity on `ℍ³`. For `‖κ‖ ≠ 1` it scales the edges
that end in `v`, which `not_invariant_of_one_lt` excludes.

Archimedean step: T3 sq_eq_one_of_invariant
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core
open QOU.Core.QuaternionPoincare QOU.Core.PlacedTetSides QOU.Core.SimplexGluing
open QOU.Core.HermitianCone QOU.Core.CuspScaling QOU.Core.CuspLinkTriangle QOU.Core.IdealFaceForm
open QOU.FluidDynamics QOU.Core.UnitSphereInversion QOU.Core.EdgeCycleDevelop Filter Topology

/-- **The square of the eigenvalue at a vertex is one.** -/
theorem sq_eq_one_of_invariant {V : Type*} {G : Glue V (Fin 4)} {i : V}
    {q : H3 → Glue.Space G ℝ 2} (hq : IsCoveringMap q) {F : H3 → H3} (hF : Continuous F)
    (hFi : Function.Injective F) {T : Frame} (e : Point (Fin 4) ℝ 2 ≃ₜ T.Closed)
    (he : ∀ x, q (F (vecHomeo.symm (e x).1)) = Glue.pt G i x) {t : SL2C} {m : Fin 4} {κ : ℂ}
    (hκ : linSL t (T.v m) = κ • T.v m) (hinv : ∀ p, q (F (act t p)) = q (F p)) : κ ^ 2 = 1 := by
  obtain ⟨act_i, act_mul, act_one, act_diag⟩ := act_props
  have hv : T.v m ≠ 0 := fun h => by
    obtain ⟨l, hl⟩ : ∃ l, l ≠ m := exists_ne m
    exact T.vdet_ne m l hl.symm (by rw [h]; simp [vdet])
  -- the case `1 < ‖κ‖`
  have key : ∀ {t : SL2C} {κ : ℂ}, linSL t (T.v m) = κ • T.v m → (∀ p, q (F (act t p)) = q (F p)) →
      ¬ 1 < ‖κ‖ := by
    intro t κ hκ hinv h1
    have hκ0 : κ ≠ 0 := norm_pos_iff.1 (one_pos.trans h1)
    have hκ2 : κ ^ 2 ≠ 1 := fun e => by
      have := congrArg norm e
      rw [norm_pow, norm_one] at this
      nlinarith
    obtain ⟨P, μ, hμ, hP, hγ⟩ := exists_diag_conj hv hκ0 hκ2 hκ
    obtain ⟨l, hl⟩ : ∃ l, l ≠ m := exists_ne m
    obtain ⟨z₀, ν, hν⟩ : ∃ a ν : ℂ, linSL P (a, 1) = ν • T.v l := by
      obtain ⟨x, y, hxy⟩ : ∃ x y, linSL P⁻¹ (T.v l) = (x, y) := ⟨_, _, rfl⟩
      have hl' : T.v l = linSL P (x, y) := by rw [← hxy, linSL_linSL_inv]
      have hy : y ≠ 0 := by
        rintro rfl
        refine T.vdet_ne m l hl.symm ?_
        have e1 : T.v l = (x * μ) • T.v m := by
          rw [hl', mul_smul, ← hP, ← linSL_smul]
          simp
        rw [e1]
        simp only [vdet, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
        ring
      refine ⟨x / y, y⁻¹, ?_⟩
      rw [hl', ← linSL_smul]
      refine congrArg _ (Prod.ext ?_ ?_)
      · simp [div_eq_inv_mul]
      · simp [hy]
    refine not_invariant_of_one_lt (Φ := fun p => q (F (act P p)))
      (φ := fun x => act P⁻¹ (vecHomeo.symm (e x).1)) (i := i) (z₀ := z₀) (a := κ ^ 2)
      (r := Complex.normSq κ) (hq.continuous.comp (hF.comp (act_i P).continuous))
      ((act_i _).continuous.comp (vecHomeo.symm.continuous.comp (continuous_subtype_val.comp e.continuous)))
      (fun x => ?_) (fun s hs => ?_) ?_ ?_ fun z s hs => ?_
    · change q (F (act P (act P⁻¹ _))) = _
      rw [← act_mul, mul_inv_cancel, act_one, he]
    · -- the vertical line lies in the tetrahedron
      let p : H3 := ⟨z₀, s, hs⟩
      have hpos : ∀ a b, 0 ≤ T.l a (rk (T.v b)) := fun a b => by
        have h := T.dual a b
        rw [T.l_smul] at h
        refine nonneg_of_mul_nonneg_right (a := T.w b) ?_ (T.w_pos b)
        rw [h]
        split_ifs <;> norm_num
      obtain ⟨r, hr, h⟩ := hermAct_lift P (vecHomeo p).2
      have hp : HermitianCone.lift (vecHomeo p).1 = rk (z₀, 1) + s ^ 2 • rk (1, 0) := by
        refine Prod.ext ?_ (Prod.ext ?_ ?_)
        · change z₀.re ^ 2 + z₀.im ^ 2 + s ^ 2 = Complex.normSq z₀ + s ^ 2 * Complex.normSq 1
          rw [Complex.normSq_apply, map_one]
          ring
        · simp [HermitianCone.lift, rk, vecHomeo, p]; rfl
        · simp [HermitianCone.lift, rk]
      have hin : ∀ k, 0 ≤ T.l k (HermitianCone.lift (poincareExt P (vecHomeo p).1)) := fun k => by
        refine nonneg_of_mul_nonneg_right (a := r) ?_ hr
        rw [← T.l_smul, ← h, hp, hermAct_add, hermAct_smul, hermAct_rk, hermAct_rk, hν, hP, rk_smul, rk_smul,
          (T.l_linear k).map_add, T.l_smul, T.l_smul, T.l_smul]
        have h1 := hpos k l
        have h2 := hpos k m
        have h3 := Complex.normSq_nonneg ν
        have h4 := Complex.normSq_nonneg μ
        positivity
      refine ⟨e.symm ⟨⟨_, poincareExt_mapsTo P.2 (vecHomeo p).2⟩, hin⟩, ?_⟩
      change act P⁻¹ (vecHomeo.symm (e (e.symm _)).1) = p
      rw [Homeomorph.apply_symm_apply]
      change act P⁻¹ (act P p) = p
      rw [← act_mul, inv_mul_cancel, act_one]
    · rw [norm_pow]; nlinarith
    · rw [← Complex.sq_norm]; nlinarith
    · change q (F (act P _)) = q (F (act P _))
      rw [← act_diag κ hκ0 z s hs, ← act_mul, ← hγ, act_mul, hinv]
  have hκ0 : κ ≠ 0 := by
    rintro rfl
    exact linSL_ne_zero t hv (by rw [hκ, zero_smul])
  by_contra hκ2
  rcases lt_trichotomy ‖κ‖ 1 with h1 | h1 | h1
  · refine key (t := t⁻¹) (κ := κ⁻¹) ?_ (fun p => ?_) ?_
    · have h := congrArg (fun v => κ⁻¹ • linSL t⁻¹ v) hκ
      simp only [linSL_inv_linSL, linSL_smul] at h
      rw [smul_smul, inv_mul_cancel₀ hκ0, one_smul] at h
      exact h.symm
    · rw [← hinv, ← act_mul, mul_inv_cancel, act_one]
    · rw [norm_inv]
      exact (one_lt_inv₀ (norm_pos_iff.2 hκ0)).2 h1
  · obtain ⟨P, μ, hμ, hP, hγ⟩ := exists_diag_conj hv hκ0 hκ2 hκ
    have hn : Complex.normSq κ = 1 := by rw [← Complex.sq_norm, h1, one_pow]
    have h := hq.eq_of_comp_eq (g₁ := fun p => F (act P (act (diagSL hκ0) p)))
      (g₂ := fun p => F (act P p)) (hF.comp ((act_i P).continuous.comp (act_i _).continuous)) (hF.comp (act_i P).continuous)
      (funext fun p => by
        change q (F _) = q (F _)
        rw [← act_mul, ← hγ, act_mul, hinv]) ⟨0, 1, one_pos⟩ (by
        change F (act P _) = F (act P _)
        rw [act_diag]
        simp only [mul_zero, hn, mul_one])
    have h2 := congrArg (act P⁻¹) (hFi (congrFun h ⟨1, 1, one_pos⟩))
    simp only [← act_mul, inv_mul_cancel, act_one, act_diag] at h2
    have h3 := congrArg H3.z h2
    exact hκ2 (by simpa using h3)
  · exact key hκ hinv h1

end QOU.HyperbolicVolume.Angled
