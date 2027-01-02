import HeckeTemperleyLieb.BraidGroup
import HeckeTemperleyLieb.TrivialCentralIdempotent

/-!
# The symmetric channel of the Hecke algebra sees only the writhe

Let `e` be the trivial-block idempotent of `H_{n+1}(q)`, so `σᵢ e = q e`. For a braid `β` on
`n + 1` strands with writhe (exponent sum) `w(β)`,

`ρ(β) · e = q^{w(β)} · e`.

Hence every linear functional, in particular every trace, takes the same value on `e ρ(β) e` and
`e ρ(γ) e` whenever `β` and `γ` have the same writhe. Neither the order of the crossings nor the
strands that they join matter in this channel.

The base ring is any commutative ring in which `q` is invertible; the inverse of the Poincaré
polynomial is needed only where `e² = e` is used, and enters as named data.

-- Ref: [geckpfeiffer2000] https://doi.org/10.1093/oso/9780198502500.001.0001 (§8.1, index representation)
-- Ref: [mathas1999] Iwahori–Hecke algebras and Schur algebras of the symmetric group, Lemma 3.2
-/

set_option autoImplicit false

namespace QOU.BraidKnot.SymmetricChannelWrithe

open QOU.MathlibExt.Braid QOU.BraidKnot

section General

variable {K A : Type*} [CommRing K] [Ring A] [Algebra K A] {n : ℕ}

/-- If every generator acts on `e` by the unit `u`, a braid acts by `u` to its writhe. -/
theorem braid_mul_eq_writhe_smul (ρ : BraidGroup n →* Aˣ) (u : Kˣ) (e : A)
    (h : ∀ i : Fin n, (ρ (σ i) : A) * e = (u : K) • e) (β : BraidGroup n) :
    (ρ β : A) * e = ((u ^ (exponentSum n β).toAdd : Kˣ) : K) • e := by
  have hinv : ∀ i : Fin n, ((ρ (σ i))⁻¹ : Aˣ) * e = ((u⁻¹ : Kˣ) : K) • e := fun i => by
    rw [Units.inv_mul_eq_iff_eq_mul, mul_smul_comm, h, smul_smul, Units.inv_mul, one_smul]
  obtain ⟨w, rfl⟩ := QuotientGroup.mk_surjective β
  induction w using FreeGroup.induction_on with
  | one =>
      change ((ρ 1 : Aˣ) : A) * e = ((u ^ (exponentSum n 1).toAdd : Kˣ) : K) • e
      simp
  | of i =>
      change ((ρ (σ i) : Aˣ) : A) * e = ((u ^ (exponentSum n (σ i)).toAdd : Kˣ) : K) • e
      rw [exponentSum_σ, toAdd_ofAdd, zpow_one, h]
  | inv_of i _ =>
      change ((ρ (σ i)⁻¹ : Aˣ) : A) * e = ((u ^ (exponentSum n (σ i)⁻¹).toAdd : Kˣ) : K) • e
      rw [map_inv, map_inv, exponentSum_σ, toAdd_inv, toAdd_ofAdd, zpow_neg, zpow_one, hinv]
  | mul x y hx hy =>
      let X : BraidGroup n := QuotientGroup.mk x
      let Y : BraidGroup n := QuotientGroup.mk y
      change (ρ X : A) * e = ((u ^ (exponentSum n X).toAdd : Kˣ) : K) • e at hx
      change (ρ Y : A) * e = ((u ^ (exponentSum n Y).toAdd : Kˣ) : K) • e at hy
      change ((ρ (X * Y) : Aˣ) : A) * e = ((u ^ (exponentSum n (X * Y)).toAdd : Kˣ) : K) • e
      rw [map_mul, Units.val_mul, mul_assoc, hy, mul_smul_comm, hx, smul_smul, map_mul, toAdd_mul,
        zpow_add, Units.val_mul, mul_comm]

/-- Braids of equal writhe are indistinguishable between two copies of `e`. -/
theorem functional_eq_of_writhe_eq (ρ : BraidGroup n →* Aˣ) (u : Kˣ) (e : A)
    (h : ∀ i : Fin n, (ρ (σ i) : A) * e = (u : K) • e) (t : A →ₗ[K] K) {β γ : BraidGroup n}
    (hw : exponentSum n β = exponentSum n γ) :
    t (e * ρ β * e) = t (e * ρ γ * e) := by
  rw [mul_assoc, mul_assoc, braid_mul_eq_writhe_smul ρ u e h, braid_mul_eq_writhe_smul ρ u e h, hw]

end General

section Hecke

variable (K : Type*) [CommRing K] (q : K) [Invertible q] (n : ℕ)

/-- The braid representation `σᵢ ↦ σᵢ` in `H_{n+1}(q)`, for `q` invertible. -/
def heckeRep : BraidGroup n →* (QOU.Hecke.IwahoriHecke K q n)ˣ :=
  PresentedGroup.toGroup (f := QOU.Hecke.IwahoriHecke.σUnit K q n) (by
    rintro r (⟨i, j, hij, rfl⟩ | ⟨i, hi, rfl⟩)
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
      exact Units.ext (QOU.Hecke.IwahoriHecke.σ_commute K q n j i hij).symm
    · simp only [map_mul, map_inv, FreeGroup.lift_apply_of]
      rw [mul_inv_eq_one]
      exact Units.ext (QOU.Hecke.IwahoriHecke.σ_braid K q n i hi))

theorem heckeRep_σ (i : Fin n) :
    (heckeRep K q n (σ i) : QOU.Hecke.IwahoriHecke K q n) = QOU.Hecke.IwahoriHecke.σ K q n i :=
  congrArg Units.val (PresentedGroup.toGroup.of _)

/-- **`ρ(β) e = q^{w(β)} e`** for the trivial-block idempotent `e`. -/
theorem heckeRep_mul_e (pinv : K) (β : BraidGroup n) :
    (heckeRep K q n β : QOU.Hecke.IwahoriHecke K q n) * TrivialCentralIdempotent.e pinv
      = ((unitOfInvertible q ^ (exponentSum n β).toAdd : Kˣ) : K) •
        TrivialCentralIdempotent.e pinv :=
  braid_mul_eq_writhe_smul _ _ _
    (fun i => by rw [heckeRep_σ, TrivialCentralIdempotent.σ_mul_e]; rfl) β

/-- **Order independence in the symmetric channel.** Every linear functional on `H_{n+1}(q)`
agrees on `e ρ(β) e` and `e ρ(γ) e` when `β` and `γ` have the same writhe. -/
theorem symmetric_channel_order_independent (pinv : K)
    (t : QOU.Hecke.IwahoriHecke K q n →ₗ[K] K) {β γ : BraidGroup n}
    (hw : exponentSum n β = exponentSum n γ) :
    t (TrivialCentralIdempotent.e (q := q) (n := n) pinv * (heckeRep K q n β : QOU.Hecke.IwahoriHecke K q n)
        * TrivialCentralIdempotent.e pinv)
      = t (TrivialCentralIdempotent.e (q := q) (n := n) pinv * (heckeRep K q n γ : QOU.Hecke.IwahoriHecke K q n)
        * TrivialCentralIdempotent.e pinv) :=
  functional_eq_of_writhe_eq _ (unitOfInvertible q) _
    (fun i => by rw [heckeRep_σ, TrivialCentralIdempotent.σ_mul_e]; rfl) t hw

end Hecke

end QOU.BraidKnot.SymmetricChannelWrithe
