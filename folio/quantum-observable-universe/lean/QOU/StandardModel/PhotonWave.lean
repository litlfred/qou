/-
  Observed photon and unobserved wave.

  The observed photon is `γ = QOU.Photon.photon σ₀ σ₁ c` in an algebra `A` over the
  ground ring (for qou, `A = H₃(R, q)`). A *wave over `γ`* is a formal power series
  `Γ ∈ A⟦X⟧` in a new variable `X`, with the Hecke parameter constant in `X`, whose
  order-0 coefficient is `γ`. Observation is `constantCoeff : A⟦X⟧ →+* A`.
  (`H₃(R⟦X⟧, q) ≅ H₃(R, q)⟦X⟧` because `H₃(R, q)` is free of finite rank over `R`.)

  Proved here, for any ring `A` (no commutativity, no order, no numerics):
  * `isWave_iff`: the waves over `γ` are `C γ + X * Δ`, a coset of `X · A⟦X⟧`.
  * `isWave_C`: every photon has a wave (the constant one).
  * `IsWave.mul`: observation is multiplicative.
  * `IsWave.coeff_one_mul`: the first shell of a product is `γ Γ'₁ + Γ₁ γ'`.
  * `isWave_photon`: the constant wave over the library photon.

  What "q-spherical" means for the higher shells is left open (owner, 2026-11-29);
  nothing here constrains `Γₖ` for `k ≥ 1`.

  -- Ref: [leitner2026] brings-surface, def:photon
-/
import QOU.StandardModel.Photon
import Mathlib.RingTheory.PowerSeries.Basic

namespace QOU.PhotonWave

open PowerSeries

variable {A : Type*} [Ring A]

/-- `Γ` is a wave over the observed element `γ`: its order-0 coefficient is `γ`. -/
def IsWave (γ : A) (Γ : PowerSeries A) : Prop := constantCoeff Γ = γ

/-- The `k`-th shell of a wave. -/
noncomputable def shell (Γ : PowerSeries A) (k : ℕ) : A := coeff k Γ

theorem shell_zero (γ : A) {Γ : PowerSeries A} (h : IsWave γ Γ) : shell Γ 0 = γ := by
  simpa [shell, IsWave] using h

/-- Every element has a wave over it: the constant series. -/
theorem isWave_C (γ : A) : IsWave γ (C γ) := by
  simp [IsWave]

/-- **Observation is multiplicative.** -/
theorem IsWave.mul {γ γ' : A} {Γ Γ' : PowerSeries A} (h : IsWave γ Γ) (h' : IsWave γ' Γ') :
    IsWave (γ * γ') (Γ * Γ') := by
  simp only [IsWave] at *
  rw [map_mul, h, h']

/-- The waves over `γ` are exactly `C γ + X * Δ`. -/
theorem isWave_iff (γ : A) (Γ : PowerSeries A) :
    IsWave γ Γ ↔ ∃ Δ : PowerSeries A, Γ = C γ + X * Δ := by
  constructor
  · intro h
    refine ⟨mk fun n => coeff (n + 1) Γ, ?_⟩
    ext n
    rcases n with _ | n
    · simpa [IsWave] using h
    · simp [coeff_succ_X_mul]
  · rintro ⟨Δ, rfl⟩
    simp [IsWave]

/-- **The first shell of a product** of waves is `γ Γ'₁ + Γ₁ γ'`. -/
theorem IsWave.coeff_one_mul {γ γ' : A} {Γ Γ' : PowerSeries A} (h : IsWave γ Γ)
    (h' : IsWave γ' Γ') :
    shell (Γ * Γ') 1 = γ * shell Γ' 1 + shell Γ 1 * γ' := by
  have h0 : coeff 0 Γ = γ := by simpa [IsWave] using h
  have h0' : coeff 0 Γ' = γ' := by simpa [IsWave] using h'
  simp [shell, coeff_mul, Finset.Nat.antidiagonal_succ, h0, h0']

/-- The constant wave over a library photon. -/
theorem isWave_photon {R : Type*} [CommRing R] [Algebra R A] (σ₀ : A) (σ₁ : Aˣ)
    (c : QOU.Photon.Colour R) :
    IsWave (QOU.Photon.photon σ₀ σ₁ c) (C (QOU.Photon.photon σ₀ σ₁ c)) :=
  isWave_C _

end QOU.PhotonWave
