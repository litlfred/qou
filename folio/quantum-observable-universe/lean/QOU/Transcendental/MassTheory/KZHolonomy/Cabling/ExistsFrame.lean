import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsUnitPsiAt
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.ExistsPsiAtEqMul

/-!
# Frames of the KZ transport

If `V` carries the monodromy of a KZ equation to operators `R_i`, then at every base point of the ordered chamber the
transport is `G A₀` with `A₀` independent of the point, and the half-turn `i` acts as `R_i` between `G` and `A₀`. What commutes
with `V` and the residues commutes with `G`.

Archimedean step: T3 `exists_frame`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.MathlibExt.Braid General

/-- **Frames.** If `V` carries the monodromy of the KZ equation to `R`, then at every base point `z` of the ordered chamber
the transport `Φ(z)` is `G A₀` with `A₀` independent of `z`, and `P(s_i) Φ(z ∘ s_i) = G R_i A₀`; `G` commutes with everything
that commutes with `V` and the residues. -/
theorem exists_frame {A : Type*} [NormedRing A] [NormedAlgebra ℂ A] [CompleteSpace A] {k : ℕ}
    {P : Equiv.Perm (Fin (k + 1)) →* A} {Ω : Fin (k + 1) → Fin (k + 1) → A} (hΩ : FourT Ω) (hP : Equivariant P Ω) (κ : ℂ)
    (V : Aˣ) (R : Fin k → A) (hV : ∀ i, (V : A) * genImageOf P hΩ κ i = R i * V) :
    ∃ A₀ : Aˣ, ∀ z : Fin (k + 1) → ℂ, Chamber z → ∃ G : Aˣ,
      (G : A) * A₀ = radialTransport (kzFormOf Ω κ) (kzCenter (k + 1)) z ∧
      (∀ i : Fin k, P (Equiv.swap i.castSucc i.succ) *
        radialTransport (kzFormOf Ω κ) (kzCenter (k + 1)) (z ∘ Equiv.swap i.castSucc i.succ) = G * R i * A₀) ∧
      (z = basePt 1 → G = V⁻¹) ∧
      ∀ Y : A, (∀ a b, Commute Y (Ω a b)) → Commute Y (V : A) → Commute Y (G : A) := by
  have hch : Chamber (basePt (1 : Equiv.Perm (Fin (k + 1)))) := fun a b hab => by
    change (((a : ℕ) : ℂ)).re < (((b : ℕ) : ℂ)).re
    rw [Complex.natCast_re, Complex.natCast_re]
    exact_mod_cast hab
  have h1u := isUnit_psiAt (P := P) hΩ κ hch 1
  refine ⟨V * h1u.unit, fun z hz => ?_⟩
  obtain ⟨T, hT, hTc⟩ := exists_psiAt_eq_mul hΩ hP κ hch hz
  have hθ : ∀ i : Fin k, psiAt P Ω κ (basePt 1) (Equiv.swap i.castSucc i.succ) =
      genImageOf P hΩ κ i * psiAt P Ω κ (basePt 1) 1 := fun i => by
    have := gen_mul_psiOf hΩ κ hP i 1 (by simp)
    rw [mul_one] at this
    exact this.symm
  have hone : ∀ y, psiAt P Ω κ y 1 = radialTransport (kzFormOf Ω κ) (kzCenter (k + 1)) y :=
    fun y => by rw [psiAt, map_one, one_mul]; rfl
  refine ⟨T * V⁻¹, ?_, fun i => ?_, ?_, fun Y h1 h2 => (hTc Y h1).mul_right h2.units_inv_right⟩
  · rw [← hone z, hT 1, Units.val_mul, Units.val_mul, IsUnit.unit_spec, mul_assoc, Units.inv_mul_cancel_left]
  · change psiAt P Ω κ z (Equiv.swap i.castSucc i.succ) = _
    rw [hT, hθ, Units.val_mul, Units.val_mul, IsUnit.unit_spec, mul_assoc (T : A), mul_assoc (T : A),
      mul_assoc _ (R i), ← mul_assoc (R i), ← hV, mul_assoc (V : A), Units.inv_mul_cancel_left]
  · rintro rfl
    have hT1 := hT 1
    have : T = 1 := Units.ext (h1u.mul_right_cancel (by rw [← hT1, Units.val_one, one_mul]))
    rw [this, one_mul]

end KZHolonomy.Cabling
