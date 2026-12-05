import QOU.Transcendental.MassTheory.KZMonodromyTowerInstance

/-!
# A KZ monodromy tower on `ℂ²` forces the convention-D Markov parameter

Physics-gap front C, follow-up: what does the KZ Step-2 class say about the trace?

Take any instance of `KZMonodromyTowerLevel` at a generic coupling `κ` (`q = e^{2πiκ}` not a root
of unity), over any commutative ring `R` with `χ : R → ℂ`. Put `e_i = q − g_i ∈ A`.

* **`e₀ e₁ e₀ = e₀` holds in `A`** (`SeparatedLevel.tl_of_heckeImages`, algebraic). At each level `m ≥ 2`, `φ m` sends `e_i` to the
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

Archimedean step: T2 `markov_param_eq_D_or_q` (through the Kohno comparison
`kz_conj_jimbo_complex`); the pull-back of `e₀e₁e₀ = e₀` and the trace computation are algebraic over
`R` and live in `HeckeTemperleyLieb/SeparatedLevelRelations`.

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

/-- **Convention D is forced.** After `χ`, the Markov parameter is `q` (the trivial-character
trace) or `q³/(q² + 1)`. The KZ input is that each generator acts as `kzHeckeC` of a Hecke
generator (`gen_eq_kzHeckeC`) and that `kzHeckeC` is conjugate to Jimbo's representation
(`kz_conj_jimbo_complex`), where `e₀e₁e₀ = e₀` holds; the rest is
`SeparatedLevel.markov_param_dichotomy_of_heckeImages` (algebraic). -/
theorem markov_param_eq_D_or_q [h : KZMonodromyTowerLevel T q ε χ κ c φ U]
    (hκ : GenericParameter.NotRootOfUnity (qC κ)) :
    χ T.z = qC κ ∨ χ T.z = qC κ ^ 3 / (qC κ ^ 2 + 1) := by
  have hqi : χ ((q⁻¹ : Rˣ) : R) = (qC κ)⁻¹ := by
    have h1 : χ (q : R) * χ ((q⁻¹ : Rˣ) : R) = 1 := by
      rw [← map_mul, Units.mul_inv, map_one]
    rw [h.χ_q] at h1
    exact eq_inv_of_mul_eq_one_right h1
  have hq0 : qC κ ≠ 0 := qC_ne_zero κ
  have htl : ∀ m (hm : 2 ≤ m),
      kzHeckeC m c κ (algebraMap ℂ _ (qC κ) - Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m ⟨0, by omega⟩) *
          kzHeckeC m c κ (algebraMap ℂ _ (qC κ) - Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m ⟨1, by omega⟩) *
          kzHeckeC m c κ (algebraMap ℂ _ (qC κ) - Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m ⟨0, by omega⟩) =
        kzHeckeC m c κ (algebraMap ℂ _ (qC κ) - Hecke.σ ℂ (qC κ) (qC κ)⁻¹ m ⟨0, by omega⟩) := by
    intro m hm
    obtain ⟨W, hW⟩ := kz_conj_jimbo_complex (m := m) c κ hκ
    have hc : ∀ x, kzHeckeC m c κ x = conjHom W (jimbo (qC κ) hq0 m x) := fun x =>
      eq_conjHom_of_intertwines W (by rw [hW x, jimboRep_eq_jimbo])
    rw [← map_mul, ← map_mul, hc, hc]
    congr 1
    change jimbo (qC κ) hq0 m (tlE (qC κ) m ⟨0, by omega⟩ * tlE (qC κ) m ⟨1, by omega⟩ *
      tlE (qC κ) m ⟨0, by omega⟩) = jimbo (qC κ) hq0 m (tlE (qC κ) m ⟨0, by omega⟩)
    rw [map_mul, map_mul, jimbo_tlE, jimbo_tlE, ← map_mul, ← map_mul, e_adjacent_fin (Or.inl rfl)]
  have hd := markov_param_dichotomy_of_heckeImages h.separating q χ h.scalar h.χ_q hqi
    (mul_inv_cancel₀ hq0) (fun m => kzHeckeC m c κ)
    (fun m j => KZMonodromyTowerLevel.gen_eq_kzHeckeC (h := h) m j) htl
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
