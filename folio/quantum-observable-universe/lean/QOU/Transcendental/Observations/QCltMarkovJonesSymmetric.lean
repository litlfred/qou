import HeckeTemperleyLieb.TLSpinChainMarkovTrace
import QOU.Observations.QCltMarkovShift
import QOU.Transcendental.Observations.QCltMarkovSpectralMeasure
import Mathlib.LinearAlgebra.Matrix.Spectrum

/-!
# The spin-chain Markov trace at real `q > 0`: symmetric matrices and a positive trace

`TLSpinChainMarkov.spinMarkovTower` is a Markov trace on the Temperley–Lieb tower at
`δ = q + q⁻¹`, `ε = δ⁻¹`, built from the `U_q(sl₂)` spin chain on `(K²)^{⊗(n+1)}`. Over `ℝ` with
`q > 0`, in the basis of spin configurations `τ : Fin (n+1) → Fin 2`:

* `toMatrix'_Eq_transpose`: each generator `Eq q i` has a **symmetric** matrix (its block on
  `span(|01⟩, |10⟩)` at sites `i, i+1` is `[[q, −1], [−1, q⁻¹]]`), so `rep_S_transpose`: the
  matrix `sMat` of `S_n = Σ_i (e_i − δ⁻¹)` is real symmetric.
* `trM`: the weighted diagonal trace `X ↦ δ^{−(n+1)} Σ_τ w(τ) X_{ττ}`, `w(τ) = Π_t g(τ_t) > 0`
  (`wt_pos`). `tau_eq_trM`: **every** `T : MarkovTower δ δ⁻¹` is `trM ∘ rep` (by `tau_ext`).
* `exists_ann`: `sMat` is annihilated by `Π_{λ∈Λ}(X − λ)` for `Λ` its eigenvalues
  (`exists_nodal_eq_zero`, from the spectral theorem).
* `specWeight_nonneg`: every spectral weight `trM(P_λ)` of `sMat` is `≥ 0`, since `P_λ` is a
  symmetric idempotent and `Σ_τ w(τ) P_{ττ} = Σ_{τ,σ} w(τ) P_{τσ}² ≥ 0` (`diagWeight_nonneg`).

This is the matrix side of Jones positivity for `δ ≥ 2`. The law it yields, and the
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

/-! ## 1. Generic facts about real symmetric matrices -/

section Generic

variable {ι : Type*} [Fintype ι] [DecidableEq ι]

theorem conj_pow {U V D : Matrix ι ι ℝ} (h1 : U * V = 1) (h2 : V * U = 1) (k : ℕ) :
    (U * D * V) ^ k = U * D ^ k * V := by
  induction k with
  | zero => simp [h1]
  | succ k ih =>
    rw [pow_succ, ih, pow_succ]
    calc U * D ^ k * V * (U * D * V) = U * D ^ k * (V * U) * D * V := by
          simp only [Matrix.mul_assoc]
      _ = U * (D ^ k * D) * V := by rw [h2, Matrix.mul_one]; simp only [Matrix.mul_assoc]

theorem aeval_conj {U V D : Matrix ι ι ℝ} (h1 : U * V = 1) (h2 : V * U = 1) (p : ℝ[X]) :
    aeval (U * D * V) p = U * aeval D p * V := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add, map_add, hp, hr, Matrix.mul_add, Matrix.add_mul]
  | monomial k a =>
    rw [aeval_monomial, aeval_monomial, conj_pow h1 h2]
    simp only [Algebra.algebraMap_eq_smul_one, Matrix.smul_mul, Matrix.one_mul, Matrix.mul_smul]

theorem aeval_diagonal (d : ι → ℝ) (p : ℝ[X]) :
    aeval (diagonal d) p = diagonal (fun i => p.eval (d i)) := by
  have h := aeval_algHom_apply (diagonalAlgHom ℝ (n := ι) (α := ℝ)) d p
  simp only [diagonalAlgHom_apply] at h
  rw [h, aeval_pi_apply]
  rfl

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

theorem aeval_transpose {M : Matrix ι ι ℝ} (hM : Mᵀ = M) (p : ℝ[X]) :
    (aeval M p)ᵀ = aeval M p := by
  induction p using Polynomial.induction_on' with
  | add p r hp hr => rw [map_add, transpose_add, hp, hr]
  | monomial k a =>
    rw [aeval_monomial, Algebra.algebraMap_eq_smul_one, Matrix.smul_mul, Matrix.one_mul,
      transpose_smul, transpose_pow, hM]

omit [DecidableEq ι] in
theorem diagWeight_nonneg {P : Matrix ι ι ℝ} (hT : Pᵀ = P) (hI : P * P = P) {w : ι → ℝ}
    (hw : ∀ i, 0 ≤ w i) : 0 ≤ ∑ i, w i * P i i := by
  refine sum_nonneg fun i _ => mul_nonneg (hw i) ?_
  have h : P i i = ∑ j, P i j * P i j := by
    conv_lhs => rw [← hI]
    rw [mul_apply]
    refine sum_congr rfl fun j _ => ?_
    have := congrFun (congrFun hT j) i
    simp only [transpose_apply] at this
    rw [this]
  rw [h]
  exact sum_nonneg fun j _ => mul_self_nonneg _

end Generic

/-! ## 2. The spin-chain generators have symmetric matrices -/

section SpinSymm

variable {n : ℕ}

theorem put_self (τ : Spin n) (i : Fin n) : put τ i (τ i.castSucc) (τ i.succ) = τ := by
  funext t
  simp only [put, Function.update_apply]
  split_ifs with h1 h2 <;> simp_all

theorem put_eq_iff (a b : Spin n) (i : Fin n) (x y : Fin 2) :
    put a i x y = b ↔
      (b i.castSucc = x ∧ b i.succ = y ∧ put b i (a i.castSucc) (a i.succ) = a) := by
  constructor
  · rintro rfl
    refine ⟨put_castSucc _ _ _ _, put_succ _ _ _ _, ?_⟩
    rw [put_put, put_self]
  · rintro ⟨hx, hy, h⟩
    rw [← h, put_put, ← hx, ← hy, put_self]

theorem put_agree_comm (a b : Spin n) (i : Fin n) :
    put b i (a i.castSucc) (a i.succ) = a ↔ put a i (b i.castSucc) (b i.succ) = b := by
  rw [put_eq_iff a b i]
  simp

theorem toMatrix'_Eq_apply (q : ℝ) (i : Fin n) (a b : Spin n) :
    LinearMap.toMatrix' (Eq q i) a b =
      aq q (a i.castSucc) (a i.succ) *
        (q * (if put a i 0 1 = b then 1 else 0) - (if put a i 1 0 = b then 1 else 0)) := by
  rw [LinearMap.toMatrix'_apply, Eq_apply]

theorem toMatrix'_Eq_transpose {q : ℝ} (hq : q ≠ 0) (i : Fin n) :
    (LinearMap.toMatrix' (Eq q i))ᵀ = LinearMap.toMatrix' (Eq q i) := by
  ext a b
  rw [transpose_apply, toMatrix'_Eq_apply, toMatrix'_Eq_apply]
  simp only [put_eq_iff b a i 0 1, put_eq_iff b a i 1 0, put_eq_iff a b i 0 1,
    put_eq_iff a b i 1 0, put_agree_comm a b i]
  by_cases hR : put a i (b i.castSucc) (b i.succ) = b
  · simp only [hR, and_true]
    generalize a i.castSucc = x, a i.succ = y, b i.castSucc = z, b i.succ = w
    fin_cases x <;> fin_cases y <;> fin_cases z <;> fin_cases w <;> simp [aq] <;> field_simp
  · simp [hR]
end SpinSymm

/-! ## 3. The matrix representation and the weighted trace -/

section Rep

variable {n : ℕ} {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)

omit hq in
theorem two_le_delta (hq : 0 < q) (hδ : δ = q + q⁻¹) : 2 ≤ δ := by
  have h : q + q⁻¹ - 2 = (q - 1) ^ 2 / q := by field_simp; ring
  have : 0 ≤ (q - 1) ^ 2 / q := by positivity
  linarith

include hq hδ in
theorem delta_ne_zero : δ ≠ 0 := by
  have := two_le_delta hq hδ; linarith

/-- The spin-chain representation, as real matrices in the configuration basis. -/
noncomputable def rep (n : ℕ) : TLFin ℝ δ n →ₐ[ℝ] Matrix (Spin n) (Spin n) ℝ :=
  (LinearMap.toMatrixAlgEquiv' : Module.End ℝ (Spin n → ℝ) ≃ₐ[ℝ] _).toAlgHom.comp
    (spinRepQ q hq.ne' hδ n)

theorem rep_e (i : Fin n) :
    rep hq hδ n (e ℝ δ adjFin i) = LinearMap.toMatrix' (Eq q i) := by
  simp only [rep, AlgHom.comp_apply, spinRepQ_e]
  rfl

theorem rep_e_transpose (i : Fin n) :
    (rep hq hδ n (e ℝ δ adjFin i))ᵀ = rep hq hδ n (e ℝ δ adjFin i) := by
  rw [rep_e]; exact toMatrix'_Eq_transpose hq.ne' i

theorem rep_S_transpose (ε : ℝ) :
    (rep hq hδ n (S (δ := δ) ε n))ᵀ = rep hq hδ n (S (δ := δ) ε n) := by
  simp only [S, QOU.Observations.QCltMarkovSecondMoment.X, map_sum, map_sub, AlgHom.commutes,
    transpose_sum, transpose_sub]
  refine sum_congr rfl fun i _ => ?_
  rw [gen, rep_e_transpose, Algebra.algebraMap_eq_smul_one, transpose_smul, transpose_one]

omit hq hδ in
variable (q) in
/-- The normalised weighted diagonal trace `X ↦ δ^{−(n+1)} Σ_τ w(τ) X_{ττ}`. -/
noncomputable def trM (δ : ℝ) (n : ℕ) : Matrix (Spin n) (Spin n) ℝ →ₗ[ℝ] ℝ where
  toFun X := (δ⁻¹) ^ (n + 1) * ∑ τ, wt q τ * X τ τ
  map_add' X Y := by
    simp only [Matrix.add_apply, mul_add, sum_add_distrib]
  map_smul' c X := by
    simp only [Matrix.smul_apply, smul_eq_mul, RingHom.id_apply, mul_sum]
    exact sum_congr rfl fun _ _ => by ring

theorem trM_rep (x : TLFin ℝ δ n) :
    trM q δ n (rep hq hδ n x) =
      (spinMarkovTower q hq.ne' hδ (delta_ne_zero hq hδ)).τ n x := by
  show (δ⁻¹) ^ (n + 1) * ∑ τ, wt q τ * LinearMap.toMatrix' (spinRepQ q hq.ne' hδ n x) τ τ = _
  show _ = (δ⁻¹) ^ (n + 1) * ∑ τ, wt q τ * (spinRepQ q hq.ne' hδ n x) (Pi.single τ 1) τ
  congr 1

/-- **Every Markov tower at `(δ, δ⁻¹)` is the spin-chain weighted matrix trace.** -/
theorem tau_eq_trM (T : MarkovTower δ δ⁻¹) (x : TLFin ℝ δ n) :
    T.τ n x = trM q δ n (rep hq hδ n x) := by
  rw [trM_rep, tau_ext T]

omit hq hδ in
theorem wt_pos (hq : 0 < q) (τ : Spin n) : 0 < wt q τ :=
  prod_pos fun t _ => by unfold g; split_ifs <;> positivity


/-! ## The law of `S_n` -/

open QOU.Observations.QCltMarkovCumulantsGeneral

/-- The matrix of `S_n = Σ_i (e_i − δ⁻¹)` in the spin chain. -/
noncomputable def sMat (n : ℕ) : Matrix (Spin n) (Spin n) ℝ := rep hq hδ n (S (δ := δ) δ⁻¹ n)

theorem mom_eq_trM (T : MarkovTower δ δ⁻¹) (k : ℕ) :
    mom T n k = trM q δ n (sMat hq hδ n ^ k) := by
  rw [mom, tau_eq_trM hq hδ T, map_pow, sMat]

include hq hδ in
theorem trM_one : trM q δ n 1 = 1 := by
  rw [← map_one (rep hq hδ n), trM_rep, tau_one]

theorem exists_ann : ∃ Λ : Finset ℝ, aeval (sMat hq hδ n) (Lagrange.nodal Λ id) = 0 :=
  exists_nodal_eq_zero (rep_S_transpose hq hδ _)

theorem specWeight_nonneg {Λ : Finset ℝ} (hann : aeval (sMat hq hδ n) (Lagrange.nodal Λ id) = 0)
    {l : ℝ} (hl : l ∈ Λ) : 0 ≤ specWeight (trM q δ n) (sMat hq hδ n) Λ l := by
  set P := aeval (sMat hq hδ n) (Lagrange.basis Λ id l) with hP
  have hPT : Pᵀ = P := aeval_transpose (rep_S_transpose hq hδ _) _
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
  show 0 ≤ (δ⁻¹) ^ (n + 1) * ∑ τ, wt q τ * P τ τ
  have hδ0 : 0 ≤ δ⁻¹ := inv_nonneg.2 (by linarith [two_le_delta hq hδ])
  exact mul_nonneg (pow_nonneg hδ0 _) (diagWeight_nonneg hPT hPP fun τ => (wt_pos hq τ).le)

end Rep

end QOU.Observations.QCltMarkovJonesSymmetric
