/-
F18e: the SL₂(ℤ) connector test for the τ candidates (lead / owner "SL₂(ℤ) connector test").
Standalone: the `B₃`, `ρ : B₃ →* SL(2, ℤ)` (σ₀ ↦ R = [[1,1],[0,1]], σ₁ ↦ L⁻¹ = [[1,0],[−1,1]]) and
the `sl2_compute` tactic are copied verbatim from `QOU/Observations/ConnectorVol41Chain.lean` (which
already proves the e, μ, g = μe⁻¹ (trace 3, conjugate to the cat map RL) and C0 = σ₀²σ₁⁻¹σ₀σ₁⁻¹ facts).
New here:
* `rho_e_sq`        ρ(e)² = −I (e = Δ, the Garside element; Δ² is central and maps to −I).
* `coe_ρ_mu_e`      ρ(μ e) = −ρ(μ e⁻¹), trace −3: e on the right WITHOUT the inverse gives the sign-flipped
                    monodromy (the figure-eight sister's class, cited), e⁻¹ gives trace +3.
* `coe_ρ_K5_einv`   K₅ = σ₀⁶σ₁⁻¹: ρ(K₅ e⁻¹) = [[6,−7],[1,−1]], trace 5 (Anosov), not conjugate to RL.
* `K7_einv_eq`      K₇ = σ₀⁵σ₁σ₀: K₇ e⁻¹ = σ₀⁴ in B₃, so ρ(K₇ e⁻¹) = R⁴ = [[1,4],[0,1]] (parabolic).
* `K5_muinv_eq`     K₅ μ⁻¹ = σ₀² in B₃ (parabolic R²); `coe_ρ_K7_muinv` trace −1 (elliptic).
-/
import Mathlib.GroupTheory.PresentedGroup
import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
import Mathlib.LinearAlgebra.Matrix.Trace
import Mathlib.Tactic.Group

namespace F18e

open Matrix

inductive Gen | s0 | s1
  deriving DecidableEq

/-- The braid relation `σ₀σ₁σ₀ (σ₁σ₀σ₁)⁻¹`. -/
def braidRel : Set (FreeGroup Gen) :=
  {FreeGroup.of Gen.s0 * FreeGroup.of Gen.s1 * FreeGroup.of Gen.s0 *
    (FreeGroup.of Gen.s1 * FreeGroup.of Gen.s0 * FreeGroup.of Gen.s1)⁻¹}

/-- The 3-strand braid group `⟨σ₀, σ₁ | σ₀σ₁σ₀ = σ₁σ₀σ₁⟩`. -/
abbrev B3 := PresentedGroup braidRel

/-- `σ₀`. -/
def σ0 : B3 := PresentedGroup.of Gen.s0
/-- `σ₁`. -/
def σ1 : B3 := PresentedGroup.of Gen.s1

theorem braid_relation : σ0 * σ1 * σ0 = σ1 * σ0 * σ1 := by
  have h := PresentedGroup.one_of_mem (rels := braidRel) (Set.mem_singleton _)
  simp only [map_mul, map_inv] at h
  exact mul_inv_eq_one.mp h


def e : B3 := σ0 * σ1 * σ0
def μ : B3 := σ0 ^ 4 * σ1⁻¹
/-- The two lk-3 τ candidates (one Markov class, `T(2,6)`; owner ruling 2026-11-29). -/
def K5 : B3 := σ0 ^ 6 * σ1⁻¹
def K7 : B3 := σ0 ^ 5 * σ1 * σ0

/-- `R = [[1,1],[0,1]]`. -/
def R : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 1; 0, 1], by simp [det_fin_two_of]⟩
/-- `L = [[1,0],[1,1]]`. -/
def L : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 0; 1, 1], by simp [det_fin_two_of]⟩
/-- `L⁻¹ = [[1,0],[-1,1]]`, the image of `σ₁`. -/
def Li : SpecialLinearGroup (Fin 2) ℤ := ⟨!![1, 0; -1, 1], by simp [det_fin_two_of]⟩

@[simp] theorem coe_R : (R : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 1; 0, 1] := rfl
@[simp] theorem coe_L : (L : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; 1, 1] := rfl
@[simp] theorem coe_Li : (Li : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 0; -1, 1] := rfl

theorem Li_eq : Li = L⁻¹ := by
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [SpecialLinearGroup.coe_inv, adjugate_fin_two_of]

/-- The generator map on the free group. -/
def gen : Gen → SpecialLinearGroup (Fin 2) ℤ
  | .s0 => R
  | .s1 => Li

theorem gen_rel : ∀ r ∈ braidRel, FreeGroup.lift gen r = 1 := by
  intro r hr
  simp only [braidRel, Set.mem_singleton_iff] at hr
  subst hr
  simp only [map_mul, map_inv, FreeGroup.lift_apply_of, gen]
  rw [mul_inv_eq_one]
  ext i j; fin_cases i <;> fin_cases j <;>
    simp [SpecialLinearGroup.coe_mul]

/-- `ρ : B₃ →* SL(2, ℤ)`, `σ₀ ↦ R`, `σ₁ ↦ L⁻¹`. -/
def ρ : B3 →* SpecialLinearGroup (Fin 2) ℤ := PresentedGroup.toGroup gen_rel

@[simp] theorem ρ_σ0 : ρ σ0 = R := PresentedGroup.toGroup.of gen_rel
@[simp] theorem ρ_σ1 : ρ σ1 = Li := PresentedGroup.toGroup.of gen_rel

/-- The cat map `RL = [[2,1],[1,1]]`. -/
def RL : SpecialLinearGroup (Fin 2) ℤ := R * L

@[simp] theorem coe_RL : (RL : Matrix (Fin 2) (Fin 2) ℤ) = !![2, 1; 1, 1] := by
  simp [RL, SpecialLinearGroup.coe_mul]

theorem trace_RL : trace (RL : Matrix (Fin 2) (Fin 2) ℤ) = 3 := by
  simp [trace_fin_two_of]

/-- Matrix-entry computation tactic for words in `R`, `L⁻¹`. -/
macro "sl2_compute" : tactic =>
  `(tactic| (ext i j; fin_cases i <;> fin_cases j <;>
      simp [SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, SpecialLinearGroup.coe_pow,
        adjugate_fin_two_of, Matrix.mul_fin_two, pow_succ]))

theorem coe_ρ_e : (ρ e : Matrix (Fin 2) (Fin 2) ℤ) = !![0, 1; -1, 0] := by
  have : ρ e = R * Li * R := by simp [e]
  rw [this]
  ext i j; fin_cases i <;> fin_cases j <;> simp [SpecialLinearGroup.coe_mul]

theorem coe_ρ_μ : (ρ μ : Matrix (Fin 2) (Fin 2) ℤ) = !![5, 4; 1, 1] := by
  have : ρ μ = R ^ 4 * Li⁻¹ := by simp [μ]
  rw [this]; sl2_compute

theorem coe_ρ_K5 : (ρ K5 : Matrix (Fin 2) (Fin 2) ℤ) = !![7, 6; 1, 1] := by
  have : ρ K5 = R ^ 6 * Li⁻¹ := by simp [K5]
  rw [this]; sl2_compute

theorem coe_ρ_K7 : (ρ K7 : Matrix (Fin 2) (Fin 2) ℤ) = !![-4, 1; -1, 0] := by
  have : ρ K7 = R ^ 5 * Li * R := by simp [K7]
  rw [this]; sl2_compute

/-- ρ(e)² = −I. -/
theorem rho_e_sq : (ρ (e * e) : Matrix (Fin 2) (Fin 2) ℤ) = !![-1, 0; 0, -1] := by
  rw [map_mul, SpecialLinearGroup.coe_mul, coe_ρ_e]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_fin_two]

theorem coe_ρ_mu_einv : (ρ (μ * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![4, -5; 1, -1] := by
  rw [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_μ,
    coe_ρ_e, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem coe_ρ_mu_e : (ρ (μ * e) : Matrix (Fin 2) (Fin 2) ℤ) = !![-4, 5; -1, 1] := by
  rw [map_mul, SpecialLinearGroup.coe_mul, coe_ρ_μ, coe_ρ_e]
  ext i j; fin_cases i <;> fin_cases j <;> simp [Matrix.mul_fin_two]

theorem trace_ρ_mu_e : trace (ρ (μ * e) : Matrix (Fin 2) (Fin 2) ℤ) = -3 := by
  rw [coe_ρ_mu_e]; simp [trace_fin_two_of]

theorem coe_ρ_K5_einv : (ρ (K5 * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![6, -7; 1, -1] := by
  rw [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_K5,
    coe_ρ_e, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem trace_ρ_K5_einv : trace (ρ (K5 * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = 5 := by
  rw [coe_ρ_K5_einv]; simp [trace_fin_two_of]

theorem trace_isConj {A B : SpecialLinearGroup (Fin 2) ℤ} (h : IsConj A B) :
    trace (A : Matrix (Fin 2) (Fin 2) ℤ) = trace (B : Matrix (Fin 2) (Fin 2) ℤ) := by
  obtain ⟨c, hc⟩ := isConj_iff.mp h
  rw [← hc, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_mul, trace_mul_comm,
    ← Matrix.mul_assoc, ← SpecialLinearGroup.coe_mul, inv_mul_cancel, SpecialLinearGroup.coe_one,
    Matrix.one_mul]

theorem K5_einv_not_isConj_RL : ¬ IsConj RL (ρ (K5 * e⁻¹)) := by
  intro h
  have := trace_isConj h
  rw [trace_RL, trace_ρ_K5_einv] at this
  norm_num at this

theorem K7_einv_eq : K7 * e⁻¹ = σ0 ^ 4 := by
  simp only [K7, e]; group

theorem coe_ρ_K7_einv : (ρ (K7 * e⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![1, 4; 0, 1] := by
  rw [K7_einv_eq, map_pow, ρ_σ0]; sl2_compute

theorem K5_muinv_eq : K5 * μ⁻¹ = σ0 ^ 2 := by
  simp only [K5, μ]; group

theorem coe_ρ_K7_muinv : (ρ (K7 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = !![-5, 21; -1, 4] := by
  rw [map_mul, map_inv, SpecialLinearGroup.coe_mul, SpecialLinearGroup.coe_inv, coe_ρ_K7,
    coe_ρ_μ, adjugate_fin_two_of]
  ext i j; fin_cases i <;> fin_cases j <;> simp

theorem trace_ρ_K7_muinv : trace (ρ (K7 * μ⁻¹) : Matrix (Fin 2) (Fin 2) ℤ) = -1 := by
  rw [coe_ρ_K7_muinv]; simp [trace_fin_two_of]

end F18e
