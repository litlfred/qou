import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.FluxInvariant
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SheetOfLift
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LocalFlux
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TurnSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.MulRotationEntry
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.MulRotation.RotationEntries

/-!
# The terms of the triangles for a frame with singular curves

Archimedean step: T3 TurnSection.TubeFrame.Form.exists_term
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch MathlibExt.OrderedConeCocycle MathlibExt.StraightDegree
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

variable {Γ : Subgroup SL2C} {A G : Type*} [Group G] [MulAction G A]

/-- The labelled points for the frame of the tube and for the section have the same positions, linear forms and logarithms of the determinants,
and the group acts on the labels compatibly with all data. -/
structure LabelSystem.IsPair {S : TurnSection Γ} (F : S.TubeFrame) (ψ : G →* SL2) (L : LabelSystem F.b A) (L' : LabelSystem S.s A) : Prop where
  mem : ∀ g, toSL2C (ψ g) ∈ Γ
  pos_eq : L'.pos = L.pos
  x_eq : L'.x = L.x
  c_eq : L'.c = L.c
  det : ∀ a b, L.pos a ≠ L.pos b → labelP L.x a b ≠ 0 ∧ Complex.exp (L.c a b) = labelP L.x a b
  smul_pos : ∀ (g : G) a, ∃ w : ℝ, 0 < w ∧ hermAct (ent (ψ g)) (hermVec (L.pos a)) = w • hermVec (L.pos (g • a))
  smul_x : ∀ (g : G) a j, L.x (g • a) 0 * toSL2C (ψ g) 0 j + L.x (g • a) 1 * toSL2C (ψ g) 1 j = L.x a j
  smul_c : ∀ (g : G) a b, L.c (g • a) (g • b) = L.c a b
  smul_l : ∀ (g : G) a, ∀ p ∈ L.N a, toSL2C (ψ g) • p ∈ L.N (g • a) ∧ L.l (g • a) (toSL2C (ψ g) • p) = L.l a p
  smul_l' : ∀ (g : G) a, ∀ p ∈ L'.N a, toSL2C (ψ g) • p ∈ L'.N (g • a) ∧ L'.l (g • a) (toSL2C (ψ g) • p) = L'.l a p
  subset : ∀ a, L'.N a ⊆ upperHalfSpace \ S.link

/-- **The terms of the triangles.** There is an invariant function on triangles whose alternating sum over the faces of a small simplex is the
integral of the corrected density, also near the singular curves. -/
theorem TurnSection.TubeFrame.Form.exists_term [Countable Γ] {D : Set (Fin 3 → ℝ)} (h : IsFundamentalDomain Γ D hypVolume) {S : TurnSection Γ}
    {F : S.TubeFrame} (E : F.Form) {ψ : G →* SL2} {L : LabelSystem F.b A} {L' : LabelSystem S.s A} (H : LabelSystem.IsPair F ψ L L') {κ : (Fin 3 → ℝ) → ℂ}
    (hκ : ∀ p ∈ upperHalfSpace \ S.link, ∀ β, IsLift S.s p β → κ p = density β p - div E.W p)
    (hκ' : ∀ p ∈ F.T, ∀ β, IsLift F.b p β → κ p = density β p + div E.V p) :
    ∃ Λ : (Fin 3 → A) → CModPiSq, (∀ (g : G) a, Λ (g • a) = Λ a) ∧ ∀ y ∈ upperHalfSpace, ∃ B : Set (Fin 3 → ℝ), IsOpen B ∧ y ∈ B ∧ B ⊆ upperHalfSpace ∧
      ∀ a : Fin 4 → A, (∀ i, L.pos (a i) ∈ B ∧ (L.pos (a i) ∈ F.T → L.IsPoint F.T (a i)) ∧
        (L.pos (a i) ∉ S.link → L'.IsPoint (upperHalfSpace \ S.link) (a i))) → Function.Injective (L.pos ∘ a) →
      cls (-∫ y, (deg Hyperbolic.volForm (hermVec ∘ L.pos ∘ a) (liftH y) : ℂ) * (κ (coordPt y) * (coordPt y 2 : ℂ) ^ 3) ∂H3.vol) +
          rogQuad (labelP L.x) L.c (a 0) (a 1) (a 2) (a 3) =
        Λ (a ∘ Fin.succAbove 0) - Λ (a ∘ Fin.succAbove 1) + Λ (a ∘ Fin.succAbove 2) - Λ (a ∘ Fin.succAbove 3) := by
  have hsu : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p ∈ upperHalfSpace := fun γ p hp => (mobiusSMul_mem_iff (γ : SL2C) p).2 hp
  have hlink : ∀ (γ : Γ) (p : Fin 3 → ℝ), γ • p ∈ S.link ↔ p ∈ S.link := fun γ p => by
    rw [S.mem_link_iff, S.mem_link_iff]
    constructor
    · rintro ⟨δ, hδ⟩; exact ⟨δ * γ, by rwa [mul_smul]⟩
    · rintro ⟨δ, hδ⟩; exact ⟨δ * γ⁻¹, by rwa [mul_smul, inv_smul_smul]⟩
  let W' : Set (Fin 3 → ℝ) := upperHalfSpace \ S.link
  have hlo : IsOpen W' := S.isOpen_compl_link h
  have hWT := exists_sheet_of_lift F.isOpen F.lift
  have hWs := exists_sheet_of_lift hlo S.lift
  have hTg : ∀ g, ∀ p ∈ F.T, toSL2C (ψ g) • p ∈ F.T ∧ SameFrame (F.b (toSL2C (ψ g) • p)) (toSL2C (ψ g) * F.b p) := fun g p hp =>
    ⟨F.smul_mem ⟨_, H.mem g⟩ p hp, F.equivariant ⟨_, H.mem g⟩ p hp⟩
  have hSg : ∀ g, ∀ p ∈ W', toSL2C (ψ g) • p ∈ W' ∧ SameFrame (S.s (toSL2C (ψ g) • p)) (toSL2C (ψ g) * S.s p) := fun g p hp =>
    ⟨⟨hsu ⟨_, H.mem g⟩ p hp.1, fun h1 => hp.2 ((hlink ⟨_, H.mem g⟩ p).1 h1)⟩, S.equivariant _ (H.mem g) p hp⟩
  have hc : ∀ a b, L.pos a ≠ L.pos b → IsLogPair (labelP L.x) L.c a b := fun a b hab => ⟨(H.det a b hab).1, by
    rw [two_mul, Complex.exp_add, (H.det a b hab).2, sq]⟩
  -- the three functions
  obtain ⟨Λb, b1, b2⟩ := L.exists_term ψ hTg H.smul_pos H.smul_x H.smul_c H.smul_l
  obtain ⟨Λs, s1, s2⟩ := L'.exists_term ψ hSg (by rw [H.pos_eq]; exact H.smul_pos) (by rw [H.x_eq]; exact H.smul_x) (by rw [H.c_eq]; exact H.smul_c) H.smul_l'
  obtain ⟨Q, q1, q2⟩ := exists_turnTerm (L := L) (L' := L') ψ H.smul_pos H.smul_x H.smul_c H.smul_l fun g a p hp =>
    ⟨(H.smul_l' g a p hp).1, (H.smul_l' g a p hp).2, (hSg g p (H.subset a hp)).2⟩
  let Λ₁ : (Fin 3 → A) → CModPiSq := fun a => Λb a + cls (triFlux E.V (straightPt (L.pos ∘ a))) + (Q (a 1) (a 2) - Q (a 0) (a 2) + Q (a 0) (a 1))
  let R : (Fin 3 → A) → Prop := fun a => ∃ U β, L.Good F.T U β a
  have hex : ∀ a, ∃ t : CModPiSq, (R a → t = Λ₁ a) ∧ (¬R a → t = Λs a) := fun a => by
    by_cases hR : R a
    exacts [⟨_, fun _ => rfl, fun hn => absurd hR hn⟩, ⟨_, fun hn => absurd hn hR, fun _ => rfl⟩]
  choose Λ l1 l2 using hex
  have hRg : ∀ (g : G) a, R a → R (g • a) := fun g a ⟨U, β, hg⟩ => hg.exists_smul ψ hTg H.smul_pos (fun g a p hp => (H.smul_l g a p hp).1) g
  have hΛ₁ : ∀ (g : G) a, R a → Λ₁ (g • a) = Λ₁ a := fun g a ⟨U, β, hg⟩ => by
    choose w hw e using fun i => H.smul_pos g (a i)
    have e1 : triFlux E.V (straightPt (L.pos ∘ (g • a))) = triFlux E.V (straightPt (L.pos ∘ a)) :=
      E.V_inv.triFlux_smul F.isOpen F.subset F.smul_mem E.V_smooth (ψ g) (H.mem g) hw e hg.rad_pos fun r hr => hg.sub (hg.mem r hr)
    have e2 : ∀ i j, Q ((g • a) i) ((g • a) j) = Q (a i) (a j) := fun i j => q2 g _ _
    simp only [Λ₁, b2, e1, e2]
  refine ⟨Λ, fun g a => ?_, fun y hy => ?_⟩
  · by_cases hR : R a
    · rw [l1 _ (hRg g a hR), l1 _ hR, hΛ₁ g a hR]
    · have hR' : ¬R (g • a) := fun hn => hR (by have := hRg g⁻¹ _ hn; rwa [inv_smul_smul] at this)
      rw [l2 _ hR', l2 _ hR, s2]
  rcases E.cover y hy with hyT | hyZ
  · -- a point of the tube
    obtain ⟨B, hB, hyB, hBT, hf⟩ := L.exists_local_flux F.isOpen F.subset hWT E.V_smooth (κ := κ)
      (fun U β hU hs p hp => hκ' p (hU hp) β (hs.isLift hp)) hc hyT
    refine ⟨B, hB, hyB, hBT.trans F.subset, fun a ha hinj => ?_⟩
    obtain ⟨U, β, hg, e⟩ := hf a (fun i => ⟨(ha i).2.1 (hBT (ha i).1), (ha i).1⟩) hinj
    have e1 : ∀ i : Fin 4, Λ (a ∘ i.succAbove) = L.triTerm β (a ∘ i.succAbove) + cls (triFlux E.V (straightPt (L.pos ∘ a ∘ i.succAbove))) +
        (Q (a (i.succAbove 1)) (a (i.succAbove 2)) - Q (a (i.succAbove 0)) (a (i.succAbove 2)) + Q (a (i.succAbove 0)) (a (i.succAbove 1))) := fun i => by
      rw [l1 _ ⟨U, β, hg i⟩, ← b1 _ U β (hg i)]; rfl
    rw [e, e1, e1, e1, e1]
    show _ = _ + (Q (a 2) (a 3) - Q (a 1) (a 3) + Q (a 1) (a 2)) - (_ + (Q (a 2) (a 3) - Q (a 0) (a 3) + Q (a 0) (a 2))) +
      (_ + (Q (a 1) (a 3) - Q (a 0) (a 3) + Q (a 0) (a 1))) - (_ + (Q (a 1) (a 2) - Q (a 0) (a 2) + Q (a 0) (a 1)))
    abel
  · -- a point where the section is smooth and the correction vanishes
    have hyW : y ∈ W' := ⟨hy, E.notMem y hyZ⟩
    have hW0 : ∀ p ∈ E.Z, ∀ i, -E.W p i = 0 := fun p hp i => by rw [E.W_zero p hp]; exact neg_zero
    have hdn : ∀ p, div (fun p i => -E.W p i) p = -div E.W p := fun p => by
      have e : ∀ i, fderiv ℝ (fun q => -E.W q i) p = -fderiv ℝ (fun q => E.W q i) p := fun i => fderiv_neg
      simp only [div, e, ContinuousLinearMap.neg_apply, Finset.sum_neg_distrib]
    obtain ⟨B, hB, hyB, hBT, hf⟩ := L'.exists_local_flux hlo diff_subset hWs (V := fun p i => -E.W p i) (fun p hp i => (E.W_smooth p hp i).neg) (κ := κ)
      (fun U β hU hs p hp => by rw [hκ p (hU hp) β (hs.isLift hp), hdn, sub_eq_add_neg]) (by rw [H.x_eq, H.c_eq, H.pos_eq]; exact hc) hyW
    obtain ⟨B2, o2, y2, s2', h2⟩ := straightPt_near 2 hy (E.isOpen.mem_nhds hyZ)
    refine ⟨B ∩ B2, hB.inter o2, ⟨hyB, y2⟩, fun p hp => (hBT hp.1).1, fun a ha hinj => ?_⟩
    obtain ⟨U, β, hg, e⟩ := hf a (fun i => ⟨(ha i).2.2 (hBT (ha i).1.1).2, by rw [H.pos_eq]; exact (ha i).1.1⟩) (by rw [H.pos_eq]; exact hinj)
    have hZ : ∀ i : Fin 4, ∀ r ∈ corner ℝ 2, straightPt (L.pos ∘ a ∘ i.succAbove) r ∈ E.Z := fun i r hr => (h2 _ (fun j => (ha (i.succAbove j)).1.2) r hr).2
    have e1 : ∀ i : Fin 4, Λ (a ∘ i.succAbove) = L'.triTerm β (a ∘ i.succAbove) + cls (triFlux (fun p i => -E.W p i) (straightPt (L'.pos ∘ a ∘ i.succAbove))) := fun i => by
      have z : triFlux (fun p i => -E.W p i) (straightPt (L'.pos ∘ a ∘ i.succAbove)) = 0 := by
        rw [H.pos_eq]
        refine setIntegral_eq_zero_of_forall_eq_zero fun r hr => ?_
        simp only [triDet, hW0 _ (hZ i r hr)]; ring
      rw [z, map_zero, add_zero]
      by_cases hR : R (a ∘ i.succAbove)
      · obtain ⟨Ub, βb, hb⟩ := hR
        have hi := hg i
        obtain ⟨φ, k, s, t12, t02, t01, et⟩ := triTerm_turn L L' H.pos_eq H.x_eq H.c_eq hb.sheet hi.sheet (V := E.V) (a := a ∘ i.succAbove)
          (fun i' j' hij => Fin.succAbove_right_injective (hinj.of_comp hij)) hb.rad_pos
          (fun r hr => ⟨hb.mem r hr, by have := hi.mem r hr; rwa [H.pos_eq] at this⟩)
          (fun j r hr => ⟨hb.memN j r hr, by have := hi.memN j r hr; rwa [H.pos_eq] at this⟩)
          (fun p hp => by
            obtain ⟨ζ, hζ⟩ := F.turn p (hb.sub hp.1) (hi.sub hp.2).2
            refine ⟨ζ⁻¹, Or.inl ?_⟩
            have h1 : (ζ : ℂ) * star (ζ : ℂ) = 1 := by
              rw [Complex.star_def, Complex.mul_conj, Complex.normSq_eq_norm_sq, Circle.norm_coe]; norm_num
            rw [hζ]
            refine sl_ext fun i j => ?_
            fin_cases j
            · show S.s p i 0 = (S.s p * rotation ζ * rotation ζ⁻¹) i 0
              rw [(mul_rotation_entry _ _ i).1, (mul_rotation_entry _ _ i).1, Circle.coe_inv_eq_conj, ← Complex.star_def, mul_assoc, h1, mul_one]
            · show S.s p i 1 = (S.s p * rotation ζ * rotation ζ⁻¹) i 1
              rw [(mul_rotation_entry _ _ i).2, (mul_rotation_entry _ _ i).2, Circle.coe_inv_eq_conj, ← Complex.star_def, star_star, mul_assoc, mul_comm (star _), h1, mul_one])
          (fun i' j' hij => (H.det _ _ fun e => hij.ne (Fin.succAbove_right_injective (hinj e))).2)
          (fun r hr => E.V_eq _ (hb.sub (hb.mem r hr)) (hZ i r hr) _ _ (hb.sheet.isLift (hb.mem r hr))
            (hi.sheet.isLift (by have := hi.mem r hr; rwa [H.pos_eq] at this)))
        have et' : L'.triTerm β (a ∘ i.succAbove) = _ := et
        rw [l1 _ ⟨Ub, βb, hb⟩, et', ← b1 _ Ub βb hb, ← q1 _ _ _ _ _ t12, ← q1 _ _ _ _ _ t02, ← q1 _ _ _ _ _ t01]
      · rw [l2 _ hR, s1 _ U β (hg i)]
    rw [e1, e1, e1, e1]
    have e' := e
    rw [H.pos_eq, H.x_eq, H.c_eq] at e'
    rw [H.pos_eq]
    exact e'

end QOU.HyperbolicVolume.Neumann
