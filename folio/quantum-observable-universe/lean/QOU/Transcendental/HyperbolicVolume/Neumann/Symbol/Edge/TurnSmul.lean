import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.EdgeSmul
import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Edge.TurnValueEq
import QOU.Core.SlTwoEntries

/-!
# The term of an edge is invariant under the group

Archimedean step: T1 IsEdgeTurn.smul
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology MeasureTheory Set
open QOU.Core.CornerSimplex QOU.Core.StraightPoint ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.HyperbolicVolume Mat2 SLtwo QOU.Core.SlTwoEntries

attribute [local instance] mobiusAction

variable {u u' : (Fin 3 → ℝ) → SL2C} {A : Type*}

/-- **The term of an edge is invariant.** The group element `g` permutes the labels by `σ`, and it is compatible with both systems. -/
theorem IsEdgeTurn.smul {L : LabelSystem u A} {L' : LabelSystem u' A} (g : SL2) (σ : Equiv.Perm A)
    (hpos : ∀ a, ∃ w : ℝ, 0 < w ∧ hermAct (ent g) (hermVec (L.pos a)) = w • hermVec (L.pos (σ a)))
    (hx : ∀ a j, L.x (σ a) 0 * toSL2C g 0 j + L.x (σ a) 1 * toSL2C g 1 j = L.x a j) (hc : ∀ a b, L.c (σ a) (σ b) = L.c a b)
    (hl : ∀ a, ∀ p ∈ L.N a, toSL2C g • p ∈ L.N (σ a) ∧ L.l (σ a) (toSL2C g • p) = L.l a p)
    (hl' : ∀ a, ∀ p ∈ L'.N a, toSL2C g • p ∈ L'.N (σ a) ∧ L'.l (σ a) (toSL2C g • p) = L'.l a p ∧ SameFrame (u' (toSL2C g • p)) (toSL2C g * u' p))
    {m n : A} {φ : (Fin 3 → ℝ) → ℂ} {k s : A → ℤ} (h : IsEdgeTurn L L' m n φ k s) :
    ∃ (φ' : (Fin 3 → ℝ) → ℂ) (k' s' : A → ℤ), IsEdgeTurn L L' (σ m) (σ n) φ' k' s' ∧ turnValue L φ' k' s' (σ m) (σ n) = turnValue L φ k s m n := by
  obtain ⟨a, ha, ea⟩ := hpos m
  obtain ⟨b, hb, eb⟩ := hpos n
  obtain ⟨h1, h2⟩ := smul_edgePt g ha hb ea eb
  let G := toSL2C g
  have hinv : ∀ p : Fin 3 → ℝ, G⁻¹ • G • p = p := inv_smul_smul G
  let φ' : (Fin 3 → ℝ) → ℂ := fun q => φ (G⁻¹ • q)
  have h' : IsEdgeTurn L L' (σ m) (σ n) φ' (k ∘ σ.symm) (s ∘ σ.symm) := by
    obtain ⟨β, hβ⟩ := h
    refine ⟨fun q => G * β (G⁻¹ • q), fun t' ht' => ?_⟩
    obtain ⟨t, ht, rfl⟩ := h2 t' ht'
    obtain ⟨a1, a2, a3⟩ := hβ t ht
    obtain ⟨b1, b2⟩ := h1 t ht a1
    have a4 := a3 m (Or.inl rfl)
    rw [← b1]
    refine ⟨b2, ?_, fun i hi => ?_⟩
    · show SameFrame _ (G * β (G⁻¹ • G • _))
      rw [hinv]
      exact (hl' m _ a4.1.2).2.2.trans (a2.mul_left _)
    · obtain ⟨j, rfl⟩ := σ.surjective i
      obtain ⟨c1, c2, c3⟩ := a3 j (hi.imp (fun e => σ.injective e) fun e => σ.injective e)
      obtain ⟨d1, d2⟩ := hl j _ c1.1
      obtain ⟨d3, d4, -⟩ := hl' j _ c1.2
      refine ⟨⟨d1, d3⟩, ?_, ?_⟩
      · simp only [φ', Function.comp, Equiv.symm_apply_apply]
        rw [d2, d4, inv_smul_smul]; exact c2
      · simp only [φ', Function.comp, Equiv.symm_apply_apply]
        rw [d2, inv_smul_smul, c3]
        show _ = L.x (σ j) 0 * (G * β (G⁻¹ • G • _)) 0 1 + L.x (σ j) 1 * (G * β (G⁻¹ • G • _)) 1 1
        rw [hinv, mul_entry, mul_entry, columnForm, ← hx j 0, ← hx j 1]
        ring
  refine ⟨φ', _, _, h', ?_⟩
  -- the integral
  obtain ⟨W, hW, hS, hF, hF'⟩ := h'.smooth
  let e := edgePt (L.pos m) (L.pos n)
  let e' := edgePt (L.pos (σ m)) (L.pos (σ n))
  have hφ : ContDiffOn ℝ 1 (fun t => L.l (σ m) (e' t) - L'.l (σ m) (e' t) + k m * (Real.pi * Complex.I)) W := (hF.sub hF').add contDiffOn_const
  have c0 : ∀ t ∈ Icc (0 : ℝ) 1, φ' (e' t) = L.l (σ m) (e' t) - L'.l (σ m) (e' t) + k m * (Real.pi * Complex.I) := fun t ht => by
    obtain ⟨β, hβ⟩ := h'
    have := ((hβ t ht).2.2 (σ m) (Or.inl rfl)).2.1
    simp only [Function.comp, Equiv.symm_apply_apply] at this
    linear_combination this
  obtain ⟨β, hβ⟩ := h
  have hr : ∀ t ∈ Icc (0 : ℝ) 1, e' (edgeProj a b t) = G • e t := fun t ht => ((h1 t ht (hβ t ht).1).1).symm
  have c1 : ∀ i, i = m ∨ i = n → ∀ t ∈ Icc (0 : ℝ) 1, L.l i (e t) = L.l (σ i) (e' (edgeProj a b t)) := fun i hi t ht => by
    rw [hr t ht]; exact ((hl i _ ((hβ t ht).2.2 i hi).1.1).2).symm
  have c2 : ∀ t ∈ Icc (0 : ℝ) 1, φ (e t) = φ' (e' (edgeProj a b t)) := fun t ht => by
    rw [hr t ht]; simp only [φ', hinv]
  obtain ⟨p1, p2⟩ := integral_theta_reparam ha hb
  obtain ⟨-, p3⟩ := integral_theta_reparam (one_pos : (0 : ℝ) < 1) one_pos
  have p4 : ∀ t : ℝ, edgeProj 1 1 t = t := fun t => by simp [edgeProj]
  have i1 : ∫ t in (0 : ℝ)..1, theta (fun t => φ (e t)) (fun t => L.l m (e t)) t = _ :=
    p2 hW hS hφ hF (fun t ht => (c2 t ht).trans (c0 _ (p1 t ht).2)) (c1 m (Or.inl rfl))
  have i2 : ∫ t in (0 : ℝ)..1, theta (fun t => φ' (e' t)) (fun t => L.l (σ m) (e' t)) t = _ :=
    p3 hW hS hφ hF (fun t ht => by rw [p4]; exact c0 t ht) (fun t _ => by rw [p4])
  have z0 : edgeProj a b 0 = 0 := by simp [edgeProj]
  have z1 : edgeProj a b 1 = 1 := by simp [edgeProj, hb.ne']
  have h0 : (0 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨le_rfl, zero_le_one⟩
  have h01 : (1 : ℝ) ∈ Icc (0 : ℝ) 1 := ⟨zero_le_one, le_rfl⟩
  have q0 := c2 0 h0
  have q1 := c2 1 h01
  have r0 := c1 m (Or.inl rfl) 0 h0
  have r1 := c1 m (Or.inl rfl) 1 h01
  have r2 := c1 n (Or.inr rfl) 1 h01
  rw [z0] at q0 r0
  rw [z1] at q1 r1 r2
  show edgeValue L.c (fun i t => L.l i (e' t)) (fun t => φ' (e' t)) _ _ _ _ = edgeValue L.c (fun i t => L.l i (e t)) (fun t => φ (e t)) _ _ _ _
  simp only [edgeValue, shiftEdge, Function.comp, Equiv.symm_apply_apply, hc, q0, q1, r0, r1, r2, i1, i2]

/-- **The terms of the edges as an invariant function** of two labels. -/
theorem exists_turnTerm {L : LabelSystem u A} {L' : LabelSystem u' A} {Γ : Type*} [Group Γ] [MulAction Γ A] (ψ : Γ →* SL2)
    (hpos : ∀ (g : Γ) a, ∃ w : ℝ, 0 < w ∧ hermAct (ent (ψ g)) (hermVec (L.pos a)) = w • hermVec (L.pos (g • a)))
    (hx : ∀ (g : Γ) a j, L.x (g • a) 0 * toSL2C (ψ g) 0 j + L.x (g • a) 1 * toSL2C (ψ g) 1 j = L.x a j) (hc : ∀ (g : Γ) a b, L.c (g • a) (g • b) = L.c a b)
    (hl : ∀ (g : Γ) a, ∀ p ∈ L.N a, toSL2C (ψ g) • p ∈ L.N (g • a) ∧ L.l (g • a) (toSL2C (ψ g) • p) = L.l a p)
    (hl' : ∀ (g : Γ) a, ∀ p ∈ L'.N a, toSL2C (ψ g) • p ∈ L'.N (g • a) ∧ L'.l (g • a) (toSL2C (ψ g) • p) = L'.l a p ∧
      SameFrame (u' (toSL2C (ψ g) • p)) (toSL2C (ψ g) * u' p)) :
    ∃ E : A → A → CModPiSq, (∀ m n φ k s, IsEdgeTurn L L' m n φ k s → E m n = turnValue L φ k s m n) ∧ ∀ (g : Γ) m n, E (g • m) (g • n) = E m n := by
  have hex : ∀ m n, ∃ e : CModPiSq, (∀ φ k s, IsEdgeTurn L L' m n φ k s → e = turnValue L φ k s m n) ∧ ((¬∃ φ k s, IsEdgeTurn L L' m n φ k s) → e = 0) := fun m n => by
    by_cases h : ∃ φ k s, IsEdgeTurn L L' m n φ k s
    · obtain ⟨φ, k, s, h⟩ := h
      exact ⟨turnValue L φ k s m n, fun φ' k' s' h' => turnValue_eq h' h, fun hn => absurd ⟨φ, k, s, h⟩ hn⟩
    · exact ⟨0, fun φ k s h' => absurd ⟨φ, k, s, h'⟩ h, fun _ => rfl⟩
  choose E h1 h2 using hex
  refine ⟨E, h1, fun g m n => ?_⟩
  have key : ∀ (g : Γ) {m n φ k s}, IsEdgeTurn L L' m n φ k s → ∃ φ' k' s', IsEdgeTurn L L' (g • m) (g • n) φ' k' s' ∧
      turnValue L φ' k' s' (g • m) (g • n) = turnValue L φ k s m n := fun g m n φ k s h =>
    h.smul (ψ g) (MulAction.toPerm g) (hpos g) (hx g) (hc g) (hl g) (hl' g)
  by_cases h : ∃ φ k s, IsEdgeTurn L L' m n φ k s
  · obtain ⟨φ, k, s, h⟩ := h
    obtain ⟨φ', k', s', a, b⟩ := key g h
    rw [h1 _ _ _ _ _ a, b, h1 _ _ _ _ _ h]
  · rw [h2 _ _ h, h2]
    rintro ⟨φ, k, s, h'⟩
    obtain ⟨φ', k', s', a, -⟩ := key g⁻¹ h'
    rw [inv_smul_smul, inv_smul_smul] at a
    exact h ⟨_, _, _, a⟩

end QOU.HyperbolicVolume.Neumann
