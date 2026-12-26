import HeckeTemperleyLieb.BraidGroup
import Mathlib.Tactic

/-!
# The crossing-additive energies on the braid group are the multiples of the writhe (bean `qou-078y`)

Audit `docs/audits/2026-12-19-additive-energy-from-framed-trace.md`; preregistration
`computations/probes/additive_energy_from_framed_trace/PREREGISTRATION.md`.

An energy that is additive over crossings, as a property of the braid and not of the word, is a group
homomorphism from the braid group to an additive group (written multiplicatively as `Multiplicative A`).

* `hom_sigma_eq_succ` / `hom_sigma_eq`: every such homomorphism takes one value on all Artin generators,
  because the braid relation `σᵢσᵢ₊₁σᵢ = σᵢ₊₁σᵢσᵢ₊₁` forces `2a + b = a + 2b`.
* `hom_eq_writhe`: it is `β ↦ a · writhe β`. So up to scale the writhe is the only crossing-additive
  energy (Artin: the abelianisation of the braid group is `ℤ`).
* `log_framing_additive`: in the framed trace the framing factor `q^(−2w)` is the part that is additive:
  `q^(−2(w₁+w₂)) = q^(−2w₁) q^(−2w₂)`.
* `two_block_not_geometric`: on two strands, `t_k = A x^k + B y^k` has `t₀t₂ − t₁² = AB(x − y)²`, so with
  both blocks weighted and `x ≠ y` (`x = q`, `y = −q⁻¹`) the sequence is not geometric and its logarithm is
  not additive in `k`.

No measured value enters.
-/

namespace QOU.MathlibExt.Braid.AdditiveEnergy

open QOU.MathlibExt.Braid

variable {A : Type*} [AddCommGroup A]

/-- The braid relation holds in `BraidGroup n`. -/
theorem braid_rel {n : ℕ} (i : Fin n) (h : (i : ℕ) + 1 < n) :
    σ i * σ ⟨(i : ℕ) + 1, h⟩ * σ i = σ ⟨(i : ℕ) + 1, h⟩ * σ i * σ ⟨(i : ℕ) + 1, h⟩ := by
  have hr : (FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i *
      (FreeGroup.of ⟨(i : ℕ) + 1, h⟩ * FreeGroup.of i * FreeGroup.of ⟨(i : ℕ) + 1, h⟩)⁻¹) ∈
      braidRelators n := Or.inr ⟨i, h, rfl⟩
  have h1 := PresentedGroup.one_of_mem hr
  simp only [map_mul, map_inv] at h1
  exact mul_inv_eq_one.mp h1

/-- Adjacent generators have the same image under any homomorphism to an additive group. -/
theorem hom_sigma_eq_succ {n : ℕ} (f : BraidGroup n →* Multiplicative A) (i : Fin n)
    (h : (i : ℕ) + 1 < n) : f (σ i) = f (σ ⟨(i : ℕ) + 1, h⟩) := by
  have e := congrArg f (braid_rel i h)
  simp only [map_mul] at e
  set a := Multiplicative.toAdd (f (σ i))
  set b := Multiplicative.toAdd (f (σ ⟨(i : ℕ) + 1, h⟩))
  have e' : a + b + a = b + a + b := by
    have := congrArg Multiplicative.toAdd e
    simpa [a, b, toAdd_mul] using this
  have : a = b := by
    have : a - b = 0 := by
      have := congrArg (fun t => t - (a + b + b)) e'
      (try simp only at this)
      abel_nf at this ⊢
      exact this
    exact sub_eq_zero.mp this
  exact Multiplicative.toAdd.injective this

/-- All generators have the same image. -/
theorem hom_sigma_eq {n : ℕ} (f : BraidGroup n →* Multiplicative A) (i j : Fin n) :
    f (σ i) = f (σ j) := by
  have key : ∀ m : ℕ, ∀ (hm : m < n), f (σ ⟨m, hm⟩) = f (σ ⟨0, lt_of_le_of_lt (Nat.zero_le m) hm⟩) := by
    intro m
    induction m with
    | zero => intro hm; rfl
    | succ m ih =>
      intro hm
      rw [← ih (Nat.lt_of_succ_lt hm)]
      exact (hom_sigma_eq_succ f ⟨m, Nat.lt_of_succ_lt hm⟩ hm).symm
  have hi := key i.1 i.2
  have hj := key j.1 j.2
  simp only [Fin.eta] at hi hj
  rw [hi, hj]

/-- **Uniqueness.** A crossing-additive energy is `a · writhe`, `a` its value on one crossing. -/
theorem hom_eq_writhe {n : ℕ} (f : BraidGroup n →* Multiplicative A) (i₀ : Fin n) :
    f = (zpowersHom (Multiplicative A) (f (σ i₀))).comp (exponentSum n) := by
  apply PresentedGroup.ext
  intro x
  show f (σ x) = zpowersHom (Multiplicative A) (f (σ i₀)) (exponentSum n (σ x))
  rw [exponentSum_σ, zpowersHom_apply, toAdd_ofAdd, zpow_one]
  exact hom_sigma_eq f x i₀

/-- The framing factor is the additive part of the framed trace: `q^(−2(w₁+w₂)) = q^(−2w₁) q^(−2w₂)`. -/
theorem log_framing_additive {R : Type*} [GroupWithZero R] (q : R) (hq : q ≠ 0) (w₁ w₂ : ℤ) :
    q ^ (-2 * (w₁ + w₂)) = q ^ (-2 * w₁) * q ^ (-2 * w₂) := by
  rw [show -2 * (w₁ + w₂) = -2 * w₁ + -2 * w₂ by ring, zpow_add₀ hq]

/-- Two weighted blocks are never a geometric sequence: `t₀t₂ − t₁² = AB(x − y)²`. -/
theorem two_block_not_geometric {R : Type*} [CommRing R] (A B x y : R) :
    (A + B) * (A * x ^ 2 + B * y ^ 2) - (A * x + B * y) ^ 2 = A * B * (x - y) ^ 2 := by
  ring

end QOU.MathlibExt.Braid.AdditiveEnergy
