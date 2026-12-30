import QOU.Transcendental.HyperbolicVolume.Neumann.Symbol.Straight.LabelSystem
import QOU.Transcendental.HyperbolicVolume.Neumann.Tube.SheetOfLift
import QOU.Transcendental.LiftingDescent.YekutieliGerbeTowerSurface.ComplexLogOfContractible
import Mathlib.Analysis.SpecialFunctions.Complex.LogDeriv

/-!
# A frame and a logarithm on a whole contractible set

Archimedean step: T1 exists_global_log
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **A frame and a logarithm on a contractible open set.** If a linear form does not vanish on the second column of a frame that is smooth up to
sign, the sign can be chosen so that the frame is smooth on the whole set, and the value of the form has a smooth logarithm. -/
theorem exists_global_log {u : (Fin 3 → ℝ) → SL2C} {M : Set (Fin 3 → ℝ)} (hM : IsOpen M) [ContractibleSpace M] (hu : ∀ p ∈ M, ∃ β, IsLift u p β)
    {x : Fin 2 → ℂ} (hx : ∀ p ∈ M, columnForm x u p ≠ 0) :
    ∃ (β : (Fin 3 → ℝ) → SL2C) (l : (Fin 3 → ℝ) → ℂ), IsSheet u M β ∧ ContDiffOn ℝ 2 l M ∧ ∀ p ∈ M, columnForm x β p = Complex.exp (l p) := by
  have hneg : ∀ (β : (Fin 3 → ℝ) → SL2C) (g : SL2C) p, β p = -g → columnForm x β p = -(x 0 * g 0 1 + x 1 * g 1 1) := fun β g p e => by
    simp only [columnForm, e]
    show x 0 * -g 0 1 + x 1 * -g 1 1 = _
    ring
  have hsq : ∀ {β β' : (Fin 3 → ℝ) → SL2C} {p}, SameFrame (β p) (β' p) → columnForm x β p = columnForm x β' p ∨ columnForm x β p = -columnForm x β' p := fun {β β' p} h =>
    h.imp (fun e => by simp only [columnForm, e]) fun e => hneg β _ p e
  -- a local lift and the value of the form on it
  have hloc : ∀ p ∈ M, ∃ β : (Fin 3 → ℝ) → SL2C, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) ∧ (∀ᶠ q in 𝓝 p, SameFrame (u q) (β q)) ∧
      ContDiffAt ℝ 2 (columnForm x β) p := fun p hp => by
    obtain ⟨β, h1, h2⟩ := hu p hp
    exact ⟨β, h1, h2, (contDiffAt_const.mul (h1 0 1)).add (contDiffAt_const.mul (h1 1 1))⟩
  let F : C(M, ℂ) := ⟨fun p => columnForm x u p ^ 2, continuous_iff_continuousAt.2 fun ⟨p, hp⟩ => by
    obtain ⟨β, -, h2, h3⟩ := hloc p hp
    have h4 : ContinuousAt (fun q => columnForm x u q ^ 2) p := (h3.continuousAt.pow 2).congr (h2.mono fun q hq => by
      rcases hsq hq with e | e <;> simp only [Pi.pow_apply, e, neg_sq])
    exact h4.comp (f := Subtype.val) (x := (⟨p, hp⟩ : M)) continuousAt_subtype_val⟩
  obtain ⟨L, hL⟩ := QOU.Transcendental.LiftingDescent.exists_complexLog_of_contractible F fun p => pow_ne_zero 2 (hx p p.2)
  have h1 : ∀ p, ∃ w : ℂ × SL2C, ∀ hp : p ∈ M, w.1 = L ⟨p, hp⟩ / 2 ∧ SameFrame (u p) w.2 ∧ x 0 * w.2 0 1 + x 1 * w.2 1 1 = Complex.exp w.1 := fun p => by
    by_cases hp : p ∈ M
    · have h2 : Complex.exp (L ⟨p, hp⟩ / 2) ^ 2 = columnForm x u p ^ 2 := by
        rw [← Complex.exp_nat_mul]; exact (congrArg Complex.exp (by push_cast; ring)).trans (hL ⟨p, hp⟩)
      rcases sq_eq_sq_iff_eq_or_eq_neg.1 h2 with e | e
      · exact ⟨(L ⟨p, hp⟩ / 2, u p), fun _ => ⟨rfl, Or.inl rfl, e.symm⟩⟩
      · refine ⟨(L ⟨p, hp⟩ / 2, -u p), fun _ => ⟨rfl, Or.inr (neg_neg _).symm, ?_⟩⟩
        show x 0 * -u p 0 1 + x 1 * -u p 1 1 = Complex.exp (L ⟨p, hp⟩ / 2)
        rw [e, columnForm]; ring
    · exact ⟨(0, 1), fun h => absurd h hp⟩
  choose w hw using h1
  have hlc : ∀ p ∈ M, ContinuousAt (fun q => (w q).1) p := fun p hp => by
    have : ContinuousOn (fun q => (w q).1) M := continuousOn_iff_continuous_restrict.2 ((L.continuous.div_const 2).congr fun q => ((hw q q.2).1).symm)
    exact this.continuousAt (hM.mem_nhds hp)
  -- near a point the frame is a local lift up to one sign
  have key : ∀ p ∈ M, ∃ β : (Fin 3 → ℝ) → SL2C, (∀ i j, ContDiffAt ℝ 2 (fun q => β q i j) p) ∧ (∀ᶠ q in 𝓝 p, (w q).2 = β q) ∧ ContDiffAt ℝ 2 (columnForm x β) p := fun p hp => by
    obtain ⟨β, a1, a2, a3⟩ := hloc p hp
    have hE : ∀ᶠ q in 𝓝 p, columnForm x β q = Complex.exp (w q).1 ∨ columnForm x β q = -Complex.exp (w q).1 := by
      filter_upwards [a2, hM.mem_nhds hp] with q h2 h3
      rw [← (hw q h3).2.2]
      exact hsq (β' := fun q => (w q).2) (h2.symm.trans (hw q h3).2.1)
    have hsame : ∀ᶠ q in 𝓝 p, SameFrame ((w q).2) (β q) := by
      filter_upwards [a2, hM.mem_nhds hp] with q h2 h3 using (hw q h3).2.1.symm.trans h2
    have hv : ∀ᶠ q in 𝓝 p, columnForm x (fun q => (w q).2) q = Complex.exp (w q).1 := by
      filter_upwards [hM.mem_nhds hp] with q h3 using (hw q h3).2.2
    have hec : ContinuousAt (fun q => Complex.exp (w q).1) p := (hlc p hp).cexp
    have hsep : ∀ {a b : ℂ}, a ≠ 0 → a = b → a = -b → False := fun ha e e' => ha (by linear_combination (e + e') / 2)
    rcases hE.self_of_nhds with e | e
    · have h5 : ContinuousAt (fun q => columnForm x β q + Complex.exp (w q).1) p := a3.continuousAt.add hec
      have h6 : ∀ᶠ q in 𝓝 p, columnForm x β q + Complex.exp (w q).1 ≠ 0 := h5.eventually_ne (by
        rw [e, ← two_mul]; exact mul_ne_zero two_ne_zero (Complex.exp_ne_zero _))
      refine ⟨β, a1, ?_, a3⟩
      filter_upwards [h6, hsame, hv] with q b1 b2 b3
      refine b2.resolve_right fun h => b1 ?_
      rw [← b3, hneg (fun q => (w q).2) (β q) q h, columnForm]; ring
    · have h5 : ContinuousAt (fun q => columnForm x β q - Complex.exp (w q).1) p := a3.continuousAt.sub hec
      have h6 : ∀ᶠ q in 𝓝 p, columnForm x β q - Complex.exp (w q).1 ≠ 0 := h5.eventually_ne (by
        rw [e, ← neg_add', ← two_mul]; exact neg_ne_zero.2 (mul_ne_zero two_ne_zero (Complex.exp_ne_zero _)))
      have h7 : ∀ i j, ContDiffAt ℝ 2 (fun q => (-β q) i j) p := fun i j => (a1 i j).neg
      refine ⟨fun q => -β q, h7, ?_, (contDiffAt_const.mul (h7 0 1)).add (contDiffAt_const.mul (h7 1 1))⟩
      filter_upwards [h6, hsame, hv] with q b1 b2 b3
      refine b2.resolve_left fun h => b1 ?_
      rw [← b3]; simp only [columnForm, h, sub_self]
  refine ⟨fun q => (w q).2, fun q => (w q).1, ⟨hM, fun i j p hp => ?_, fun p hp => (hw p hp).2.1⟩, fun p hp => ?_, fun p hp => (hw p hp).2.2⟩
  · obtain ⟨β, a1, a2, -⟩ := key p hp
    exact ((a1 i j).congr_of_eventuallyEq (a2.mono fun q hq => by show (w q).2 i j = _; rw [hq])).contDiffWithinAt
  · obtain ⟨β, -, a2, a3⟩ := key p hp
    -- the logarithm is the principal logarithm of the quotient, up to a constant
    have hval : ∀ᶠ q in 𝓝 p, columnForm x β q = Complex.exp (w q).1 := by
      filter_upwards [a2, hM.mem_nhds hp] with q h2 h3
      rw [← (hw q h3).2.2, h2]; rfl
    have h2 : Tendsto (fun q => ((w q).1 - (w p).1).im) (𝓝 p) (𝓝 0) := by
      have := Complex.continuous_im.continuousAt.tendsto.comp ((hlc p hp).sub (continuousAt_const (y := (w p).1)))
      simpa [Function.comp_def] using this
    have h3 : (fun q => (w q).1) =ᶠ[𝓝 p] fun q => (w p).1 + Complex.log (columnForm x β q / columnForm x β p) := by
      filter_upwards [hval, h2.eventually (Ioo_mem_nhds (neg_lt_zero.2 Real.pi_pos) Real.pi_pos)] with q b1 b2
      rw [b1, hval.self_of_nhds, ← Complex.exp_sub, Complex.log_exp b2.1 b2.2.le]; ring
    refine ContDiffAt.contDiffWithinAt (ContDiffAt.congr_of_eventuallyEq ?_ h3)
    have hne : columnForm x β p ≠ 0 := by rw [hval.self_of_nhds]; exact Complex.exp_ne_zero _
    exact contDiffAt_const.add (((Complex.contDiffAt_log (by rw [div_self hne]; exact Complex.one_mem_slitPlane)).restrict_scalars ℝ).comp p (a3.div_const _))

end QOU.HyperbolicVolume.Neumann
