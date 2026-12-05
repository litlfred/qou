import QOU.Transcendental.MassTheory.KZMonodromyTowerInstance

/-!
# A KZ monodromy tower on `ℂ²` forces the convention-D Markov parameter

Physics-gap front C, follow-up: what does the KZ Step-2 class say about the trace?

Take any instance of `KZMonodromyTowerLevel` at a generic coupling `κ` (`q = e^{2πiκ}` not a root
of unity), over any commutative ring `R` with `χ : R → ℂ`. Put `e_i = q − g_i ∈ A`.

* `tl_rel` — **`e₀ e₁ e₀ = e₀` holds in `A`.** At each level `m ≥ 2`, `φ m` sends `e_i` to the
  KZ image of the Hecke element `q − σ_i`. By the Kohno comparison that is conjugate to Jimbo's
  `q − Ř_{i,i+1}`, which is the Temperley–Lieb generator on `(ℂ²)^{⊗(m+1)}`, where the relation
  holds. Separation pulls it back to `A`. (The quadratic `e_i² = [2]_q e_i` is the Hecke relation.)
* `SeparatedLevel.markov_param_dichotomy_of_tl` (algebraic, over any commutative ring) — so the
  Markov parameter `z` of the tower's trace satisfies

      (q − z) · ((q + q⁻¹)(q − z) − 1) = 0    in R.

  Proof: `tr(e₀) = q − z`, `tr(e₀e₁) = (q − z)²` (Markov at levels 0 and 1), and
  `tr(e₀e₁e₀) = tr(e₀²e₁) = [2]_q (q − z)²` by cyclicity, while `tr(e₀e₁e₀) = tr(e₀)`.
* `markov_param_eq_D_or_q` — after `χ`: `χ z = q` or `χ z = q³/(q² + 1)`.

`z = q` is the trace of the trivial character `σ ↦ q` (it kills every `e_i`). Every other trace
has `z = q³/(q² + 1)`, **the production convention D.** So convention D is not an independent
choice once the aether connection is the `ℂ²` KZ connection: it is the only non-trivial Markov
parameter that such a tower admits. `JimboImageTower.tower` shows that it is realised.

This does not identify the aether connection with KZ (`qou-d0qq`, a named choice); it proves the
implication "aether = KZ on `ℂ²` ⇒ z ∈ {q, z_D}". Nothing is wired.

Archimedean step: T2 `tl_rel` (through the Kohno comparison `kz_conj_jimbo_complex`); the trace
computation is algebraic over `R` and lives in `HeckeTemperleyLieb/SeparatedLevelRelations`.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25.
-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987) 335–388, https://doi.org/10.2307/1971403
-/

namespace QOU.Mass.KZGeom.ForcesD

open QOU.Mass.KZGeom QOU.Mass.KZGeom.Instance QOU.Mass.KohnoAssembly QOU.Mass.KZHolonomy
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl QOU.SchurWeyl.JimboActionKernel
open QOU.SchurWeyl.JimboKernelGeneric QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.SeparatedLevel
open Complex

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A} {q : Rˣ} {B : Type*} [Ring B] {ε : A →+* B} {χ : R →+* ℂ}
variable {κ c : ℂ} {φ : ∀ m : ℕ, T.H m →+* Mat m} {U : ∀ m : ℕ, Fin m → ℝ → Mat m}

/-- **`e₀ e₁ e₀ = e₀` in the tower.** At each level `m ≥ 2`, `φ m e_i` is the KZ image of the
Hecke element `q − σ_i`, which the Kohno comparison conjugates to Jimbo's Temperley–Lieb
generator, where the relation holds; separation pulls it back. -/
theorem tl_rel [h : KZMonodromyTowerLevel T q ε χ κ c φ U]
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    eA T q 0 * eA T q 1 * eA T q 0 = eA T q 0 := by
  have hφ : ∀ m i (hi : i < m),
      φ m ⟨eA T q i, eA_mem i m hi⟩ = kzHeckeC m c κ (tlE (qC κ) m ⟨i, hi⟩) := fun m i hi => by
    rw [eA_level, map_sub, h.scalar, h.χ_q, KZMonodromyTowerLevel.gen_eq_kzHeckeC (h := h), tlE,
      map_sub, AlgHom.commutes]
  have ha : eA T q 0 * eA T q 1 * eA T q 0 ∈ T.H 2 :=
    mul_mem (mul_mem (eA_mem 0 2 (by omega)) (eA_mem 1 2 (by omega))) (eA_mem 0 2 (by omega))
  refine h.separating 2 _ _ ha (eA_mem 0 2 (by omega)) ⟨2, fun m hnm _ => ?_⟩
  have e1 : (⟨eA T q 0 * eA T q 1 * eA T q 0, T.H_mono hnm ha⟩ : T.H m) =
      ⟨eA T q 0, eA_mem 0 m (by omega)⟩ * ⟨eA T q 1, eA_mem 1 m (by omega)⟩ *
        ⟨eA T q 0, eA_mem 0 m (by omega)⟩ := rfl
  have e2 : (⟨eA T q 0, T.H_mono hnm (eA_mem 0 2 (by omega))⟩ : T.H m) =
      ⟨eA T q 0, eA_mem 0 m (by omega)⟩ := rfl
  obtain ⟨W, hW⟩ := exists_isKohno κ c hκ
  rw [e1, e2, map_mul, map_mul, hφ m 0 (by omega), hφ m 1 (by omega), ← map_mul, ← map_mul,
    kzHeckeC_eq hW, kzHeckeC_eq hW]
  congr 1
  rw [map_mul, map_mul, jimbo_tlE, jimbo_tlE, ← map_mul, ← map_mul, e_adjacent_fin (Or.inl rfl)]

/-- **Convention D is forced.** After `χ`, the Markov parameter is `q` (the trivial-character
trace) or `q³/(q² + 1)`. -/
theorem markov_param_eq_D_or_q [h : KZMonodromyTowerLevel T q ε χ κ c φ U]
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    χ T.z = qC κ ∨ χ T.z = qC κ ^ 3 / (qC κ ^ 2 + 1) := by
  have hqi : χ ((q⁻¹ : Rˣ) : R) = (qC κ)⁻¹ := by
    have h1 : χ (q : R) * χ ((q⁻¹ : Rˣ) : R) = 1 := by
      rw [← map_mul, Units.mul_inv, map_one]
    rw [h.χ_q] at h1
    exact eq_inv_of_mul_eq_one_right h1
  have hd := congrArg χ (markov_param_dichotomy_of_tl
    ((KZMonodromyTowerLevel.heckeMonodromy (h := h)).quad 0) (tl_rel (h := h) hκ))
  simp only [map_mul, map_sub, map_add, map_one, map_zero, h.χ_q, hqi] at hd
  have hq0 : qC κ ≠ 0 := qC_ne_zero κ
  have hq21 : qC κ ^ 2 + 1 ≠ 0 := QOU.SchurWeyl.TraceQuotGeneric.hq21_of_notRootOfUnity hκ
  rcases mul_eq_zero.1 hd with h1 | h1
  · left; linear_combination -h1
  · right
    field_simp
    have h2 : (qC κ ^ 2 + 1) * (qC κ - χ T.z) = qC κ := by
      field_simp at h1
      linear_combination h1
    linear_combination -h2

end QOU.Mass.KZGeom.ForcesD
