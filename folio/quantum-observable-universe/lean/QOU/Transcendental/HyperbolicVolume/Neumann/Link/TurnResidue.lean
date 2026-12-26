import QOU.Transcendental.HyperbolicVolume.Neumann.EqOrNeg
import QOU.Transcendental.HyperbolicVolume.Neumann.Link.TurnLimit

/-!
# The residue along the axis

Archimedean step: T3 integral_turnPart
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Set MeasureTheory Filter Topology
open QOU.Core.SlTwoEntries QOU.Core.SlTwoForm QOU.Core.SphereForm
open QOU.Archimedean.HyperbolicManifoldVolume QOU.Core.MobiusDivisionRing

/-- **The residue** for a frame `E` and a unitary map `G` along a curve. -/
noncomputable def pathResidue (ψ : ℝ → ℝ) (E G : ℝ → SL2C) (x : ℝ) : ℂ :=
  -(2 * Real.pi * Complex.I) * (formH (E x) (pathDeriv E x) - formH (G x) (pathDeriv G x)) -
    4 * ((∫ θ in (-Real.pi)..Real.pi, torusForm ψ (G x 0 0) (G x 0 1) (pathDeriv G x 0 0) (pathDeriv G x 0 1) (halfTurn θ) : ℝ) : ℂ)

/-- The derivative along the axis. -/
theorem pathDeriv_axis {β : (Fin 3 → ℝ) → SL2C} {x : ℝ} (h : ∀ i j, DifferentiableAt ℝ (fun q => β q i j) ![x, 0, 0]) (i j : Fin 2) :
    pathDeriv (fun x => β ![x, 0, 0]) x i j = partialDeriv β ![x, 0, 0] 0 i j := by
  have h1 : HasDerivAt (fun x : ℝ => (![x, 0, 0] : Fin 3 → ℝ)) (Pi.single 0 1) x := hasDerivAt_pi.2 fun i => by
    fin_cases i
    exacts [hasDerivAt_id x, hasDerivAt_const x 0, hasDerivAt_const x 0]
  exact ((h i j).hasFDerivAt.comp_hasDerivAt x h1).deriv

/-- **The integral over the angle.** -/
theorem integral_turnPart {ψ : ℝ → ℝ} (hψ : Continuous ψ) (k : SL2C) {b g : (Fin 3 → ℝ) → SL2C} {x : ℝ}
    (hb : ∀ i j, DifferentiableAt ℝ (fun q => b q i j) ![x, 0, 0])
    (hkg : ∀ i j, DifferentiableAt ℝ (fun q => (k * g q) i j) ![x, 0, 0]) (hl : logDeriv (fun q => k * g q) ![x, 0, 0] 0 0 = logDeriv g ![x, 0, 0] 0 0) :
    ∫ θ in Ioo (-Real.pi) Real.pi, -turnPart ψ k b g (halfCircle θ) 0 ![x, 0, 0] =
      pathResidue ψ (fun x => b ![x, 0, 0]) (fun x => k * g ![x, 0, 0]) x := by
  have h1 : ∀ θ, -turnPart ψ k b g (halfCircle θ) 0 ![x, 0, 0] =
      -(Complex.I * (logDeriv b ![x, 0, 0] 0 0 - logDeriv g ![x, 0, 0] 0 0)) - 4 * ((torusForm ψ ((k * g ![x, 0, 0]) 0 0) ((k * g ![x, 0, 0]) 0 1)
        (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 0) (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 1) (halfTurn θ) : ℝ) : ℂ) := fun θ => by
    rw [turnPart, quat_mul_rotation, turnP, turnQ, coe_halfCircle, neg_add, ← sub_eq_add_neg]; rfl
  have hle : -Real.pi ≤ Real.pi := by linarith [Real.pi_pos]
  have hc : Continuous fun θ => torusForm ψ ((k * g ![x, 0, 0]) 0 0) ((k * g ![x, 0, 0]) 0 1)
      (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 0) (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 1) (halfTurn θ) := by
    have h2 := continuous_halfTurn
    simp only [torusForm, tri, tail, pairVec]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.cons_val, Matrix.head_cons, Matrix.tail_cons]
    fun_prop
  have hc' : Continuous fun θ => ((torusForm ψ ((k * g ![x, 0, 0]) 0 0) ((k * g ![x, 0, 0]) 0 1)
      (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 0) (partialDeriv (fun q => k * g q) ![x, 0, 0] 0 0 1) (halfTurn θ) : ℝ) : ℂ) :=
    Complex.continuous_ofReal.comp hc
  simp only [h1]
  rw [← integral_Ioc_eq_integral_Ioo, ← intervalIntegral.integral_of_le hle,
    intervalIntegral.integral_sub (continuous_const.intervalIntegrable _ _)
      ((continuous_const.mul hc').intervalIntegrable _ _), intervalIntegral.integral_const,
    intervalIntegral.integral_const_mul, intervalIntegral.integral_ofReal, pathResidue]
  have e1 : formH (b ![x, 0, 0]) (pathDeriv (fun x => b ![x, 0, 0]) x) = logDeriv b ![x, 0, 0] 0 0 := by
    simp only [formH, pathDeriv_axis hb]; rfl
  have e2 : formH (k * g ![x, 0, 0]) (pathDeriv (fun x => k * g ![x, 0, 0]) x) = logDeriv g ![x, 0, 0] 0 0 := by
    rw [← hl]
    simp only [formH, pathDeriv_axis (β := fun q => k * g q) hkg]; rfl
  rw [e1, e2, pathDeriv_axis (β := fun q => k * g q) hkg, pathDeriv_axis (β := fun q => k * g q) hkg, Complex.real_smul]
  push_cast; ring

theorem formH_neg (g : SL2C) (g' : Fin 2 → Fin 2 → ℂ) : formH (-g) (fun i j => -g' i j) = formH g g' := by
  have hn : ∀ i j, (-g) i j = -(g i j) := fun i j => by simp
  simp only [formH, hn]; ring

theorem pathDeriv_neg (c : ℝ → SL2C) (x : ℝ) : pathDeriv (fun x => -c x) x = fun i j => -pathDeriv c x i j := by
  funext i j
  have hn : (fun x => (-c x) i j) = fun x => -(c x i j) := funext fun x => by simp
  rw [pathDeriv, hn, deriv.fun_neg]; rfl

theorem torusForm_neg {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) (a b a' b' u : ℂ) : torusForm ψ (-a) (-b) (-a') (-b') u = torusForm ψ a b a' b' u := by
  have h : ∀ c : Fin 4 → ℝ, tail (-c) = -tail c := fun c => by funext i; fin_cases i <;> rfl
  simp only [torusForm, neg_mul, mul_neg, pairVec_neg, Complex.neg_re, hodd, h]
  simp only [tri, Pi.neg_apply]; ring

/-- **The residue does not depend on the signs.** -/
theorem pathResidue_congr {ψ : ℝ → ℝ} (hodd : ∀ t, ψ (-t) = -ψ t) {E E' G G' : ℝ → SL2C} {x : ℝ} (hE : ∀ i j, ContinuousAt (fun x => E x i j) x)
    (hE' : ∀ i j, ContinuousAt (fun x => E' x i j) x) (h : ∀ᶠ y in 𝓝 x, SameFrame (E y) (E' y)) (hG : ∀ i j, ContinuousAt (fun x => G x i j) x)
    (hG' : ∀ i j, ContinuousAt (fun x => G' x i j) x) (h' : ∀ᶠ y in 𝓝 x, SameFrame (G y) (G' y)) :
    pathResidue ψ E G x = pathResidue ψ E' G' x := by
  have key : ∀ {c c' : ℝ → SL2C}, (∀ i j, ContinuousAt (fun x => c x i j) x) → (∀ i j, ContinuousAt (fun x => c' x i j) x) →
      (∀ᶠ y in 𝓝 x, SameFrame (c y) (c' y)) → (c x = c' x ∧ pathDeriv c x = pathDeriv c' x) ∨
        (c x = -c' x ∧ pathDeriv c x = fun i j => -pathDeriv c' x i j) := fun {c c'} h1 h2 h3 => by
    have hd : ∀ {d : ℝ → SL2C}, (∀ᶠ y in 𝓝 x, c y = d y) → pathDeriv c x = pathDeriv d x := fun hd => by
      funext i j
      exact Filter.EventuallyEq.deriv_eq (hd.mono fun y hy => congrArg (fun g : SL2C => g i j) hy)
    rcases eventually_eq_or_neg h1 h2 h3 with h4 | h4
    · exact Or.inl ⟨h4.self_of_nhds, hd h4⟩
    · exact Or.inr ⟨h4.self_of_nhds, (hd h4).trans (pathDeriv_neg c' x)⟩
  have hn : ∀ (g : SL2C) i j, (-g) i j = -(g i j) := fun g i j => by simp
  have e1 : formH (E x) (pathDeriv E x) = formH (E' x) (pathDeriv E' x) := by
    rcases key hE hE' h with ⟨h1, h2⟩ | ⟨h1, h2⟩ <;> rw [h1, h2]
    exact formH_neg _ _
  rcases key hG hG' h' with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [pathResidue, pathResidue, e1, h1, h2]
  · rw [pathResidue, pathResidue, e1, h1, h2, formH_neg]
    simp only [hn, torusForm_neg hodd]

end QOU.HyperbolicVolume.Neumann
