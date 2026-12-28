import BraidKnotOctonion.HeckeContentCasimir
import Mathlib.Analysis.SpecialFunctions.ExpDeriv
import Mathlib.Analysis.Calculus.MeanValue

/-!
# The heat equation of the content-Casimir element on `H_n(q)`, every item

`q > 0` is real, `Δ = Σ_λ μ_λ e_λ` is the content-Casimir element of `H_n(q)`, `n = m + 1`. The equation `u' = -Δ u`, `u(0) = u₀`
has exactly one solution `ℝ → H_n(q)`, the finite sum `Σ_λ e^{-μ_λ t} e_λ u₀`. The algebra is finite-dimensional, so the
derivative is taken in every linear coordinate, and no norm has to be chosen.

Archimedean step: T1 hecke_heat_every_item

Ref: [leitner2026] prop:q-heat-kernel-spectral-decomposition
-/

set_option autoImplicit false

namespace QOU.Core.HeckeTowerRates.HeckeBlocks

open QOU.SchurWeyl QOU.BraidKnot QOU.Mathlib QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.UniformSplitting
  QOU.SchurWeyl.HashBlock QOU.SchurWeyl.ContentCasimir

theorem qIntUnits_of_pos {q : ℝˣ} (hq : 0 < (q : ℝ)) (n : ℕ) : QIntUnits q n := fun k hk _ =>
  (Finset.sum_pos (fun i _ => pow_pos (pow_pos hq 2) i) (Finset.nonempty_range_iff.mpr (by omega))).ne'.isUnit

variable {q : ℝˣ} {m : ℕ}

/-- `u(t) = Σ_λ e^{-μ_λ t} e_λ u₀`. -/
noncomputable def flow (h : QIntUnits q (m + 1)) (u₀ : Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m) (t : ℝ) :
    Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m :=
  ∑ lam, Real.exp (-(eig q (partitionShape lam) * t)) • (blockIdem h lam * u₀)

theorem casimir_mul_flow (h : QIntUnits q (m + 1)) (u₀ : Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m) (t : ℝ) :
    casimir h * flow h u₀ t = ∑ lam, (Real.exp (-(eig q (partitionShape lam) * t)) * eig q (partitionShape lam)) •
      (blockIdem h lam * u₀) := by
  rw [flow, Finset.mul_sum]
  refine Finset.sum_congr rfl fun lam _ => ?_
  rw [mul_smul_comm, ← mul_assoc, casimir_mul_blockIdem, smul_mul_assoc, smul_smul]

/-- **The heat equation on the blocks of `H_n(q)`, every item.** Let `q > 0` be real.

1. The `e_λ` are orthogonal idempotents with the sum `1`; `e_λ` acts as `1` on the block of `λ` and as `0` on the others; and
   `Δ` acts on the block of `λ` as `μ_λ = Σ [c][c+1]`.
2. `u(t) = Σ_λ e^{-μ_λ t} e_λ u₀` satisfies `u(0) = u₀` and `u' = -Δ u`.
3. It is the only solution.
4. Weights `d_λ` with `Σ_λ d_λ e_λ = 1` satisfy `d_λ e_λ = e_λ`. -/
theorem hecke_heat_every_item (hq : 0 < (q : ℝ)) :
    let h : QIntUnits q (m + 1) := qIntUnits_of_pos hq (m + 1)
    ((∀ lam nu, blockIdem h lam * blockIdem h nu = if lam = nu then blockIdem h lam else 0) ∧
      (∑ lam, blockIdem h lam = 1) ∧
      (∀ lam nu, rep h (partitionShape nu) (blockIdem h lam) = if nu = lam then 1 else 0) ∧
      (∀ lam : Nat.Partition (m + 1), rep h (partitionShape lam) (casimir h)
        = (∑ c ∈ (partitionShape lam).cells, symInt q (SeminormalGeneral.cont c) * symInt q (SeminormalGeneral.cont c + 1)) • 1)) ∧
    (∀ u₀, flow h u₀ 0 = u₀ ∧ ∀ (l : Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m →ₗ[ℝ] ℝ) (t : ℝ),
      HasDerivAt (fun s => l (flow h u₀ s)) (l (-(casimir h * flow h u₀ t))) t) ∧
    (∀ u : ℝ → Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m,
      (∀ (l : Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m →ₗ[ℝ] ℝ) (t : ℝ),
        HasDerivAt (fun s => l (u s)) (l (-(casimir h * u t))) t) → u = flow h (u 0)) ∧
    ∀ d : Nat.Partition (m + 1) → Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m,
      ∑ lam, d lam * blockIdem h lam = 1 → ∀ lam, d lam * blockIdem h lam = blockIdem h lam := by
  intro h
  refine ⟨⟨fun lam nu => ?_, sum_blockIdem h, rep_blockIdem h, rep_casimir h⟩, fun u₀ => ⟨?_, fun l t => ?_⟩,
    fun u hu => ?_, fun d hd lam => ?_⟩
  · split_ifs with e
    · rw [← e, blockIdem_mul_self]
    · exact blockIdem_mul_of_ne h e
  · simp only [flow, mul_zero, neg_zero, Real.exp_zero, one_smul]
    rw [← Finset.sum_mul, sum_blockIdem, one_mul]
  · rw [casimir_mul_flow, map_neg, map_sum, ← Finset.sum_neg_distrib]
    simp only [flow, map_sum, map_smul, smul_eq_mul]
    refine HasDerivAt.fun_sum fun lam _ => ?_
    have h1 : HasDerivAt (fun s : ℝ => -(eig q (partitionShape lam) * s)) (-(eig q (partitionShape lam))) t := by
      simpa using ((hasDerivAt_id t).const_mul (eig q (partitionShape lam))).neg
    exact (h1.exp.mul_const (l (blockIdem h lam * u₀))).congr_deriv (by ring)
  · funext t
    have key : ∀ lam, blockIdem h lam * u t
        = Real.exp (-(eig q (partitionShape lam) * t)) • (blockIdem h lam * u 0) := by
      intro lam
      refine sub_eq_zero.mp ((Module.forall_dual_apply_eq_zero_iff ℝ _).mp fun l => ?_)
      set a : ℝ := eig q (partitionShape lam) with ha
      let l' : Hecke ℝ (q : ℝ) ((q⁻¹ : ℝˣ) : ℝ) m →ₗ[ℝ] ℝ := l ∘ₗ LinearMap.mulLeft ℝ (blockIdem h lam)
      have hl : ∀ x, l' x = l (blockIdem h lam * x) := fun _ => rfl
      have hd : ∀ s, l' (-(casimir h * u s)) = -(a * l' (u s)) := fun s => by
        rw [hl, hl, mul_neg, map_neg, ← mul_assoc,
          ← (Subalgebra.mem_center_iff.mp (blockIdem_mem_center h lam)) (casimir h), casimir_mul_blockIdem, smul_mul_assoc,
          map_smul, smul_eq_mul]
      have hg : ∀ s, HasDerivAt (fun s => Real.exp (a * s) * l' (u s)) 0 s := fun s => by
        have h1 : HasDerivAt (fun s : ℝ => a * s) a s := by simpa using (hasDerivAt_id s).const_mul a
        exact (h1.exp.mul (hu l' s)).congr_deriv (by rw [hd]; ring)
      have hc := is_const_of_deriv_eq_zero (fun s => (hg s).differentiableAt) (fun s => (hg s).deriv) t 0
      simp only [mul_zero, Real.exp_zero, one_mul] at hc
      rw [map_sub, map_smul, smul_eq_mul, ← hl, ← hl, ← hc, ← mul_assoc, ← Real.exp_add, neg_add_cancel, Real.exp_zero,
        one_mul, sub_self]
    calc u t = ∑ lam, blockIdem h lam * u t := by rw [← Finset.sum_mul, sum_blockIdem, one_mul]
      _ = flow h (u 0) t := Finset.sum_congr rfl fun lam _ => key lam
  · have h1 := congrArg (fun x => x * blockIdem h lam) hd
    simp only [Finset.sum_mul, one_mul] at h1
    rw [Finset.sum_eq_single lam (fun nu _ hn => by rw [mul_assoc, blockIdem_mul_of_ne h hn, mul_zero])
      (fun hn => absurd (Finset.mem_univ _) hn), mul_assoc, blockIdem_mul_self] at h1
    exact h1

end QOU.Core.HeckeTowerRates.HeckeBlocks
