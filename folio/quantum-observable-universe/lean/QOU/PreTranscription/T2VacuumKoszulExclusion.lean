import Mathlib.Algebra.FreeAlgebra
import Mathlib.Algebra.RingQuot
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases

/-!
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.

# Exclusion on the two weights of `V` from the axioms (N20, the `V` half)

Axiom 3(b) of a quantum observable universe makes the vacuum algebra `R⟨V⟩/(τ η)` a quadratic
algebra on the rank-two fibre `V` with one relation, the transcribed coform
`η = Σ cᵢⱼ eᵢ ⊗ eⱼ`. Axiom 5 makes the volume `ε : Λ²V ≅ 𝟙` invariant under every monoidal
gauge automorphism; on the fibre that includes the weight torus `e₀ ↦ a e₀`, `e₁ ↦ a⁻¹ e₁`,
under which the coform (the dual of `ε`) is invariant.

* `coform_diag_eq_zero`: torus invariance at one unit `a` with `a² − 1` a non-zero-divisor
  (for instance `a = q` with `q² − 1` regular) kills the diagonal coefficients:
  `c₀₀ = c₁₁ = 0`. So `η` has weight zero.
* `koszulDual`: the quadratic dual `R⟨ψ₀, ψ₁⟩ / (η^⊥)`, the quotient of the free algebra by
  every quadratic form `Σ dᵢⱼ ψᵢψⱼ` that pairs to zero with `η`.
* `psi_sq_eq_zero`: in the dual, `ψᵢ² = 0` for both weights. This is exclusion on the two
  levels of `V` (the factor `1 + x w` of `Λ(ψ)` per weight), from axioms 3(b) and 5 alone.

What N20 still chooses is exclusion on the infinitely many levels of a slot, which are not the
weights of `V`. Ring-first over `[CommRing R]`; no `Matrix`, no field.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T2VacuumKoszulExclusion

variable {R : Type*} [CommRing R]

/-- Weight of basis vector `i` under the torus element `a`: `a` on `e₀`, `b` on `e₁`. -/
def wt (a b : R) (i : Fin 2) : R := if i = 0 then a else b

/-- Torus invariance of a coform `c` (coefficients `cᵢⱼ` of `eᵢ ⊗ eⱼ`) under `diag(a, b)`. -/
def TorusInvariant (a b : R) (c : Fin 2 → Fin 2 → R) : Prop :=
  ∀ i j, wt a b i * wt a b j * c i j = c i j

/-- **The coform has weight zero.** Invariance under `diag(a, a⁻¹)` with `a² − 1` regular forces
`c₀₀ = c₁₁ = 0`. -/
theorem coform_diag_eq_zero {a ai : R} (hai : a * ai = 1)
    (hreg : ∀ y : R, (a ^ 2 - 1) * y = 0 → y = 0) {c : Fin 2 → Fin 2 → R}
    (h : TorusInvariant a ai c) : c 0 0 = 0 ∧ c 1 1 = 0 := by
  constructor
  · apply hreg
    have := h 0 0
    simp only [wt, ↓reduceIte] at this
    linear_combination this
  · have h11 := h 1 1
    simp only [wt, show (1 : Fin 2) ≠ 0 by decide, if_false] at h11
    -- ai² c = c, multiply by a²: c = a² c
    apply hreg
    have : a ^ 2 * (ai * ai * c 1 1) = a ^ 2 * c 1 1 := by rw [h11]
    linear_combination (-1 : R) * this + (c 1 1 * (a * ai + 1)) * hai

/-- Generators of the dual ideal: every quadratic form `Σ dᵢⱼ ψᵢψⱼ` orthogonal to `η`. -/
inductive DualRel (c : Fin 2 → Fin 2 → R) :
    FreeAlgebra R (Fin 2) → FreeAlgebra R (Fin 2) → Prop
  | mk (d : Fin 2 → Fin 2 → R) (hd : ∑ i, ∑ j, d i j * c i j = 0) :
      DualRel c (∑ i, ∑ j, d i j • (FreeAlgebra.ι R i * FreeAlgebra.ι R j)) 0

/-- The Koszul (quadratic) dual of the vacuum algebra. -/
abbrev koszulDual (c : Fin 2 → Fin 2 → R) := RingQuot (DualRel c)

/-- The generator `ψᵢ` of the dual. -/
def psi (c : Fin 2 → Fin 2 → R) (i : Fin 2) : koszulDual c :=
  RingQuot.mkAlgHom R (DualRel c) (FreeAlgebra.ι R i)

/-- **Exclusion on a weight**: if `cᵢᵢ = 0` then `ψᵢ² = 0` in the dual. -/
theorem psi_sq_eq_zero_of_diag {c : Fin 2 → Fin 2 → R} (i : Fin 2) (hc : c i i = 0) :
    psi c i * psi c i = 0 := by
  let d : Fin 2 → Fin 2 → R := fun k l => if k = i ∧ l = i then 1 else 0
  have hd : ∑ k, ∑ l, d k l * c k l = 0 := by
    simp [d, ite_and, Finset.sum_ite_eq', hc]
  have hrel := RingQuot.mkAlgHom_rel R (DualRel.mk d hd)
  have hsum : (∑ k, ∑ l, d k l • (FreeAlgebra.ι R k * FreeAlgebra.ι R l) :
      FreeAlgebra R (Fin 2)) = FreeAlgebra.ι R i * FreeAlgebra.ι R i := by
    simp [d, ite_and, Finset.sum_ite_eq']
  rw [hsum, map_zero, map_mul] at hrel
  exact hrel

/-- **Axioms 3(b) + 5 ⇒ exclusion on both weights of `V`.** -/
theorem psi_sq_eq_zero {a ai : R} (hai : a * ai = 1)
    (hreg : ∀ y : R, (a ^ 2 - 1) * y = 0 → y = 0) {c : Fin 2 → Fin 2 → R}
    (h : TorusInvariant a ai c) (i : Fin 2) : psi c i * psi c i = 0 := by
  obtain ⟨h0, h1⟩ := coform_diag_eq_zero hai hreg h
  fin_cases i
  · exact psi_sq_eq_zero_of_diag 0 h0
  · exact psi_sq_eq_zero_of_diag 1 h1

/-- Non-vacuity: the quantum-plane coform `e₀⊗e₁ − a e₁⊗e₀` is torus invariant. -/
theorem quantumPlane_invariant {a ai : R} (hai : a * ai = 1) :
    TorusInvariant a ai (fun i j => if i = 0 ∧ j = 1 then 1 else if i = 1 ∧ j = 0 then -a else 0) := by
  intro i j
  fin_cases i <;> fin_cases j <;> simp [wt] <;>
    first | linear_combination hai | linear_combination a * hai

end QOU.PreTranscription.T2VacuumKoszulExclusion
