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
* `markov_param_dichotomy` — so the Markov parameter `z` of the tower's trace satisfies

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
computation is algebraic over `R`.

-- Ref: [jones1983] V. F. R. Jones, Index for subfactors, Invent. Math. 72 (1983) 1–25.
-- Ref: [jones1987] Jones, Ann. of Math. 126 (1987) 335–388, https://doi.org/10.2307/1971403
-/

namespace QOU.Mass.KZGeom.ForcesD

open QOU.Mass.KZGeom QOU.Mass.KZGeom.Instance QOU.Mass.KohnoAssembly QOU.Mass.KZHolonomy
open QOU.MathlibExt.OcneanuTrace QOU.SchurWeyl QOU.SchurWeyl.JimboActionKernel
open QOU.SchurWeyl.JimboKernelGeneric QOU.MathlibExt.TemperleyLieb
open Complex

attribute [local instance] Matrix.linftyOpNormedRing Matrix.linftyOpNormedAlgebra

/-- **The Temperley–Lieb relation in the KZ picture** at level `m ≥ 2`. -/
theorem kzHeckeC_tl (κ c : ℂ) (hκ : GenericParameter.NotRootOfUnity (qC κ)) (m : ℕ)
    (hm : 2 ≤ m) :
    kzHeckeC m c κ (tlE (qC κ) m ⟨0, by omega⟩ * tlE (qC κ) m ⟨1, by omega⟩ *
        tlE (qC κ) m ⟨0, by omega⟩) = kzHeckeC m c κ (tlE (qC κ) m ⟨0, by omega⟩) := by
  rw [kzHeckeC_eq κ c hκ, kzHeckeC_eq κ c hκ]
  congr 1
  rw [map_mul, map_mul, jimbo_tlE, jimbo_tlE, ← map_mul, ← map_mul, e_adjacent_fin (Or.inl rfl)]

variable {R : Type*} [CommRing R] {A : Type*} [Ring A] [Algebra R A]
variable {T : MarkovTrace R A} {q : Rˣ} {B : Type*} [Ring B] {ε : A →+* B} {χ : R →+* ℂ}
variable {κ c : ℂ} {φ : ∀ m : ℕ, T.H m →+* Mat m} {U : ∀ m : ℕ, Fin m → ℝ → Mat m}

variable (T q) in
/-- `e_i = q − g_i`. -/
def eA (i : ℕ) : A := algebraMap R A q - T.g i

theorem eA_mem (i n : ℕ) (hi : i < n) : eA T q i ∈ T.H n :=
  sub_mem (Subalgebra.algebraMap_mem _ _) (T.H_mono (Nat.succ_le_of_lt hi) (T.g_mem i))

theorem φ_eA [h : KZMonodromyTowerLevel T q ε χ κ c φ U] (m i : ℕ) (hi : i < m) :
    φ m ⟨eA T q i, eA_mem i m hi⟩ = kzHeckeC m c κ (tlE (qC κ) m ⟨i, hi⟩) := by
  have e : (⟨eA T q i, eA_mem i m hi⟩ : T.H m) =
      algebraMap R (T.H m) q - genAt T (⟨i, hi⟩ : Fin m) := Subtype.ext (by simp [eA, genAt])
  rw [e, map_sub, h.scalar, h.χ_q, KZMonodromyTowerLevel.gen_eq_kzHeckeC (h := h), tlE, map_sub,
    AlgHom.commutes]

/-- **`e₀ e₁ e₀ = e₀` in the tower.** -/
theorem tl_rel [h : KZMonodromyTowerLevel T q ε χ κ c φ U]
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    eA T q 0 * eA T q 1 * eA T q 0 = eA T q 0 := by
  have ha : eA T q 0 * eA T q 1 * eA T q 0 ∈ T.H 2 :=
    mul_mem (mul_mem (eA_mem 0 2 (by omega)) (eA_mem 1 2 (by omega))) (eA_mem 0 2 (by omega))
  refine h.separating 2 _ _ ha (eA_mem 0 2 (by omega)) ⟨2, fun m hnm _ => ?_⟩
  have e1 : (⟨eA T q 0 * eA T q 1 * eA T q 0, T.H_mono hnm ha⟩ : T.H m) =
      ⟨eA T q 0, eA_mem 0 m (by omega)⟩ * ⟨eA T q 1, eA_mem 1 m (by omega)⟩ *
        ⟨eA T q 0, eA_mem 0 m (by omega)⟩ := rfl
  have e2 : (⟨eA T q 0, T.H_mono hnm (eA_mem 0 2 (by omega))⟩ : T.H m) =
      ⟨eA T q 0, eA_mem 0 m (by omega)⟩ := rfl
  rw [e1, e2, map_mul, map_mul, φ_eA (h := h), φ_eA (h := h), ← map_mul, ← map_mul]
  exact kzHeckeC_tl κ c hκ m hnm

/-- `e₀² = (q + q⁻¹) e₀`, from the Hecke quadratic. -/
theorem eA_sq (hq2 : T.g 0 * T.g 0 = ((q : R) - ↑q⁻¹) • T.g 0 + 1) :
    eA T q 0 * eA T q 0 = ((q : R) + ↑q⁻¹) • eA T q 0 := by
  set Q := algebraMap R A (q : R)
  set Qi := algebraMap R A ((q⁻¹ : Rˣ) : R)
  set g := T.g 0
  have hquad : g * g = (Q - Qi) * g + 1 := by
    rw [hq2, Algebra.smul_def, map_sub]
  have hcomm : g * Q = Q * g := (Algebra.commutes _ _).symm
  have hQiQ : Qi * Q = 1 := by rw [← map_mul, Units.inv_mul, map_one]
  have lhs : (Q - g) * (Q - g) = Q * Q - Q * g - g * Q + g * g := by noncomm_ring
  have rhs : (Q + Qi) * (Q - g) = Q * Q + Qi * Q - Q * g - Qi * g := by noncomm_ring
  rw [eA, Algebra.smul_def, map_add, lhs, rhs, hcomm, hquad, hQiQ]
  noncomm_ring

theorem tr_algebraMap (r : R) : T.tr (algebraMap R A r) = r := by
  rw [Algebra.algebraMap_eq_smul_one, map_smul, T.tr_one, smul_eq_mul, mul_one]

theorem tr_eA0 : T.tr (eA T q 0) = (q : R) - T.z := by
  have h0 := T.markov 0 1 (one_mem _)
  rw [one_mul, T.tr_one, mul_one] at h0
  rw [eA, map_sub, tr_algebraMap, h0]

theorem tr_eA0_eA1 : T.tr (eA T q 0 * eA T q 1) = ((q : R) - T.z) * ((q : R) - T.z) := by
  have hmem : eA T q 0 ∈ T.H 1 := eA_mem 0 1 (by omega)
  have h1 := T.markov 1 _ hmem
  have hsplit : eA T q 0 * eA T q 1 = (q : R) • eA T q 0 - eA T q 0 * T.g 1 := by
    rw [eA, eA, mul_sub, ← Algebra.commutes, Algebra.smul_def]
  rw [hsplit, map_sub, map_smul, h1, tr_eA0, smul_eq_mul]
  ring

/-- **The Markov parameter of a KZ monodromy tower on `ℂ²` solves a quadratic.** -/
theorem markov_param_dichotomy [h : KZMonodromyTowerLevel T q ε χ κ c φ U]
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    ((q : R) - T.z) * (((q : R) + ↑q⁻¹) * ((q : R) - T.z) - 1) = 0 := by
  have htl := congrArg T.tr (tl_rel (h := h) hκ)
  have hcyc : T.tr (eA T q 0 * eA T q 1 * eA T q 0) =
      T.tr (eA T q 0 * eA T q 0 * eA T q 1) := by
    rw [T.tr_mul_comm, ← mul_assoc]
  rw [hcyc, eA_sq ((KZMonodromyTowerLevel.heckeMonodromy (h := h)).quad 0), smul_mul_assoc, map_smul, tr_eA0_eA1, tr_eA0, smul_eq_mul] at htl
  linear_combination htl

/-- **Convention D is forced.** After `χ`, the Markov parameter is `q` (the trivial-character
trace) or `q³/(q² + 1)`. -/
theorem markov_param_eq_D_or_q [h : KZMonodromyTowerLevel T q ε χ κ c φ U]
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    χ T.z = qC κ ∨ χ T.z = qC κ ^ 3 / (qC κ ^ 2 + 1) := by
  have hd := congrArg χ (markov_param_dichotomy (h := h) hκ)
  simp only [map_mul, map_sub, map_add, map_one, map_zero, h.χ_q,
    KZMonodromyTowerLevel.χ_q_inv (h := h)] at hd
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
