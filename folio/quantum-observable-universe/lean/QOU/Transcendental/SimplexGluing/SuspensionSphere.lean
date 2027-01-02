import Mathlib.Analysis.InnerProductSpace.PiL2
import QOU.Core.StrandRelation
import QOU.Transcendental.SimplexGluing.BallMap
import QOU.Transcendental.SimplexGluing.PillowCompact

/-!
# SimplexGluing: the suspension of the pillowcase is the 3-sphere

* `exists_suspension_sphere`: collapse the bottom and the top of the product of the pillowcase with `[0, 1]`, each to a
  point. The result is the unit sphere of `ℝ⁴`. The pillowcase is the boundary of the star-shaped body of
  `exists_ball_map`, so it is the sphere of directions of `ℝ³`.

Archimedean step: T3 `exists_suspension_sphere`
-/

set_option autoImplicit false

open Set Topology

namespace QOU.Core.SimplexGluing

/-- **The suspension of the pillowcase is the 3-sphere.** -/
theorem exists_suspension_sphere :
    ∃ e : Quotient (strandSetoid (R := ℝ) (fun _ : Pillowcase ℝ => False) ⊤ ⊤) ≃
      Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1, Continuous e ∧ Continuous e.symm := by
  obtain ⟨Ψ, cΨ, -, -, -, cone, ray⟩ := exists_ball_map
  let V := Under fun _ : Pillowcase ℝ => (1 : ℝ)
  -- The Euclidean length.
  let l : ℝ × ℂ → ℝ := fun a => √(a.1 ^ 2 + a.2.re ^ 2 + a.2.im ^ 2)
  have lq : ∀ q, l q ^ 2 = q.1 ^ 2 + q.2.re ^ 2 + q.2.im ^ 2 := fun q => Real.sq_sqrt (by positivity)
  have l0 : ∀ q, 0 ≤ l q := fun q => Real.sqrt_nonneg _
  have cl : Continuous l := Real.continuous_sqrt.comp (((continuous_fst.pow 2).add
    ((Complex.continuous_re.comp continuous_snd).pow 2)).add ((Complex.continuous_im.comp continuous_snd).pow 2))
  have nz : ∀ z, Ψ z 1 ≠ 0 := fun z h => by
    have := (cone z z 0 1 le_rfl zero_le_one (by rw [h, smul_zero, smul_zero])).1
    exact zero_ne_one this
  have lp : ∀ q, q ≠ 0 → 0 < l q := fun q hq => by
    refine lt_of_le_of_ne (l0 q) fun h => hq ?_
    have := lq q
    rw [← h, zero_pow two_ne_zero] at this
    have s1 := sq_nonneg q.1
    have s2 := sq_nonneg q.2.re
    have s3 := sq_nonneg q.2.im
    have h1 : q.1 = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    have h2 : q.2.re = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    have h3 : q.2.im = 0 := pow_eq_zero_iff two_ne_zero |>.1 (by linarith)
    exact Prod.ext h1 (Complex.ext h2 h3)
  have pos : ∀ z, 0 < l (Ψ z 1) := fun z => lp _ (nz z)
  let c : V → ℝ := fun x => 2 * √(x.1.2 * (1 - x.1.2)) / l (Ψ x.1.1 1)
  let g : V → Fin 4 → ℝ := fun x =>
    ![c x * (Ψ x.1.1 1).1, c x * (Ψ x.1.1 1).2.re, c x * (Ψ x.1.1 1).2.im, 1 - 2 * x.1.2]
  have c0 : ∀ x, 0 ≤ c x := fun x => div_nonneg (mul_nonneg zero_le_two (Real.sqrt_nonneg _)) (l0 _)
  have sq : ∀ x : V, c x ^ 2 * l (Ψ x.1.1 1) ^ 2 = 4 * (x.1.2 * (1 - x.1.2)) := fun x => by
    change (_ / _) ^ 2 * _ = _
    rw [div_pow, div_mul_cancel₀ _ (pow_ne_zero 2 (pos _).ne'), mul_pow,
      Real.sq_sqrt (mul_nonneg x.2.1 (sub_nonneg.2 x.2.2))]
    norm_num
  have mem : ∀ p : Fin 4 → ℝ, WithLp.toLp 2 p ∈ Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 ↔
      p 0 ^ 2 + p 1 ^ 2 + p 2 ^ 2 + p 3 ^ 2 = 1 := fun p => by
    rw [mem_sphere_zero_iff_norm, EuclideanSpace.norm_eq, Real.sqrt_eq_one, Fin.sum_univ_four]
    simp only [Real.norm_eq_abs, sq_abs]
    (try exact Iff.rfl)
  let G : V → Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 := fun x => ⟨WithLp.toLp 2 (g x), (mem _).2 (by
    change (c x * _) ^ 2 + (c x * _) ^ 2 + (c x * _) ^ 2 + (1 - 2 * x.1.2) ^ 2 = 1
    have h1 := sq x
    rw [lq] at h1
    linear_combination h1)⟩
  have d1 : Continuous fun x : V => Ψ x.1.1 1 :=
    cΨ.comp ((continuous_fst.comp continuous_subtype_val).prodMk continuous_const)
  have d2 : Continuous fun x : V => x.1.2 := continuous_snd.comp continuous_subtype_val
  have cc : Continuous c := (continuous_const.mul (Real.continuous_sqrt.comp (d2.mul (continuous_const.sub d2)))).div
    (cl.comp d1) fun x => (pos _).ne'
  have cG : Continuous G := by
    refine ((PiLp.continuous_toLp 2 _).comp (continuous_pi fun i => ?_)).subtype_mk _
    rcases (by decide : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i with rfl | rfl | rfl | rfl
    · exact cc.mul (continuous_fst.comp d1)
    · exact cc.mul (Complex.continuous_re.comp (continuous_snd.comp d1))
    · exact cc.mul (Complex.continuous_im.comp (continuous_snd.comp d1))
    · exact continuous_const.sub (continuous_const.mul d2)
  let s := strandSetoid (R := ℝ) (fun _ : Pillowcase ℝ => False) ⊤ ⊤
  have gG : ∀ x y, G x = G y ↔ g x = g y := fun x y =>
    ⟨fun h => congrArg (fun q : Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 => q.1.ofLp) h,
      fun h => Subtype.ext (congrArg (WithLp.toLp 2) h)⟩
  have rel : ∀ x y, G x = G y ↔ s x y := by
    intro x y
    rw [gG]
    constructor
    · intro h
      have h3 : 1 - 2 * x.1.2 = 1 - 2 * y.1.2 := congrFun h 3
      have e : x.1.2 = y.1.2 := by linarith
      rcases eq_or_ne x.1.2 0 with x0 | x0
      · exact .inr (.inl ⟨trivial, x0, e ▸ x0⟩)
      rcases eq_or_ne x.1.2 1 with x1 | x1
      · exact .inr (.inr (.inl ⟨trivial, x1, e ▸ x1⟩))
      have cp : c x ≠ 0 := by
        have h1 := lt_of_le_of_ne x.2.1 x0.symm
        have h2 := lt_of_le_of_ne x.2.2 x1
        exact (div_pos (mul_pos two_pos (Real.sqrt_pos.2 (mul_pos h1 (sub_pos.2 h2)))) (pos _)).ne'
      have : c x • Ψ x.1.1 1 = c y • Ψ y.1.1 1 := by
        have k0 : c x * _ = c y * _ := congrFun h 0
        have k1 : c x * _ = c y * _ := congrFun h 1
        have k2 : c x * _ = c y * _ := congrFun h 2
        refine Prod.ext k0 (Complex.ext ?_ ?_)
        · change (c x • (Ψ x.1.1 1).2).re = (c y • (Ψ y.1.1 1).2).re
          rw [Complex.smul_re, Complex.smul_re]; exact k1
        · change (c x • (Ψ x.1.1 1).2).im = (c y • (Ψ y.1.1 1).2).im
          rw [Complex.smul_im, Complex.smul_im]; exact k2
      exact .inl (Subtype.ext (Prod.ext ((cone _ _ _ _ (c0 x) (c0 y) this).2.resolve_left cp) e))
    · have end' : ∀ x y : V, x.1.2 = y.1.2 → x.1.2 * (1 - x.1.2) = 0 → g x = g y := by
        intro x y e h
        have h1 : c x = 0 := by change 2 * √_ / _ = 0; rw [h, Real.sqrt_zero, mul_zero, zero_div]
        have h2 : c y = 0 := by change 2 * √_ / _ = 0; rw [← e, h, Real.sqrt_zero, mul_zero, zero_div]
        change ![_, _, _, _] = ![_, _, _, _]
        rw [h1, h2, e]; simp only [zero_mul]
      rintro (h | ⟨-, a, b⟩ | ⟨-, a, b⟩ | ⟨h | ⟨-, k, h, -⟩ | ⟨-, k, h, -⟩, -⟩)
      · rw [h]
      · exact end' _ _ (a.trans b.symm) (by rw [a, zero_mul])
      · exact end' _ _ (a.trans b.symm) (by rw [a, sub_self, mul_zero])
      all_goals exact h.elim
  have surj : ∀ p, ∃ x, G x = p := by
    rintro ⟨p, hp⟩
    have h := (mem p.ofLp).1 hp
    set u := p.ofLp
    have b1 : u 3 ^ 2 ≤ 1 := by nlinarith [sq_nonneg (u 0), sq_nonneg (u 1), sq_nonneg (u 2)]
    obtain ⟨b2, b3⟩ := abs_le.1 ((sq_le_one_iff_abs_le_one (u 3)).1 b1)
    have t0 : 0 ≤ (1 - u 3) / 2 := by linarith
    have t1 : (1 - u 3) / 2 ≤ 1 := by linarith
    have fin : ∀ x : V, x.1.2 = (1 - u 3) / 2 → c x * (Ψ x.1.1 1).1 = u 0 → c x * (Ψ x.1.1 1).2.re = u 1 →
        c x * (Ψ x.1.1 1).2.im = u 2 → G x = ⟨p, hp⟩ := by
      intro x e0 e1 e2 e3
      refine Subtype.ext (WithLp.ofLp_injective 2 (funext fun i => ?_))
      rcases (by decide : ∀ i : Fin 4, i = 0 ∨ i = 1 ∨ i = 2 ∨ i = 3) i with rfl | rfl | rfl | rfl
      · exact e1
      · exact e2
      · exact e3
      · change 1 - 2 * x.1.2 = u 3
        rw [e0]; ring
    let q : ℝ × ℂ := (u 0, ⟨u 1, u 2⟩)
    have hq : l q ^ 2 = 4 * ((1 - u 3) / 2 * (1 - (1 - u 3) / 2)) := by
      rw [lq]; change u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2 = _; linear_combination h
    by_cases q0 : q = 0
    · have h0 : u 0 = 0 := congrArg Prod.fst q0
      have h1 : u 1 = 0 := congrArg (fun q : ℝ × ℂ => q.2.re) q0
      have h2 : u 2 = 0 := congrArg (fun q : ℝ × ℂ => q.2.im) q0
      let x : V := ⟨(Pillowcase.mk (0, 0), (1 - u 3) / 2), t0, t1⟩
      have cx : c x = 0 := by
        change 2 * √((1 - u 3) / 2 * (1 - (1 - u 3) / 2)) / _ = 0
        rw [show (1 - u 3) / 2 * (1 - (1 - u 3) / 2) = 0 by rw [h0, h1, h2] at h; linear_combination -h / 4,
          Real.sqrt_zero, mul_zero, zero_div]
      exact ⟨x, fin x rfl (by rw [cx, zero_mul, h0]) (by rw [cx, zero_mul, h1]) (by rw [cx, zero_mul, h2])⟩
    · obtain ⟨z, t, tp, ht⟩ := ray q q0
      let x : V := ⟨(z, (1 - u 3) / 2), t0, t1⟩
      have k0 : u 0 = t * (Ψ z 1).1 := congrArg Prod.fst ht
      have k1 : u 1 = t * (Ψ z 1).2.re := by
        have : u 1 = (t • (Ψ z 1).2).re := congrArg (fun q : ℝ × ℂ => q.2.re) ht
        rwa [Complex.smul_re] at this
      have k2 : u 2 = t * (Ψ z 1).2.im := by
        have : u 2 = (t • (Ψ z 1).2).im := congrArg (fun q : ℝ × ℂ => q.2.im) ht
        rwa [Complex.smul_im] at this
      have cx : c x = t := (sq_eq_sq₀ (c0 x) tp.le).1 (by
        refine mul_right_cancel₀ (pow_ne_zero 2 (pos z).ne') ((sq x).trans (hq.symm.trans ?_))
        rw [lq, lq]
        change u 0 ^ 2 + u 1 ^ 2 + u 2 ^ 2 = _
        rw [k0, k1, k2]; ring)
      exact ⟨x, fin x rfl (by rw [cx, k0]) (by rw [cx, k1]) (by rw [cx, k2])⟩
  haveI : CompactSpace V := isCompact_iff_compactSpace.1 (by
    have : {x : Pillowcase ℝ × ℝ | 0 ≤ x.2 ∧ x.2 ≤ 1} = univ ×ˢ Icc 0 1 := by
      ext x; exact ⟨fun h => ⟨trivial, h⟩, fun h => h.2⟩
    change IsCompact {x : Pillowcase ℝ × ℝ | 0 ≤ x.2 ∧ x.2 ≤ 1}
    rw [this]
    exact isCompact_univ.prod isCompact_Icc)
  let F : Quotient s → Metric.sphere (0 : EuclideanSpace ℝ (Fin 4)) 1 := Quotient.lift G fun x y h => (rel x y).2 h
  have cF : Continuous F := continuous_quot_lift _ cG
  have bF : Function.Bijective F := by
    constructor
    · rintro ⟨x⟩ ⟨y⟩ h
      exact Quotient.sound ((rel x y).1 h)
    · intro p
      obtain ⟨x, h⟩ := surj p
      exact ⟨Quotient.mk _ x, h⟩
  refine ⟨Equiv.ofBijective F bF, cF, continuous_iff_isClosed.2 fun S hS => ?_⟩
  convert cF.isClosedMap S hS using 1
  ext p
  constructor
  · intro hp
    exact ⟨_, hp, (Equiv.ofBijective F bF).apply_symm_apply p⟩
  · rintro ⟨a, ha, rfl⟩
    change (Equiv.ofBijective F bF).symm (Equiv.ofBijective F bF a) ∈ S
    rwa [Equiv.symm_apply_apply]

end QOU.Core.SimplexGluing
