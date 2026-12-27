import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.LabelData
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ThreePoints
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TilingIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.TriangulationSum
import QOU.Transcendental.HyperbolicVolume.Neumann.Compare.ValueIntegral
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.ExistsIdealPoints
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.StabilizerRow
import QOU.Transcendental.HyperbolicVolume.Neumann.Tiles.SurgeryVertices

/-!
# The complex volume of a surgery is a sum of Rogers dilogarithms

Archimedean step: T3 Surgery.exists_labelData
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Complex MeasureTheory Set QOU.Core.IdealGluingCombinatorics QOU.Core.AngledGluing QOU.Core.GluingFlags QOU.Core.VectorAction Equiv TilePt ExtendedBloch
open QOU.Core.MobiusDivisionRing QOU.Archimedean.HyperbolicVolume QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.DevelopedTets
open QOU.Archimedean.ThurstonVolumeAdditivity QOU.Archimedean.IdealPoincare
open QOU.FluidDynamics QOU.HyperbolicVolume Mat2 SLtwo _root_.BlochWignerLobachevsky

attribute [local instance] mobiusAction

variable {n : ℕ} {G : Gluing n} {h : G.WellFormed} {ι : Type*} {B : Cusps h ι}

/-- **The complex volume of a surgery is `i` times a sum of Rogers dilogarithms**, modulo `π² i`. The sum is over the flags of the triangulation, for
labels that belong to the surgery. -/
theorem Surgery.exists_labelData (M : Surgery B) {x : ℂ} (hx : IsComplexVolume M.Γ x) : ∃ (E : LabelData h M.Γ M.tiling.shape) (X : ℂ) (k : ℤ),
    x = I * X + k * (Real.pi ^ 2 * I) ∧ cls X = ∑ i, ∑ σ : Perm (Fin 4),
      (Perm.sign σ : ℤ) • rogQuad (labelP (E.L.x i)) (E.L.c i) (v (σ 0)) (e s(σ 0, σ 1)) (f (σ 3)) o := by
  haveI := M.countable
  have hf := M.tiling.isFundamentalDomain
  have hz := M.mem.1
  have hfree : ∀ γ : M.Γ, ∀ p ∈ upperHalfSpace, γ • p = p → γ = 1 := fun γ p hp e => Subtype.ext (M.free γ γ.2 p hp e)
  have hvol : hypVolume (⋃ i, placedTet (M.tiling.place i) (M.tiling.base i) (M.tiling.shape i)) ≠ ⊤ := by
    rw [← quotientVolume_eq M.Γ hf, quotientVolume_eq_sum_D M.Γ M.tiling]
    exact ENNReal.ofReal_ne_top
  have hDU : (⋃ i, placedTet (M.tiling.place i) (M.tiling.base i) (M.tiling.shape i)) ⊆ upperHalfSpace := iUnion_subset fun i => placedTet_subset _ _ _
  obtain ⟨ψ, hψ⟩ := exists_hom_toSL2C M.Γ
  obtain ⟨V, J, i1, i2, pt, Y, z, hinj, hpt, hb, hYv, hst⟩ := M.exists_vertexSystem hψ
  obtain ⟨S₀, κ₀, D₀, hκ₀, hD₀, h₀, hi₀, rfl⟩ := hx
  obtain ⟨S, F, E, κ, A, i3, Q, P, ⟨K, hK1, hK2, hK3⟩, hκ, hκ', hc, ⟨C, hC⟩, hi, hP⟩ := exists_ideal_points hf hvol hfree S₀ z hst
  obtain ⟨hint, k, hk⟩ := E.exists_value_eq hfree hκ₀ hD₀ h₀ hi₀ hDU hf hK1 hK2 hK3 hκ
  obtain ⟨E₀, F₀, O₀, o1, o2, o3⟩ := Q.exists_three hf hfree
  haveI : Nonempty A := ⟨E₀⟩
  have hψQ : ∀ γ, ψ γ = Q.ψ γ := fun γ => by
    have e' := fun i j => congrFun (congrFun (congrArg Subtype.val ((hψ γ).trans (Q.hψ γ).symm)) i) j
    exact Subtype.ext (Mat2.ext (e' 0 0) (e' 0 1) (e' 1 0) (e' 1 1))
  have hpt' : ∀ (g : M.Γ) c, pt (g • c) = smulB (Q.ψ g) (pt c) := fun g c => by rw [← hψQ, hpt]
  have hb' : ∀ j, pt (Y.b j) = some (P j).T.z := fun j => by rw [hb, (hP j).1]
  obtain ⟨W⟩ := Y.exists_vertex_labels Q P hpt' hinj hb'
  have hU := fun i => vertex_cross hz i (M.tiling.place i) (M.tiling.base i)
  have hU0 : ∀ i a, vertex M.tiling i a ≠ 0 := fun i a h1 => by
    obtain ⟨b, hb⟩ := exists_ne a
    refine (hU i).1 a b hb.symm ?_
    show Angled.bracket (vertex M.tiling i a) (vertex M.tiling i b) = 0
    rw [h1]; simp [Angled.bracket]
  have hbr : ∀ i a b, a ≠ b → br (vertex M.tiling i a) (vertex M.tiling i b) ≠ 0 := fun i a b hab => (hU i).1 a b hab
  have hv : ∀ i a b, a ≠ b → Y.v i a ≠ Y.v i b := fun i a b hab h1 => by
    have h2 : idealOf (vertex M.tiling i a) = idealOf (vertex M.tiling i b) := by rw [← hYv, ← hYv, h1]
    obtain ⟨c, -, hc⟩ := idealOf_eq (hU0 i a) (hU0 i b) h2
    exact hbr i a b hab (by rw [hc, br_smul_left]; simp only [br]; ring)
  obtain ⟨L, l1, l2, l3⟩ := W.sum_tiles hf hfree Q E hκ hκ' hc hC hi hpt' hb' hv o1 o2 o3
  have hW0 : ∀ c, ∃ j, W.x c j ≠ 0 := fun c => Function.ne_iff.1 (W.ann c).1
  -- the labels annihilate the vertices
  have hlam : ∀ i a, ∃ l : ℂ, L.x i (v a) = ![l * vertex M.tiling i a 1, -(l * vertex M.tiling i a 0)] := fun i a => by
    have h1 := (W.ann (Y.v i a)).2 _ (hU0 i a) (hYv i a)
    rw [← l1] at h1
    by_cases h0 : vertex M.tiling i a 0 = 0
    · have h2 : vertex M.tiling i a 1 ≠ 0 := fun e => hU0 i a (by funext j; fin_cases j <;> assumption)
      refine ⟨L.x i (v a) 0 / vertex M.tiling i a 1, ?_⟩
      funext j
      fin_cases j
      · exact (div_mul_cancel₀ _ h2).symm
      · show L.x i (v a) 1 = -(_ * vertex M.tiling i a 0)
        rw [h0, mul_zero, zero_add] at h1
        rw [h0, mul_zero, neg_zero]
        exact (mul_eq_zero.1 h1).resolve_right h2
    · refine ⟨-L.x i (v a) 1 / vertex M.tiling i a 0, ?_⟩
      funext j
      fin_cases j
      · show L.x i (v a) 0 = -L.x i (v a) 1 / vertex M.tiling i a 0 * vertex M.tiling i a 1
        rw [div_mul_eq_mul_div, eq_div_iff h0]
        linear_combination h1
      · show L.x i (v a) 1 = -(-L.x i (v a) 1 / vertex M.tiling i a 0 * vertex M.tiling i a 0)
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
    core := fun δ δ' c h1 h2 h3 h4 => ?_ }, _, k, hk, ?_⟩
  · obtain ⟨j, hj⟩ := hW0 c
    refine mul_right_cancel₀ hj ?_
    have e1 := W.row (δ * δ') c
    rw [Subgroup.coe_mul, rowAct_mul, mul_smul, W.row, rowAct_smul, W.row, smul_smul] at e1
    exact (congrFun e1 j).symm
  · have key := (hU i).2 σ hσ
    choose l hl using hlam i
    have hp : ∀ a b, labelP (L.x i) (v a) (v b) = l a * l b * Angled.bracket (vertex M.tiling i a) (vertex M.tiling i b) := fun a b => by
      unfold labelP
      rw [hl a, hl b]
      simp [Angled.bracket]
      ring
    rw [hp, hp, hp, hp]
    show _ * (_ * Angled.bracket (stdVertexOf _ _ _ _ _) (stdVertexOf _ _ _ _ _) * (_ * Angled.bracket (stdVertexOf _ _ _ _ _) (stdVertexOf _ _ _ _ _))) =
      _ * Angled.bracket (stdVertexOf _ _ _ _ _) (stdVertexOf _ _ _ _ _) * (_ * Angled.bracket (stdVertexOf _ _ _ _ _) (stdVertexOf _ _ _ _ _))
    linear_combination (l (σ 0) * l (σ 1) * l (σ 2) * l (σ 3)) * key
  · have e1 := W.row δ c
    have e2 := W.row δ' c
    rw [h1] at e1
    rw [h2] at e2
    exact eq_one_of_row hf hfree (W.ann c).1 e1 h3 e2 h4
  · rw [← l3, ← map_sum, ← sum_wint_tiling M.tiling hint]
    congr 1
    refine Finset.sum_congr rfl fun i _ => ?_
    congr 2
    funext a
    exact congrArg Sum.inr (hYv i a).symm

end QOU.HyperbolicVolume.Neumann
