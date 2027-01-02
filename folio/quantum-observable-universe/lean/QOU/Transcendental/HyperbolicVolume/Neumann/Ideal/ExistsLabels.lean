import QOU.BraidsAndKnots.NeumannFrames.ExistsHomToSL2C
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.CountablePoints
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.PointLogSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.GlobalTerm
import QOU.Transcendental.MathlibExt.GenericLabels.Equivariant

/-!
# Labels for countably many points, compatible with the group

Archimedean step: T1 exists_labels
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.SlTwoEntries QOU.Core.QuaternionPoincare
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C}

/-- **The labels.** For a section and a frame near its singular curves there are countably many labelled points, in every open set infinitely many, with labels,
logarithms and an action of the group that are compatible. The linear forms are also independent of countably many given ones. -/
theorem exists_labels [Countable Γ] (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {D : Set (Fin 3 → ℝ)}
    (h : IsFundamentalDomain Γ D hypVolume) {S : TurnSection Γ} (F : S.TubeFrame) {V : Set (Fin 2 → ℂ)} (hV : V.Countable) (hV0 : (0 : Fin 2 → ℂ) ∉ V)
    (hVg : ∀ (γ : Γ) (v w : Fin 2 → ℂ), w ∈ V → (∀ j, w 0 * (γ : SL2C) 0 j + w 1 * (γ : SL2C) 1 j = v j) → v ∈ V) :
    ∃ (X : Set (Fin 3 → ℝ)) (_ : MulAction Γ X) (ψ : Γ →* SL2) (L : LabelSystem F.b X) (L' : LabelSystem S.s X), X.Countable ∧ X ⊆ upperHalfSpace ∧
      (∀ γ, toSL2C (ψ γ) = γ) ∧ (∀ (γ : Γ) (a : X), ((γ • a : X) : Fin 3 → ℝ) = γ • (a : Fin 3 → ℝ)) ∧ (∀ a, L.pos a = a) ∧ LabelSystem.IsPair F ψ L L' ∧
      (∀ a : X, ((a : Fin 3 → ℝ) ∈ F.T → L.IsPoint F.T a) ∧ ((a : Fin 3 → ℝ) ∉ S.link → L'.IsPoint (upperHalfSpace \ S.link) a)) ∧
      (∀ B : Set (Fin 3 → ℝ), IsOpen B → B.Nonempty → B ⊆ upperHalfSpace → {a : X | (a : Fin 3 → ℝ) ∈ B}.Infinite) ∧
      ∀ a, ∀ v ∈ V, v 0 * L.x a 1 - v 1 * L.x a 0 ≠ 0 := by
  have hsu : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff (γ : SL2C) p).2 hp
  obtain ⟨X, hX, hXu, hXΓ, hXd⟩ := exists_countable_points Γ
  haveI : Countable X := hX.to_subtype
  letI act : MulAction Γ X :=
    { smul := fun γ a => ⟨γ • (a : Fin 3 → ℝ), hXΓ γ a a.2⟩
      one_smul := fun a => Subtype.ext (one_smul _ _)
      mul_smul := fun γ δ a => Subtype.ext (mul_smul _ _ _) }
  obtain ⟨ψ, hψ⟩ := exists_hom_toSL2C Γ
  let W' : Set (Fin 3 → ℝ) := upperHalfSpace \ S.link
  have hlo : IsOpen W' := S.isOpen_compl_link h
  have hT : ∀ γ : Γ, ∀ p ∈ F.T, (γ : SL2C) • p ∈ F.T ∧ SameFrame (F.b ((γ : SL2C) • p)) (γ * F.b p) := fun γ p hp => ⟨F.smul_mem γ p hp, F.equivariant γ p hp⟩
  have hS : ∀ γ : Γ, ∀ p ∈ W', (γ : SL2C) • p ∈ W' ∧ SameFrame (S.s ((γ : SL2C) • p)) (γ * S.s p) := fun γ p hp =>
    ⟨⟨hsu γ p hp.1, fun h1 => hp.2 ((S.smul_mem_link γ p).1 h1)⟩, S.equivariant γ γ.2 p hp⟩
  have hgo : ∀ g : SL2C, IsOpen {v : Fin 2 → ℂ | GoodForm v g} := fun g => isOpen_lt (by fun_prop) (by fun_prop)
  have hgn : ∀ g : SL2C, ∃ v, GoodForm v g := fun g => ⟨fun j => g⁻¹ 1 j, by
    have e : ∀ j, g⁻¹ 1 0 * g 0 j + g⁻¹ 1 1 * g 1 j = (1 : SL2C) 1 j := fun j => by rw [← mul_entry, inv_mul_cancel]
    unfold GoodForm
    rw [e, e, show (1 : SL2C) 1 0 = 0 from rfl, show (1 : SL2C) 1 1 = 1 from rfl, norm_zero, norm_one]
    exact one_pos⟩
  obtain ⟨x, x1, x2, x3, x4⟩ := MathlibExt.GenericLabels.exists_equivariant_labels (X := X) Γ.subtype
    (fun γ a e => congrArg Subtype.val (hfree γ a (hXu a.2) (congrArg Subtype.val e)))
    (fun γ a e => ⟨fun h1 => e (by rw [show γ = 1 from Subtype.ext h1, one_smul]), fun h1 => e (Subtype.ext (by
      show (γ : SL2C) • (a : Fin 3 → ℝ) = a
      rw [show (γ : SL2C) = -1 from h1, neg_smul_eq, one_smul]))⟩)
    (fun a => {v | ((a : Fin 3 → ℝ) ∈ F.T → GoodForm v (F.b a)) ∧ ((a : Fin 3 → ℝ) ∉ S.link → GoodForm v (S.s a))})
    (fun a => by
      refine IsOpen.inter ?_ ?_
      · by_cases ha : (a : Fin 3 → ℝ) ∈ F.T
        · have e : {v | (a : Fin 3 → ℝ) ∈ F.T → GoodForm v (F.b a)} = {v | GoodForm v (F.b a)} :=
            Set.ext fun v => ⟨fun k => k ha, fun k _ => k⟩
          exact (congrArg IsOpen e).mpr (hgo (F.b a))
        · have e : {v | (a : Fin 3 → ℝ) ∈ F.T → GoodForm v (F.b a)} = Set.univ :=
            Set.ext fun v => ⟨fun _ => trivial, fun _ k => absurd k ha⟩
          exact (congrArg IsOpen e).mpr isOpen_univ
      · by_cases ha : (a : Fin 3 → ℝ) ∈ S.link
        · have e : {v | (a : Fin 3 → ℝ) ∉ S.link → GoodForm v (S.s a)} = Set.univ :=
            Set.ext fun v => ⟨fun _ => trivial, fun _ k => absurd ha k⟩
          exact (congrArg IsOpen e).mpr isOpen_univ
        · have e : {v | (a : Fin 3 → ℝ) ∉ S.link → GoodForm v (S.s a)} = {v | GoodForm v (S.s a)} :=
            Set.ext fun v => ⟨fun k => k ha, fun k _ => k⟩
          exact (congrArg IsOpen e).mpr (hgo (S.s a)))
    (fun a => by
      by_cases ha : (a : Fin 3 → ℝ) ∈ F.T
      · obtain ⟨v, hv⟩ := hgn (F.b a)
        refine ⟨v, fun _ => hv, fun hl => ?_⟩
        obtain ⟨ζ, hζ⟩ := F.turn a ha hl
        obtain ⟨r0, r1, r2, r3⟩ : rotation ζ 0 0 = (ζ : ℂ) ∧ rotation ζ 0 1 = 0 ∧ rotation ζ 1 0 = 0 ∧ rotation ζ 1 1 = star (ζ : ℂ) := slMk_entries _ _ _ _ _
        unfold GoodForm at hv ⊢
        rw [hζ, mul_entry, mul_entry, mul_entry, mul_entry, r0, r1, r2, r3] at hv
        have e1 : v 0 * (S.s a 0 0 * (ζ : ℂ) + S.s a 0 1 * 0) + v 1 * (S.s a 1 0 * (ζ : ℂ) + S.s a 1 1 * 0) = (v 0 * S.s a 0 0 + v 1 * S.s a 1 0) * ζ := by ring
        have e2 : v 0 * (S.s a 0 0 * 0 + S.s a 0 1 * star (ζ : ℂ)) + v 1 * (S.s a 1 0 * 0 + S.s a 1 1 * star (ζ : ℂ)) =
          (v 0 * S.s a 0 1 + v 1 * S.s a 1 1) * star (ζ : ℂ) := by ring
        rwa [e1, e2, norm_mul, norm_mul, norm_star, Circle.norm_coe, mul_one, mul_one] at hv
      · obtain ⟨v, hv⟩ := hgn (S.s a)
        exact ⟨v, fun h1 => absurd h1 ha, fun _ => hv⟩)
    (fun γ a v w hv hw => ⟨fun h1 => by
        have h2 : (a : Fin 3 → ℝ) ∈ F.T := by
          have := F.smul_mem γ⁻¹ _ h1
          rwa [show ((γ • a : X) : Fin 3 → ℝ) = γ • (a : Fin 3 → ℝ) from rfl, inv_smul_smul] at this
        exact (pointLog_smul (hT γ) hw h2).1 (hv.1 h2), fun h1 => by
        have h2 : (a : Fin 3 → ℝ) ∉ S.link := fun h2 => h1 ((S.smul_mem_link γ a).2 h2)
        exact (pointLog_smul (hS γ) hw ⟨hXu a.2, h2⟩).1 (hv.2 h2)⟩)
    hV hV0 hVg
  -- the two systems
  have mk : ∀ {u : (Fin 3 → ℝ) → SL2C} {W : Set (Fin 3 → ℝ)}, (∀ p ∈ W, ∃ U β, p ∈ U ∧ U ⊆ W ∧ IsSheet u U β) → (∀ a : X, (a : Fin 3 → ℝ) ∈ W → GoodForm (x a) (u a)) →
      ∃ L : LabelSystem u X, L.pos = Subtype.val ∧ L.x = x ∧ (L.c = fun a b => Complex.log (labelP x a b)) ∧ (L.l = fun a => pointLog u (x a) a) ∧
        ∀ a p, p ∈ L.N a ↔ (a : Fin 3 → ℝ) ∈ W ∧ p ∈ pointNbhd u W (x a) a := fun {u W} hW hg => by
    have hne : ∀ a : X, (a : Fin 3 → ℝ) ∈ W → columnForm (x a) u a ≠ 0 := fun a ha h0 => by
      have := hg a ha
      unfold GoodForm at this
      rw [show x a 0 * u a 0 1 + x a 1 * u a 1 1 = 0 from h0, norm_zero] at this
      exact absurd this (not_lt.2 (norm_nonneg _))
    refine ⟨
      { pos := Subtype.val
        x := x
        c := fun a b => Complex.log (labelP x a b)
        l := fun a => pointLog u (x a) a
        N := fun a => {p | (a : Fin 3 → ℝ) ∈ W ∧ p ∈ pointNbhd u W (x a) a}
        isOpen := fun a => ?_
        smooth := fun a => ?_
        log := fun a p hp => ?_ }, rfl, rfl, rfl, rfl, fun a p => Iff.rfl⟩
    · by_cases ha : (a : Fin 3 → ℝ) ∈ W
      · simpa only [ha, true_and, setOf_mem_eq] using (pointLog_props hW ha (hne a ha)).1
      · simp only [ha, false_and, setOf_false, isOpen_empty]
    · by_cases ha : (a : Fin 3 → ℝ) ∈ W
      · simpa only [ha, true_and, setOf_mem_eq] using (pointLog_props hW ha (hne a ha)).2.2.1
      · simp only [ha, false_and, setOf_false]
        exact fun p hp => absurd hp (notMem_empty p)
    · exact (pointLog_props hW hp.1 (hne a hp.1)).2.2.2 p hp.2
  obtain ⟨L, p1, p2, p3, p4, p5⟩ := mk (exists_sheet_of_lift F.isOpen F.lift) fun a ha => (x2 a).1 ha
  obtain ⟨L', q1, q2, q3, q4, q5⟩ := mk (exists_sheet_of_lift hlo S.lift) fun a ha => (x2 a).2 ha.2
  have hD : ∀ (γ : Γ) a b, labelP x (γ • a) (γ • b) = labelP x a b := fun γ a b => by
    have hd := sl_det (γ : SL2C)
    have e0 := x1 γ a
    have e1 := x1 γ b
    simp only [Subgroup.coe_subtype] at e0 e1
    unfold labelP
    rw [← e0 0, ← e0 1, ← e1 0, ← e1 1]
    linear_combination (-(x (γ • a) 0 * x (γ • b) 1 - x (γ • a) 1 * x (γ • b) 0)) * hd
  refine ⟨X, act, ψ, L, L', hX, hXu, hψ, fun γ a => rfl, fun a => by rw [p1], ?_, fun a => ⟨fun ha => ⟨by rw [p1]; exact ha, by rw [p1, p2]; exact (x2 a).1 ha, ?_⟩,
    fun ha => ⟨by rw [q1]; exact ⟨hXu a.2, ha⟩, by rw [q1, q2]; exact (x2 a).2 ha, ?_⟩⟩, fun B hB hne hBu => ?_, by rw [p2]; exact x4⟩
  · refine ⟨fun γ => by rw [hψ]; exact γ.2, by rw [p1, q1], by rw [p2, q2], by rw [p3, q3], fun a b hab => ?_, fun γ a => ?_, fun γ a j => by rw [p2, hψ]; exact x1 γ a j,
      fun γ a b => by rw [p3]; exact congrArg Complex.log (hD γ a b), fun γ a p hp => ?_, fun γ a p hp => ?_, fun a p hp => ((q5 a p).1 hp).2.1⟩
    · rw [p2, p3]
      have : labelP x a b ≠ 0 := x3 a b fun e => hab (by rw [e])
      exact ⟨this, Complex.exp_log this⟩
    · rw [p1]
      obtain ⟨y, hy⟩ := exists_coordPt (hXu a.2)
      obtain ⟨r, hr, e⟩ := liftH_smulH (ψ γ) y
      have h1 : ((γ • a : X) : Fin 3 → ℝ) = coordPt (smulH (ψ γ) y) := by
        show (γ : SL2C) • (a : Fin 3 → ℝ) = _
        rw [← hψ, ← hy]
        exact (mobiusSMul_of_mem (coordPt_mem y)).trans (poincareExt_smulH (ψ γ) y)
      refine ⟨r⁻¹, inv_pos.2 hr, ?_⟩
      rw [h1, ← hy, vol_integral_straightPt.1, vol_integral_straightPt.1, e, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
    · rw [hψ]
      obtain ⟨h1, h2⟩ := (p5 a p).1 hp
      have := (pointLog_smul (hT γ) (x1 γ a) h1).2 p h2
      exact ⟨(p5 _ _).2 ⟨(hT γ a h1).1, this.1⟩, by rw [p4]; exact this.2⟩
    · rw [hψ]
      obtain ⟨h1, h2⟩ := (q5 a p).1 hp
      have := (pointLog_smul (hS γ) (x1 γ a) h1).2 p h2
      exact ⟨(q5 _ _).2 ⟨(hS γ a h1).1, this.1⟩, by rw [q4]; exact this.2⟩
  · ext p; rw [p5, p1, p2]; exact and_iff_right ha
  · ext p; rw [q5, q1, q2]; exact and_iff_right ⟨hXu a.2, ha⟩
  · intro hf
    refine hXd B hB hne hBu ((hf.image Subtype.val).subset fun p hp => ⟨⟨p, hp.1⟩, hp.2, rfl⟩)

end QOU.HyperbolicVolume.Neumann
