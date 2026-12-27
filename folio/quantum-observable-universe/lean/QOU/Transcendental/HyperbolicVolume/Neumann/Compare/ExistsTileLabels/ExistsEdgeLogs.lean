import QOU.Core.GluingEdgeFun
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TileLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.VertexLabels
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.EdgeElements

/-!
# Labels on the tetrahedra of an ideal triangulation: `exists_edge_logs`

Archimedean step: T1 VertexLabels.exists_edge_logs
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex QOU.Core.IdealGluingCombinatorics QOU.Core.GluingFlags QOU.Core.VectorAction Equiv TilePt ExtendedBloch

open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets

open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **Logarithms of the ideal edges**, for the flags of a triangulation. -/
theorem VertexLabels.exists_edge_logs {Q : Labelling F X} {J : Type} {P : J → IdealPoint Q} {V : Type} [MulAction Γ V] {pt : V → Option ℂ}
    {h : G.WellFormed} {Y : VertexSystem h Γ V J} (W : VertexLabels P pt Y) (hv : ∀ i a b, a ≠ b → Y.v i a ≠ Y.v i b) :
    ∃ K : TetFlag n → ℂ, (∀ x, K (step h 0 x) = K x) ∧ (∀ x, K (step h 2 x) = K x) ∧
      (∀ x : TetFlag n, K (step h 3 x) = K x + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 0)) + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 1))) ∧
      ∀ x : TetFlag n, br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ≠ 0 ∧
        exp (2 * K x) = br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ^ 2 := by
  have hbr : ∀ c c', br (W.x c) (W.x c') ^ 2 = br (W.x c') (W.x c) ^ 2 := fun c c' => by rw [br_swap, neg_sq]
  let Λ : V → V → ℂ := fun c c' => log (br (W.x c) (W.x c') ^ 2) / 2
  have hΛ : ∀ c c', Λ c c' = Λ c' c := fun c c' => by simp only [Λ]; rw [hbr]
  let K : TetFlag n → ℂ := fun x => W.m (Y.g x) ((Y.g x)⁻¹ • Y.v x.1 (x.2 0)) + W.m (Y.g x) ((Y.g x)⁻¹ • Y.v x.1 (x.2 1)) +
    Λ ((Y.g x)⁻¹ • Y.v x.1 (x.2 0)) ((Y.g x)⁻¹ • Y.v x.1 (x.2 1))
  have K0 : ∀ x, K (step h 0 x) = K x := fun x => by
    obtain ⟨e1, e2, e3, -, -⟩ := step_zero_apply h x
    simp only [K]
    rw [Y.g_zero, e1, e2, e3, hΛ]
    ring
  have K2 : ∀ x, K (step h 2 x) = K x := fun x => by
    obtain ⟨e1, e2, e3, -, -⟩ := step_two_apply h x
    simp only [K]
    rw [Y.g_two, e1, e2, e3]
  have K3 : ∀ x : TetFlag n, K (step h 3 x) = K x + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 0)) + W.m (Y.γ x.1 (x.2 3)) (Y.v x.1 (x.2 1)) := fun x => by
    obtain ⟨e1, e2⟩ := step_three_apply h x
    have hb : ∀ a : Fin 4, a ≠ 3 → (Y.g (step h 3 x))⁻¹ • Y.v (step h 3 x).1 ((step h 3 x).2 a) = (Y.g x)⁻¹ • Y.v x.1 (x.2 a) := fun a ha => by
      rw [Y.g_three, e1, e2, Y.v_cross _ _ _ (x.2.injective.ne ha), mul_inv_rev, mul_smul, inv_smul_smul]
    simp only [K]
    rw [hb 0 (by decide), hb 1 (by decide), Y.g_three, W.m_mul, W.m_mul, smul_inv_smul, smul_inv_smul]
    ring
  have hK : ∀ x : TetFlag n, br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ≠ 0 ∧
      exp (2 * K x) = br (W.x (Y.v x.1 (x.2 0))) (W.x (Y.v x.1 (x.2 1))) ^ 2 := fun x => by
    have hne := hv x.1 _ _ (x.2.injective.ne (show (0 : Fin 4) ≠ 1 by decide))
    refine ⟨W.br_ne _ _ hne, ?_⟩
    set c := (Y.g x)⁻¹ • Y.v x.1 (x.2 0) with hc
    set c' := (Y.g x)⁻¹ • Y.v x.1 (x.2 1) with hc'
    have ec : Y.v x.1 (x.2 0) = Y.g x • c := (smul_inv_smul _ _).symm
    have ec' : Y.v x.1 (x.2 1) = Y.g x • c' := (smul_inv_smul _ _).symm
    have hcc : c ≠ c' := fun e => hne (by rw [ec, ec', e])
    have e1 : 2 * K x = 2 * W.m (Y.g x) c + 2 * W.m (Y.g x) c' + log (br (W.x c) (W.x c') ^ 2) := by
      show 2 * (W.m (Y.g x) c + W.m (Y.g x) c' + log (br (W.x c) (W.x c') ^ 2) / 2) = _
      ring
    rw [e1, Complex.exp_add, Complex.exp_add, (W.exp_m _ _).2, (W.exp_m _ _).2, exp_log (pow_ne_zero 2 (W.br_ne _ _ hcc)), ec, ec',
      ← br_rowAct (W.x (Y.g x • c)) _ (Y.g x : SL2C), W.row, W.row, br_smul_left, br_smul_right]
    ring
  exact ⟨K, K0, K2, K3, hK⟩

end QOU.HyperbolicVolume.Neumann
