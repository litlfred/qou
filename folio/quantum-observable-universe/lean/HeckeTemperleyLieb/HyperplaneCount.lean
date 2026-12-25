import HeckeTemperleyLieb.FreeFlag
import Mathlib.LinearAlgebra.Dual.Lemmas
import Mathlib.FieldTheory.Finiteness
import Mathlib.LinearAlgebra.Projectivization.Cardinality
import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix

/-!
# Hyperplanes of a subspace that contain a given subspace

Over a finite field with `q` elements, the number `θ` of hyperplanes `U` of `W` with
`A ≤ U` satisfies `θ (q − 1) + 1 = q ^ (dim W − dim A)`. This is the case of a field of
`card_rankOneQuot`, which counts the `U` with `W / U ≅ R` over any commutative ring `R` by the
linear maps of `W / A` onto `R`. The formula itself needs a field: over `ℤ/4` there are `16 − 4`
linear maps of `R²` onto `R` and two units, so `θ = 6`, and `6 · 3 + 1 ≠ 16`.
-/

namespace QOU.Springer

open Module Submodule

variable {F V : Type} [Field F] [AddCommGroup V] [Module F V] [FiniteDimensional F V]

/-- Over a field, a free quotient is a difference of dimensions. -/
lemma freeQuot_iff_finrank {A B : Submodule F V} (h : A ≤ B) (m : ℕ) :
    FreeQuot A B m ↔ finrank F A + m = finrank F B := by
  have a := Submodule.finrank_quotient_add_finrank (A.submoduleOf B)
  rw [(submoduleOfEquivOfLe h).finrank_eq] at a
  rw [freeQuot_iff h]
  constructor
  · rintro ⟨e⟩
    have := e.finrank_eq
    rw [finrank_fin_fun] at this
    omega
  · intro h'
    exact ⟨LinearEquiv.ofFinrankEq _ _ (by rw [finrank_fin_fun]; omega)⟩

/-- The hyperplanes of `W` that contain `A`. -/
def Hyper (A W : Submodule F V) : Set (Submodule F V) :=
  {U | A ≤ U ∧ U ≤ W ∧ finrank F U + 1 = finrank F W}

lemma hyper_eq (A W : Submodule F V) : Hyper A W = RankOneQuot A W :=
  Set.ext fun _ => and_congr_right fun _ =>
    ⟨fun h => (freeQuot_iff_finrank h.1 1).2 h.2, fun h => ⟨h.1, (freeQuot_iff_finrank h.1 1).1 h⟩⟩

/-- **The number of hyperplanes of `W` through `A`.** -/
theorem card_hyper [Finite F] (A W : Submodule F V) (hA : A ≤ W) :
    Nat.card (Hyper A W) * (Nat.card F - 1) + 1 = Nat.card F ^ (finrank F W - finrank F A) := by
  have hr := Submodule.finrank_mono hA
  have h := card_rankOneQuot
    ((freeQuot_iff_finrank hA (finrank F W - finrank F A)).2 (by omega))
  rw [Nat.card_units] at h
  rw [hyper_eq, h]
  generalize finrank F W - finrank F A = m
  let D := (Fin m → F) →ₗ[F] F
  haveI : Finite D := Module.finite_of_finite F
  -- a linear form is onto exactly when it is not zero
  have hs : ∀ φ : D, Function.Surjective φ ↔ φ ≠ 0 := fun φ => by
    constructor
    · rintro hφ rfl
      obtain ⟨x, hx⟩ := hφ 1
      exact zero_ne_one hx
    · exact LinearMap.surjective
  have hd : Nat.card {φ : D // φ ≠ 0} + 1 = Nat.card D := by
    have := Set.ncard_diff_singleton_add_one (Set.mem_univ (0 : D)) (Set.toFinite _)
    rw [Set.ncard_univ] at this
    rw [← this, ← Nat.card_coe_set_eq]
    exact congrArg (· + 1) (Nat.card_congr (Equiv.subtypeEquivRight fun φ => by simp))
  rw [Nat.card_congr (Equiv.subtypeEquivRight hs), hd, Module.natCard_eq_pow_finrank (K := F)]
  congr 1
  rw [Module.finrank_linearMap, finrank_fin_fun, finrank_self, mul_one]

omit [FiniteDimensional F V] in
/-- A finite space has finitely many subspaces. -/
theorem finite_submodule [Finite V] : Finite (Submodule F V) :=
  Finite.of_injective (fun U : Submodule F V => (U : Set V)) SetLike.coe_injective

end QOU.Springer
