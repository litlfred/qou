import QOU.Core.IdealGluingCyclesMap
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ThreePoints
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TriangulationSum
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ValueIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.ExistsIdealPoints
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.StabilizerRow
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.VertexSystemOfStabilizers
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.CyclicStabilizer
import QOU.Transcendental.HyperbolicVolume.Neumann.Cycle.DevelopedGluing

/-!
# The complex volume from glued ideal simplices

Archimedean step: T3 DevelopedGluing.exists_labelData
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.VectorAction Equiv TilePt ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincare
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {Γ : Subgroup SL2C}

/-- **`d` times the complex volume is `i` times a sum of Rogers dilogarithms**, modulo `π² i`. Ideal simplices are glued by elements of the group, and
the signed integrals of every invariant density over them add up to `d` times the integral over a fundamental domain. The sum is over the flags of the
simplices, for labels that belong to the gluing. At every vertex the changes `m δ c` of the logarithms are integral multiples of one number `ω`. -/
theorem DevelopedGluing.exists_labelData (T : DevelopedGluing G Γ) (h : G.WellFormed) [Countable Γ] {D : Set (Fin 3 → ℝ)} (hDU : D ⊆ upperHalfSpace)
    (hf : IsFundamentalDomain Γ D hypVolume) (hvol : hypVolume D ≠ ⊤) (hfree : ∀ γ : Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1)
    {ψ : Γ →* SL2} (hψ : ∀ γ, toSL2C (ψ γ) = γ) {d : ℤ}
    (hd : ∀ κ : (Fin 3 → ℝ) → ℂ, IntegrableOn κ D → Continuous (relDensity κ) → (∃ C : ℝ, ∀ y, ‖relDensity κ y‖ ≤ C) →
      (∀ (γ : Γ) y, relDensity κ (smulH (ψ γ) y) = relDensity κ y) →
      ∑ i, wint κ (lift ∘ fun a => .inr (idealOf (T.U i a))) = d * ∫ p in D, κ p)
    {x : ℂ} (hx : IsComplexVolume Γ x) : ∃ (E : LabelData h Γ T.shape) (X : ℂ) (k : ℤ),
    d * x = I * X + k * (Real.pi ^ 2 * I) ∧ cls X = ∑ i, ∑ σ : Perm (Fin 4),
      (Perm.sign σ : ℤ) • rogQuad (labelP (E.L.x i)) (E.L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o ∧
      ∀ c, ∃ ω : ℂ, ∀ δ : Γ, δ • c = c → ∃ a : ℤ, E.m δ c = a * ω := by
  choose ce hγ using fun i k => fun a : {a // a ≠ k} => T.cross i k a a.2
  obtain ⟨V, J, i1, i2, pt, Y, z, hinj, hpt, hb, -, hYv, hst⟩ := exists_vertexSystem_of_stabilizers h hf hfree hψ T.ne (γ := T.γ)
    (e := fun i k a => if ha : a ≠ k then ce i k ⟨a, ha⟩ else 0) (fun i k a ha => by simp only [dif_pos ha]; exact hγ i k ⟨a, ha⟩) T.stab
    (fun i => (T.shape_eq i).2) fun φ hφ => by
      have e1 : (fun x => Real.log ‖exp (logParam T.shape x)‖) = fun x => reAddGroupHom (logParam T.shape x) := by
        funext x
        rw [norm_exp, Real.log_exp]; rfl
      rw [e1, edgeSum, QOU.Core.IdealGluingCycles.cycleSum_map]
      show (edgeSum G (logParam T.shape) φ).re = 0
      have := congrArg norm (T.edge φ hφ)
      rwa [norm_exp, norm_one, Real.exp_eq_one_iff] at this
  obtain ⟨S₀, κ₀, D₀, hκ₀, hD₀, h₀, hi₀, rfl⟩ := hx
  obtain ⟨S, F, E, κ, A, i3, Q, P, ⟨K, hK1, hK2, hK3⟩, hκ, hκ', hc, ⟨C, hC⟩, hi, hP⟩ := exists_ideal_points hf hvol hfree S₀ z hst
  obtain ⟨hint, k, hk⟩ := E.exists_value_eq hfree hκ₀ hD₀ h₀ hi₀ hDU hf hK1 hK2 hK3 hκ
  obtain ⟨E₀, F₀, O₀, o1, o2, o3⟩ := Q.exists_three hf hfree
  haveI : Nonempty A := ⟨E₀⟩
  have hψQ : ∀ γ, ψ γ = Q.ψ γ := fun γ => by
    have e' := fun i j => congrFun (congrFun (congrArg Subtype.val ((hψ γ).trans (Q.hψ γ).symm)) i) j
    exact Subtype.ext (Mat2.ext (e' 0 0) (e' 0 1) (e' 1 0) (e' 1 1))
  have hpt' : ∀ (g : Γ) c, pt (g • c) = smulB (Q.ψ g) (pt c) := fun g c => by rw [← hψQ, hpt]
  have hb' : ∀ j, pt (Y.b j) = some (P j).T.z := fun j => by rw [hb, (hP j).1]
  obtain ⟨W⟩ := Y.exists_vertex_labels Q P hpt' hinj hb'
  have hbr := T.ne
  have hU0 : ∀ i a, T.U i a ≠ 0 := fun i a h1 => by
    obtain ⟨b, hb⟩ := exists_ne a
    exact hbr i a b hb.symm (by rw [h1]; simp [br])
  have hv : ∀ i a b, a ≠ b → Y.v i a ≠ Y.v i b := fun i a b hab h1 => by
    have h2 : idealOf (T.U i a) = idealOf (T.U i b) := by rw [← hYv, ← hYv, h1]
    obtain ⟨c, -, hc⟩ := idealOf_eq (hU0 i a) (hU0 i b) h2
    exact hbr i a b hab (by rw [hc, br_smul_left]; simp only [br]; ring)
  obtain ⟨L, l1, l2, l3⟩ := W.sum_tiles hf hfree Q E hκ hκ' hc hC hi hpt' hb' hv o1 o2 o3
  have hW0 : ∀ c, ∃ j, W.x c j ≠ 0 := fun c => Function.ne_iff.1 (W.ann c).1
  -- the labels annihilate the vertices
  have hlam : ∀ i a, ∃ l : ℂ, L.x i (v a) = ![l * T.U i a 1, -(l * T.U i a 0)] := fun i a => by
    have h1 := (W.ann (Y.v i a)).2 _ (hU0 i a) (hYv i a)
    rw [← l1] at h1
    by_cases h0 : T.U i a 0 = 0
    · have h2 : T.U i a 1 ≠ 0 := fun e => hU0 i a (by funext j; fin_cases j <;> assumption)
      refine ⟨L.x i (v a) 0 / T.U i a 1, ?_⟩
      funext j
      fin_cases j
      · exact (div_mul_cancel₀ _ h2).symm
      · show L.x i (v a) 1 = -(_ * T.U i a 0)
        rw [h0, mul_zero, zero_add] at h1
        rw [h0, mul_zero, neg_zero]
        exact (mul_eq_zero.1 h1).resolve_right h2
    · refine ⟨-L.x i (v a) 1 / T.U i a 0, ?_⟩
      funext j
      fin_cases j
      · show L.x i (v a) 0 = -L.x i (v a) 1 / T.U i a 0 * T.U i a 1
        rw [div_mul_eq_mul_div, eq_div_iff h0]
        linear_combination h1
      · show L.x i (v a) 1 = -(-L.x i (v a) 1 / T.U i a 0 * T.U i a 0)
        rw [div_mul_cancel₀ _ h0, neg_neg]
  refine ⟨{
    L := L
    V := V
    v := Y.v
    γ := Y.γ
    v_cross := Y.v_cross
    v_ne := hv
    g := Y.g
    g_zero := Y.g_zero
    g_two := Y.g_two
    g_three := Y.g_three
    w := W.w
    m := W.m
    exp_m := W.exp_m
    w_mul := fun δ δ' c => ?_
    m_mul := W.m_mul
    L_w := fun i k a => (l2 i k a).1
    L_m := fun i k a => (l2 i k a).2
    shape := fun i σ hσ => ?_
    core := fun δ δ' c h1 h2 h3 h4 => ?_ }, ∑ i, wint κ (lift ∘ fun a => .inr (idealOf (T.U i a))), d * k, ?_, ?_, ?_⟩
  · obtain ⟨j, hj⟩ := hW0 c
    refine mul_right_cancel₀ hj ?_
    have e1 := W.row (δ * δ') c
    rw [Subgroup.coe_mul, rowAct_mul, mul_smul, W.row, rowAct_smul, W.row, smul_smul] at e1
    exact (congrFun e1 j).symm
  · have key := (T.shape_eq i).2 σ hσ
    choose l hl using hlam i
    have hp : ∀ a b, labelP (L.x i) (v a) (v b) = l a * l b * br (T.U i a) (T.U i b) := fun a b => by
      unfold labelP
      rw [hl a, hl b]
      simp [br]
      ring
    rw [hp, hp, hp, hp]
    linear_combination (l (σ 0) * l (σ 1) * l (σ 2) * l (σ 3)) * key
  · have e1 := W.row δ c
    have e2 := W.row δ' c
    rw [h1] at e1
    rw [h2] at e2
    exact eq_one_of_row hf hfree (W.ann c).1 e1 h3 e2 h4
  · rw [hk, mul_add, ← mul_assoc, ← mul_assoc, mul_comm (d : ℂ) I, mul_assoc I, ← hd κ hint hc ⟨C, hC⟩ fun γ y => by rw [hψQ, hi]]
    push_cast
    ring
  · rw [← l3, ← map_sum]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    congr 2
    funext a
    exact congrArg Sum.inr (hYv i a).symm
  · intro c
    have h1 : W.m 1 c = 0 := by
      have := W.m_mul 1 1 c
      rw [mul_one, one_smul] at this
      linear_combination -this
    have hrow : ∀ δ : Γ, δ • c = c → rowAct (W.x c) (δ : SL2C) = W.w δ c • W.x c := fun δ hδ => by
      have := W.row δ c
      rwa [hδ] at this
    obtain hp | ⟨δ₀, ⟨w₀, h0⟩, hgen⟩ := exists_generator_or_sq_eq_one hf hfree (W.ann c).1
    · refine ⟨Real.pi * I, fun δ hδ => ?_⟩
      have h2 := (W.exp_m δ c).2
      rw [hp δ _ (hrow δ hδ), Complex.exp_eq_one_iff] at h2
      obtain ⟨a, ha⟩ := h2
      exact ⟨a, by linear_combination 1 / 2 * ha⟩
    · by_cases hs : δ₀ • c = c
      · refine ⟨W.m δ₀ c, fun δ hδ => ?_⟩
        obtain ⟨k, rfl⟩ := hgen δ _ (hrow δ hδ)
        have hsk : ∀ k : ℤ, δ₀ ^ k • c = c := fun k => (MulAction.stabilizer Γ c).zpow_mem (x := δ₀) hs k
        have hstep : ∀ k : ℤ, W.m (δ₀ ^ (k + 1)) c = W.m (δ₀ ^ k) c + W.m δ₀ c := fun k => by
          rw [zpow_add_one, W.m_mul, hs]
        refine ⟨k, ?_⟩
        show W.m (δ₀ ^ k) c = k * W.m δ₀ c
        induction k using Int.induction_on with
        | zero => rw [zpow_zero, h1]; simp
        | succ k ih => rw [hstep, ih (hsk _)]; push_cast; ring
        | pred k ih =>
          have := hstep (-(k : ℤ) - 1)
          rw [sub_add_cancel, ih (hsk _)] at this
          push_cast at this ⊢
          linear_combination -this
      · refine absurd ?_ (W.br_ne _ _ hs)
        rw [← br_rowAct _ _ (δ₀ : SL2C), W.row, h0, br_smul_left, br_smul_right]
        simp only [br]
        ring

end QOU.HyperbolicVolume.Neumann
