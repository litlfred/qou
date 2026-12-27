import QOU.Transcendental.MathlibExt.KhesinClosed.Punctures.IsVarZpow

/-!
# The winding number on a disc with finitely many punctures: `exists_angle`

One step towards `isVar_punctured`; see `Punctures.lean`.

Archimedean step: T2 exists_angle
-/

set_option autoImplicit false
open Filter Topology Set Real
open QOU.Transcendental.BraidsAndKnots.ConfigurationSpace

namespace MathlibExt.KhesinClosed

/-- A continuous map of the circle to itself of degree zero has a continuous angle. -/
lemma exists_angle {h : Circle → Circle} (hc : Continuous h)
    (h0 : IsVar (fun s => h (Circle.exp (2 * π * s))) 0 1 0) :
    ∃ φ : Circle → ℝ, Continuous φ ∧ ∀ u, h u = Circle.exp (φ u) := by
  let F : C(ℝ, Circle) := ⟨fun s => h (Circle.exp (2 * π * s)), by fun_prop⟩
  obtain ⟨e, he⟩ := exp_surj (F 0)
  obtain ⟨θ, ⟨-, hθ⟩, -⟩ := isCoveringMap_circleExp.existsUnique_continuousMap_lifts F 0 e he
  have hθ' : ∀ s, Circle.exp (θ s) = h (Circle.exp (2 * π * s)) := fun s => congrFun hθ s
  have hp1 : ∀ s : ℝ, Circle.exp (2 * π * (s + 1)) = Circle.exp (2 * π * s) := fun s => by
    rw [mul_add, mul_one, Circle.exp_add, Circle.exp_two_pi, mul_one]
  have hper : ∀ s, θ (s + 1) = θ s := by
    have h1 : θ 1 - θ 0 = 0 := IsVar.unique (f := fun s => h (Circle.exp (2 * π * s))) zero_le_one
      ⟨θ, θ.continuous.continuousOn, fun u _ => (hθ' u).symm, rfl⟩ h0
    intro s
    have h2 : ∀ {p q : ℝ}, p ≤ q → θ (q + 1) - θ (p + 1) = θ q - θ p := fun {p q} hpq =>
      IsVar.sub_int (θ := fun u => θ (u + 1)) hpq (by fun_prop) θ.continuous.continuousOn
        fun u _ => by rw [hθ', hθ', hp1]
    rcases le_total 0 s with hs | hs
    · have := h2 hs; rw [zero_add] at this; linarith
    · have := h2 hs; rw [zero_add] at this; linarith
  have hper' : Function.Periodic θ 1 := hper
  let φ : Circle → ℝ := fun u => θ (Complex.arg u / (2 * π))
  have hφ : ∀ s : ℝ, φ (Circle.exp (2 * π * s)) = θ s := fun s => by
    have h1 : Circle.exp (Complex.arg (Circle.exp (2 * π * s))) = Circle.exp (2 * π * s) :=
      Circle.exp_arg _
    obtain ⟨m, hm⟩ := Circle.exp_eq_exp.1 h1
    have h2 : Complex.arg (Circle.exp (2 * π * s)) / (2 * π) = s + m * 1 := by
      have := two_pi_pos.ne'
      rw [hm]; field_simp
    change θ _ = _
    rw [h2]
    exact hper'.int_mul m s
  have hq : IsQuotientMap Circle.exp := isCoveringMap_circleExp.isQuotientMap exp_surj
  have hφ2 : ∀ s : ℝ, φ (Circle.exp s) = θ (s / (2 * π)) := fun s => by
    rw [← hφ]; congr 2; field_simp
  refine ⟨φ, hq.continuous_iff.2 ?_, fun u => ?_⟩
  · have : φ ∘ Circle.exp = fun s => θ (s / (2 * π)) := funext hφ2
    rw [this]; fun_prop
  · obtain ⟨s, rfl⟩ := exp_surj u
    rw [hφ2, hθ']
    congr 2; field_simp

end MathlibExt.KhesinClosed
