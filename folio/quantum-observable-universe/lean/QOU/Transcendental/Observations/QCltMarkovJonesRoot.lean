import QOU.Observations.QCltMarkovJonesRootPath
import QOU.Transcendental.Observations.QCltMarkovJonesPositivity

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

* `FMNCorollary30` stays a cited hypothesis, as in `jones_kolmogorov`.
* `hann` for `S_n` inside `TL_{n+1}(δ)` is not proved (not needed for the law).
* Values `δ ∈ (1, 2)` other than `2cos(π/k)` are not covered (Jones: no positive Markov trace
  exists there; `kolmogorov_graph` needs a graph eigenvector, which forces these values).

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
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
  rw [LinearMap.toMatrix'_apply]
  try rw [this]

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

include hA hν heig in
open MeasureTheory in
/-- **Positivity, as a law.** For a graph with a positive vector `ν` such that
`Σ_{x ∼ a} ν_x² = δ ν_a²` (`δ > 0`), every Markov tower at `(δ, δ⁻¹)` and every `n`, there is
a finitely supported probability law on `ℝ` whose moments are `τ_n(S_n^k)`. -/
theorem exists_law_graph (v₀ : V) (hδ : 0 < δ) (T : MarkovTower δ δ⁻¹) (n : ℕ) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
      ∧ (∀ k : ℕ, Integrable (fun x => x ^ k) μ) ∧ ∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k := by
  obtain ⟨Λ, hann⟩ := exists_annP hA hν heig (n := n)
  have hpos := fun l (hl : l ∈ Λ) => specWeight_nonnegP hA hν heig v₀ hδ hann hl
  refine ⟨specMeasure (trM ν δ v₀ n) (sMatP hA hν heig n) Λ,
    specMeasure_isProb _ hann (trM_one hA hν heig v₀ hδ.ne') hpos, fun t => specMeasure_exp _ t,
    fun k => integrable_atomic _ _ _, fun k => ?_⟩
  rw [specMeasure_moment _ hann hpos, mom_eq_trM hA hν heig v₀ hδ.ne' T]

theorem variance_pos_of_one_lt (hδ : 1 < δ) : 0 < δ * δ⁻¹ - δ⁻¹ ^ 2 := by
  have h0 : δ ≠ 0 := by linarith
  rw [mul_inv_cancel₀ h0]
  have h1 : δ⁻¹ < 1 := inv_lt_one_of_one_lt₀ hδ
  have h2 : 0 < δ⁻¹ := inv_pos.2 (by linarith)
  nlinarith

open MeasureTheory ProbabilityTheory QOU.Observations.QCltBerryEsseenCited
  QOU.Observations.QCltMarkovCumulantBound in
include hA hν heig in
/-- **Berry–Esseen from a positive graph eigenvector**, modulo the cited `FMNCorollary30`: for
`δ > 1` admitting a graph with a positive vector `ν`, `Σ_{x ∼ a} ν_x² = δ ν_a²`, every Markov
tower at `(δ, δ⁻¹)` and every `n ≥ 1`, the bound of `jones_kolmogorov` holds. -/
theorem kolmogorov_graph (hFMN : FMNCorollary30) (v₀ : V) (hδ : 1 < δ) (T : MarkovTower δ δ⁻¹)
    (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  obtain ⟨μ, hμ, hexp, -, hmom⟩ := exists_law_graph hA hν heig v₀ (by linarith) T n
  exact ⟨μ, hμ, hexp, hmom, QOU.Observations.QCltMarkovJonesPositivity.kolmogorov_of_moments
    hFMN T μ hexp hmom hn (variance_pos_of_one_lt hδ)⟩

end Graph

/-! ## 2. The `A_{k−1}` graph and `δ = 2 cos(π/k)` -/

section Root

open Real

/-- `s_j = sin(jπ/k)`. -/
noncomputable def sk (k j : ℕ) : ℝ := Real.sin (j * π / k)

theorem sk_zero (k : ℕ) : sk k 0 = 0 := by simp [sk]

theorem sk_self {k : ℕ} (hk : k ≠ 0) : sk k k = 0 := by
  unfold sk
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk
  rw [show (k : ℝ) * π / k = π by field_simp]
  exact Real.sin_pi

theorem sk_pos {k j : ℕ} (hj0 : 0 < j) (hjk : j < k) : 0 < sk k j := by
  have hk : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  apply Real.sin_pos_of_pos_of_lt_pi
  · have : (0 : ℝ) < j := by exact_mod_cast hj0
    positivity
  · rw [div_lt_iff₀ hk]
    have : (j : ℝ) < k := by exact_mod_cast hjk
    nlinarith [Real.pi_pos]

theorem sk_rec (k j : ℕ) : sk k j + sk k (j + 2) = 2 * Real.cos (π / k) * sk k (j + 1) := by
  unfold sk
  have h1 : (j : ℝ) * π / k = ((j + 1 : ℕ) : ℝ) * π / k - π / k := by push_cast; ring
  have h2 : ((j + 2 : ℕ) : ℝ) * π / k = ((j + 1 : ℕ) : ℝ) * π / k + π / k := by push_cast; ring
  rw [h1, h2, Real.sin_sub, Real.sin_add]
  ring

/-- The Perron–Frobenius amplitude on vertex `j` of `A_{k−1}` (height `j + 1`). -/
noncomputable def nuA (k : ℕ) (j : Fin (k - 1)) : ℝ := √(sk k (j.val + 1))

theorem nuA_pos {k : ℕ} (j : Fin (k - 1)) : 0 < nuA k j :=
  Real.sqrt_pos.2 (sk_pos (by omega) (by omega))

theorem nuA_sq {k : ℕ} (j : Fin (k - 1)) : nuA k j ^ 2 = sk k (j.val + 1) :=
  Real.sq_sqrt (sk_pos (by omega) (by omega)).le

theorem adjFin_symm' {m : ℕ} (a b : Fin m) : adjFin a b → adjFin b a := adjFin_symm.1

/-- **The `A_{k−1}` eigen-relation**: `Σ_{x ∼ a} ν_x² = 2cos(π/k) ν_a²`. -/
theorem nuA_eig {k : ℕ} (hk : 2 ≤ k) (a : Fin (k - 1)) :
    ∑ x ∈ univ.filter (adjFin a), nuA k x ^ 2 = 2 * Real.cos (π / k) * nuA k a ^ 2 := by
  simp only [nuA_sq]
  rw [Finset.sum_filter]
  have hsplit : ∀ x : Fin (k - 1), (if adjFin a x then sk k (x.val + 1) else 0) =
      (if x.val = a.val + 1 then sk k (x.val + 1) else 0) +
        (if x.val + 1 = a.val then sk k (x.val + 1) else 0) := by
    intro x
    repeat' split
    all_goals first | (exfalso; unfold adjFin at *; omega) | simp
  rw [sum_congr rfl fun x _ => hsplit x, sum_add_distrib,
    Fin.sum_univ_eq_sum_range (fun j => if j = a.val + 1 then sk k (j + 1) else 0),
    Fin.sum_univ_eq_sum_range (fun j => if j + 1 = a.val then sk k (j + 1) else 0),
    sum_ite_eq' (range (k - 1)) (a.val + 1) (fun j => sk k (j + 1))]
  have hup : (if a.val + 1 ∈ range (k - 1) then sk k (a.val + 1 + 1) else 0) =
      sk k (a.val + 2) := by
    split_ifs with h
    · rfl
    · have : a.val + 2 = k := by rw [mem_range] at h; omega
      rw [this, sk_self (by omega)]
  have hdown : ∑ j ∈ range (k - 1), (if j + 1 = a.val then sk k (j + 1) else 0) = sk k a.val := by
    rcases Nat.eq_zero_or_pos a.val with h0 | h0
    · rw [h0, sk_zero]
      exact sum_eq_zero fun j _ => if_neg (by omega)
    · rw [sum_congr rfl fun j _ => show (if j + 1 = a.val then sk k (j + 1) else 0) =
          (if j = a.val - 1 then sk k (j + 1) else 0) from by
            congr 1; exact propext ⟨fun h => by omega, fun h => by omega⟩]
      rw [sum_ite_eq' (range (k - 1)) (a.val - 1) (fun j => sk k (j + 1)),
        if_pos (mem_range.2 (by omega))]
      congr 1; omega
  rw [hup, hdown, add_comm, sk_rec]

theorem two_cos_pos {k : ℕ} (hk : 3 ≤ k) : 0 < 2 * Real.cos (π / k) := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have : π / k < π / 2 := by
    apply div_lt_div_of_pos_left Real.pi_pos (by norm_num)
    exact_mod_cast (by omega : 2 < k)
  have := Real.cos_pos_of_mem_Ioo ⟨by linarith [div_pos Real.pi_pos hk'], this⟩
  linarith

theorem one_lt_two_cos {k : ℕ} (hk : 4 ≤ k) : 1 < 2 * Real.cos (π / k) := by
  have hk' : (0 : ℝ) < k := by exact_mod_cast (by omega : 0 < k)
  have hlt : π / k < π / 3 := by
    apply div_lt_div_of_pos_left Real.pi_pos (by norm_num)
    exact_mod_cast (by omega : 3 < k)
  have := Real.cos_lt_cos_of_nonneg_of_le_pi (div_pos Real.pi_pos hk').le
    (by linarith [Real.pi_pos]) hlt
  rw [Real.cos_pi_div_three] at this
  linarith

open MeasureTheory in
/-- **Jones positivity at `δ = 2cos(π/k)`, as a law.** For `k ≥ 3`, every Markov tower at
`(δ, δ⁻¹)` and every `n`, there is a finitely supported probability law on `ℝ` whose moments
are `τ_n(S_n^k)` (the spectral law of `S_n` in the `A_{k−1}` path representation). -/
theorem exists_law_root {k : ℕ} (hk : 3 ≤ k) {δ : ℝ} (hδ : δ = 2 * Real.cos (π / k))
    (T : MarkovTower δ δ⁻¹) (n : ℕ) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧ (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ)
      ∧ (∀ j : ℕ, Integrable (fun x => x ^ j) μ) ∧ ∀ j : ℕ, ∫ x, x ^ j ∂μ = mom T n j := by
  subst hδ
  exact exists_law_graph (A := adjFin (n := k - 1)) adjFin_symm' nuA_pos
    (nuA_eig (by omega)) ⟨0, by omega⟩ (two_cos_pos hk) T n

open MeasureTheory ProbabilityTheory QOU.Observations.QCltBerryEsseenCited
  QOU.Observations.QCltMarkovCumulantBound in
/-- **Berry–Esseen at the discrete Jones values `δ = 2cos(π/k)`, `k ≥ 4`**, modulo the cited
`FMNCorollary30`, with `ε = δ⁻¹`: for every Markov tower `T` and every `n ≥ 1` there is a
probability law on `ℝ` with moments `τ_n(S_n^k)` whose distribution function at scale
`√(n v)`, `v = 1 − δ⁻² > 0`, is within `76.36·A³/(√(v/12))³·√(12/n)` of `Φ` — the right-hand
side of `jones_kolmogorov`. -/
theorem jones_kolmogorov_root (hFMN : FMNCorollary30) {k : ℕ} (hk : 4 ≤ k) {δ : ℝ}
    (hδ : δ = 2 * Real.cos (π / k)) (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ j : ℕ, ∫ x, x ^ j ∂μ = mom T n j) ∧
      ∀ a : ℝ, |μ.real (Set.Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Set.Iic a)|
        ≤ (7636 / 100 : ℝ) * AB δ δ⁻¹ ^ 3 / (√((δ * δ⁻¹ - δ⁻¹ ^ 2) / 12)) ^ 3 * √(12 / n) := by
  have h1 : 1 < δ := hδ ▸ one_lt_two_cos hk
  subst hδ
  exact kolmogorov_graph (A := adjFin (n := k - 1)) adjFin_symm' nuA_pos
    (nuA_eig (by omega)) hFMN ⟨0, by omega⟩ h1 T hn

/-- **`hpos` at `δ = 2cos(π/k)`**: whenever `S_n ∈ TL_{n+1}(δ)` is annihilated by
`Π_{λ∈Λ}(X − λ)`, every spectral weight `τ_n(P_λ)` is `≥ 0`. -/
theorem wS_nonneg_root {k : ℕ} (hk : 3 ≤ k) {δ : ℝ} (hδ : δ = 2 * Real.cos (π / k))
    (T : MarkovTower δ δ⁻¹) {n : ℕ} {Λ : Finset ℝ}
    (hann : aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0) :
    ∀ l ∈ Λ, 0 ≤ wS T n Λ l := by
  obtain ⟨μ, -, -, hint, hmom⟩ := exists_law_root hk hδ T n
  intro l hl
  exact specWeight_nonneg_of_law (T.τ n) hann μ hint hmom hl

end Root

end QOU.Observations.QCltMarkovJonesRoot
