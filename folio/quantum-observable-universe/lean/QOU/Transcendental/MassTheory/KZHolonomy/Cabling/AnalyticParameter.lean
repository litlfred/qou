import QOU.Transcendental.MathlibExt.KZHolonomy.LinearODE.ExistsIsFundSol
import Mathlib.Analysis.Complex.LocallyUniformLimit
import Mathlib.Topology.ContinuousMap.Compact

/-!
# Transport depends holomorphically on a parameter

`exists_isFundSol_differentiableOn`: if the coefficient `B t ε` of `U' = B(t, ε) U`, `t ∈ [0,1]`,
is jointly continuous for `ε` in a closed disc and holomorphic in `ε` inside it, then the
fundamental solutions `U ε` can be chosen with `U ε 1` holomorphic in `ε`.

No estimate is needed. The functions continuous on the closed disc and holomorphic inside it, with
values in the Banach algebra `A`, are themselves a Banach algebra (`discAlgebra`), and `t ↦ B t ·`
is a continuous path in it. The linear equation has a solution there, and evaluation at `ε` is a
continuous homomorphism.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology Metric

variable {A : Type*} [NormedRing A] [NormedAlgebra ℂ A]

/-- The functions on the closed disc extended by `0`. -/
noncomputable def discExt {r : ℝ} (f : C(closedBall (0 : ℂ) r, A)) : ℂ → A :=
  Function.extend Subtype.val f 0

omit [NormedAlgebra ℂ A] in
theorem discExt_apply {r : ℝ} (f : C(closedBall (0 : ℂ) r, A)) {z : ℂ}
    (hz : z ∈ closedBall (0 : ℂ) r) : discExt f z = f ⟨z, hz⟩ :=
  Subtype.val_injective.extend_apply f 0 ⟨z, hz⟩

variable (A) in
/-- **The disc algebra with values in `A`**: continuous on the closed disc, holomorphic inside. -/
noncomputable def discAlgebra (r : ℝ) : Subalgebra ℂ C(closedBall (0 : ℂ) r, A) where
  carrier := {f | DifferentiableOn ℂ (discExt f) (ball 0 r)}
  mul_mem' {f g} hf hg := (hf.mul hg).congr fun z hz => by
    simp only [Pi.mul_apply, discExt_apply _ (ball_subset_closedBall hz), ContinuousMap.mul_apply]
  add_mem' {f g} hf hg := (hf.add hg).congr fun z hz => by
    simp only [Pi.add_apply, discExt_apply _ (ball_subset_closedBall hz), ContinuousMap.add_apply]
  algebraMap_mem' c := (differentiableOn_const (algebraMap ℂ A c)).congr fun z hz =>
    discExt_apply _ (ball_subset_closedBall hz)

theorem isClosed_discAlgebra [CompleteSpace A] (r : ℝ) :
    IsClosed (discAlgebra A r : Set C(closedBall (0 : ℂ) r, A)) := by
  refine IsSeqClosed.isClosed fun u f hu huf => ?_
  have h1 := ContinuousMap.tendsto_iff_tendstoUniformly.1 huf
  have h2 : TendstoUniformlyOn (fun n => discExt (u n)) (discExt f) atTop (ball 0 r) := by
    intro s hs
    filter_upwards [h1 s hs] with n hn z hz
    rw [discExt_apply _ (ball_subset_closedBall hz), discExt_apply _ (ball_subset_closedBall hz)]
    exact hn _
  exact h2.tendstoLocallyUniformlyOn.differentiableOn (Eventually.of_forall hu) isOpen_ball

/-- **Holomorphic dependence of transport on a parameter.** -/
theorem exists_isFundSol_differentiableOn [CompleteSpace A] {B : ℝ → ℂ → A} {r : ℝ}
    (hB : ContinuousOn (fun p : ℝ × ℂ => B p.1 p.2) (Icc 0 1 ×ˢ closedBall 0 r))
    (hd : ∀ t ∈ Icc (0 : ℝ) 1, DifferentiableOn ℂ (B t) (ball 0 r)) :
    ∃ U : ℂ → ℝ → A, (∀ ε ∈ closedBall (0 : ℂ) r, IsFundSol (fun t => B t ε) (U ε)) ∧
      DifferentiableOn ℂ (fun ε => U ε 1) (ball 0 r) := by
  haveI : CompleteSpace (discAlgebra A r) := (isClosed_discAlgebra r).completeSpace_coe
  let p : ℝ → Icc (0 : ℝ) 1 := projIcc 0 1 zero_le_one
  have hc : Continuous fun q : ℝ × closedBall (0 : ℂ) r => B (p q.1) q.2 :=
    hB.comp_continuous (f := fun q : ℝ × closedBall (0 : ℂ) r => ((p q.1 : ℝ), (q.2 : ℂ)))
      ((continuous_subtype_val.comp (continuous_projIcc.comp continuous_fst)).prodMk
        (continuous_subtype_val.comp continuous_snd)) fun q => ⟨(p q.1).2, q.2.2⟩
  let b : C(ℝ, C(closedBall (0 : ℂ) r, A)) := ContinuousMap.curry ⟨_, hc⟩
  have hb : ∀ t, b t ∈ discAlgebra A r := fun t =>
    (hd (p t) (p t).2).congr fun z hz => discExt_apply _ (ball_subset_closedBall hz)
  obtain ⟨U, hU⟩ := exists_isFundSol (X := fun t => (⟨b t, hb t⟩ : discAlgebra A r))
    (b.continuous.subtype_mk hb).continuousOn
  refine ⟨fun ε t => discExt (U t : C(closedBall (0 : ℂ) r, A)) ε, fun ε hε => ⟨?_, fun t ht => ?_⟩,
    (U 1).2⟩
  · show discExt (U 0 : C(closedBall (0 : ℂ) r, A)) ε = 1
    rw [hU.1, discExt_apply _ hε]; rfl
  · let L : discAlgebra A r →L[ℝ] A :=
      ((ContinuousMap.evalCLM ℂ (⟨ε, hε⟩ : closedBall (0 : ℂ) r)).comp
        (discAlgebra A r).toSubmodule.subtypeL).restrictScalars ℝ
    have h := L.hasFDerivAt.comp_hasDerivWithinAt t (hU.2 t ht)
    have hp : (p t : ℝ) = t := by rw [show p t = ⟨t, ht⟩ from projIcc_of_mem _ ht]
    have e : ∀ s, discExt (U s : C(closedBall (0 : ℂ) r, A)) ε = L (U s) := fun s =>
      discExt_apply _ hε
    simp only [e]
    refine h.congr_deriv ?_
    show B (p t) ε * L (U t) = _
    rw [hp]

end KZHolonomy.Cabling
