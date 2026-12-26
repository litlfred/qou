import QOU.Transcendental.HyperbolicVolume.Angled.Metric.IsometryLinear
import QOU.Transcendental.HyperbolicVolume.Angled.Metric.FixOrReflect
import QOU.Transcendental.MassTheory.IdealGluingQuotient.VecHomeo
import QOU.Transcendental.MassTheory.IdealPoincareGlobalStep.PoincareExtContinuous
import QOU.Transcendental.MassTheory.IdealTetSimplex.FrameHomeo


/-!
# Crossing a face in a hyperbolic structure

Let two ideal tetrahedra `T`, `T'` be parametrised by simplices without their vertices, so that faces
go to faces; nothing else is asked of the parametrisations. Let `M ∈ SL₂(ℂ)` carry the vertices of
the face `k` of `T` to those of the face `k'` of `T'`, with the two tetrahedra on opposite sides. If
an isometry `u` glues `T'` to `T` along this face, and interior points stay apart, then `u` is the
inverse of `M`.

The isometry `u ∘ M` maps each edge of the face into itself. So it is the identity or the reflection
in the face (`fix_or_reflect`), and a reflection would lay `T'` over `T`.

Archimedean step: T3 cross_face
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Angled

open QOU.Core
open QOU.HyperbolicVolume QOU.HyperbolicVolume.TruncatedTetrahedron QOU.Core.HermitianCone
open QOU.Core.QuaternionPoincare QOU.Core.PlacedTetSides QOU.Core.SimplexGluing
open QOU.FluidDynamics Filter Topology
open QOU.Core.HermitianCone.Frame (ray)

/-- **An isometry that glues two tetrahedra along a face is the inverse of the face pairing.** -/
theorem cross_face {T T' : Frame} {M : SL2C} {k : Fin 4} {τ : Equiv.Perm (Fin 4)}
    (hV : ∀ m, m ≠ k → ∃ c : ℂ, c ≠ 0 ∧ linSL M (T.v m) = c • T'.v (τ m))
    (hS : ∀ y ∈ (upperHalf : Set (Fin 3 → ℝ)),
      T.l k (HermitianCone.lift y) < 0 → 0 < T'.l (τ k) (HermitianCone.lift (poincareExt M y)))
    (e : Point (Fin 4) ℝ 2 ≃ₜ T.Closed) (e' : Point (Fin 4) ℝ 2 ≃ₜ T'.Closed)
    (he : ∀ x m, x.coord m = 0 ↔ T.l m (HermitianCone.lift (e x).1.1) = 0)
    (he' : ∀ x m, x.coord m = 0 ↔ T'.l m (HermitianCone.lift (e' x).1.1) = 0)
    {u : H3 → H3} (hu : Isometry u)
    (hglue : ∀ x : Point (Fin 4) ℝ 2, x.coord k = 0 →
      u (vecHomeo.symm (e' (x.map τ)).1) = vecHomeo.symm (e x).1)
    (hint : ∀ x x' : Point (Fin 4) ℝ 2, (∀ m, x.coord m ≠ 0) →
      u (vecHomeo.symm (e' x').1) = vecHomeo.symm (e x).1 →
        (e' x').1 = (e x).1 ∧ T' = T ∧ τ k ≠ k)
    (y : ↥(upperHalf : Set (Fin 3 → ℝ))) :
    u (vecHomeo.symm ⟨poincareExt M y.1, poincareExt_mapsTo M.2 y.2⟩) = vecHomeo.symm y := by
  obtain ⟨A, hA, hAl⟩ := exists_linear_of_isometry hu
  let G : ℝ × ℂ × ℝ →ₗ[ℝ] ℝ × ℂ × ℝ :=
    { toFun := hermAct (ent (ofSL M)), map_add' := hermAct_add _, map_smul' := hermAct_smul _ }
  have hG : ∀ X Y, Bf (G X) (G Y) = Bf X Y := fun X Y => by
    rw [Bf_polar, Bf_polar X, ← map_add]
    change (Q (hermAct (ent _) _) - Q (hermAct (ent _) _) - Q (hermAct (ent _) _)) / 2 = _
    rw [Q_hermAct_SL, Q_hermAct_SL, Q_hermAct_SL]
  let m : ↥(upperHalf : Set (Fin 3 → ℝ)) → ↥(upperHalf : Set (Fin 3 → ℝ)) := fun y =>
    ⟨poincareExt M y.1, poincareExt_mapsTo M.2 y.2⟩
  let ψ : ↥(upperHalf : Set (Fin 3 → ℝ)) → ↥(upperHalf : Set (Fin 3 → ℝ)) := fun y =>
    vecHomeo (u (vecHomeo.symm (m y)))
  have hlift : ∀ p : H3, liftH p = HermitianCone.lift (vecHomeo p).1 := fun p => by
    refine Prod.ext ?_ (Prod.ext rfl rfl)
    change ‖p.z‖ ^ 2 + p.t ^ 2 = p.z.re ^ 2 + p.z.im ^ 2 + p.t ^ 2
    rw [Complex.sq_norm, Complex.normSq_apply]
    ring
  have hGl : ∀ y : ↥(upperHalf : Set (Fin 3 → ℝ)), ∃ r : ℝ, 0 < r ∧ G (HermitianCone.lift y.1) = r • HermitianCone.lift (m y).1 :=
    fun y => hermAct_lift M y.2
  have hBl : ∀ y : ↥(upperHalf : Set (Fin 3 → ℝ)), ∃ r : ℝ, 0 < r ∧
      (A ∘ₗ G) (HermitianCone.lift y.1) = r • HermitianCone.lift (ψ y).1 := fun y => by
    obtain ⟨r, hr, h⟩ := hGl y
    obtain ⟨s, hs, h'⟩ := hAl (vecHomeo.symm (m y))
    refine ⟨r * s, mul_pos hr hs, ?_⟩
    rw [LinearMap.comp_apply, h, map_smul, mul_smul]
    refine congrArg (r • ·) ?_
    rw [hlift, hlift, Homeomorph.apply_symm_apply] at h'
    exact h'
  -- the vertices
  have hray : ∀ a, a ≠ k → ∃ α : ℝ, 0 < α ∧ G (ray T a) = α • ray T' (τ a) := fun a ha =>
    let ⟨_, c0, hc⟩ := hV a ha
    Frame.hermAct_ray c0 hc
  have hdual : ∀ a b, T.l a (ray T b) = if a = b then 1 else 0 := T.dual
  have hdual' : ∀ a b, T'.l a (ray T' b) = if a = b then 1 else 0 := T'.dual
  have ladd : ∀ a X Y, T.l a (X + Y) = T.l a X + T.l a Y := fun a => (T.l_linear a).map_add
  have ladd' : ∀ a X Y, T'.l a (X + Y) = T'.l a X + T'.l a Y := fun a => (T'.l_linear a).map_add
  -- a point of the face of `T` and its image
  have hface : ∀ y : ↥(upperHalf : Set (Fin 3 → ℝ)), (∀ a, 0 ≤ T'.l a (HermitianCone.lift (m y).1)) →
      T'.l (τ k) (HermitianCone.lift (m y).1) = 0 → (∀ a, 0 ≤ T.l a (HermitianCone.lift (ψ y).1)) ∧
        ∀ a, T.l a (HermitianCone.lift (ψ y).1) = 0 ↔ T'.l (τ a) (HermitianCone.lift (m y).1) = 0 := fun y h0 hk => by
    let x' := e'.symm ⟨m y, h0⟩
    have hx' : (e' x').1 = m y := congrArg Subtype.val (e'.apply_symm_apply _)
    let x := x'.map τ⁻¹
    have hx : x.map τ = x' := Point.ext (funext fun i => congrArg x'.coord (τ.apply_symm_apply i))
    have hc : ∀ a, x.coord a = 0 ↔ T'.l (τ a) (HermitianCone.lift (m y).1) = 0 := fun a => by
      rw [← hx', ← he', ← hx, Point.map_coord]
    have h := hglue x ((hc k).2 hk)
    rw [hx, hx'] at h
    have h' : ψ y = (e x).1 := by
      change vecHomeo (u _) = _
      rw [h, Homeomorph.apply_symm_apply]
    rw [h']
    exact ⟨(e x).2, fun a => (he x a).symm.trans (hc a)⟩
  have key := fix_or_reflect T k (A ∘ₗ G) (fun X Y => (hA _ _).trans (hG X Y)) (by
    intro a b ha hb hab t ht
    let s : Fin 4 → ℝ := fun m => (if a = m then 1 else 0) + if b = m then t else 0
    have hs0 : ∀ m, 0 ≤ s m := fun m => add_nonneg (by split_ifs <;> norm_num)
      (by split_ifs <;> linarith)
    have hs : T.mat s = ray T a + t • ray T b := by
      simp only [Frame.mat, s, add_smul, Finset.sum_add_distrib, ite_smul, one_smul, zero_smul,
        Finset.sum_ite_eq, Finset.mem_univ, if_true, ray]
    have hQ := (T.Q_mat_pos_iff hs0).2 (by
      refine (Finset.card_pair hab).symm.le.trans (Finset.card_le_card fun m hm => ?_)
      simp only [Finset.mem_insert, Finset.mem_singleton] at hm
      simp only [Finset.mem_filter, Finset.mem_univ, true_and]
      rcases hm with rfl | rfl
      · simp only [s, if_true, if_neg hab.symm]; norm_num
      · simp only [s, if_true, if_neg hab]; linarith [ht.ne'])
    have hc := T.mat_c_pos hs0 hQ
    rw [hs] at hQ hc
    set X := ray T a + t • ray T b with hX
    let y : ↥(upperHalf : Set (Fin 3 → ℝ)) := ⟨toPt X, toPt_mem hQ hc⟩
    have hy : X = X.2.2 • HermitianCone.lift y.1 := by
      change X = _ • HermitianCone.lift (toPt X)
      rw [lift_toPt hQ.le hc.ne', smul_inv_smul₀ hc.ne']
    obtain ⟨r, hr, hGy⟩ := hGl y
    obtain ⟨r', hr', hBy⟩ := hBl y
    obtain ⟨α, hα, hαa⟩ := hray a ha
    obtain ⟨β, hβ, hβb⟩ := hray b hb
    have hGX : ∀ c, (X.2.2 * r) * T'.l c (HermitianCone.lift (m y).1) =
        (if c = τ a then α else 0) + if c = τ b then t * β else 0 := fun c => by
      rw [← T'.l_smul, mul_smul, ← hGy, ← map_smul, ← hy, hX, map_add, map_smul, hαa, hβb, ladd',
        T'.l_smul, T'.l_smul, T'.l_smul, hdual', hdual']
      split_ifs <;> ring
    have hr0 : 0 < X.2.2 * r := mul_pos hc hr
    have hnn : ∀ c, 0 ≤ T'.l c (HermitianCone.lift (m y).1) := fun c => by
      refine nonneg_of_mul_nonneg_right (a := X.2.2 * r) ?_ hr0
      rw [hGX]
      exact add_nonneg (by split_ifs <;> linarith) (by split_ifs <;> positivity)
    have h0 : ∀ c, c ≠ a → c ≠ b → T'.l (τ c) (HermitianCone.lift (m y).1) = 0 := fun c h1 h2 => by
      have := hGX (τ c)
      rw [if_neg (τ.injective.ne h1), if_neg (τ.injective.ne h2), add_zero] at this
      exact (mul_eq_zero.1 this).resolve_left hr0.ne'
    obtain ⟨g1, g2⟩ := hface y hnn (h0 k ha.symm hb.symm)
    have hBX : ∀ c, T.l c ((A ∘ₗ G) X) = X.2.2 * r' * T.l c (HermitianCone.lift (ψ y).1) := fun c => by
      conv_lhs => rw [hy, map_smul, hBy, smul_smul, T.l_smul]
    refine ⟨fun c h1 h2 => by rw [hBX, (g2 c).2 (h0 c h1 h2), mul_zero], ?_⟩
    rw [hBX]
    refine mul_pos (mul_pos hc hr') (lt_of_le_of_ne (g1 a) fun h => ?_)
    have h1 := (g2 a).1 h.symm
    have h2 := hGX (τ a)
    rw [h1, mul_zero, if_pos rfl, if_neg (τ.injective.ne hab), add_zero] at h2
    exact hα.ne h2)
  obtain ⟨hfix, h | h⟩ := key
  · -- the identity
    obtain ⟨r, hr, hB⟩ := hBl y
    rw [h] at hB
    have : y.1 = (ψ y).1 := by
      rw [← toPt_smul_lift one_pos y.2, one_smul, hB, toPt_smul_lift hr (ψ y).2]
    have h' : ψ y = y := Subtype.ext this.symm
    exact vecHomeo.injective (h'.trans (vecHomeo.apply_symm_apply y).symm)
  · -- a reflection
    exfalso
    have ray_pos : ∀ a, ∃ α : ℝ, a ≠ k → 0 < α ∧ G (ray T a) = α • ray T' (τ a) := fun a => by
      by_cases ha : a = k
      · exact ⟨0, fun h => (h ha).elim⟩
      · exact (hray a ha).imp fun _ h _ => h
    choose α hα using ray_pos
    let S := T.mat fun m => if m = k then 0 else 1
    have hS0 : S = ∑ m, (if m = k then (0 : ℝ) else 1) • ray T m := by
      simp only [S, Frame.mat, ray, smul_smul]
    have hs0 : ∀ m, (0 : ℝ) ≤ if m = k then 0 else 1 := fun m => by split_ifs <;> norm_num
    have hSQ : 0 < Q S := (T.Q_mat_pos_iff hs0).2 (by
      have h3 : (Finset.univ.filter fun m => (if m = k then (0 : ℝ) else 1) ≠ 0) =
          Finset.univ.erase k := by ext m; simp
      rw [h3, Finset.card_erase_of_mem (Finset.mem_univ _)]
      decide)
    have hSc : 0 < S.2.2 := T.mat_c_pos hs0 hSQ
    have hSl : ∀ m, T.l m S = if m = k then 0 else 1 := fun m => T.l_mat _ m
    have hBS : (A ∘ₗ G) S = S := by
      rw [hS0, map_sum]
      refine Finset.sum_congr rfl fun m _ => ?_
      rw [map_smul]
      split_ifs with hm
      · rw [zero_smul, zero_smul]
      · rw [hfix m hm]
    have hGS : ∀ c, c ≠ k → T'.l (τ c) (G S) = α c := fun c hc => by
      have hsum : ∀ (f : Fin 4 → ℝ × ℂ × ℝ), T'.l (τ c) (∑ m, f m) = ∑ m, T'.l (τ c) (f m) :=
        fun f => map_sum (T'.l_linear (τ c)).mk' f Finset.univ
      rw [hS0, map_sum, hsum, Finset.sum_eq_single c (fun m _ hm => ?_) (by simp)]
      · rw [map_smul, if_neg hc, one_smul, ((hα c) hc).2, T'.l_smul, hdual', if_pos rfl, mul_one]
      · rw [map_smul, T'.l_smul]
        by_cases hmk : m = k
        · rw [if_pos hmk, zero_mul]
        · rw [((hα m) hmk).2, T'.l_smul, hdual', if_neg (τ.injective.ne hm.symm), mul_zero, mul_zero]
    have hGk : T'.l (τ k) (G S) = 0 := by
      have hsum : ∀ (f : Fin 4 → ℝ × ℂ × ℝ), T'.l (τ k) (∑ m, f m) = ∑ m, T'.l (τ k) (f m) :=
        fun f => map_sum (T'.l_linear (τ k)).mk' f Finset.univ
      rw [hS0, map_sum, hsum]
      refine Finset.sum_eq_zero fun m _ => ?_
      rw [map_smul, T'.l_smul]
      by_cases hmk : m = k
      · rw [if_pos hmk, zero_mul]
      · rw [((hα m) hmk).2, T'.l_smul, hdual', if_neg (τ.injective.ne (Ne.symm hmk)), mul_zero,
          mul_zero]
    let X : ℝ → ℝ × ℂ × ℝ := fun ε => S + (-ε) • ray T k
    have hXc : Continuous X := by fun_prop
    have hX0 : X 0 = S := by simp [X]
    have hQc : Continuous Q := by unfold Q; fun_prop
    -- values on the path
    have lB : ∀ m ε, T.l m ((A ∘ₗ G) (X ε)) = T.l m S - ε * T.l m ((A ∘ₗ G) (ray T k)) := fun m ε => by
      rw [map_add, map_smul, hBS, ladd, T.l_smul]; ring
    have lG : ∀ m ε, T'.l m (G (X ε)) = T'.l m (G S) - ε * T'.l m (G (ray T k)) := fun m ε => by
      rw [map_add, map_smul, ladd', T'.l_smul]; ring
    have cB : ∀ m, Continuous fun ε => T.l m ((A ∘ₗ G) (X ε)) := fun m => by
      simp only [lB]; fun_prop
    have cG : ∀ m, Continuous fun ε => T'.l m (G (X ε)) := fun m => by simp only [lG]; fun_prop
    have ev : ∀ {f : ℝ → ℝ}, Continuous f → 0 < f 0 → ∀ᶠ ε in 𝓝[>] (0 : ℝ), 0 < f ε := fun hf h0 =>
      ((hf.tendsto 0).mono_left nhdsWithin_le_nhds).eventually (lt_mem_nhds h0)
    have e1 := ev (hQc.comp hXc) (by simpa only [Function.comp_apply, hX0] using hSQ)
    have e2 := ev ((continuous_snd.comp continuous_snd).comp hXc)
      (by simpa only [Function.comp_apply, hX0] using hSc)
    have e3 : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ m, m ≠ k → 0 < T.l m ((A ∘ₗ G) (X ε)) := by
      refine eventually_all.2 fun m => ?_
      by_cases hm : m = k
      · exact .of_forall fun _ h => (h hm).elim
      · exact (ev (cB m) (by rw [lB, hSl, if_neg hm]; norm_num)).mono fun _ h _ => h
    have e4 : ∀ᶠ ε in 𝓝[>] (0 : ℝ), ∀ m, m ≠ k → 0 < T'.l (τ m) (G (X ε)) := by
      refine eventually_all.2 fun m => ?_
      by_cases hm : m = k
      · exact .of_forall fun _ h => (h hm).elim
      · exact (ev (cG (τ m)) (by rw [lG, hGS m hm]; simpa using ((hα m) hm).1)).mono fun _ h _ => h
    have e5 : ∀ᶠ ε in 𝓝[>] (0 : ℝ), τ k ≠ k → 0 < T.l (τ k) ((A ∘ₗ G) (X ε)) * T'.l k (G (X ε)) -
        T.l k ((A ∘ₗ G) (X ε)) * T'.l (τ k) (G (X ε)) := by
      by_cases hk : τ k = k
      · exact .of_forall fun _ h => (h hk).elim
      · refine (ev (((cB (τ k)).mul (cG k)).sub ((cB k).mul (cG (τ k)))) ?_).mono fun _ h _ => h
        obtain ⟨c, rfl⟩ := τ.surjective k
        have hc : c ≠ τ c := fun h => hk (congrArg τ h).symm
        simp only [lB, lG, zero_mul, sub_zero, hSl, if_neg hk, if_true, hGS c hc, one_mul]
        exact ((hα c) hc).1
    obtain ⟨ε, e1, e2, e3, e4, e5, hε⟩ :=
      (e1.and (e2.and (e3.and (e4.and (e5.and self_mem_nhdsWithin))))).exists
    have hε : 0 < ε := hε
    have e2 : 0 < (X ε).2.2 := e2
    let y : ↥(upperHalf : Set (Fin 3 → ℝ)) := ⟨toPt (X ε), toPt_mem e1 e2⟩
    have hy : X ε = (X ε).2.2 • HermitianCone.lift y.1 := by
      change X ε = _ • HermitianCone.lift (toPt (X ε))
      rw [lift_toPt (le_of_lt e1) (ne_of_gt e2), smul_inv_smul₀ (ne_of_gt e2)]
    obtain ⟨r, hr, hGy⟩ := hGl y
    obtain ⟨r', hr', hBy⟩ := hBl y
    have vB : ∀ c, T.l c ((A ∘ₗ G) (X ε)) = (X ε).2.2 * r' * T.l c (HermitianCone.lift (ψ y).1) := fun c => by
      conv_lhs => rw [hy, map_smul, hBy, smul_smul, T.l_smul]
    have vG : ∀ c, T'.l c (G (X ε)) = (X ε).2.2 * r * T'.l c (HermitianCone.lift (m y).1) := fun c => by
      conv_lhs => rw [hy, map_smul, hGy, smul_smul, T'.l_smul]
    have pB : ∀ c, 0 < T.l c (HermitianCone.lift (ψ y).1) := fun c => by
      refine pos_of_mul_pos_right (a := (X ε).2.2 * r') ?_ (mul_pos e2 hr').le
      rw [← vB]
      by_cases hc : c = k
      · rw [hc, lB, hSl, if_pos rfl, h]; linarith
      · exact e3 c hc
    have pG : ∀ c, 0 < T'.l c (HermitianCone.lift (m y).1) := fun c => by
      obtain ⟨c, rfl⟩ := τ.surjective c
      by_cases hc : c = k
      · rw [hc]
        refine hS y.1 y.2 ?_
        have h1 : T.l k (X ε) < 0 := by
          rw [show X ε = S + (-ε) • ray T k from rfl, ladd, T.l_smul, hdual, hSl, if_pos rfl,
            if_pos rfl]
          linarith
        rw [hy, T.l_smul] at h1
        exact neg_of_mul_neg_right h1 e2.le
      · refine pos_of_mul_pos_right (a := (X ε).2.2 * r) ?_ (mul_pos e2 hr).le
        rw [← vG]
        exact e4 c hc
    let x := e.symm ⟨ψ y, fun c => (pB c).le⟩
    let x' := e'.symm ⟨m y, fun c => (pG c).le⟩
    have hx : (e x).1 = ψ y := congrArg Subtype.val (e.apply_symm_apply _)
    have hx' : (e' x').1 = m y := congrArg Subtype.val (e'.apply_symm_apply _)
    obtain ⟨h1, hT, hτ⟩ := hint x x' (fun c hc => (pB c).ne' (by rw [← hx]; exact (he x c).1 hc))
      (by rw [hx, hx']; exact (vecHomeo.symm_apply_apply _).symm)
    have h2 : m y = ψ y := hx'.symm.trans (h1.trans hx)
    have h5 := e5 hτ
    rw [vB, vB, vG, vG, h2, hT] at h5
    refine absurd h5 (not_lt.2 (le_of_eq ?_))
    ring

end QOU.HyperbolicVolume.Angled
