import QOU.Transcendental.Observations.QCltEsseenSharp.KolmogorovRateSharp
import QOU.Transcendental.Observations.QCltEsseenMarkov
import QOU.Transcendental.Observations.QCltEsseenMarkov.JonesKolmogorovRootProved

/-!
# Sharp (`n^{−1/2}`) Berry–Esseen bounds for the Temperley–Lieb generator sum

`QCltEsseenSharp.kolmogorov_atomic_sharp` applied to the finitely supported laws of `S_n`; the
`*_sharp` counterparts of the theorems of `QCltEsseenMarkov`. The bound
`kolBoundSharp δ ε n = 15·(24eA)³/(12 v^{3/2} √n)`, `A = AB δ ε`, `v = δε − ε²`, replaces
`kolBound δ ε n = 59·((24eA)³/(12 v^{3/2} √n))^{1/3}` (`n^{−1/6}`), and is `O(n^{−1/2})`.

* `kolmogorov_of_moments_atomic_sharp`: any law `Σ_λ w_λ δ_λ` with moments `τ_n(S_n^k)`.
* `jones_kolmogorov_proved_sharp`: `δ = q + q⁻¹`, `q > 0`.
* **`lawS_kolmogorov_proved_sharp`**: `lawS T n Λ` itself, `δ = q + q⁻¹`.
* `kolmogorov_graph_proved_sharp`, **`jones_kolmogorov_root_proved_sharp`**: `δ = 2cos(π/k)`,
  `k ≥ 4`.

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltEsseenSharpMarkov

open Polynomial MeasureTheory ProbabilityTheory Real Set
open QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov
open QOU.Observations.QCltBerryEsseenCited QOU.Observations.QCltMarkovSpectralMeasure
open QOU.Observations.QCltMarkovCumulantsGeneral QOU.Observations.QCltMarkovCumulantBound
open QOU.Observations.QCltMarkovTreeBound QOU.Observations.QCltMarkovTreeGraph
open QOU.Observations.QCltEsseenCharFun QOU.Observations.QCltEsseenKolmogorov
open QOU.Observations.QCltMarkovSecondMoment QOU.Observations.QCltEsseenSharp

/-- The sharp proved Kolmogorov bound for the Markov-trace law at level `n`:
`15 · (24eA)³ / (12 v^{3/2} √n)`, `A = AB δ ε`, `v = δε − ε²`; it is `O(n^{−1/2})`. -/
noncomputable def kolBoundSharp (δ ε : ℝ) (n : ℕ) : ℝ :=
  15 * ((24 * Real.exp 1 * AB δ ε) ^ 3 / (12 * √(δ * ε - ε ^ 2) ^ 3 * √(n : ℝ)))

/-- **Berry–Esseen-type bound from the moments alone, proved.** Any finitely supported law
`Σ_λ w_λ δ_λ` (`w ≥ 0`) whose moments are `τ_n(S_n^k)` satisfies
`|ℙ[X ≤ a√(nv)] − Φ(a)| ≤ kolBoundSharp δ ε n` for `n ≥ 1`, `v = δε − ε² > 0`. No cited
hypothesis: this replaces `QCltMarkovJonesPositivity.kolmogorov_of_moments` (at a weaker,
`n^{−1/6}`, rate). -/
theorem kolmogorov_of_moments_atomic_sharp {δ ε : ℝ} (T : MarkovTower δ ε) {n : ℕ} {Λ : Finset ℝ}
    {w : ℝ → ℝ} (hw : ∀ l ∈ Λ, 0 ≤ w l) (hmom : ∀ k : ℕ, ∫ x, x ^ k ∂(atomic Λ w) = mom T n k)
    (hn : 1 ≤ n) (hv : 0 < δ * ε - ε ^ 2) (a : ℝ) :
    |(atomic Λ w).real (Iic (a * √(n * (δ * ε - ε ^ 2)))) - (gaussianReal 0 1).real (Iic a)|
      ≤ kolBoundSharp δ ε n := by
  have h1 : ∑ l ∈ Λ, w l = 1 := by
    have := hmom 0
    simp only [pow_zero] at this
    rw [integral_atomic Λ w hw, mom_zero] at this
    simpa using this
  haveI := isProbabilityMeasure_atomic hw h1
  have hN : (0 : ℝ) < n := by exact_mod_cast hn
  have hA : 0 < AB δ ε := lt_of_lt_of_le one_pos one_le_AB
  have hexp : ∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) (atomic Λ w) :=
    fun t => integrable_atomic Λ w _
  have hmean : ∫ x, x ∂(atomic Λ w) = 0 := by
    have := hmom 1
    simp only [pow_one] at this
    rw [this, mom_one]
  have hvar : variance id (atomic Λ w) = n * (δ * ε - ε ^ 2) := by
    rw [variance_eq_integral measurable_id.aemeasurable]
    simp only [id]
    rw [hmean]
    simp only [sub_zero]
    rw [hmom 2, mom_two]
  have hcum : UniformCumulantBound (atomic Λ w) n 12 (AB δ ε) := by
    intro r hr
    rw [cumulant_eq_kap _ hexp r, show (fun k => ∫ x, x ^ k ∂(atomic Λ w)) = mom T n from
      funext hmom]
    exact abs_kap_mom_le_fmn_of_treeGraphBound T (treeGraphBound T) n r hr
  have key := kolmogorov_atomic_sharp hw h1 hN (by norm_num) hA hmean
    (by rw [hvar]; positivity) hcum a
  rw [hvar] at key
  refine key.trans (le_of_eq ?_)
  rw [kolBoundSharp]
  congr 1
  rw [C0, hvar, Real.sqrt_mul hN.le]
  have hsN := Real.sq_sqrt hN.le
  have hsN0 := Real.sqrt_pos.2 hN
  have hsv0 := Real.sqrt_pos.2 hv
  field_simp
  rw [hsN]
  ring

/-! ## The spin-chain law at `δ = q + q⁻¹ ≥ 2` -/

section Jones

open QOU.Observations.QCltMarkovJonesSymmetric

/-- **Berry–Esseen at the Jones parameter `δ = q + q⁻¹`, proved** (no `FMNCorollary30`). For
real `q > 0`, every Markov tower `T` at `(δ, δ⁻¹)` and every `n ≥ 1` there is a finitely
supported probability law with moments `τ_n(S_n^k)` whose distribution function at scale
`√(n v)`, `v = 1 − δ⁻²`, is within `kolBoundSharp δ δ⁻¹ n` of `Φ`. -/
theorem jones_kolmogorov_proved_sharp {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)
    (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBoundSharp δ δ⁻¹ n := by
  obtain ⟨Λ, hann⟩ := exists_ann hq hδ (n := n)
  set w := specWeight (trM q δ n) (sMat hq hδ n) Λ with hwdef
  have hpos : ∀ l ∈ Λ, 0 ≤ w l := fun l hl => specWeight_nonneg hq hδ hann hl
  have hmom : ∀ k : ℕ, ∫ x, x ^ k ∂(atomic Λ w) = mom T n k := fun k => by
    have := specMeasure_moment (trM q δ n) hann hpos k
    rw [QOU.Core.SpinChainSymmetric.mom_eq_trS (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv])))) T]
    exact this
  have hP : IsProbabilityMeasure (atomic Λ w) :=
    specMeasure_isProb _ hann (QOU.Core.SpinChainSymmetric.trS_one (mul_inv_cancel₀ hq.ne') hδ
      (mul_inv_cancel₀ (delta_ne_zero hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))))) hpos
  exact ⟨atomic Λ w, hP, fun t => integrable_atomic Λ w _, hmom,
    fun a => kolmogorov_of_moments_atomic_sharp (n := n) T hpos hmom hn
      ((by
          have h2δ := two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))
          exact QOU.Observations.QCltMarkovJonesPositivity.jones_variance_pos h2δ
            (mul_inv_cancel₀ (ne_of_gt (by linarith))))) a⟩

end Jones

/-! ## `lawS` itself, at `δ = q + q⁻¹` (via faithfulness) -/

section LawS

open QOU.Observations.QCltMarkovJonesSymmetric QOU.Observations.QCltMarkovJonesLawS
open QOU.Observations.QCltMarkovJonesFaithful QOU.Observations.QCltMarkovJonesPositivity

/-- **`lawS_kolmogorov_unconditional` without `hFMN`.** For `q > 0`, `δ = q + q⁻¹`, every
Markov trace `T` at `(δ, δ⁻¹)` and `n ≥ 1`, there is a finite `Λ` annihilating `S_n` in
`TL_{n+1}(δ)`; `lawS T n Λ` is a probability law with moments `τ_n(S_n^k)`, and its
distribution function at scale `√(n v)`, `v = 1 − δ⁻²`, is within `kolBoundSharp δ δ⁻¹ n` of `Φ`. -/
theorem lawS_kolmogorov_proved_sharp {q : ℝ} (hq : 0 < q) {δ : ℝ} (hδ : δ = q + q⁻¹)
    (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ Λ : Finset ℝ, aeval (S (δ := δ) δ⁻¹ n) (Lagrange.nodal Λ id) = 0 ∧
      IsProbabilityMeasure (lawS T n Λ) ∧ (∀ k : ℕ, ∫ x, x ^ k ∂(lawS T n Λ) = mom T n k) ∧
      ∀ a : ℝ, |(lawS T n Λ).real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBoundSharp δ δ⁻¹ n := by
  obtain ⟨Λ, hΛ⟩ := exists_ann_TLFin hq hδ n
  have hpos := wS_nonneg_jones hq hδ T hΛ
  have hmom := lawS_moment hΛ hpos
  exact ⟨Λ, hΛ, lawS_isProb_jones hq hδ T hΛ, hmom, fun a =>
    kolmogorov_of_moments_atomic_sharp (Λ := Λ) (w := wS T n Λ) T hpos hmom hn
      ((by
          have h2δ := two_le_delta hq hq.ne'.isUnit (hδ.trans (by rw [Ring.inverse_eq_inv]))
          exact jones_variance_pos h2δ
            (mul_inv_cancel₀ (ne_of_gt (by linarith))))) a⟩

end LawS

/-! ## The path-model law at `δ = 2cos(π/k)` -/

section Root

open QOU.Observations.QCltMarkovJonesRoot

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A]
  (hA : ∀ a b, A a b → A b a) {ν : V → ℝ} {δ : ℝ} (hν : ∀ a, 0 < ν a)
  (heig : ∀ a, ∑ x ∈ Finset.univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2) {n : ℕ}

include hA hν heig in
/-- **`kolmogorov_graph` without `hFMN`**: for `δ > 1` with a positive graph eigenvector. -/
theorem kolmogorov_graph_proved_sharp (v₀ : V) (hδ : 1 < δ) (T : MarkovTower δ δ⁻¹) (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ k : ℕ, ∫ x, x ^ k ∂μ = mom T n k) ∧
      ∀ a : ℝ, |μ.real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBoundSharp δ δ⁻¹ n := by
  have hδ0 : 0 < δ := by linarith
  obtain ⟨Λ, hann⟩ := exists_annP hA hν heig (n := n)
  set w := specWeight (trM ν δ v₀ n) (sMatP hA hν heig n) Λ with hwdef
  have hpos : ∀ l ∈ Λ, 0 ≤ w l := fun l hl => specWeight_nonnegP hA hν heig v₀ hδ0 hann hl
  have hmom : ∀ k : ℕ, ∫ x, x ^ k ∂(atomic Λ w) = mom T n k := fun k => by
    have := specMeasure_moment (trM ν δ v₀ n) hann hpos k
    rw [mom_eq_trM hA hν heig v₀ hδ0.ne' T]
    exact this
  have hP : IsProbabilityMeasure (atomic Λ w) :=
    specMeasure_isProb _ hann (trM_one hA hν heig v₀ hδ0.ne') hpos
  exact ⟨atomic Λ w, hP, fun t => integrable_atomic Λ w _, hmom,
    fun a => kolmogorov_of_moments_atomic_sharp (n := n) T hpos hmom hn
      (variance_pos_of_one_lt hδ) a⟩

/-- **`jones_kolmogorov_root` without `hFMN`.** At `δ = 2cos(π/k)`, `k ≥ 4`, for every Markov
tower `T` at `(δ, δ⁻¹)` and `n ≥ 1` there is a finitely supported probability law with
moments `τ_n(S_n^j)` whose distribution function at scale `√(n v)` is within
`kolBoundSharp δ δ⁻¹ n` of `Φ`. -/
theorem jones_kolmogorov_root_proved_sharp {k : ℕ} (hk : 4 ≤ k) {δ : ℝ}
    (hδ : δ = 2 * Real.cos (π / k)) (T : MarkovTower δ δ⁻¹) {n : ℕ} (hn : 1 ≤ n) :
    ∃ μ : Measure ℝ, IsProbabilityMeasure μ ∧
      (∀ t : ℝ, Integrable (fun x => Real.exp (t * x)) μ) ∧
      (∀ j : ℕ, ∫ x, x ^ j ∂μ = mom T n j) ∧
      ∀ a : ℝ, |μ.real (Iic (a * √(n * (δ * δ⁻¹ - δ⁻¹ ^ 2))))
          - (gaussianReal 0 1).real (Iic a)| ≤ kolBoundSharp δ δ⁻¹ n := by
  have h1 : 1 < δ := hδ ▸ one_lt_two_cos hk
  subst hδ
  exact kolmogorov_graph_proved_sharp (A := adjFin (n := k - 1)) adjFin_symm' nuA_pos
    (nuA_eig (by omega)) ⟨0, by omega⟩ h1 T hn

end Root

end QOU.Observations.QCltEsseenSharpMarkov
