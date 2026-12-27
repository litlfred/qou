import QOU.Core.VectorAction
import QOU.Transcendental.HyperbolicVolume.Neumann.Ideal.SumTiles
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.IdealPointOf

/-!
# The labels of all ideal vertices

The labels of the representatives give labels of all ideal vertices, by the elements that move the representatives. The group changes them by factors `w`
with logarithms `m`.

Archimedean step: T1 VertexSystem.exists_vertex_labels
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open QOU.Core.IdealGluingCombinatorics QOU.Core.VectorAction
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C} {S : TurnSection Γ} {F : S.TubeFrame} {X : Type} [MulAction Γ X]

/-- **Labels of the ideal vertices**, with the factors `w` and their logarithms `m`. -/
structure VertexLabels {Q : Labelling F X} {J : Type} (P : J → IdealPoint Q) {V : Type} [MulAction Γ V] (pt : V → Option ℂ)
    {h : G.WellFormed} (Y : VertexSystem h Γ V J) where
  /-- The label, a row vector. -/
  x : V → Fin 2 → ℂ
  /-- The factor. -/
  w : Γ → V → ℂ
  /-- The change of the logarithms. -/
  m : Γ → V → ℂ
  cone : ∀ c a, br (x c) (Q.L'.x a) = br (P (Y.o c)).T.x (Q.L'.x ((Y.t c)⁻¹ • a))
  row : ∀ (γ : Γ) c, rowAct (x (γ • c)) (γ : SL2C) = w γ c • x c
  exp_m : ∀ γ c, w γ c ≠ 0 ∧ Complex.exp (2 * m γ c) = w γ c ^ 2
  m_mul : ∀ γ δ c, m (γ * δ) c = m γ (δ • c) + m δ c
  m_eq : ∀ γ c, m γ c = (P (Y.o c)).m ((Y.t (γ • c))⁻¹ * γ * Y.t c)
  c_smul : ∀ γ c a, (P (Y.o (γ • c))).T.c ((Y.t (γ • c))⁻¹ • γ • a) = (P (Y.o c)).T.c ((Y.t c)⁻¹ • a) + m γ c
  br_ne : ∀ c c', c ≠ c' → br (x c) (x c') ≠ 0
  ann : ∀ c, x c ≠ 0 ∧ ∀ u : Fin 2 → ℂ, u ≠ 0 → pt c = idealOf u → x c 0 * u 0 + x c 1 * u 1 = 0

/-- **The labels of the ideal vertices.** -/
theorem VertexSystem.exists_vertex_labels [Nonempty X] (Q : Labelling F X) {J : Type} (P : J → IdealPoint Q)
    {V : Type} [MulAction Γ V] {pt : V → Option ℂ} (hpt : ∀ (γ : Γ) c, pt (γ • c) = smulB (Q.ψ γ) (pt c)) (hinj : Function.Injective pt)
    {h : G.WellFormed} (Y : VertexSystem h Γ V J) (hb : ∀ j, pt (Y.b j) = some (P j).T.z) : Nonempty (VertexLabels P pt Y) := by
  have hfix : ∀ (δ : Γ) (c : V), ((Y.t (δ • c))⁻¹ * δ * Y.t c) • Y.b (Y.o c) = Y.b (Y.o c) := fun δ c => by
    have := Y.t_smul (δ • c)
    rw [Y.o_smul] at this
    rw [mul_smul, mul_smul, Y.t_smul, inv_smul_eq_iff, this]
  have hst : ∀ (δ : Γ) (c : V), smulB (Q.ψ ((Y.t (δ • c))⁻¹ * δ * Y.t c)) (some (P (Y.o c)).T.z) = some (P (Y.o c)).T.z := fun δ c => by
    rw [← hb, ← hpt, hfix]
  choose w w1 w2 w3 using fun (δ : Γ) (c : V) => ((P (Y.o c)).stab _ (hst δ c)).1
  let x : V → Fin 2 → ℂ := fun c => rowAct (P (Y.o c)).T.x ((Y.t c)⁻¹ : SL2C)
  have hx0 : ∀ j, (P j).T.x ≠ 0 := fun j e => by
    obtain ⟨a⟩ := ‹Nonempty X›
    exact ((P j).T.det a).1 (by rw [e]; simp)
  have hx0' : ∀ c, x c ≠ 0 := fun c e => hx0 (Y.o c) (by
    have : rowAct (x c) (Y.t c : SL2C) = (P (Y.o c)).T.x := by
      show rowAct (rowAct _ _) _ = _
      rw [← rowAct_mul, inv_mul_cancel, rowAct_one]
    rw [← this, e]; funext i; simp [rowAct])
  have hQ : ∀ (γ : Γ) a, rowAct (Q.L'.x (γ • a)) (γ : SL2C) = Q.L'.x a := fun γ a => by
    funext j
    have := Q.pair.smul_x γ a j
    rw [Q.hψ, ← Q.pair.x_eq] at this
    exact this
  have hann : ∀ c, ∀ u : Fin 2 → ℂ, u ≠ 0 → pt c = idealOf u → x c 0 * u 0 + x c 1 * u 1 = 0 := fun c u hu e => by
    have hv0 : (![(P (Y.o c)).T.z, 1] : Fin 2 → ℂ) ≠ 0 := fun e => one_ne_zero (congrFun e 1)
    have hvec : idealOf ![(P (Y.o c)).T.z, 1] = some (P (Y.o c)).T.z := by
      unfold idealOf; rw [if_neg (show (![(P (Y.o c)).T.z, 1] : Fin 2 → ℂ) 1 ≠ 0 from one_ne_zero)]; exact congrArg some (div_one _)
    have h1 : ∀ (g : SL2C) {u : Fin 2 → ℂ}, act g⁻¹ (act g u) = u := fun g u => by rw [← act_mul, inv_mul_cancel, act_one]
    set u' := act (Y.t c : SL2C) ![(P (Y.o c)).T.z, 1] with hu'
    have hne : u' ≠ 0 := fun e => hv0 (by rw [← h1 (Y.t c : SL2C) (u := ![(P (Y.o c)).T.z, 1]), ← hu', e]; funext i; simp [act])
    have h2 : idealOf u' = idealOf u := by
      rw [← e, ← Y.t_smul c, hpt, hb, ← hvec, smulB_idealOf _ hv0, Q.hψ]
    obtain ⟨k, -, rfl⟩ := idealOf_eq hu hne h2.symm
    have h3 := rowAct_act (P (Y.o c)).T.x u' (Y.t c : SL2C)⁻¹
    rw [hu', h1] at h3
    have h4 := (P (Y.o c)).hx
    show x c 0 * (k * u' 0) + x c 1 * (k * u' 1) = 0
    have h5 : x c 0 * u' 0 + x c 1 * u' 1 = (P (Y.o c)).T.x 0 * (P (Y.o c)).T.z + (P (Y.o c)).T.x 1 * 1 := h3
    linear_combination k * h5 + k * h4
  have hm : ∀ γ c, (P (Y.o (γ • c))).m = (P (Y.o c)).m := fun γ c => by rw [Y.o_smul]
  refine ⟨⟨x, w, fun γ c => (P (Y.o c)).m ((Y.t (γ • c))⁻¹ * γ * Y.t c), fun c a => ?_, fun γ c => ?_, fun γ c => ⟨w1 γ c, w2 γ c⟩, fun γ δ c => ?_,
    fun γ c => rfl, fun γ c a => ?_, fun c c' hcc e => ?_, fun c => ⟨hx0' c, hann c⟩⟩⟩
  · rw [← br_rowAct _ _ (Y.t c : SL2C)]
    congr 1
    · show rowAct (rowAct _ _) _ = _
      rw [← rowAct_mul, inv_mul_cancel, rowAct_one]
    · conv_lhs => rw [← smul_inv_smul (Y.t c) a]
      exact hQ _ _
  · have e1 : rowAct (P (Y.o c)).T.x (((Y.t (γ • c))⁻¹ * γ * Y.t c : Γ) : SL2C) = w γ c • (P (Y.o c)).T.x := funext fun j => w3 γ c j
    show rowAct (rowAct _ _) _ = w γ c • rowAct _ _
    rw [Y.o_smul, ← rowAct_smul, ← e1, ← rowAct_mul, ← rowAct_mul]
    congr 1
    simp only [Subgroup.coe_mul, Subgroup.coe_inv, mul_inv_cancel_right]
  · beta_reduce
    have e1 := hst γ (δ • c)
    have e2 := hst δ c
    rw [Y.o_smul] at e1 ⊢
    rw [← (P (Y.o c)).add _ _ e1 e2, mul_smul]
    congr 1
    group
  · have := ((P (Y.o c)).stab _ (hst γ c)).2.2 ((Y.t c)⁻¹ • a)
    rw [Y.o_smul, ← this]
    congr 1
    rw [mul_smul, mul_smul, smul_inv_smul]
  · have hz : ∀ c, ∃ u : Fin 2 → ℂ, u ≠ 0 ∧ pt c = idealOf u := fun c => by
      cases hc : pt c with
      | none => exact ⟨![1, 0], fun e => one_ne_zero (congrFun e 0), (if_pos rfl).symm⟩
      | some z => exact ⟨![z, 1], fun e => one_ne_zero (congrFun e 1), by
          unfold idealOf; rw [if_neg (show (![z, 1] : Fin 2 → ℂ) 1 ≠ 0 from one_ne_zero)]; exact (congrArg some (div_one _)).symm⟩
    obtain ⟨u, hu, hu1⟩ := hz c
    obtain ⟨u', hu', hu1'⟩ := hz c'
    refine hcc (hinj ?_)
    rw [hu1, hu1']
    exact idealOf_eq_of_br hu hu' (br_eq_zero_of_rows (hx0' c) (hx0' c') (hann c u hu hu1) (hann c' u' hu' hu1') e)

end QOU.HyperbolicVolume.Neumann
