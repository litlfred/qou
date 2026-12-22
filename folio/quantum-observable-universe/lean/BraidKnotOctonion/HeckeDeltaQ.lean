import BraidKnotOctonion.HeckeFrobeniusFormula
import BraidKnotOctonion.HeckeWedderburnGeneral
import QOU.InformationTheory.CocenterTraceFactor

/-!
# The `δ_q`-decoration of the Hecke algebra

`δ_q : H_n(q) → R^{Par(n)}`, `δ_q(b) = (χ_λ(b))_{λ ⊢ n}`, where `χ_λ` is the trace of the seminormal
representation of shape `λ`. Strands are counted by `n + 1`, so `Hecke R q qi n` is `H_{n+1}(q)`.

Over a commutative ring in which `q` and the `1 − q^m`, `m ≠ 0`, are units and the content power
sums of two distinct partitions differ by a unit for some exponent (`hsep`; over a field of
characteristic zero this holds when `q` is not a root of unity, `separates`):

* `deltaQ_surjective`, `ker_deltaQ`: `δ_q` is onto and its kernel is the span of the commutators, so
  `H_n(q)/[H_n(q), H_n(q)] ≅ R^{Par(n)}`.
* `existsUnique_trace_eq`: each linear `τ` with `τ(xy) = τ(yx)` is `∑_λ c_λ χ_λ` for exactly one `c`.
* `deltaQ_frobenius`: on blocks of consecutive generators the components of `δ_q` are the
  coefficients of `∏_i q̃_{μ_i}` in the Schur polynomials.

LaTeX label: `def:delta-q-decoration`

-- Ref: [hoefsmit1974] the seminormal representations; [wenzl1988] §2, Cor. 2.3.
-- Ref: [ram1991-frobenius-formula] Thm. 4.14.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.HeckeDeltaQ

open Finset QOU.Mathlib QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.HeckeFrobenius
open QOU.SchurWeyl.SeminormalRep QOU.Information QOU.Mathlib.RSSYTSchur

section Blocks

variable {R : Type*} [CommRing R] {n : Type*} [Fintype n] [DecidableEq n]

/-- A square matrix minus its trace at one diagonal place is a sum of commutators. -/
theorem sub_single_trace_mem (i₀ : n) (X : Matrix n n R) :
    X - Matrix.single i₀ i₀ X.trace ∈ commutatorSubmodule R (Matrix n n R) := by
  have hs : ∀ i j (a : R), Matrix.single i j a - Matrix.single i₀ i₀ (if i = j then a else 0) ∈
      commutatorSubmodule R (Matrix n n R) := by
    intro i j a
    refine Submodule.subset_span ⟨Matrix.single i i₀ a, Matrix.single i₀ j 1, ?_⟩
    rw [Matrix.single_mul_single_same, mul_one]
    split_ifs with h
    · subst h; rw [Matrix.single_mul_single_same, one_mul]
    · rw [Matrix.single_mul_single_of_ne _ _ _ _ (Ne.symm h)]; simp
  have h1 : X - Matrix.single i₀ i₀ X.trace = ∑ i, ∑ j,
      (Matrix.single i j (X i j) - Matrix.single i₀ i₀ (if i = j then X i j else 0)) := by
    simp only [sum_sub_distrib]
    rw [← Matrix.matrix_eq_sum_single]
    congr 1
    ext a b
    simp only [Matrix.sum_apply, Matrix.single, Matrix.of_apply, Matrix.trace, Matrix.diag_apply]
    split_ifs <;> simp
  rw [h1]
  exact Submodule.sum_mem _ fun i _ => Submodule.sum_mem _ fun j _ => hs i j _

end Blocks

variable {R : Type*} [CommRing R] {q : R} (qi : R) (hqi : q * qi = 1) (hq : GenericUnits q) (n : ℕ)

/-- **The `δ_q`-decoration** `b ↦ (χ_λ(b))_λ`. -/
noncomputable def deltaQ : Hecke R q qi n →ₗ[R] (Nat.Partition (n + 1) → R) :=
  LinearMap.pi fun lam => Matrix.traceLinearMap _ R R ∘ₗ
    (seminormalRepOf q qi hqi hq n (partitionShape_card_succ lam)).toLinearMap

theorem deltaQ_apply (x : Hecke R q qi n) (lam : Nat.Partition (n + 1)) :
    deltaQ qi hqi hq n x lam =
      (seminormalRepOf q qi hqi hq n (partitionShape_card_succ lam) x).trace := rfl

theorem deltaQ_mul_comm (x y : Hecke R q qi n) :
    deltaQ qi hqi hq n (x * y) = deltaQ qi hqi hq n (y * x) := by
  funext lam
  rw [deltaQ_apply, deltaQ_apply, map_mul, map_mul, Matrix.trace_mul_comm]

variable (hsep : ∀ lam lam' : Nat.Partition (n + 1), lam ≠ lam' →
  ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m))

include hsep

/-- `δ_q` is onto. -/
theorem deltaQ_surjective : Function.Surjective (deltaQ qi hqi hq n) := by
  intro c
  have T : ∀ lam : Nat.Partition (n + 1), StandardYoungTableau (partitionShape lam) :=
    fun lam => (inferInstance : Nonempty (StandardYoungTableau (partitionShape lam))).some
  obtain ⟨x, hx⟩ := heckeProductOf_surjective q qi hqi hq n hsep
    fun lam => Matrix.single (T lam) (T lam) (c lam)
  refine ⟨x, funext fun lam => ?_⟩
  have h := congrFun hx lam
  rw [heckeProductOf_apply] at h
  rw [deltaQ_apply, h, Matrix.trace_single_eq_same]

/-- **The kernel of `δ_q` is the span of the commutators.** -/
theorem ker_deltaQ :
    LinearMap.ker (deltaQ qi hqi hq n) = commutatorSubmodule R (Hecke R q qi n) := by
  refine le_antisymm (fun x hx => ?_) ?_
  · let e := heckeWedderburnOf q qi hqi hq n hsep
    have he : ∀ y lam, e y lam =
        seminormalRepOf q qi hqi hq n (partitionShape_card_succ lam) y := fun y lam =>
      heckeProductOf_apply q qi hqi hq n y lam
    have hpre : ∀ (lam : Nat.Partition (n + 1)) (X : Matrix _ _ R),
        X ∈ commutatorSubmodule R (Matrix (StandardYoungTableau (partitionShape lam))
          (StandardYoungTableau (partitionShape lam)) R) →
        e.symm (Pi.single lam X) ∈ commutatorSubmodule R (Hecke R q qi n) := by
      intro lam X hX
      induction hX using Submodule.span_induction with
      | mem X h =>
        obtain ⟨a, b, rfl⟩ := h
        refine Submodule.subset_span ⟨e.symm (Pi.single lam a), e.symm (Pi.single lam b), ?_⟩
        rw [← map_mul, ← map_mul, ← map_sub, Pi.single_sub, Pi.single_mul, Pi.single_mul]
      | zero => rw [Pi.single_zero, map_zero]; exact Submodule.zero_mem _
      | add X Y _ _ h1 h2 => rw [Pi.single_add, map_add]; exact Submodule.add_mem _ h1 h2
      | smul r X _ h => rw [Pi.single_smul, map_smul]; exact Submodule.smul_mem _ r h
    have hx' : x = ∑ lam, e.symm (Pi.single lam (e x lam)) := by
      rw [← map_sum, Finset.univ_sum_single, AlgEquiv.symm_apply_apply]
    rw [hx']
    refine Submodule.sum_mem _ fun lam _ => hpre lam _ ?_
    have T : StandardYoungTableau (partitionShape lam) := (inferInstance : Nonempty (StandardYoungTableau (partitionShape lam))).some
    have ht : (e x lam).trace = 0 := by
      rw [he]; exact congrFun (LinearMap.mem_ker.1 hx) lam
    have h := sub_single_trace_mem T (e x lam)
    rwa [ht, Matrix.single_zero, sub_zero] at h
  · rw [commutatorSubmodule, Submodule.span_le]
    rintro x ⟨a, b, rfl⟩
    rw [SetLike.mem_coe, LinearMap.mem_ker, map_sub, deltaQ_mul_comm, sub_self]

/-- **Each trace function factors through `δ_q`**, with unique coefficients. -/
theorem existsUnique_trace_eq (τ : Hecke R q qi n →ₗ[R] R) (hτ : ∀ x y, τ (x * y) = τ (y * x)) :
    ∃! c : Nat.Partition (n + 1) → R, ∀ x, τ x = ∑ lam, c lam * deltaQ qi hqi hq n x lam := by
  have hs := deltaQ_surjective qi hqi hq n hsep
  have hker : ∀ x y, deltaQ qi hqi hq n x = deltaQ qi hqi hq n y → τ x = τ y := by
    intro x y h
    have h1 : x - y ∈ commutatorSubmodule R (Hecke R q qi n) := by
      rw [← ker_deltaQ qi hqi hq n hsep, LinearMap.mem_ker, map_sub, h, sub_self]
    exact trace_eq_of_sub_mem_commutator τ hτ h1
  choose b hb using fun lam : Nat.Partition (n + 1) => hs (Pi.single lam 1)
  refine ⟨fun lam => τ (b lam), fun x => ?_, fun c hc => funext fun lam => ?_⟩
  · have h : deltaQ qi hqi hq n x =
        deltaQ qi hqi hq n (∑ lam, deltaQ qi hqi hq n x lam • b lam) := by
      rw [map_sum]
      simp only [map_smul, hb]
      funext mu
      rw [Finset.sum_apply]
      simp [Pi.single_apply]
    rw [hker _ _ h, map_sum]
    exact sum_congr rfl fun lam _ => by rw [map_smul, smul_eq_mul, mul_comm]
  · rw [hc (b lam), hb]
    simp [Pi.single_apply]

omit hsep

/-- **The components of `δ_q` on blocks of consecutive generators** (`frobenius_formula_blocks`). -/
theorem deltaQ_frobenius (left : ℕ → Bool) (l : List ℕ) (hl : size l = n + 1) {N : ℕ}
    (x : Fin N → R) :
    ∑ lam, deltaQ qi hqi hq n (word q qi left (bits l) n) lam * bsum (partitionShape lam) N x =
      (l.map fun m => ramPoly q qi (m + 1) x).prod := by
  rw [← frobenius_formula_blocks qi hqi hq left l n hl x,
    ← Equiv.sum_comp (partitionShapeEquiv (n + 1))]
  rfl

section Field

variable {K : Type*} [Field K] [CharZero K] (q : K) (hq0 : q ≠ 0) (hq2 : NotRootOfUnity q) (n : ℕ)

include hq0 hq2 in
/-- Distinct partitions have content power sums that differ by a unit. -/
theorem separates (lam lam' : Nat.Partition (n + 1)) (h : lam ≠ lam') :
    ∃ m : ℕ, IsUnit (contentPowSumR q lam m - contentPowSumR q lam' m) := by
  obtain ⟨m, hm⟩ := contentPowSum_separates q hq0 hq2 n lam lam' h
  refine ⟨m, (sub_ne_zero.mpr ?_).isUnit⟩
  simpa only [contentPowSumR, rzpow_eq_zpow] using hm

/-- `ker_deltaQ` over a field of characteristic zero, `q` not a root of unity. -/
theorem ker_deltaQ_of_field :
    LinearMap.ker (deltaQ q⁻¹ (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.mp hq2) n) =
      commutatorSubmodule K (Hecke K q q⁻¹ n) :=
  ker_deltaQ _ _ _ n (separates q hq0 hq2 n)

/-- `existsUnique_trace_eq` over a field of characteristic zero, `q` not a root of unity. -/
theorem existsUnique_trace_eq_of_field (τ : Hecke K q q⁻¹ n →ₗ[K] K)
    (hτ : ∀ x y, τ (x * y) = τ (y * x)) :
    ∃! c : Nat.Partition (n + 1) → K, ∀ x, τ x = ∑ lam, c lam *
      deltaQ q⁻¹ (mul_inv_cancel₀ hq0) (notRootOfUnity_iff_genericUnits.mp hq2) n x lam :=
  existsUnique_trace_eq _ _ _ n (separates q hq0 hq2 n) τ hτ

end Field

end QOU.SchurWeyl.HeckeDeltaQ
