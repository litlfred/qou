import HeckeTemperleyLieb.TLSpinChainMarkovTrace
import QOU.Observations.QCltMarkovShift
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure.LevelOneLawIffJones
import Mathlib.LinearAlgebra.Matrix.Spectrum
import QOU.Core.MatrixPolynomialConj
import QOU.Core.QCltMarkovJonesSymmetric
import QOU.Core.SpinChainSymmetric

/-!
# The spin-chain Markov trace at real `q > 0`: symmetric matrices and a positive trace

`TLSpinChainMarkov.spinMarkovTower` is a Markov trace on the Temperley–Lieb tower at
`δ = q + q⁻¹`, `ε = δ⁻¹`, built from the `U_q(sl₂)` spin chain on `(K²)^{⊗(n+1)}`. Everything
that holds over a commutative ring is in `QOU.Core.SpinChainSymmetric`: the generators are
symmetric in the basis of spin configurations `τ : Fin (n+1) → Fin 2`, so is the image of
`S_n = Σ_i (e_i − δ⁻¹)`; the weighted trace `trS`; every Markov tower is `trS ∘ rep`; and a
symmetric idempotent has a nonnegative weighted diagonal. This module specialises them to
`ℝ` with `q > 0`:

* `rep`, `trM`, `sMat`: the representation, the weighted trace `X ↦ δ^{−(n+1)} Σ_τ w(τ) X(τ, τ)`
  and the operator of `S_n`, on `Spin n → ℝ`. `tau_eq_trM`, `mom_eq_trM`, `trM_one`.
* `exists_ann`: `sMat` is annihilated by `Π_{λ∈Λ}(X − λ)` for `Λ` its eigenvalues, from the
  spectral theorem for its real symmetric matrix (`exists_nodal_eq_zero`).
* `specWeight_nonneg`: every spectral weight `trM(P_λ)` of `sMat` is `≥ 0`, since `P_λ` is a
  symmetric idempotent and the weights `w(τ)` are positive.

This is the spin-chain side of Jones positivity for `δ ≥ 2`. The law it yields, and the
Berry–Esseen bound, are in `QCltMarkovJonesPositivity`.

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovJonesSymmetric

open Polynomial Finset Matrix
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.MathlibExt.TemperleyLiebSpinChainTwo QOU.HeckeTemperleyLieb.TLSpinChainMarkov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltMarkovShift
open QOU.Observations.QCltMarkovSpectralMeasure

/-! ## 1. Generic facts about real symmetric matrices

The ring-generic lemmas (`conj_pow`, `aeval_conj`, `aeval_diagonal`, `aeval_transpose`,
`diagWeight_nonneg`) live in `QOU.Core.MatrixPolynomialConj` and are re-exported here.
Archimedean step: T3 exists_nodal_eq_zero (the spectral theorem for a real symmetric matrix).
-/

export QOU.Core.MatrixPolynomialConj (conj_pow aeval_conj aeval_diagonal aeval_transpose
  diagWeight_nonneg)

section Generic

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem exists_nodal_eq_zero {M : Matrix ι ι ℝ} (hM : Mᵀ = M) :
    ∃ Λ : Finset ℝ, aeval M (Lagrange.nodal Λ id) = 0 := by
  have hH : M.IsHermitian := by
    rw [IsHermitian, conjTranspose_eq_transpose_of_trivial, hM]
  refine ⟨univ.image hH.eigenvalues, ?_⟩
  have hΛ : ∀ i, (Lagrange.nodal (univ.image hH.eigenvalues) id).eval (hH.eigenvalues i) = 0 :=
    fun i => Lagrange.eval_nodal_at_node (v := id) (mem_image_of_mem _ (mem_univ i))
  generalize Lagrange.nodal (univ.image hH.eigenvalues) id = p at hΛ ⊢
  have hs := hH.spectral_theorem
  set U : Matrix ι ι ℝ := (hH.eigenvectorUnitary : Matrix ι ι ℝ)
  have h1 : U * star U = 1 := Matrix.mem_unitaryGroup_iff.mp hH.eigenvectorUnitary.2
  have h2 : star U * U = 1 := Matrix.mem_unitaryGroup_iff'.mp hH.eigenvectorUnitary.2
  rw [hs, aeval_conj h1 h2, aeval_diagonal]
  have : (fun i => p.eval ((RCLike.ofReal ∘ hH.eigenvalues) i)) = 0 := by
    funext i
    simp only [Function.comp_apply, RCLike.ofReal_real_eq_id, id, Pi.zero_apply]
    exact hΛ i
  rw [this]
  rw [show diagonal (0 : ι → ℝ) = 0 from diagonal_zero, Matrix.mul_zero, Matrix.zero_mul]

end Generic

/-! ## 2. The representation and the weighted trace

The representation, the symmetry of its generators, the weighted trace and the identification
of every Markov tower with it hold over any commutative ring and live in
`QOU.Core.SpinChainSymmetric`. Here they are specialised to `ℝ`, `qi = q⁻¹`, `ε = δ⁻¹`. -/

section Rep

open QOU.Core.SpinChainSymmetric

variable {n : ℕ} {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)

/-- The spin-chain representation on `(Spin n → ℝ)`. -/
noncomputable def rep (n : ℕ) : TLFin ℝ δ n →ₐ[ℝ] Module.End ℝ (Spin n → ℝ) :=
  spinRepQ (mul_inv_cancel₀ hq.ne') hδ n

omit hq hδ in
variable (q) in
/-- The normalised weighted diagonal trace `X ↦ δ^{−(n+1)} Σ_τ w(τ) X(τ, τ)`. -/
noncomputable abbrev trM (δ : ℝ) (n : ℕ) : Module.End ℝ (Spin n → ℝ) →ₗ[ℝ] ℝ :=
  trS q q⁻¹ δ⁻¹ n

/-- **Every Markov tower at `(δ, δ⁻¹)` is the spin-chain weighted trace.** -/
theorem tau_eq_trM (T : MarkovTower δ δ⁻¹) (x : TLFin ℝ δ n) :
    T.τ n x = trM q δ n (rep hq hδ n x) :=
  tau_eq_trS (mul_inv_cancel₀ hq.ne') hδ
    (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv])))) T x

/-! ## The law of `S_n` -/

open QOU.Observations.QCltMarkovCumulantsGeneral

/-- The operator `S_n = Σ_i (e_i − δ⁻¹)` in the spin chain. -/
noncomputable def sMat (n : ℕ) : Module.End ℝ (Spin n → ℝ) := rep hq hδ n (S (δ := δ) δ⁻¹ n)

theorem mom_eq_trM (T : MarkovTower δ δ⁻¹) (k : ℕ) :
    mom T n k = trM q δ n (sMat hq hδ n ^ k) := by
  rw [mom, tau_eq_trM hq hδ T, map_pow, sMat]

include hq hδ in
theorem trM_one : trM q δ n 1 = 1 := trS_one (mul_inv_cancel₀ hq.ne') hδ
  (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))))

/-- `S_n` is annihilated by `Π_{λ∈Λ}(X − λ)` for `Λ` its eigenvalues: the spectral theorem for
the real symmetric matrix of `S_n` in the configuration basis. -/
theorem exists_ann : ∃ Λ : Finset ℝ, aeval (sMat hq hδ n) (Lagrange.nodal Λ id) = 0 := by
  have hT : (LinearMap.toMatrix' (sMat hq hδ n))ᵀ = LinearMap.toMatrix' (sMat hq hδ n) := by
    ext a b
    rw [transpose_apply, LinearMap.toMatrix'_apply, LinearMap.toMatrix'_apply]
    have h := isSymm_spinRepQ_S (n := n) (mul_inv_cancel₀ hq.ne') hδ δ⁻¹ b a
    simp only [entry] at h
    have e : ∀ c : Spin n, (fun j' => if j' = c then (1 : ℝ) else 0) = Pi.single c 1 :=
      fun c => funext fun j' => by simp [Pi.single_apply]
    rw [e, e]
    exact h.symm
  obtain ⟨Λ, h⟩ := exists_nodal_eq_zero hT
  refine ⟨Λ, LinearMap.toMatrixAlgEquiv'.injective ?_⟩
  rw [← aeval_algHom_apply, map_zero]
  exact h

theorem specWeight_nonneg {Λ : Finset ℝ} (hann : aeval (sMat hq hδ n) (Lagrange.nodal Λ id) = 0)
    {l : ℝ} (hl : l ∈ Λ) : 0 ≤ specWeight (trM q δ n) (sMat hq hδ n) Λ l := by
  set P := aeval (sMat hq hδ n) (Lagrange.basis Λ id l) with hP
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
  show 0 ≤ trS q q⁻¹ δ⁻¹ n P
  rw [trS_apply]
  have hδ0 : 0 ≤ δ⁻¹ := inv_nonneg.2
    (by linarith [two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))])
  exact mul_nonneg (pow_nonneg hδ0 _)
    (QOU.Core.SpinChainSymmetric.diagWeight_nonneg
      (isSymm_aeval (isSymm_spinRepQ_S (mul_inv_cancel₀ hq.ne') hδ _) _) hPP
      fun τ => (wt_pos hq (inv_pos.2 hq) τ).le)

end Rep

end QOU.Observations.QCltMarkovJonesSymmetric
