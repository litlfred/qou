import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity.JonesKolmogorovOfTwoLe

/-!
# Berry–Esseen for the Temperley–Lieb generator sum at `δ = 2cos(π/k)`

`QCltMarkovJonesPositivity.jones_kolmogorov` covers `δ = q + q⁻¹ ≥ 2`. This file covers the
discrete Jones values `δ = 2cos(π/k)`, `k ≥ 4` (so `1 < δ < 2` and `v = 1 − δ⁻² > 0`), with
`ε = δ⁻¹`, through the path (RSOS) representation of `QCltMarkovJonesRootPath`.

Section 1 works for **any** finite graph `A` (symmetric relation) with a positive vector `ν` and
`Σ_{x ∼ a} ν_x² = δ ν_a²` (a Perron–Frobenius vector `μ = ν²`):

* `toMatrix'_Eop_transpose`: each path generator has a symmetric matrix, so (`repM_S_transpose`)
  the matrix `sMatP` of `S_n` is real symmetric.
* `trM`: the weighted diagonal trace `X ↦ (δ^{n+1}ν(v₀)²)⁻¹ Σ_p w(p) X_{pp}`, `w ≥ 0`;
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

Archimedean step: T3 `toMatrix'_single`. The remaining 14 statement(s) of this file are one per module in the `QCltMarkovJonesRoot/` chain; import `QOU.Transcendental.Observations.QCltMarkovJonesRoot.WSNonnegRoot` for all of them.

-/

namespace QOU.Observations.QCltMarkovJonesRoot

open Polynomial Finset Matrix
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure QOU.Observations.QCltMarkovJonesSymmetric
open QOU.Observations.QCltMarkovJonesRootPath QOU.Observations.QCltMarkovCumulantsGeneral

/-! ## 1. The path representation as symmetric matrices with a positive weighted trace -/

section Graph

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
  (hA : ∀ a b, A a b → A b a) {ν : V → ℝ} {δ : ℝ} (hν : ∀ a, 0 < ν a)
  (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2) {n : ℕ}

theorem toMatrix'_single (f : Module.End ℝ (Path A n → ℝ)) (p p' : Path A n) :
    LinearMap.toMatrix' f p p' = f (Pi.single p' 1) p := by
  have : (fun j => if j = p' then (1 : ℝ) else 0) = Pi.single p' 1 := by
    funext j; rw [Pi.single_apply]
  rw [LinearMap.toMatrix'_apply, this]

include hA in
theorem toMatrix'_Eop_apply (i : Fin n) (p p' : Path A n) :
    LinearMap.toMatrix' (Eop ν i) p p' =
      if p.1 (pa i) = p.1 (pc i) then ν (p.1 (pb i)) / ν (p.1 (pa i)) ^ 2 *
        (if Agree i p p' then ν (p'.1 (pb i)) else 0) else 0 := by
  rw [toMatrix'_single, Eop_apply]
  by_cases hac : p.1 (pa i) = p.1 (pc i)
  · rw [if_pos hac, if_pos hac, sum_single_upd hA ν hac]
  · rw [if_neg hac, if_neg hac]

include hA in
theorem toMatrix'_Eop_transpose (i : Fin n) :
    (LinearMap.toMatrix' (Eop (A := A) ν i))ᵀ = LinearMap.toMatrix' (Eop ν i) := by
  ext p p'
  rw [transpose_apply, toMatrix'_Eop_apply hA, toMatrix'_Eop_apply hA]
  by_cases hag : Agree i p p'
  · have hag' : Agree i p' p := fun t ht => (hag t ht).symm
    rw [if_pos hag, if_pos hag', hag _ (pa_ne_pb i), hag _ (pc_ne_pb i)]
    split_ifs <;> ring
  · have hag' : ¬ Agree i p' p := fun h => hag fun t ht => (h t ht).symm
    rw [if_neg hag, if_neg hag']
    simp

/-- The path representation, as real matrices in the path basis. -/
noncomputable def repM (n : ℕ) : TLFin ℝ δ n →ₐ[ℝ] Matrix (Path A n) (Path A n) ℝ :=
  (LinearMap.toMatrixAlgEquiv' : Module.End ℝ (Path A n → ℝ) ≃ₐ[ℝ] _).toAlgHom.comp
    (repE hA hν heig n)

theorem repM_e_transpose (i : Fin n) :
    (repM hA hν heig n (e ℝ δ adjFin i))ᵀ = repM hA hν heig n (e ℝ δ adjFin i) := by
  simp only [repM, AlgHom.comp_apply, repE_e]
  exact toMatrix'_Eop_transpose hA i

theorem repM_S_transpose (ε : ℝ) :
    (repM hA hν heig n (S (δ := δ) ε n))ᵀ = repM hA hν heig n (S (δ := δ) ε n) := by
  simp only [S, QOU.Observations.QCltMarkovSecondMoment.X, map_sum, map_sub, AlgHom.commutes,
    transpose_sum, transpose_sub]
  refine sum_congr rfl fun i _ => ?_
  rw [gen, repM_e_transpose, Algebra.algebraMap_eq_smul_one, transpose_smul, transpose_one]

variable (ν) in
/-- The normalised weighted diagonal trace `X ↦ (δ^{n+1} ν(v₀)²)⁻¹ Σ_p w(p) X_{pp}`. -/
noncomputable def trM (δ : ℝ) (v₀ : V) (n : ℕ) : Matrix (Path A n) (Path A n) ℝ →ₗ[ℝ] ℝ where
  toFun X := (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ * ∑ p, wt ν v₀ p * X p p
  map_add' X Y := by simp only [Matrix.add_apply, mul_add, sum_add_distrib]
  map_smul' c X := by
    simp only [Matrix.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun _ _ => by ring

theorem trM_rep (v₀ : V) (hδ : δ ≠ 0) (x : TLFin ℝ δ n) :
    trM ν δ v₀ n (repM hA hν heig n x) = (pathTower hA hν heig v₀ hδ).τ n x := by
  show _ * ∑ p, wt ν v₀ p * LinearMap.toMatrix' (repE hA hν heig n x) p p =
    _ * ∑ p, wt ν v₀ p * (repE hA hν heig n x) (Pi.single p 1) p
  simp only [toMatrix'_single]

/-- **Every Markov tower at `(δ, δ⁻¹)` is the path-model weighted matrix trace.** -/
theorem tau_eq_trM (v₀ : V) (hδ : δ ≠ 0) (T : MarkovTower δ δ⁻¹) (x : TLFin ℝ δ n) :
    T.τ n x = trM ν δ v₀ n (repM hA hν heig n x) := by
  rw [trM_rep hA hν heig v₀ hδ, tau_ext T]

/-- The matrix of `S_n = Σ_i (e_i − δ⁻¹)` in the path model. -/
noncomputable def sMatP (n : ℕ) : Matrix (Path A n) (Path A n) ℝ :=
  repM hA hν heig n (S (δ := δ) δ⁻¹ n)

theorem mom_eq_trM (v₀ : V) (hδ : δ ≠ 0) (T : MarkovTower δ δ⁻¹) (k : ℕ) :
    mom T n k = trM ν δ v₀ n (sMatP hA hν heig n ^ k) := by
  rw [mom, tau_eq_trM hA hν heig v₀ hδ T, map_pow, sMatP]

include hA hν heig in
theorem trM_one (v₀ : V) (hδ : δ ≠ 0) : trM (A := A) ν δ v₀ n 1 = 1 := by
  rw [← map_one (repM hA hν heig n), trM_rep hA hν heig v₀ hδ, tau_one]

theorem exists_annP : ∃ Λ : Finset ℝ, aeval (sMatP hA hν heig n) (Lagrange.nodal Λ id) = 0 :=
  exists_nodal_eq_zero (repM_S_transpose hA hν heig _)

theorem specWeight_nonnegP (v₀ : V) (hδ : 0 < δ) {Λ : Finset ℝ}
    (hann : aeval (sMatP hA hν heig n) (Lagrange.nodal Λ id) = 0) {l : ℝ} (hl : l ∈ Λ) :
    0 ≤ specWeight (trM ν δ v₀ n) (sMatP hA hν heig n) Λ l := by
  set P := aeval (sMatP hA hν heig n) (Lagrange.basis Λ id l) with hP
  have hPT : Pᵀ = P := aeval_transpose (repM_S_transpose hA hν heig _) _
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
  show 0 ≤ (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ * ∑ p, wt ν v₀ p * P p p
  have h0 : 0 ≤ (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ := by positivity
  exact mul_nonneg h0 (diagWeight_nonneg hPT hPP fun p => wt_nonneg v₀ p)

theorem variance_pos_of_one_lt (hδ : 1 < δ) : 0 < δ * δ⁻¹ - δ⁻¹ ^ 2 := by
  have h0 : δ ≠ 0 := by linarith
  rw [mul_inv_cancel₀ h0]
  have h1 : δ⁻¹ < 1 := inv_lt_one_of_one_lt₀ hδ
  have h2 : 0 < δ⁻¹ := inv_pos.2 (by linarith)
  nlinarith

theorem adjFin_symm' {m : ℕ} (a b : Fin m) : adjFin a b → adjFin b a := adjFin_symm.1


end Graph
end QOU.Observations.QCltMarkovJonesRoot
