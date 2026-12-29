import QOU.Core.ScalarOfThree
import QOU.Core.GluingFaceElements
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SumTiles
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.EdgeElements
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.FiniteVertex
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.IdealPointOf

/-!
# The vertices, edges and faces of glued ideal simplices

The simplices can be flat or have any orientation. Only the stabilizers of the vertices must not be trivial.

Archimedean step: T3 exists_vertexSystem_of_stabilizers
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open MeasureTheory Set
open QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.AngledGluing Equiv
open QOU.Core.SlTwoEntries QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C}

/-- **The vertices, edges and faces of glued ideal simplices.** Let the ideal vertices `U i a` of simplices with the cross ratios `Z` be glued across the
faces by elements of a group that acts freely with a fundamental domain, and let the stabilizers of the vertices be nontrivial. If the absolute values of
the cross ratios multiply to `1` around the edges, then the vertices, edges and faces are developed with the group, and every orbit of vertices has a
finite representative with a nontrivial stabilizer. The cross ratios can be any complex numbers. -/
theorem exists_vertexSystem_of_stabilizers (h : G.WellFormed) [Countable Γ] {D : Set (Fin 3 → ℝ)} (hD : IsFundamentalDomain Γ D hypVolume)
    (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1) {ψ : Γ →* SL2} (hψ : ∀ γ, toSL2C (ψ γ) = γ) {U : Fin n → Fin 4 → Fin 2 → ℂ}
    (h0 : ∀ i a b, a ≠ b → br (U i a) (U i b) ≠ 0) {γ : Fin n → Fin 4 → Γ} {e : Fin n → Fin 4 → Fin 4 → ℂ}
    (hγ : ∀ i k a, a ≠ k → act (γ i k : SL2C) (U i a) = e i k a • U (G.partner i k).1 (G.perm i k a))
    (hstab : ∀ i a, ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) (U i a) = c • U i a) {Z : Fin n × Fin 3 → ℂ}
    (hz : ∀ i, ∀ σ : Perm (Fin 4), Perm.sign σ = 1 → Z (edgeKey (edgeFlag (i, σ))) * (br (U i (σ 1)) (U i (σ 2)) * br (U i (σ 0)) (U i (σ 3))) =
      br (U i (σ 1)) (U i (σ 3)) * br (U i (σ 0)) (U i (σ 2)))
    (hs : ∀ φ : Flag n, φ.2.1 ≠ φ.2.2 → edgeSum G (fun x => Real.log ‖Z x‖) φ = 0) :
    ∃ (V J : Type) (_ : MulAction Γ V) (_ : Finite J) (pt : V → Option ℂ) (Y : VertexSystem h Γ V J) (z : J → ℂ), Function.Injective pt ∧
      (∀ (g : Γ) c, pt (g • c) = smulB (ψ g) (pt c)) ∧ (∀ j, pt (Y.b j) = some (z j)) ∧ Y.γ = γ ∧ (∀ i a, pt (Y.v i a) = idealOf (U i a)) ∧
      ∀ j, ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) ![z j, 1] = c • ![z j, 1] := by
  have hU : ∀ i a, U i a ≠ 0 := fun i a h1 => by
    obtain ⟨b, hb⟩ := exists_ne a
    exact h0 i a b hb.symm (by rw [h1]; simp [br])
  have hinv : ∀ (δ : Γ) u, act ((δ⁻¹ : Γ) : SL2C) (act (δ : SL2C) u) = u := fun δ u => by
    rw [← act_mul, ← Subgroup.coe_mul, inv_mul_cancel, Subgroup.coe_one, act_one]
  have hact0 : ∀ (δ : Γ) {u : Fin 2 → ℂ}, u ≠ 0 → act (δ : SL2C) u ≠ 0 := fun δ u hu h1 => hu (by
    rw [← hinv δ u, h1]; funext i; simp [act])
  have he : ∀ i k a, a ≠ k → e i k a ≠ 0 := fun i k a ha h1 => hact0 (γ i k) (hU i a) (by rw [hγ i k a ha, h1, zero_smul])
  have hψ' : ∀ (δ : Γ) {u : Fin 2 → ℂ}, u ≠ 0 → smulB (ψ δ) (idealOf u) = idealOf (act (δ : SL2C) u) := fun δ u hu => by rw [smulB_idealOf _ hu, hψ]
  have hne3 : ∀ k : Fin 4, ∃ a b c : Fin 4, a ≠ k ∧ b ≠ k ∧ c ≠ k ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c := by decide
  have hfin : ∀ i a, ∃ g : Γ, act (g : SL2C) (U i a) 1 ≠ 0 := fun i a => by
    obtain ⟨b, c, -, hb, hc, -, hbc, -⟩ := hne3 a
    exact exists_moved_vertex hD hfree (h0 i a b hb.symm) (h0 i a c hc.symm) (h0 i b c hbc) (hstab i b) (hstab i c)
  -- the elements at glued faces
  have hpair : ∀ i k, γ (G.partner i k).1 (G.partner i k).2 * γ i k = 1 := fun i k => by
    obtain ⟨a, b, c, ha, hb, hc, hab, hac, hbc⟩ := hne3 k
    have hk : ∀ a, a ≠ k → ∃ c : ℂ, act ((γ (G.partner i k).1 (G.partner i k).2 * γ i k : Γ) : SL2C) (U i a) = c • U i a := fun a ha => by
      have h1 : G.perm i k a ≠ (G.partner i k).2 := fun e => ha (by
        rw [← h.2.2.1 i k] at e
        exact (permEquiv h i k).injective e)
      have h2 := hγ (G.partner i k).1 (G.partner i k).2 _ h1
      rw [h.2.2.2.1, h.2.1] at h2
      exact ⟨_, by rw [Subgroup.coe_mul, act_mul, hγ i k a ha, act_smul, h2, smul_smul]⟩
    obtain ⟨ca, hca⟩ := hk a ha
    obtain ⟨cb, hcb⟩ := hk b hb
    obtain ⟨cc, hcc⟩ := hk c hc
    have reg : ∀ {x : ℂ}, x ≠ 0 → IsLeftRegular x := fun hx => IsLeftCancelMulZero.mul_left_cancel_of_ne_zero hx
    obtain ⟨m10, m01, m00⟩ := scalar_of_three _ (reg (h0 i a b hab)) (reg (h0 i a c hac)) (reg (h0 i b c hbc)) hca hcb hcc
    refine eq_one_of_upper hfree _ m10 ?_ (z := 0) (by rw [m01]; ring)
    have := congrArg Complex.normSq m00
    rw [map_mul, map_one] at this
    nlinarith [Complex.normSq_nonneg (((γ (G.partner i k).1 (G.partner i k).2 * γ i k : Γ) : SL2C) 0 0)]
  obtain ⟨g', g0', g1', g3'⟩ := exists_face_elements h hpair
  obtain ⟨g, g0, g2, g3⟩ := exists_edge_elements h hfree (X := U) h0 (γ := γ) (fun i k a ha => ⟨e i k a, fun j => congrFun (hγ i k a ha) j⟩) hs fun i σ hσ => by
    have ne : ∀ {a b : Fin 4}, a ≠ b → ‖br (U i (σ a)) (U i (σ b))‖ ≠ 0 := fun hab => norm_ne_zero_iff.2 (h0 i _ _ (σ.injective.ne hab))
    have hZ0 : ‖Z (edgeKey (edgeFlag (i, σ)))‖ ≠ 0 := norm_ne_zero_iff.2 fun e => by
      have := hz i σ hσ
      rw [e, zero_mul] at this
      exact mul_ne_zero (norm_ne_zero_iff.1 (ne (by decide : (1 : Fin 4) ≠ 3))) (norm_ne_zero_iff.1 (ne (by decide : (0 : Fin 4) ≠ 2))) this.symm
    have := congrArg (fun w => Real.log ‖w‖) (hz i σ hσ)
    simp only [norm_mul] at this
    rw [Real.log_mul hZ0 (mul_ne_zero (ne (by decide)) (ne (by decide))), Real.log_mul (ne (by decide)) (ne (by decide)),
      Real.log_mul (ne (by decide)) (ne (by decide)), ← add_assoc] at this
    exact this
  -- the set of vertices
  let V : Type := {c : Option ℂ // ∃ (i : Fin n) (a : Fin 4) (δ : Γ), c = smulB (ψ δ) (idealOf (U i a))}
  letI act' : MulAction Γ V :=
    { smul := fun δ c => ⟨smulB (ψ δ) c.1, by
        obtain ⟨c, i, a, δ', rfl⟩ := c
        exact ⟨i, a, δ * δ', by rw [map_mul, smulB_mul]⟩⟩
      one_smul := fun c => Subtype.ext (by show smulB (ψ 1) c.1 = c.1; rw [map_one, smulB_one])
      mul_smul := fun δ δ' c => Subtype.ext (by show smulB (ψ (δ * δ')) c.1 = smulB (ψ δ) (smulB (ψ δ') c.1); rw [map_mul, smulB_mul]) }
  let v : Fin n → Fin 4 → V := fun i a => ⟨idealOf (U i a), i, a, 1, by rw [map_one, smulB_one]⟩
  let J : Type := MulAction.orbitRel.Quotient Γ V
  let o : V → J := Quotient.mk _
  have ho : ∀ (δ : Γ) c, o (δ • c) = o c := fun δ c => Quotient.sound ⟨δ, rfl⟩
  have hoe : ∀ {c c' : V}, o c = o c' → ∃ δ : Γ, δ • c' = c := fun e => Quotient.exact e
  have hvo : ∀ c : V, ∃ i a, o c = o (v i a) := fun ⟨c, i, a, δ, hc⟩ => ⟨i, a, Quotient.sound ⟨δ, Subtype.ext hc.symm⟩⟩
  have hJ : Finite J := Finite.of_surjective (fun x : Fin n × Fin 4 => o (v x.1 x.2)) fun j => by
    obtain ⟨c, rfl⟩ := Quotient.exists_rep j
    obtain ⟨i, a, e⟩ := hvo c
    exact ⟨(i, a), e.symm⟩
  have hb : ∀ j : J, ∃ (b : V) (z : ℂ), o b = j ∧ b.1 = some z ∧ ∃ δ : Γ, δ ≠ 1 ∧ ∃ c : ℂ, act (δ : SL2C) ![z, 1] = c • ![z, 1] := fun j => by
    obtain ⟨c, rfl⟩ := Quotient.exists_rep j
    obtain ⟨i, a, e1⟩ := hvo c
    obtain ⟨g, hg⟩ := hfin i a
    obtain ⟨δ, hδ, k, hk⟩ := hstab i a
    set u := act (g : SL2C) (U i a) with hu
    have hu' : u = u 1 • ![u 0 / u 1, 1] := funext fun i => by
      fin_cases i
      · show u 0 = u 1 * (u 0 / u 1); field_simp
      · show u 1 = u 1 * 1; ring
    refine ⟨g • v i a, u 0 / u 1, (ho _ _).trans e1.symm, ?_, g * δ * g⁻¹, fun e2 => hδ (by rwa [mul_inv_eq_one, mul_eq_left] at e2), k, ?_⟩
    · show smulB (ψ g) (idealOf (U i a)) = _
      rw [hψ' _ (hU i a)]
      exact if_neg hg
    · have h1 : act ((g * δ * g⁻¹ : Γ) : SL2C) u = k • u := by rw [Subgroup.coe_mul, Subgroup.coe_mul, act_mul, hu, hinv, act_mul, hk, act_smul]
      rw [hu', act_smul, smul_comm k] at h1
      have := congrArg ((u 1)⁻¹ • ·) h1
      simpa only [smul_smul, inv_mul_cancel₀ hg, inv_mul_cancel_left₀ hg, one_smul] using this
  choose b z b1 b2 b3 using hb
  choose t ht using fun c : V => hoe (b1 (o c)).symm
  refine ⟨V, J, act', hJ, Subtype.val,
    { b := b, o := o, t := t, o_smul := ho, t_smul := ht, v := v, γ := γ
      v_cross := fun i k a ha => Subtype.ext (by
        show idealOf _ = smulB (ψ (γ i k)) (idealOf (U i a))
        rw [hψ' _ (hU i a), hγ i k a ha, idealOf_smul (he i k a ha)])
      g := g, g_zero := g0, g_two := g2, g_three := g3, g' := g', g'_zero := g0', g'_one := g1', g'_three := g3' },
    z, Subtype.val_injective, fun _ _ => rfl, b2, rfl, fun _ _ => rfl, b3⟩

end QOU.HyperbolicVolume.Neumann
