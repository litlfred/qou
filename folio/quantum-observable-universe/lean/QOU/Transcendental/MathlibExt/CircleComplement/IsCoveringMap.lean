import QOU.Transcendental.MathlibExt.CoveringAction.OfMulAction
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.InnerProductSpace.ProdL2

/-!
# The complement of a great circle in S³: `isCoveringMap`

One archimedean statement per module (transcendental per-theorem strangler); the overview is in
`QOU.Transcendental.MathlibExt.CircleComplement`.

Archimedean step: T3 `isCoveringMap`
-/

set_option autoImplicit false

open Real Topology

namespace MathlibExt.CircleComplement

/-- The action of `ℤ` on `ℝ × ℂ` by the translations `(θ, ζ) ↦ (θ + 2 π n, ζ)`. -/
noncomputable abbrev shift : MulAction (Multiplicative ℤ) (ℝ × ℂ) where
  smul n x := (x.1 + (n.toAdd : ℝ) * (2 * π), x.2)
  one_smul x := Prod.ext (by change x.1 + ((0 : ℤ) : ℝ) * (2 * π) = x.1; simp) rfl
  mul_smul m n x := Prod.ext (by
    change x.1 + ((m.toAdd + n.toAdd : ℤ) : ℝ) * (2 * π) = x.1 + (n.toAdd : ℝ) * (2 * π) + (m.toAdd : ℝ) * (2 * π)
    push_cast; ring) rfl

/-- **The covering of `S¹ × ℂ` by `ℝ × ℂ`**, read in a space `X` homeomorphic to `S¹ × ℂ`. -/
theorem isCoveringMap {X : Type*} [TopologicalSpace X] (h : Circle × ℂ ≃ₜ X) :
    letI := shift
    IsCoveringMap (fun x : ℝ × ℂ => h (Circle.exp x.1, x.2)) ∧
      Function.Surjective (fun x : ℝ × ℂ => h (Circle.exp x.1, x.2)) ∧
      ∀ x y : ℝ × ℂ, h (Circle.exp x.1, x.2) = h (Circle.exp y.1, y.2) ↔ ∃ n : Multiplicative ℤ, n • x = y := by
  letI := shift
  have hsm : ∀ (n : Multiplicative ℤ) (x : ℝ × ℂ), n • x = (x.1 + (n.toAdd : ℝ) * (2 * π), x.2) := fun _ _ => rfl
  haveI : ContinuousConstSMul (Multiplicative ℤ) (ℝ × ℂ) := ⟨fun n => by simp only [hsm]; fun_prop⟩
  have hs : Function.Surjective Circle.exp := fun z => ⟨_, Circle.exp_arg z⟩
  have hq : IsQuotientMap (Prod.map Circle.exp (id : ℂ → ℂ)) :=
    (isLocalHomeomorph_circleExp.isOpenMap.prodMap IsOpenMap.id).isQuotientMap (by fun_prop)
      (hs.prodMap Function.surjective_id)
  have orb : ∀ x y : ℝ × ℂ, h (Circle.exp x.1, x.2) = h (Circle.exp y.1, y.2) ↔ ∃ n : Multiplicative ℤ, n • x = y := by
    intro x y
    rw [h.injective.eq_iff, Prod.mk.injEq, Circle.exp_eq_exp]
    constructor
    · rintro ⟨⟨m, hm⟩, h2⟩
      refine ⟨Multiplicative.ofAdd (-m), ?_⟩
      rw [hsm]
      refine Prod.ext ?_ h2
      change x.1 + ((-m : ℤ) : ℝ) * (2 * π) = y.1
      rw [hm]; push_cast; ring
    · rintro ⟨n, rfl⟩
      rw [hsm]
      refine ⟨⟨-n.toAdd, ?_⟩, rfl⟩
      push_cast; ring
  refine ⟨?_, h.surjective.comp (hs.prodMap Function.surjective_id), orb⟩
  refine IsCoveringMap.of_mulAction (G := Multiplicative ℤ) (h.isQuotientMap.comp hq) orb fun x =>
    ⟨{y | |y.1 - x.1| < 1}, isOpen_lt (by fun_prop) continuous_const, by simp, fun n hn y hy hy' => ?_⟩
  rw [hsm] at hy'
  have h1 : (1 : ℝ) ≤ |(n.toAdd : ℝ)| := by
    have h2 : n.toAdd ≠ 0 := fun h0 => hn (Multiplicative.toAdd.injective h0)
    exact_mod_cast Int.one_le_abs h2
  have h3 : |(n.toAdd : ℝ) * (2 * π)| < 2 := by
    have e : (n.toAdd : ℝ) * (2 * π) = (y.1 + (n.toAdd : ℝ) * (2 * π) - x.1) - (y.1 - x.1) := by ring
    rw [e]
    have hy1 : |y.1 - x.1| < 1 := hy
    have hy2 : |y.1 + (n.toAdd : ℝ) * (2 * π) - x.1| < 1 := hy'
    linarith [abs_sub (y.1 + (n.toAdd : ℝ) * (2 * π) - x.1) (y.1 - x.1)]
  rw [abs_mul, abs_of_pos (by positivity : (0 : ℝ) < 2 * π)] at h3
  nlinarith [Real.two_le_pi]

end MathlibExt.CircleComplement
