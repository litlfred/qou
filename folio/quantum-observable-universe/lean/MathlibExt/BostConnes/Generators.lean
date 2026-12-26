/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import MathlibExt.BostConnes.HeckeRing

/-!
# The rational Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)` and its generators

If every positive integer is a unit in the commutative ring `R`, that is, if `R` is a `ℚ`-algebra, the
homomorphism `χ(q) = q` from `ℚ₊` to `Rˣ` (`natChar`) turns the relations of `HeckeR χ` into those of
Bost–Connes, Prop. 18: the `μ n` are isometries, and `μ n · e γ · (μ n)* = n⁻¹ ∑_{n δ = γ} e δ`
(`HeckeR.relations_natChar`, `HeckeR.isometry_natChar`).

`HeckeQ` is the case `R = ℚ`. An element is determined by its value at the base point (`row_injective`).
The generators are, on the point masses of `ℚ/ℤ × ℚ₊`,

* `muH n : (β, α) ↦ (n β, n α)`,
* `eH γ : (β, α) ↦ (β + γ, α)`,
* `(muH n)* : (β, α) ↦ n⁻¹ ∑_{n δ = β} (δ, α / n)`.

The involution is the adjoint for the weight `1/α`, which scales by the modular character of
`P_ℚ⁺`. With the weight `1` the adjoint of `muH n` is `n` times the one above, and Bost and Connes
make `muH n` an isometry by the factor `n^{-1/2}`. The weight does the same without a square root.
-/

set_option autoImplicit false

namespace BostConnes

/-- `χ(q) = q`, for a commutative `ℚ`-algebra `R`. -/
def natChar (R : Type*) [CommRing R] [Algebra ℚ R] : PosQ →* Rˣ :=
  (Units.map (algebraMap ℚ R : ℚ →* R)).comp
    { toFun := fun q => ⟨q.1, q.1⁻¹, mul_inv_cancel₀ q.2.ne', inv_mul_cancel₀ q.2.ne'⟩
      map_one' := Units.ext rfl
      map_mul' := fun _ _ => Units.ext rfl }

namespace HeckeR

variable {R : Type*} [CommRing R] [Algebra ℚ R]

theorem cc_natChar {n : ℕ} (hn : 0 < n) : cc (natChar R) n = algebraMap ℚ R (n : ℚ)⁻¹ := cc_of_pos _ hn

/-- The relations of Prop. 18 over a commutative `ℚ`-algebra. -/
theorem relations_natChar : RingRelations R (HeckeR (natChar R)) QmodZ (fun n => algebraMap ℚ R (n : ℚ)⁻¹)
    (mu (natChar R)) (ee (natChar R)) := relations.congr fun _ hn => cc_natChar hn

theorem isometry_natChar {n : ℕ} (hn : 0 < n) : star (mu (natChar R) n) * mu (natChar R) n = 1 := by
  refine ((relations_natChar (R := R)).isometry n hn).trans ?_
  rw [← map_natCast (algebraMap ℚ R) n, ← map_mul, cast_mul_inv_cast hn, map_one, one_smul]

end HeckeR

/-- The weight `1/α`. -/
abbrev wt : CosetSpace → ℚ := HeckeR.wt (natChar ℚ)

theorem wt_apply (x : CosetSpace) : wt x = (x.2 : ℚ)⁻¹ := rfl

theorem isWeight : IsWeight AffineQ wt fun g => (g.a : ℚ)⁻¹ := HeckeR.isWeight (natChar ℚ)

/-- **The rational Hecke algebra of `(P_ℚ⁺, P_ℤ⁺)`.** -/
abbrev HeckeQ : Type := HeckeR (natChar ℚ)

instance : StarModule ℚ HeckeQ := ⟨HeckeR.star_smul' (natChar ℚ)⟩

/-- The operator of an element of the Hecke algebra. -/
abbrev act (T : HeckeQ) : Module.End ℚ (CosetSpace →₀ ℚ) := HeckeR.act T

theorem act_mul (S T : HeckeQ) (u : CosetSpace →₀ ℚ) : act (S * T) u = act T (act S u) := rfl

/-- The value at the base point, a function on `P_ℚ⁺/P_ℤ⁺`. -/
noncomputable abbrev row : HeckeQ →ₗ[ℚ] (CosetSpace →₀ ℚ) := HeckeR.row

theorem act_translate (T : HeckeQ) (g : AffineQ) (u : CosetSpace →₀ ℚ) :
    act T (translate AffineQ g u) = translate AffineQ g (act T u) := HeckeR.act_translate T g u

theorem row_injective : Function.Injective row := HeckeR.row_injective

/-- `μ n`, with the value `0` at `n = 0`, which the relations do not see. -/
noncomputable abbrev muH : ℕ → HeckeQ := HeckeR.mu (natChar ℚ)

/-- `e γ`. -/
noncomputable abbrev eH : QmodZ → HeckeQ := HeckeR.ee (natChar ℚ)

end BostConnes
