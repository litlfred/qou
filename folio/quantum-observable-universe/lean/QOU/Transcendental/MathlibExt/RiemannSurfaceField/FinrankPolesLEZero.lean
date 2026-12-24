/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.MathlibExt.RiemannSurfaceField.BiholoEquiv
import MathlibExt.EquivariantBijection
import QOU.MathlibExt.RiemannHurwitz.BringRulings

set_option autoImplicit false

/-!
# Divisors on a compact Riemann surface: `finrank_polesLE_zero`

Archimedean step: T3 `finrank_polesLE_zero`
-/

open Filter Topology RiemannRoch

open scoped Manifold ContDiff

namespace RiemannSurfaceField

section divisors

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X] [T1Space X] [ConnectedSpace X]

/-- `p` is a Weierstrass point of a surface of genus `g`: some nonconstant meromorphic function has its only pole at `p`, of order at
most `g`. -/
def IsWeierstrass (g : ℕ) (p : X) : Prop :=
  ∃ f : MeroFun X, f ∉ Set.range (algebraMap ℂ (MeroFun X)) ∧ -(g : ℤ) ≤ MeroFun.ordAt p f ∧ ∀ q, q ≠ p → 0 ≤ MeroFun.ordAt q f

/-- `D` is the divisor of a meromorphic function. -/
def IsPrincipal (D : X →₀ ℤ) : Prop := ∃ f : MeroFun X, f ≠ 0 ∧ ∀ p, MeroFun.ordAt p f = D p

/-- `D` is the divisor of poles of `f`. -/
def IsPolar (f : MeroFun X) (D : X →₀ ℤ) : Prop := ∀ p, D p = -min 0 (MeroFun.ordAt p f)

variable [CompactSpace X] [IsManifold 𝓘(ℂ) 1 X]

/-- The meromorphic functions `f` with `div f + D ≥ 0`. -/
def polesLE (D : X →₀ ℤ) : Submodule ℂ (MeroFun X) where
  carrier := {f | ∀ p, f = 0 ∨ -D p ≤ MeroFun.ordAt p f}
  zero_mem' := fun _ => .inl rfl
  add_mem' {a b} ha hb p := by
    by_cases a0 : a = 0
    · rw [a0, zero_add]; exact hb p
    by_cases b0 : b = 0
    · rw [b0, add_zero]; exact ha p
    by_cases ab : a + b = 0
    · exact .inl ab
    exact .inr ((le_min ((ha p).resolve_left a0) ((hb p).resolve_left b0)).trans (isCurveOn.add p a b a0 b0 ab))
  smul_mem' c f hf p := by
    by_cases c0 : c = 0
    · exact .inl (by rw [c0, zero_smul])
    by_cases f0 : f = 0
    · exact .inl (by rw [f0, smul_zero])
    exact .inr (by rw [isCurveOn.smul p c0 f0]; exact (hf p).resolve_left f0)

/-- `W` is a canonical divisor of a surface of genus `g`: `dim L(D) - dim L(W - D) = deg D + 1 - g` for every divisor `D`. -/
def IsCanonical (g : ℕ) (W : X →₀ ℤ) : Prop :=
  ∀ D : X →₀ ℤ, (Module.finrank ℂ (polesLE D) : ℤ) - Module.finrank ℂ (polesLE (W - D)) = (D.sum fun _ n => n) + 1 - g

/-- The functions without poles are the constants, a space of dimension 1. -/
theorem finrank_polesLE_zero : Module.finrank ℂ (polesLE (0 : X →₀ ℤ)) = 1 := by
  have h1 : (1 : MeroFun X) ∈ polesLE (0 : X →₀ ℤ) := fun p => .inr (by
    have h := isCurveOn.const p (1 : ℂ) one_ne_zero
    rw [map_one] at h
    rw [h]; simp)
  refine finrank_eq_one_iff'.2 ⟨⟨1, h1⟩, fun e => one_ne_zero (congrArg Subtype.val e), fun ⟨f, hf⟩ => ?_⟩
  by_cases f0 : f = 0
  · exact ⟨0, Subtype.ext (by rw [zero_smul]; exact f0.symm)⟩
  obtain ⟨c, hc⟩ := isCurveOn.regular f f0 fun p => by simpa using (hf p).resolve_left f0
  exact ⟨c, Subtype.ext ((Algebra.algebraMap_eq_smul_one c).symm.trans hc)⟩

end divisors

end RiemannSurfaceField
