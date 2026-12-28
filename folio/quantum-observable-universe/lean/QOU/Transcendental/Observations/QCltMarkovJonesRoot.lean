import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Core.SpinChainSymmetric
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# Berry–Esseen for the Temperley–Lieb generator sum at `δ = 2cos(π/k)`

`QCltMarkovJonesPositivity.jones_kolmogorov` covers `δ = q + q⁻¹ ≥ 2`. This file covers the
discrete Jones values `δ = 2cos(π/k)`, `k ≥ 4` (so `1 < δ < 2` and `v = 1 − δ⁻² > 0`), with
`ε = δ⁻¹`, through the path (RSOS) representation of `QCltMarkovJonesRootPath`.

Section 1 works for **any** finite graph `A` (symmetric relation) with a positive vector `ν` and
`Σ_{x ∼ a} ν_x² = δ ν_a²` (a Perron–Frobenius vector `μ = ν²`):

* Each path generator, and so the operator `sMatP` of `S_n`, is symmetric in the path basis
  (`QOU.Core.SpinChainSymmetric.isSymm_repE_S`, over any commutative ring).
* `trM`: the weighted diagonal trace `X ↦ (δ^{n+1}ν(v₀)²)⁻¹ Σ_p w(p) X(p, p)`, `w ≥ 0`;
  `tau_eq_trM`: **every** `T : MarkovTower δ δ⁻¹` is `trM ∘ repM` (by `tau_ext`).
* `specWeight_nonnegP`, `exists_law_graph`: a finitely supported probability law with moments
  `τ_n(S_n^k)`; `kolmogorov_graph`: the bound of `jones_kolmogorov` for `δ > 1`.

Section 2 instantiates the graph `A_{k−1}` (`adjFin` on `Fin (k − 1)`), `ν_j = √sin((j+1)π/k)`:

* `nuA_eig`: `sin(jπ/k) + sin((j+2)π/k) = 2cos(π/k) sin((j+1)π/k)`, with `sin 0 = sin π = 0`
  at the two ends.
* `exists_law_root` (`k ≥ 3`), **`jones_kolmogorov_root`** (`k ≥ 4`), `wS_nonneg_root`.

## What is NOT proved

* `FMNCorollary30` is an explicit hypothesis here; it is proved, and removed from these
  bounds, in `QCltFMN`.
* `hann` for `S_n` inside `TL_{n+1}(δ)` is not proved (not needed for the law).
* Values `δ ∈ (1, 2)` other than `2cos(π/k)` are not covered (Jones: no positive Markov trace
  exists there; `kolmogorov_graph` needs a graph eigenvector, which forces these values).

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127

Archimedean step: T3 `exists_annP`. The remaining 14 statement(s) of this file are one per module in the `QCltMarkovJonesRoot/` chain; import `QOU.Transcendental.Observations.QCltMarkovJonesRoot.WSNonnegRoot` for all of them.

-/

namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset Matrix
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral
open QOU.Core.SpinChainSymmetric (entry isSymm_aeval isSymm_repE_S)

/-! ## 1. The path representation: symmetric operators and a positive weighted trace -/

section Graph

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
  (hA : ∀ a b, A a b → A b a) {ν : V → ℝ} {δ : ℝ} (hν : ∀ a, 0 < ν a)
  (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2) {n : ℕ}

/-- The path representation on `Path A n → ℝ`. -/
noncomputable abbrev repM (n : ℕ) : TLFin ℝ δ n →ₐ[ℝ] Module.End ℝ (Path A n → ℝ) :=
  repE hA hν heig n

variable (ν) in
/-- The normalised weighted diagonal trace `X ↦ (δ^{n+1} ν(v₀)²)⁻¹ Σ_p w(p) X(p, p)`. -/
noncomputable def trM (δ : ℝ) (v₀ : V) (n : ℕ) : Module.End ℝ (Path A n → ℝ) →ₗ[ℝ] ℝ where
  toFun X := (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ * ∑ p, wt ν v₀ p * entry X p p
  map_add' X Y := by
    simp only [entry, LinearMap.add_apply, Pi.add_apply, mul_add, sum_add_distrib]
  map_smul' c X := by
    simp only [entry, LinearMap.smul_apply, Pi.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun _ _ => by ring

theorem trM_rep (v₀ : V) (hδ : δ ≠ 0) (x : TLFin ℝ δ n) :
    trM ν δ v₀ n (repM hA hν heig n x) = (pathTower hA hν heig v₀ hδ).τ n x := by
  rw [pathTower_apply]; rfl

/-- **Every Markov tower at `(δ, δ⁻¹)` is the path-model weighted trace.** -/
theorem tau_eq_trM (v₀ : V) (hδ : δ ≠ 0) (T : MarkovTower δ δ⁻¹) (x : TLFin ℝ δ n) :
    T.τ n x = trM ν δ v₀ n (repM hA hν heig n x) := by
  rw [trM_rep hA hν heig v₀ hδ, tau_ext T]

/-- The operator of `S_n = Σ_i (e_i − δ⁻¹)` in the path model. -/
noncomputable def sMatP (n : ℕ) : Module.End ℝ (Path A n → ℝ) :=
  repM hA hν heig n (S (δ := δ) δ⁻¹ n)

theorem mom_eq_trM (v₀ : V) (hδ : δ ≠ 0) (T : MarkovTower δ δ⁻¹) (k : ℕ) :
    mom T n k = trM ν δ v₀ n (sMatP hA hν heig n ^ k) := by
  rw [mom, tau_eq_trM hA hν heig v₀ hδ T, map_pow, sMatP]

include hA hν heig in
theorem trM_one (v₀ : V) (hδ : δ ≠ 0) : trM (A := A) ν δ v₀ n 1 = 1 := by
  rw [← map_one (repM hA hν heig n), trM_rep hA hν heig v₀ hδ, tau_one]

/-- `S_n` is annihilated by `Π_{λ∈Λ}(X − λ)` for `Λ` its eigenvalues: the spectral theorem for
the real symmetric matrix of `S_n` in the path basis. -/
theorem exists_annP : ∃ Λ : Finset ℝ, aeval (sMatP hA hν heig n) (Lagrange.nodal Λ id) = 0 := by
  have hT : (LinearMap.toMatrix' (sMatP hA hν heig n))ᵀ = LinearMap.toMatrix' (sMatP hA hν heig n) := by
    ext a b
    rw [transpose_apply, LinearMap.toMatrix'_apply, LinearMap.toMatrix'_apply]
    have h := isSymm_repE_S (n := n) hA (mul_inv_nu hν) heig δ⁻¹ b a
    simp only [entry] at h
    have e : ∀ c : Path A n, (fun j' => if j' = c then (1 : ℝ) else 0) = Pi.single c 1 :=
      fun c => funext fun j' => by simp [Pi.single_apply]
    rw [e, e]
    exact h.symm
  obtain ⟨Λ, h⟩ := exists_nodal_eq_zero hT
  refine ⟨Λ, LinearMap.toMatrixAlgEquiv'.injective ?_⟩
  rw [← aeval_algHom_apply, map_zero]
  exact h

theorem specWeight_nonnegP (v₀ : V) (hδ : 0 < δ) {Λ : Finset ℝ}
    (hann : aeval (sMatP hA hν heig n) (Lagrange.nodal Λ id) = 0) {l : ℝ} (hl : l ∈ Λ) :
    0 ≤ specWeight (trM ν δ v₀ n) (sMatP hA hν heig n) Λ l := by
  set P := aeval (sMatP hA hν heig n) (Lagrange.basis Λ id l) with hP
  have hPP : P * P = P := by
    have h := aeval_eq_sum hann (Lagrange.basis Λ id l * Lagrange.basis Λ id l)
    rw [map_mul] at h
    rw [h, sum_eq_single l]
    · rw [eval_mul, show (Lagrange.basis Λ id l).eval l = 1 from
        Lagrange.eval_basis_self (v := id) (Set.injOn_id _) hl, one_mul, one_smul]
    · intro b hb hbl
      rw [eval_mul, show (Lagrange.basis Λ id l).eval b = 0 from
        Lagrange.eval_basis_of_ne (v := id) (Ne.symm hbl) hb, zero_mul, zero_smul]
    · intro h'; exact absurd hl h'
  show 0 ≤ (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ * ∑ p, wt ν v₀ p * entry P p p
  have h0 : 0 ≤ (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ := by positivity
  exact mul_nonneg h0 (QOU.Core.SpinChainSymmetric.diagWeight_nonneg
    (isSymm_aeval (isSymm_repE_S hA (mul_inv_nu hν) heig _) _) hPP fun p => wt_nonneg v₀ p)

theorem variance_pos_of_one_lt (hδ : 1 < δ) : 0 < δ * δ⁻¹ - δ⁻¹ ^ 2 := by
  have h0 : δ ≠ 0 := by linarith
  rw [mul_inv_cancel₀ h0]
  have h1 : δ⁻¹ < 1 := inv_lt_one_of_one_lt₀ hδ
  have h2 : 0 < δ⁻¹ := inv_pos.2 (by linarith)
  nlinarith

theorem adjFin_symm' {m : ℕ} (a b : Fin m) : adjFin a b → adjFin b a := adjFin_symm.1


end Graph
end QOU.Observations.QCltMarkovJonesRoot
