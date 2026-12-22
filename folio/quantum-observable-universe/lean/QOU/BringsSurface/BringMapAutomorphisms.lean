import QOU.BringsSurface.BringMapChain
import QOU.BringsSurface.BringReflectionParity

/-!
# The automorphism group of the Bring map is `S₅ × ⟨c⟩`

Bean `qou-aguv`, for `prop:bring-reflection-parity` and `thm:descartes`. The Bring map has darts
`S₅`, vertex rotation `σ(x) = x S` and edge involution `α(x) = x A` (`BringMapChain.lean`).

* `commutes_eq_mulLeft`: a permutation of the darts commuting with `σ` and `α` (an
  orientation-preserving map automorphism) is a left multiplication `x ↦ g x`, with `g = f 1`.
  Since `S` and `A` generate `S₅` (`closure_S_A`), `f(x) = f(1·x) = f(1)·x`.
* `reverses_eq_mulLeft_mul_T`: a permutation with `f σ = σ⁻¹ f` and `f α = α f` (an
  orientation-reversing automorphism) is `x ↦ g x T`, with `T = (2 4)`.
* `map_automorphisms`: together with the converses, the orientation-preserving automorphisms of
  the map are exactly the `120` left multiplications, and every automorphism of either kind is
  `x ↦ g x` or `x ↦ g x T`: the map automorphism group is `S₅ × ⟨c⟩`, of order `240`.

That these are all the conformal and anticonformal automorphisms of Bring's *curve* (the map
determines the complex structure, and every conformal automorphism of the curve preserves the map)
is the cited identification of `riera-rodriguez-1992`; it is not formalised here.
-/

namespace QOU.BringsSurface.BringMapAutomorphisms

open Equiv QOU.BringRegularMap QOU.BringsSurface.BringMapChain QOU.Brings.ReflectionParity

/-- **Orientation-preserving map automorphisms are left multiplications.** -/
theorem commutes_eq_mulLeft (f : Perm Dart) (hσ : f * σ = σ * f) (hα : f * α = α * f) (x : Dart) :
    f x = f 1 * x := by
  have hS : ∀ z, f (z * S) = f z * S := fun z => by
    simpa [σ] using congrArg (· z) hσ
  have hA : ∀ z, f (z * A) = f z * A := fun z => by
    simpa [α] using congrArg (· z) hα
  have hx : x ∈ Subgroup.closure ({S, A} : Set Dart) := by rw [closure_S_A]; trivial
  have key : ∀ z, f (z * x) = f z * x := by
    induction hx using Subgroup.closure_induction with
    | mem y hy =>
      rcases hy with rfl | rfl
      · exact hS
      · exact hA
    | one => simp
    | mul y w _ _ hy hw => intro z; rw [← mul_assoc, hw, hy, mul_assoc]
    | inv y _ hy =>
      intro z
      have := hy (z * y⁻¹)
      rw [inv_mul_cancel_right] at this
      rw [this, mul_inv_cancel_right]
  simpa using key 1

/-- Left multiplications are orientation-preserving map automorphisms. -/
theorem mulLeft_commutes (g : Dart) :
    Equiv.mulLeft g * σ = σ * Equiv.mulLeft g ∧ Equiv.mulLeft g * α = α * Equiv.mulLeft g := by
  constructor <;> refine Equiv.ext fun x => ?_ <;> simp [σ, α, mul_assoc]

/-- The reflection `c(x) = x T` reverses `σ` and fixes `α`. -/
theorem reflection_reverses :
    Equiv.mulRight T * σ = σ⁻¹ * Equiv.mulRight T ∧
      Equiv.mulRight T * α = α * Equiv.mulRight T := by
  have h1 : S * T = T * S⁻¹ := by decide
  have h2 : A * T = T * A := by decide
  constructor
  · refine Equiv.ext fun x => ?_
    change x * S * T = (Equiv.mulRight S).symm (x * T)
    rw [Equiv.mulRight_symm, coe_mulRight, mul_assoc, h1]
    exact (mul_assoc _ _ _).symm
  · refine Equiv.ext fun x => ?_
    change x * A * T = x * T * A
    rw [mul_assoc, h2, mul_assoc]

/-- **Orientation-reversing map automorphisms are `x ↦ g x T`.** -/
theorem reverses_eq_mulLeft_mul_T (f : Perm Dart) (hσ : f * σ = σ⁻¹ * f) (hα : f * α = α * f)
    (x : Dart) : f x = f T * (x * T) := by
  set g := f * Equiv.mulRight T with hg
  have hT := reflection_reverses
  have gσ : g * σ = σ * g := by
    have hσ' : σ * f = f * σ⁻¹ := by
      calc σ * f = σ * f * σ * σ⁻¹ := by group
        _ = σ * (f * σ) * σ⁻¹ := by group
        _ = σ * (σ⁻¹ * f) * σ⁻¹ := by rw [hσ]
        _ = f * σ⁻¹ := by group
    calc g * σ = f * (Equiv.mulRight T * σ) := by rw [hg, mul_assoc]
      _ = f * (σ⁻¹ * Equiv.mulRight T) := by rw [hT.1]
      _ = (σ * f) * Equiv.mulRight T := by rw [hσ', mul_assoc]
      _ = σ * g := by rw [hg, mul_assoc]
  have gα : g * α = α * g := by
    calc g * α = f * (Equiv.mulRight T * α) := by rw [hg, mul_assoc]
      _ = f * (α * Equiv.mulRight T) := by rw [hT.2]
      _ = (α * f) * Equiv.mulRight T := by rw [← mul_assoc, hα]
      _ = α * g := by rw [hg, mul_assoc]
  have h := commutes_eq_mulLeft g gσ gα (x * T)
  have hTT : x * T * T = x := by rw [mul_assoc, T_involutive, mul_one]
  simp only [hg, Perm.coe_mul, Function.comp_apply, coe_mulRight, hTT, one_mul] at h
  exact h

/-- **The automorphism group of the Bring map.** The orientation-preserving automorphisms are
exactly the left multiplications by `S₅`; every orientation-reversing automorphism is
`x ↦ g x T`; and `x ↦ x T` is one. So the map automorphism group is `S₅ × ⟨c⟩` (the two
actions commute: `(g x) T = g (x T)`), of order `240`. -/
theorem map_automorphisms :
    (∀ f : Perm Dart, (f * σ = σ * f ∧ f * α = α * f) ↔ ∃ g : Dart, f = Equiv.mulLeft g)
    ∧ (∀ f : Perm Dart, f * σ = σ⁻¹ * f → f * α = α * f →
        ∃ g : Dart, ∀ x, f x = g * x * T)
    ∧ (Equiv.mulRight T * σ = σ⁻¹ * Equiv.mulRight T ∧
        Equiv.mulRight T * α = α * Equiv.mulRight T)
    ∧ Fintype.card Dart * 2 = 240 := by
  refine ⟨fun f => ⟨fun ⟨h1, h2⟩ => ⟨f 1, ?_⟩, ?_⟩, fun f h1 h2 => ⟨f T, fun x => ?_⟩,
    reflection_reverses, ?_⟩
  · refine Equiv.ext fun x => ?_; simp [commutes_eq_mulLeft f h1 h2 x]
  · rintro ⟨g, rfl⟩; exact mulLeft_commutes g
  · rw [reverses_eq_mulLeft_mul_T f h1 h2 x, mul_assoc]
  · rw [Fintype.card_perm, Fintype.card_fin]; rfl

end QOU.BringsSurface.BringMapAutomorphisms
