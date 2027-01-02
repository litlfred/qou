import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.Defs
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.ExpUDiv
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.LoopDegsEnds
import QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant.LoopLiftConjQuot

/-!
# The integer `ζ` of a loop in the complement of two curves: `exists_zeta_lift`

Part of `QOU.Transcendental.FluidDynamics.TripleLinking.LoopInvariant`.

Archimedean step: T2 `exists_zeta_lift`

-- Ref: [dgkmsv2009] §5; J. Milnor, *Link groups*.
-/

set_option autoImplicit false

open MeasureTheory Set Real Filter Topology
open MathlibExt.AsymptoticLinking MathlibExt.GaussLinking
open QOU.FluidDynamics.KhesinHelicityR3 QOU.FluidDynamics QOU.FluidDynamics.S3
open scoped Quaternion

open scoped commutatorElement
namespace QOU.TripleLinking

/-- **The integer `ζ` exists**, with the lifts `x`, `y` of the two loops and a lift of every loop that computes it. -/
theorem exists_zeta_lift {D : (E3 → ℍ[ℝ]) → ℤ} (hD : IsDegree D) {X Y : ℝ → S3} (h : CurvePair X Y) {b : S3} {r : ℤ} (hr : IsLink X Y r)
    {cx cy : ℝ → S3} (bx : BaseLoop X Y b cx) (dx : LoopDegs X Y r cx 0 1) (by' : BaseLoop X Y b cy) (dy : LoopDegs X Y r cy 1 0) :
    ∃ (ζ : (ℝ → S3) → ℤ) (x y : pathGroup (chB X Y b)), IsZeta X Y b r D ζ ∧ 2 * r ∣ ζ cx ∧ 2 * r ∣ ζ cy ∧ LoopLift X Y b cx ![-1, 0, 0] x ∧
      LoopLift X Y b cy ![0, 1, 0] y ∧ ∀ {c : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c → LoopDegs X Y r c p q →
        ∃ W, LoopLift X Y b c ![-q, p, 0] W ∧ W * (x ^ q * y ^ p)⁻¹ ∈ loopGroup (chB X Y b) ∧ ζ c = D (closeUp (W * (x ^ q * y ^ p)⁻¹).1) := by
  have hb := bx.mem
  have uf := isUI_chB h hb
  have cd := isCommDeg_pathGroup hD uf
  obtain ⟨ax, x, hx⟩ := bx.exists_lift h
  obtain ⟨ay, y, hy⟩ := by'.exists_lift h
  obtain rfl := dx.ends hD h bx hx
  obtain rfl := dy.ends hD h by' hy
  have dg : ∀ {c : ℝ → S3}, BaseLoop X Y b c → ∃ p q, LoopDegs X Y r c p q := fun {c} hc => by
    obtain ⟨p, q, hp, -⟩ := exists_hasDegs_charQ h hr hc.per hc.off; exact ⟨p, q, hp⟩
  let M : ℤ → ℤ → pathGroup (chB X Y b) := fun p q => (x ^ q * y ^ p)⁻¹
  have mem : ∀ {c : ℝ → S3} {p q : ℤ} {W : pathGroup (chB X Y b)}, LoopLift X Y b c ![-q, p, 0] W → W * M p q ∈ loopGroup (chB X Y b) :=
      fun {c p q W} hW => by
    have co : ∀ z, (M p q).1 z = (x.1 z ^ q * y.1 z ^ p)⁻¹ := fun _ => rfl
    refine ⟨fun z => ?_, fun z => ?_⟩
    · show W.1 _ * (M p q).1 _ = 1
      rw [co, hW.start, hx.start, hy.start]; simp
    · show W.1 _ * (M p q).1 _ = 1
      rw [co, hW.stopU h hb, hx.stopU h hb, hy.stopU h hb]
      have : (![-q, p, 0] - (q • ![-1, 0, 0] + p • ![-0, 1, 0]) : Fin 3 → ℤ) = 0 := by ext i; fin_cases i <;> simp
      exact (expU_div uf z _ _ _ q p).trans (by rw [this, ofAdd_zero, map_one])
  have ex : ∀ c : ℝ → S3, ∃ z : ℤ, BaseLoop X Y b c → ∃ (a : Fin 3 → ℤ) (W : pathGroup (chB X Y b)), LoopLift X Y b c a W ∧
      z = D (closeUp (W * M (a 1) (-a 0)).1) := fun c => by
    by_cases hc : BaseLoop X Y b c
    · obtain ⟨a, W, hW⟩ := hc.exists_lift h; exact ⟨_, fun _ => ⟨a, W, hW, rfl⟩⟩
    · exact ⟨0, fun h => absurd h hc⟩
  choose ζ hζ using ex
  have ev : ∀ {c : ℝ → S3} {p q : ℤ}, BaseLoop X Y b c → LoopDegs X Y r c p q →
      ∃ W, LoopLift X Y b c ![-q, p, 0] W ∧ ζ c = D (closeUp (W * M p q).1) := fun {c p q} hc hp => by
    obtain ⟨a, W, hW, e⟩ := hζ c hc
    obtain rfl := hp.ends hD h hc hW
    exact ⟨W, hW, by simpa using e⟩
  have cmp : ∀ {c : ℝ → S3} {p q : ℤ} {V : pathGroup (chB X Y b)}, BaseLoop X Y b c → LoopDegs X Y r c p q → LoopLift X Y b c ![-q, p, 0] V →
      2 * r ∣ D (closeUp (V * M p q).1) - ζ c := fun {c p q V} hc hp hV => by
    obtain ⟨W, hW, e⟩ := ev hc hp
    obtain ⟨m, dv⟩ := hV.unique hD h hb hr hW
    have := cd.mul m (mem hW)
    rw [show V * W⁻¹ * (W * M p q) = V * M p q by group] at this
    rw [this, e, add_sub_cancel_right]; exact dv
  have dc : D (closeUp ⁅y, x⁆.1) = -2 := by
    have := degree_commutator hD (hasDegs_chB hD h hb hr) (W := y) (V := x) (p := ![1, 0, r]) (b := ![-1, 0, 0])
      (by rw [hy.conjLoop_eq by'.per]; exact dy) hy.start hx.stop
    rw [this]; simp [Fin.sum_univ_three]
  refine ⟨ζ, x, y, ⟨fun {c c' e p q p' q'} hc hc' he hp hp' hcon => ?_, fun {c c'} hc hc' H => ?_, fun {c c' p q} hc hc' hp hp' => ?_⟩, ?_, ?_, hx,
    by rw [neg_zero] at hy; exact hy, fun hc hp => by obtain ⟨W, hW, e⟩ := ev hc hp; exact ⟨W, hW, mem hW, e⟩⟩
  · obtain ⟨W, hW, e1⟩ := ev hc hp
    obtain ⟨W', hW', e2⟩ := ev hc' hp'
    obtain ⟨V, hV, hVM⟩ := hW.trans hD h hb hW' hcon.1 hcon.2
    have ea := ends_add p q p' q'
    rw [ea] at hV
    obtain ⟨p'', q'', hd⟩ := dg he
    have e3 := hd.ends hD h he hV
    have e4 := congrFun e3 0
    have e5 := congrFun e3 1
    simp at e4 e5
    have e6 : q + q' = q'' := by linarith
    subst e5 e6
    refine ⟨hd, ?_⟩
    obtain ⟨l1, l2⟩ := cd.dcomm_law (mem hW) (mem hW')
    obtain ⟨-, l3⟩ := hVM _ l1
    have l4 := cmp he hd hV
    rw [show M (p + p') (q + q') = (x ^ (q + q') * y ^ (p + p'))⁻¹ from rfl, l3, l2, dc] at l4
    rw [e1, e2, ← dvd_neg]
    convert l4 using 1
    simp only [M, smul_eq_mul]; ring
  · obtain ⟨C, cC, oC, C0, C1, H0, H1⟩ := H
    obtain ⟨a, K, hK⟩ := exists_param_lift h hb cC oC C0 C1
    have k0 := (hK.loopLift 0).congr (c' := c) fun t ht => by simp only [zero_div, swing_zero]; exact H0 t ht
    have k1 := (hK.loopLift 1).congr (c' := c') fun t ht => by simp only [swing_half]; exact H1 t ht
    obtain ⟨p, q, hp⟩ := dg hc
    obtain ⟨p', q', hp'⟩ := dg hc'
    obtain rfl := hp.ends hD h hc k0
    have e3 := hp'.ends hD h hc' k1
    have e4 := congrFun e3 0
    have e5 := congrFun e3 1
    simp at e4 e5
    subst e4 e5
    have m0 := mem k0
    have := hD.htp (uHtp_closeUp (K := fun z => K z * (M p q).1 z.2) (hK.cont.mul ((M p q).1.continuous.comp continuous_snd))
      (fun τ t x i => by simp only [hK.per, (M p q).2.1]) fun τ x => by
        have a1 : K (0, (0, x)) * (M p q).1 (0, x) = 1 := m0.1 x
        have a2 : K (0, (1, x)) * (M p q).1 (1, x) = 1 := m0.2 x
        have a3 : K (τ, (1, x)) = K (0, (1, x)) := Subtype.ext ((hK.stop τ x).trans (hK.stop 0 x).symm)
        rw [hK.start] at a1
        simp only [hK.start, a1, a3, a2])
    have d0 := cmp hc hp k0
    have d1 := cmp hc' hp' k1
    have this' : D (closeUp (hK.at 0 * M p q).1) = D (closeUp (hK.at 1 * M p q).1) := this
    rw [this'] at d0
    have := dvd_sub d1 d0
    rwa [sub_sub_sub_cancel_left] at this
  · obtain ⟨W, hW, e1⟩ := ev hc hp
    obtain ⟨W', hW', e2⟩ := ev hc' hp'
    have m := mem hW
    have m' := mem hW'
    have mm := cd.mul m ((loopGroup _).inv_mem m')
    have g : W * M p q * (W' * M p q)⁻¹ = W * W'⁻¹ := by group
    have mg := (loopGroup _).mul_mem m ((loopGroup _).inv_mem m')
    rw [cd.inv m', g] at mm
    rw [g] at mg
    refine ⟨closeUp (W * W'⁻¹).1, uMap_closeUp (W * W'⁻¹).2.1 fun x => (mg.1 x).trans (mg.2 x).symm, by rw [mm, e1, e2]; ring, fun x => ?_⟩
    exact hW.conj_quot hc.per hc'.per hW' x
  · have := cmp bx dx hx
    rw [mul_pow_cancel_left, cd.one, zero_sub] at this
    exact (dvd_neg).1 this
  · have := cmp by' dy hy
    rw [mul_pow_cancel_right, cd.one, zero_sub] at this
    exact (dvd_neg).1 this

end QOU.TripleLinking
