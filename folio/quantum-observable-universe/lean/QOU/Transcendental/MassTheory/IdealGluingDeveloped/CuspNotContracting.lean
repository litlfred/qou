import QOU.Core.CuspScaling
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.EdgeMem
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.ExistsSheet
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevIsLocalHomeomorph
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.DevDevAct
import QOU.Transcendental.MassTheory.IdealGluingDeveloped.VtxNeZero

/-!
# A cusp is not scaled: `not_norm_lt_one`

One archimedean statement per module; the overview is in
`QOU.Transcendental.MassTheory.IdealGluingDeveloped`.

Archimedean step: T3 `not_norm_lt_one`
-/

set_option autoImplicit false

namespace QOU.Archimedean.IdealPoincareGlobalStep

open Topology QOU.Core.IdealGluingCombinatorics QOU.Core.IdealGluingCycles QOU.Core.PlacedTetSides
open QOU.Core.QuaternionPoincare QOU.Core.GeodesicHermitianForm QOU.Core.GeodesicHermitianMobius
open QOU.Core.IdealTetHermitianFaces QOU.Core.DevelopedTets QOU.Core.TetHolonomy
open QOU.Core.TetTileGroup
open QOU.Archimedean.IdealPoincare QOU.Archimedean.IdealPoincare.PlacedIdealGluing

open QOU.Core.PlacedTetSides QOU.Core.CuspScaling QOU.Core.CuspWalk QOU.Core.EdgeCycleDevelop

/-- **If the developing map is a bijection, a closed walk round a cusp does not scale the cusp.**
Otherwise infinitely many copies of one tetrahedron come near a point of the axis. -/
theorem not_norm_lt_one {n : ℕ} [NeZero n] {D : PlacedIdealGluing n} (hC : D.EdgeConditions)
    (hb : Function.Bijective (dev D)) {c₀ : Fin n × Fin 4} {t : SL2C}
    (ht : CuspReach D.toGluing D.pair c₀ c₀ t) {κ : ℂ} (hκ : linSL t (D.vtx c₀) = κ • D.vtx c₀) :
    ¬ ‖κ‖ < 1 := by
  intro h1
  have hmul : ∀ (g h : SL2C) (y : ↥(upperHalf : Set (Fin 3 → ℝ))),
      slAct (g * h) y = slAct g (slAct h y) := fun g h y => Subtype.ext (poincareExt_mul_SL g h y.2)
  obtain ⟨h₀, hr₀⟩ := hC.connected c₀.1
  have hv : D.vtx c₀ ≠ 0 := vtx_ne_zero D hC c₀
  have hu : linSL h₀ (D.vtx c₀) ≠ 0 := linSL_ne_zero h₀ hv
  have hκ0 : κ ≠ 0 := by
    rintro rfl
    exact linSL_ne_zero t hv (by rw [hκ, zero_smul])
  have hγu : linSL (h₀ * t * h₀⁻¹) (linSL h₀ (D.vtx c₀)) = κ • linSL h₀ (D.vtx c₀) := by
    rw [linSL_mul, linSL_inv_linSL, linSL_mul, hκ, linSL_smul]
  obtain ⟨hγ, -⟩ := exists_holSMul_eq hC.wellFormed hC.pair_partner
    (⟨(c₀.1, h₀), hr₀⟩ : TetIdx D.toGluing D.pair 0) ⟨(c₀.1, h₀ * t), reach_of_cuspReach hr₀ ht⟩ rfl
  change Reach D.toGluing D.pair 0 0 (h₀ * t * h₀⁻¹) at hγ
  have h2 : κ ^ 2 ≠ 1 := fun e => by
    have := congrArg norm e
    rw [norm_pow, norm_one] at this
    nlinarith [norm_nonneg κ]
  obtain ⟨P, μ, hμ, hP, hγP⟩ := exists_diag_conj hu hκ0 h2 hγu
  -- an edge of the tetrahedron that ends at the cusp
  obtain ⟨l, hl⟩ : ∃ l, l ≠ c₀.2 := exists_ne c₀.2
  let Q : SL2C := h₀⁻¹ * P
  have hQ1 : linSL Q (1, 0) = μ • D.vtx (c₀.1, c₀.2) := by
    rw [linSL_mul, hP, linSL_smul, linSL_inv_linSL]
  obtain ⟨a, ν, hν⟩ : ∃ a ν : ℂ, linSL Q (a, 1) = ν • D.vtx (c₀.1, l) := by
    obtain ⟨x, y, hxy⟩ : ∃ x y, linSL Q⁻¹ (D.vtx (c₀.1, l)) = (x, y) := ⟨_, _, rfl⟩
    have hl' : D.vtx (c₀.1, l) = linSL Q (x, y) := by rw [← hxy, linSL_linSL_inv]
    have hy : y ≠ 0 := by
      rintro rfl
      refine (D.placed_vertex_data hC).2.2 c₀.1 c₀.2 l hl.symm ?_
      have e1 : D.vtx (c₀.1, l) = (x * μ) • D.vtx (c₀.1, c₀.2) := by
        rw [hl', mul_smul, ← hQ1, ← linSL_smul]
        simp
      rw [e1]
      simp only [QOU.Core.CuspLinkTriangle.vdet, Prod.smul_fst, Prod.smul_snd, smul_eq_mul]
      ring
    refine ⟨x / y, y⁻¹, ?_⟩
    rw [hl', ← linSL_smul]
    refine congrArg _ (Prod.ext ?_ ?_)
    · simp [div_eq_inv_mul]
    · simp [hy]
  let γ : SL2C := h₀ * t * h₀⁻¹
  have hγm : ∀ m : ℕ, Reach D.toGluing D.pair 0 0 (γ ^ m) := fun m => by
    induction m with
    | zero => rw [pow_zero]; exact Reach.base
    | succ m ih => rw [pow_succ]; exact ih.trans hγ
  let j : ℕ → TetIdx D.toGluing D.pair 0 := fun m => ⟨(c₀.1, γ ^ m * h₀), (hγm m).trans hr₀⟩
  let pt : ℂ → ∀ s : ℝ, 0 < s → ↥(upperHalf : Set (Fin 3 → ℝ)) := fun z s hs => ⟨![z.re, z.im, s], hs⟩
  -- the copies of the edge
  have hmem : ∀ m s (hs : 0 < s), slAct P (pt ((κ ^ 2) ^ m * a) s hs) ∈ D.devTile (j m) := by
    intro m
    induction m with
    | zero =>
      intro s hs
      have h3 := mem_devTile_of_closedTet D hr₀ ⟨slAct Q (pt a s hs), edge_mem_closedTet D hC hQ1 hν hs⟩
      have e1 : slAct h₀ (slAct Q (pt a s hs)) = slAct P (pt a s hs) := by
        rw [← hmul, mul_inv_cancel_left]
      have e2 : j 0 = ⟨(c₀.1, h₀), hr₀⟩ := Subtype.ext (Prod.ext rfl (by simp [j]))
      rw [e2, pow_zero, one_mul, ← e1]
      exact h3
    | succ m ih =>
      intro s hs
      have hn : 0 < Complex.normSq κ := Complex.normSq_pos.2 hκ0
      have h3 := (devTile_devRel_smul D hC hγ _ (j m) (j m)).1.2 (ih _ (div_pos hs hn))
      have e1 : slAct γ (slAct P (pt ((κ ^ 2) ^ m * a) _ (div_pos hs hn))) =
          slAct P (pt ((κ ^ 2) ^ (m + 1) * a) s hs) := by
        rw [← hmul, hγP, hmul]
        refine congrArg _ (Subtype.ext ?_)
        refine (poincareExt_diagSL hκ0 _ _).trans ?_
        rw [mul_div_cancel₀ s hn.ne', ← mul_assoc, ← pow_succ']
      have e2 : holSMul hγ (j m) = j (m + 1) :=
        Subtype.ext (Prod.ext rfl (by simp only [holSMul, j, γ, pow_succ', mul_assoc]))
      rw [← e1, ← e2]
      exact h3
  -- they come near a point of the axis
  have hlim : Filter.Tendsto (fun m => slAct P (pt ((κ ^ 2) ^ m * a) 1 one_pos)) Filter.atTop
      (𝓝 (slAct P (pt 0 1 one_pos))) := by
    have hc : Continuous fun z : ℂ => slAct P (pt z 1 one_pos) := by
      refine Continuous.subtype_mk ((continuousOn_poincareExt P).comp_continuous ?_ fun z =>
        (pt z 1 one_pos).2) _
      refine continuous_pi fun x => ?_
      fin_cases x
      · exact Complex.continuous_re
      · exact Complex.continuous_im
      · exact continuous_const
    have h3 : Filter.Tendsto (fun m => (κ ^ 2) ^ m * a) Filter.atTop (𝓝 0) := by
      have := (tendsto_pow_atTop_nhds_zero_of_norm_lt_one (x := κ ^ 2) (by
        rw [norm_pow]; exact pow_lt_one₀ (norm_nonneg _) h1 two_ne_zero)).mul_const a
      rwa [zero_mul] at this
    exact (hc.tendsto 0).comp h3
  obtain ⟨x, hx⟩ := hb.2 (slAct P (pt 0 1 one_pos))
  obtain ⟨St, V, hV, hxV, hSt⟩ := exists_sheet hC x
  have hopen := (dev_isLocalHomeomorph D hC).1.isOpenMap V hV
  have hev := hlim.eventually (hopen.mem_nhds ⟨x, hxV, hx⟩)
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 hev
  have hjS : ∀ m, j (N + m) ∈ (St : Set (TetIdx D.toGluing D.pair 0)) := fun m => by
    obtain ⟨b, hbV, hb'⟩ := hN (N + m) (Nat.le_add_right N m)
    refine hSt _ _ (hmem (N + m) 1 one_pos) ?_
    rwa [hb.1 (hb'.trans (rfl : _ = dev D (devPt _ _ (hmem (N + m) 1 one_pos))))] at hbV
  -- the copies are distinct
  have hinj : Function.Injective j := fun m m' e => by
    have e1 : γ ^ m = γ ^ m' := mul_right_cancel (congrArg (fun j => j.1.2) e)
    have hpow : ∀ m : ℕ, linSL (γ ^ m) (linSL h₀ (D.vtx c₀)) = κ ^ m • linSL h₀ (D.vtx c₀) := by
      intro m
      induction m with
      | zero => rw [pow_zero, pow_zero, linSL_one, one_smul]
      | succ m ih => rw [pow_succ, linSL_mul, hγu, linSL_smul, ih, smul_smul, pow_succ, mul_comm]
    have e2 := (hpow m).symm.trans ((by rw [e1] : _ = _).trans (hpow m'))
    have e3 := congrArg norm (smul_left_injective ℂ hu e2)
    rw [norm_pow, norm_pow] at e3
    exact (pow_right_strictAnti₀ (norm_pos_iff.2 hκ0) h1).injective e3
  exact Set.infinite_of_injective_forall_mem
    (hinj.comp (add_right_injective N)) hjS St.finite_toSet

end QOU.Archimedean.IdealPoincareGlobalStep
