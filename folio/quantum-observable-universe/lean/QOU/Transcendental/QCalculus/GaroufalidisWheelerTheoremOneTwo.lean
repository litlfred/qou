/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerTheoremOneTwo.PullUnitsMul

set_option autoImplicit false

/-!
# Garoufalidis–Wheeler, Theorem 1.2, parts (b) and (c)

Part (a) is `QCalculus/GaroufalidisWheelerModularCocycle.lean`. Here the values are invertible `r × r` matrices over the ring
`Mero offReal` of meromorphic functions of `(z, τ) ∈ ℂ × (ℂ ∖ ℝ)`, and `SL(2, ℤ)` acts by `γ(z, τ) = (z/(cτ+d), (aτ+b)/(cτ+d))`.

*Proof of (b).* It holds for any group with an action of `SL(2, ℤ)` (`MathlibExt/TwistedCocycle.lean`).

*Proof of (c).* Every `γ` is `Sⁱ m Sʲ` with `m` a product of `T` and `T S T`, which has nonnegative entries. By induction on the word,
`Ω_m` extends to all `τ` that are not real with `cτ + d ≤ 0`: `Ω_{TST·m}(z, τ) = Ω_S(T m(z, τ)) Ω_m(z, τ)`, and where
`(a + c)τ + (b + d) > 0` also `cτ + d > 0`. The same step gives `m S`, `S m` and `S m S`, so every `γ` with `c > 0`. For `c < 0` use
`Ω_γ = (Ω_{γ⁻¹} ∘ γ)⁻¹`. The source uses negative continued fractions; the words in `T` and `T S T` replace them. ∎

-- Ref: [garoufalidis-wheeler-modular] Theorem 1.2.

Archimedean step: T3 `gw_theorem_1_2_bc`
-/

open MatrixGroups Module.End

namespace MeroRing

local notation "S" => (ModularGroup.S : SL(2, ℤ))

local notation "T" => (ModularGroup.T : SL(2, ℤ))

variable {r : ℕ}

/-- `SL(2, ℤ)` acts on the invertible matrices of meromorphic functions, by `γ • F = F ∘ γ⁻¹`. -/
@[reducible] noncomputable def pullAction (r : ℕ) : MulDistribMulAction SL(2, ℤ) (MatMero r offReal)ˣ where
  smul g a := pullUnits g⁻¹ a
  one_smul a := by change pullUnits 1⁻¹ a = a; rw [inv_one, pullUnits_one]
  mul_smul g h a := by change pullUnits (g * h)⁻¹ a = pullUnits g⁻¹ (pullUnits h⁻¹ a); rw [mul_inv_rev, pullUnits_mul]
  smul_mul g a b := map_mul (pullUnits g⁻¹) a b
  smul_one g := map_one (pullUnits g⁻¹)

/-- **Garoufalidis–Wheeler, Theorem 1.2, (b) and (c), for meromorphic functions.** The values are invertible `r × r` matrices of
meromorphic functions on `ℂ × (ℂ ∖ ℝ)`.

* If `Ω` is a cocycle of `SL(2, ℤ)` with `Ω_T = 1`, then `Ω_S` satisfies the four-term equation (8a) and the three-term equation (8b).
* For every solution `F` of (8a) and (8b) there is exactly one cocycle with `Ω_T = 1` and `Ω_S = F`.
* If `Ω` is a cocycle with `Ω_T = 1` and `Ω_S` extends to a meromorphic function on `ℂ × (ℂ ∖ (-∞, 0])`, then every `Ω_γ` extends to a
  meromorphic function on `ℂ × C_γ`, in one way.

That the values are invertible is no restriction: (5) and `Ω_T = 1` give `Ω_1 = 1`, and (8a) makes `F` invertible.

Cited result: modularqholonomicmodules#theorem:1.2 -/
theorem gw_theorem_1_2_bc :
    (∀ Ω : SL(2, ℤ) → (MatMero r offReal)ˣ, IsMeroCocycle Ω → Ω T = 1 →
      pullUnits (S ^ 3) (Ω S) * pullUnits (S ^ 2) (Ω S) * pullUnits S (Ω S) * Ω S = 1 ∧ Ω S = pullUnits (T * S * T) (Ω S) * pullUnits T (Ω S)) ∧
    (∀ F : (MatMero r offReal)ˣ, pullUnits (S ^ 3) F * pullUnits (S ^ 2) F * pullUnits S F * F = 1 → F = pullUnits (T * S * T) F * pullUnits T F →
      ∃! Ω : SL(2, ℤ) → (MatMero r offReal)ˣ, IsMeroCocycle Ω ∧ Ω T = 1 ∧ Ω S = F) ∧
    ∀ Ω : SL(2, ℤ) → (MatMero r offReal)ˣ, IsMeroCocycle Ω → Ω T = 1 → ExtTo (cutDom S) (offReal_subset_cut S) (Ω S).1 →
      ∀ γ, ∃! G : MatMero r (cutDom γ), mapEnd (meroRes (offReal_subset_cut γ)) G = (Ω γ).1 := by
  letI := pullAction r
  have e : ∀ (g : SL(2, ℤ)) (a : (MatMero r offReal)ˣ), g⁻¹ • a = pullUnits g a := fun g a => congrArg (fun k => pullUnits k a) (inv_inv g)
  have h1 : ∀ Ω : SL(2, ℤ) → (MatMero r offReal)ˣ, TwistedCocycle.IsCocycle Ω ↔ IsMeroCocycle Ω := fun Ω =>
    forall₂_congr fun g h => by rw [e, Units.ext_iff]; rfl
  have key := TwistedCocycle.cocycle_equations (A := (MatMero r offReal)ˣ)
  simp only [TwistedCocycle.FourTerm, TwistedCocycle.ThreeTerm, e, h1] at key
  exact ⟨key.1, key.2, fun Ω h hT hS γ => extends_of_S h hT hS γ⟩

end MeroRing
