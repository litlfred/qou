import MathlibExt.SingleLinkHolonomy
import QOU.StandardModel.CubicalNeighbourhoods
import QOU.Transcendental.Confinement.HeatBathStep
import QOU.Transcendental.Confinement.SU3OneLink

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# The Wilson weights of `SU(3)` as a coupling

On the four-dimensional cubic lattice `(ℤ × ℤ) × T` with nonzero transverse shifts, a plaquette uses
each of its links once. So as a function of one link `g` its exponent is `(β / 3) Re tr (g s)`, where
`s` is a product of the other three links. A change of another link changes `s` for the plaquettes
through both links. If `TiltRange β c` holds, each of them has an influence of at most `c`, by
`su3_one_link` (`wilsonCouplingOf`). For `0 ≤ β ≤ 1/5` one can take `c = 5 β / 18` (`wilsonCoupling`).
A link has at most `18` neighbours of this kind, so the total influence on it is then at most `5 β`.

This file has only definitions and no theorem.
-/

namespace QOU.Transcendental.Confinement.SU3WilsonAreaLaw

open Finset MeasureTheory UnitaryDesign ExponentialTilt LocalWeightRatio
open QOU.StandardModel.CubicalMinimalSurface QOU.StandardModel.CubicalAreaLawVolumeUniform
open QOU.Transcendental.Confinement.CompactGaugeHaarModel
open QOU.Transcendental.Confinement.HeatBath

variable {V : Type*} [NormedAddCommGroup V] [InnerProductSpace ℂ V] [CompleteSpace V]
  [FiniteDimensional ℂ V]

set_option maxHeartbeats 1600000 in
/-- **The Wilson weights form a coupling with constant `c`**, if `TiltRange β c` holds. -/
noncomputable def wilsonCouplingOf (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] {ε : Fin 2 → T} (hε : ∀ k, ε k ≠ 0) {β c : ℝ} (hc : TiltRange β c) :
    Coupling (linkAverage (Edge T (Fin 2)) (SU V)) (links ε)
      (fun p => ofHol (wilson V β) (pword ε p.1)) c :=
  let M := linkAverage (Edge T (Fin 2)) (SU V)
  -- Haar measure on one link
  have hm : GroupMean M.m :=
    { nonneg := fun f hf => M.m_nonneg f hf
      smul := fun k f => by rw [Algebra.smul_def]; exact M.m_smul k f
      one := by
        letI := borel (SU V); haveI : BorelSpace (SU V) := ⟨rfl⟩
        have h : Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts (SU V)) Set.univ = 1 :=
          Measure.haarMeasure_self (K₀ := ⊤)
        change ∫ _, (1 : ℝ) ∂(Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts (SU V))) = 1
        rw [integral_const, smul_eq_mul, mul_one, Measure.real, h, ENNReal.toReal_one]
      shift := fun a f f' h => by
        letI := borel (SU V); haveI : BorelSpace (SU V) := ⟨rfl⟩
        change ∫ g, f' g ∂(Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts (SU V))) =
          ∫ g, f g ∂(Measure.haarMeasure (⊤ : TopologicalSpace.PositiveCompacts (SU V)))
        simp only [h]
        exact integral_mul_left_eq_self (fun g => f g) a }
  have prodv : ∀ (A : Finset (Cell T (Fin 2))) U,
      (∏ p ∈ A, ofHol (wilson V β) (pword ε p.1)) U =
        ∏ p ∈ A, wilson V β (PeelingAreaBound.hol (pword ε p.1) U) := fun A U => by
    rw [ContinuousMap.coe_prod, Finset.prod_apply]; rfl
  -- the trace of a holonomy as a function of one of its links
  have staple : ∀ (l : Edge T (Fin 2)) (U : Edge T (Fin 2) → SU V) (p : Cell T (Fin 2)),
      ∃ s : SU V, l ∈ links ε p → ∀ g,
        reTr V (PeelingAreaBound.hol (pword ε p.1) (upd l g U)) = reTrMul V (op s) g := by
    intro l U p
    by_cases hl : l ∈ links ε p
    swap; · exact ⟨1, fun h => (hl h).elim⟩
    let t := opTrace (V := V) h3
    obtain ⟨X, Y, h | h⟩ := PeelingAreaBound.hol_upd U (nodup_pword hε p) (List.mem_toFinset.1 hl)
    · refine ⟨Y * X, fun _ g => ?_⟩
      rw [h]
      change (t.τ (op X * op g * op Y)).re = (t.τ (op g * (op Y * op X))).re
      rw [mul_assoc, t.comm, mul_assoc]
    · refine ⟨(Y * X)⁻¹, fun _ g => ?_⟩
      rw [h]
      change (t.τ (op X * star (op g) * op Y)).re = (t.τ (op g * star (op Y * op X))).re
      have e : t.τ (op X * star (op g) * op Y) = t.τ (star (op g * star (op Y * op X))) := by
        rw [star_mul, star_star, mul_assoc, t.comm, mul_assoc, t.comm]
      rw [e, t.star', Complex.conj_re]
  { pos := fun p U => Real.exp_pos _
    loc := fun p U U' h => congrArg (wilson V β) (hol_congr h)
    nonneg := hc.2.1
    bath := fun Λ => bathOf M _ (fun U => by rw [prodv]; exact prod_pos fun p _ => Real.exp_pos _)
      fun k l hkl U U' hU u D hu => by
        choose s hs using staple l U
        choose s₁ hs₁ using staple l U'
        let I : Finset (Cell T (Fin 2)) := Λ.filter fun p => l ∈ links ε p
        let J : Finset (Cell T (Fin 2)) := I.filter fun p => k ∈ links ε p
        let s' : Cell T (Fin 2) → SU V := fun p => if k ∈ links ε p then s₁ p else s p
        have hupd : ∀ g j, j ≠ k → upd l g U j = upd l g U' j := fun g j hj => by
          rw [upd, upd, hU j hj]
        have hs' : ∀ p, l ∈ links ε p → ∀ g,
            reTr V (PeelingAreaBound.hol (pword ε p.1) (upd l g U')) = reTrMul V (op (s' p)) g := by
          intro p hp g
          by_cases hk : k ∈ links ε p
          · rw [show s' p = s₁ p from if_pos hk]; exact hs₁ p hp g
          · rw [show s' p = s p from if_neg hk, ← hs p hp g]
            exact congrArg (reTr V) (hol_congr fun j hj => (hupd g j fun e => hk (e ▸ hj)).symm)
        -- the weight as a function of the link `l`
        have form : ∀ (W : Edge T (Fin 2) → SU V) (v : Cell T (Fin 2) → SU V),
            (∀ p, l ∈ links ε p → ∀ g,
              reTr V (PeelingAreaBound.hol (pword ε p.1) (upd l g W)) = reTrMul V (op (v p)) g) →
            ∃ κ : ℝ, 0 < κ ∧ slice l W (∏ p ∈ Λ, ofHol (wilson V β) (pword ε p.1)) =
              algebraMap ℝ C(SU V, ℝ) κ * linkWeight β I v := by
          intro W v hv
          refine ⟨∏ p ∈ Λ.filter fun p => ¬ l ∈ links ε p,
            wilson V β (PeelingAreaBound.hol (pword ε p.1) W), prod_pos fun p _ => Real.exp_pos _, ?_⟩
          ext g
          change (∏ p ∈ Λ, ofHol (wilson V β) (pword ε p.1)) (upd l g W) =
            (∏ p ∈ Λ.filter fun p => ¬ l ∈ links ε p, _) *
              Real.exp (β / 3 * reTrMul V (∑ i ∈ I, op (v i)) g)
          rw [prodv, ← prod_filter_mul_prod_filter_not Λ fun p => l ∈ links ε p, mul_comm]
          congr 1
          · refine prod_congr rfl fun p hp => congrArg (wilson V β) (hol_congr fun j hj => ?_)
            exact upd_ne (fun e => (mem_filter.1 hp).2 (by rw [← e]; exact hj)) g W
          · rw [map_sum, ContinuousMap.coe_sum, Finset.sum_apply, mul_sum, Real.exp_sum]
            refine prod_congr rfl fun p hp => ?_
            change Real.exp (β / 3 * reTr V _) = _
            rw [hv p (mem_filter.1 hp).2 g]
        obtain ⟨κ, hκ, e⟩ := form U s hs
        obtain ⟨κ', hκ', e'⟩ := form U' s' hs'
        have cancel : ∀ (x : ℝ) (w : C(SU V, ℝ)), 0 < x →
            M.m (algebraMap ℝ C(SU V, ℝ) x * w * u) / M.m (algebraMap ℝ C(SU V, ℝ) x * w) =
              M.m (w * u) / M.m w := fun x w hx => by
          rw [mul_assoc, M.m_smul, M.m_smul, mul_div_mul_left _ _ hx.ne']
        rw [e, e', cancel _ _ hκ, cancel _ _ hκ']
        have hcard : shared (links ε) Λ k l = J.card := by
          rw [shared, common]
          calc _ = ∑ p : Λ, if l ∈ links ε p.1 ∧ k ∈ links ε p.1 then 1 else 0 :=
                sum_congr rfl fun p _ => by
                  by_cases h1 : l ∈ links ε p.1 <;> by_cases h2 : k ∈ links ε p.1 <;> simp [h1, h2]
            _ = ∑ p ∈ Λ, if l ∈ links ε p ∧ k ∈ links ε p then 1 else 0 :=
                sum_coe_sort Λ fun p => if l ∈ links ε p ∧ k ∈ links ε p then 1 else 0
            _ = _ := by rw [← card_filter]; exact (congrArg card (filter_filter _ _ Λ)).symm
        rw [hcard]
        refine su3_one_link h3 hm hc (I := I) (J := J) ?_ (filter_subset _ _)
          (fun i hi hiJ => ?_) hu
        · exact (card_le_card fun p hp => mem_around ε l p (mem_filter.1 hp).2).trans
            ((card_around_le ε l).trans (by simp))
        · exact (if_neg fun h => hiJ (mem_filter.2 ⟨hi, h⟩)).symm }

/-- **The Wilson weights form a coupling with constant `5 β / 18`**, for `0 ≤ β ≤ 1/5`. -/
noncomputable def wilsonCoupling (h3 : Module.finrank ℂ V = 3) {T : Type*} [AddCommGroup T]
    [DecidableEq T] [Countable T] {ε : Fin 2 → T} (hε : ∀ k, ε k ≠ 0) {β : ℝ} (hβ : 0 ≤ β)
    (hβ' : β ≤ 1 / 5) :
    Coupling (linkAverage (Edge T (Fin 2)) (SU V)) (links ε)
      (fun p => ofHol (wilson V β) (pword ε p.1)) (5 * β / 18) :=
  wilsonCouplingOf h3 hε ((tiltRange hβ).1 hβ')

end QOU.Transcendental.Confinement.SU3WilsonAreaLaw
