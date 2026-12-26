import BraidKnotOctonion.WenzlPath.SchurWeights
import BraidKnotOctonion.HeckeSimpleModules

/-!
# The weight vectors of the Markov traces (Wenzl 1988, Theorem 3.6(a), first statement)

Let `R` be a commutative ring in which `q` and all `1 - q^m`, `m ≠ 0`, are units, and `η ∈ R`. A trace
on the tower `H_1(q) ⊂ H_2(q) ⊂ ⋯` is a Markov trace with `tr(e_n) = η` if and only if its weight
vector is `λ ↦ s_λ(η, q)` (`isMarkov_iff_weight`), and there is exactly one such trace
(`exists_markov`, `markov_unique`).

A weight vector `W` with `∑_{t' = r} W_{λ(t)} = W_{λ(r)}` and `W_{(1)} = 1` is the weight vector of
exactly one trace on the tower (`exists_tower`, `tower_ext`). For `W = s(η, q)` this trace is a Markov
trace by Proposition 3.3(a) and Lemma 3.4. A Markov trace is determined by `η`, which gives the
converse.
-/

set_option autoImplicit false

namespace QOU.WenzlPath

open Finset QOU.SchurWeyl QOU.SchurWeyl.TableauCells
open QOU.SchurWeyl.SeminormalRep QOU.SchurWeyl.HeckeSeparable QOU.SchurWeyl.HeckeSplit
open QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.GenericParameter
open QOU.SchurWeyl.WenzlRingTransfer
open QOU.Mathlib (StandardYoungTableau partitionShape)
open MathlibExt.SymmetricCasimir (elem elem_apply)

/-- The trace of an endomorphism of `ι → R` is the sum of its diagonal entries. -/
theorem trace_eq_sum_apply {R ι : Type*} [CommRing R] [Fintype ι] [DecidableEq ι]
    (f : Module.End R (ι → R)) : LinearMap.trace R (ι → R) f = ∑ i, f (Pi.single i 1) i := by
  rw [LinearMap.trace_eq_matrix_trace R (Pi.basisFun R ι)]
  exact sum_congr rfl fun i _ => by
    change LinearMap.toMatrix (Pi.basisFun R ι) (Pi.basisFun R ι) f i i = _
    rw [LinearMap.toMatrix_apply, Pi.basisFun_apply, Pi.basisFun_repr]

variable {n : ℕ} {R : Type*} [CommRing R] {q qi : R}

section

variable (hqi : q * qi = 1)

include hqi

/-- A trace is determined by its values on the path idempotents. -/
theorem trace_ext (hN : Regular q (n + 1)) {φ ψ : Hecke R q qi n →ₗ[R] R}
    (hφ : ∀ x y, φ (x * y) = φ (y * x)) (hψ : ∀ x y, ψ (x * y) = ψ (y * x))
    (h : ∀ T, φ (pathIdem q qi T) = ψ (pathIdem q qi T)) : φ = ψ := by
  refine LinearMap.ext fun x => ?_
  have h1 : x = ∑ S, x * pathIdem q qi S := by
    rw [← mul_sum, sum_pathIdem hqi hN, mul_one]
  rw [h1, map_sum, map_sum]
  refine sum_congr rfl fun S _ => ?_
  obtain ⟨r, hr⟩ := pathIdem_mul_mul hqi hN S x
  have key : ∀ χ : Hecke R q qi n →ₗ[R] R, (∀ x y, χ (x * y) = χ (y * x)) →
      χ (x * pathIdem q qi S) = r * χ (pathIdem q qi S) := fun χ hχ => by
    have h4 := congrArg χ hr
    rwa [hχ (pathIdem q qi S * x), ← mul_assoc, pathIdem_mul_self hqi hN, hχ, map_smul,
      smul_eq_mul] at h4
  rw [key φ hφ, key ψ hψ, h]

/-- Every function of the shape is the weight vector of a trace on `H_{n+1}(q)`. -/
theorem exists_trace (hN : Regular q (n + 1)) (W : YoungDiagram → R) :
    ∃ φ : Hecke R q qi n →ₗ[R] R, (∀ x y, φ (x * y) = φ (y * x)) ∧
      ∀ T, φ (pathIdem q qi T) = W (partitionShape T.1) := by
  obtain ⟨e, he⟩ := exists_split_quantum_integers q qi hqi n hN
  let φ : Hecke R q qi n →ₗ[R] R := ∑ lam : Nat.Partition (n + 1), W (partitionShape lam) •
    (LinearMap.trace R (StandardYoungTableau (partitionShape lam) → R) ∘ₗ
      LinearMap.proj lam ∘ₗ e.toLinearMap)
  have hφ : ∀ x, φ x = ∑ lam : Nat.Partition (n + 1), W (partitionShape lam) *
      LinearMap.trace R (StandardYoungTableau (partitionShape lam) → R) (e x lam) := fun x => by
    simp only [φ, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
    rfl
  refine ⟨φ, fun x y => ?_, fun T => ?_⟩
  · rw [hφ, hφ]
    refine sum_congr rfl fun lam _ => ?_
    rw [map_mul, map_mul, Pi.mul_apply, Pi.mul_apply, LinearMap.trace_mul_comm]
  · rw [hφ, sum_eq_single T.1]
    · rw [apply_pathIdem e he hqi hN, Pi.single_eq_same,
        trace_eq_sum_apply, sum_eq_single T.2]
      · simp [elem_apply]
      · intro U _ hU
        simp [elem_apply, Ne.symm hU, hU]
      · exact fun h => absurd (mem_univ _) h
    · intro lam _ h
      rw [apply_pathIdem e he hqi hN, Pi.single_eq_of_ne h, map_zero, mul_zero]
    · exact fun h => absurd (mem_univ _) h

variable (hN : ∀ N, Regular q N)

include hN

theorem tower_ext {τ σ : TraceTower q qi} {W : YoungDiagram → R} (h : τ.IsWeight W)
    (h' : σ.IsWeight W) : τ.tr = σ.tr :=
  funext fun n => trace_ext hqi (hN _) (τ.tr_cyclic n) (σ.tr_cyclic n) fun T => by rw [h, h']

/-- A weight vector that satisfies the branching rule belongs to a trace on the tower. -/
theorem exists_tower (W : YoungDiagram → R) (h0 : ∀ T : Tab 0, W (partitionShape T.1) = 1)
    (hW : ∀ n (S : Tab n), ∑ T : Tab (n + 1) with Restricts T S, W (partitionShape T.1)
      = W (partitionShape S.1)) : ∃ τ : TraceTower q qi, τ.IsWeight W := by
  choose φ hφ hφW using fun n => exists_trace (n := n) hqi (hN _) W
  have hincl : ∀ n, φ (n + 1) ∘ₗ (heckeIncl R q qi n).toLinearMap = φ n := fun n =>
    trace_ext hqi (hN _) (fun x y => by
      simp only [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_mul]; exact hφ _ _ _) (hφ n)
      fun S => by
        rw [LinearMap.comp_apply, AlgHom.toLinearMap_apply, heckeIncl_pathIdem hqi (hN _), map_sum,
          hφW, ← hW]
        exact sum_congr rfl fun T _ => hφW _ T
  have hone : ∀ n, φ n 1 = 1 := fun n => by
    induction n with
    | zero =>
      obtain ⟨T⟩ : Nonempty (Tab 0) := by
        obtain ⟨T⟩ := QOU.SchurWeyl.HeckeSimpleModules.nonempty_syt
          (partitionShape (Nat.Partition.indiscrete (0 + 1)))
        exact ⟨⟨_, T⟩⟩
      rw [← pathIdem_one_cell hqi T, hφW, h0]
    | succ n ih =>
      have h := LinearMap.congr_fun (hincl n) 1
      rw [LinearMap.comp_apply, AlgHom.toLinearMap_apply, map_one (heckeIncl R q qi n), ih] at h
      exact h
  exact ⟨⟨φ, hone, hφ, fun n x => LinearMap.congr_fun (hincl n) x⟩, fun n T => hφW n T⟩

/-- The Markov trace is determined by its parameter. -/
theorem markov_unique {τ σ : TraceTower q qi} {η : R} (h : τ.IsMarkov η) (h' : σ.IsMarkov η) :
    τ.tr = σ.tr := by
  have h2 := Ring.inverse_mul_cancel _ (isUnit_two (hN (0 + 2)))
  have h3 := Ring.mul_inverse_cancel _ (isUnit_two (hN (0 + 2)))
  have key : ∀ (ρ : TraceTower q qi), ρ.IsMarkov η → ∀ n (x : Hecke R q qi n),
      ρ.tr (n + 1) (heckeIncl R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n))
        = (q - (q + qi) * η) * ρ.tr n x := fun ρ hρ n x => by
    have h1 := hρ n x
    rw [projGen, mul_smul_comm, mul_sub, mul_smul_comm, mul_smul_comm, mul_one, map_smul, map_sub,
      map_smul, map_smul, ρ.tr_incl] at h1
    simp only [smul_eq_mul] at h1
    set A := ρ.tr (n + 1) (heckeIncl R q qi n x * Hecke.σ R q qi (n + 1) (Fin.last n))
    set B := ρ.tr n x
    have h4 : q ^ 2 * B - q * A = (1 + q ^ 2) * (η * B) := by
      linear_combination (1 + q ^ 2) * h1 - (q ^ 2 * B - q * A) * h3
    linear_combination -qi * h4 + (q * B - A - q * η * B) * hqi
  let T (ρ : TraceTower q qi) (hρ : ρ.IsMarkov η) :
      HeckeCoset.MarkovTraceFamily R q qi (q - (q + qi) * η) :=
    ⟨ρ.tr, ρ.tr_one, ρ.tr_cyclic, ρ.tr_incl, key ρ hρ⟩
  exact funext fun n => LinearMap.ext fun x => HeckeCoset.markovTrace_unique (T τ h) (T σ h') n x

end

section

variable (hqi : q * qi = 1) (hg : GenericUnits q)

include hqi hg

omit hqi hg in
/-- `s_{(1)}(a, b) = (a - b) / (1 - q²)`. -/
theorem schurWeight_one_box {μ : YoungDiagram} (h : μ.cells.card = 1) (a b : R) :
    schurWeight q a b μ = (a - b) * Ring.inverse (1 - q ^ 2) := by
  obtain ⟨c, hc⟩ := card_eq_one.1 h
  have hm : c ∈ μ := (YoungDiagram.mem_cells c).1 (by rw [hc]; exact mem_singleton_self c)
  have h0 : ((0, 0) : ℕ × ℕ) ∈ μ.cells :=
    (YoungDiagram.mem_cells _).2 (μ.up_left_mem (Nat.zero_le _) (Nat.zero_le _) hm)
  rw [hc, mem_singleton] at h0
  subst h0
  have hh : hookLength μ (0, 0) = 1 := by
    rw [hookLength, hc]; decide
  rw [schurWeight, hc, prod_singleton, prod_singleton, hh, pow_zero, pow_one, mul_one, mul_one]

/-- **The weights `s_λ(η, q)`** of Wenzl's (3.6) belong to a Markov trace with `tr(e_n) = η`. -/
theorem exists_markov (η : R) : ∃ τ : TraceTower q qi, τ.IsMarkov η ∧
    τ.IsWeight (schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2))) := by
  have hN := regular_of_genericUnits hg
  obtain ⟨τ, hτ⟩ := exists_tower hqi hN
    (schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2))) (fun T => by
      rw [schurWeight_one_box (partitionShape_card_succ T.1), show 1 - η * (1 + q ^ 2)
        - (q ^ 2 - η * (1 + q ^ 2)) = 1 - q ^ 2 by ring]
      exact Ring.mul_inverse_cancel _ (isUnit_one_sub_pow hg two_pos)) fun n S => sum_restricts_schurWeight hqi hg η S
  exact ⟨τ, (τ.isMarkov_iff hqi hN hτ η).2 fun n S => lemma_3_4_special hqi hg η S, hτ⟩

/-- **Wenzl 1988, Theorem 3.6(a), first statement, over a commutative ring** in which `q` and all
`1 - q^m`, `m ≠ 0`, are units. A trace on `H_∞(q)` with weight vector `W` is a Markov trace with
`tr(e_n) = η` if and only if `W_λ = s_λ(η, q)` for every diagram `λ` with at least one box. -/
-- Ref: [wenzl1988] Theorem 3.6(a), first statement (the positivity statements are not proved here)
theorem isMarkov_iff_weight (τ : TraceTower q qi) {W : YoungDiagram → R} (hW : τ.IsWeight W)
    (η : R) : τ.IsMarkov η ↔ ∀ n (lam : Nat.Partition (n + 1)), W (partitionShape lam)
      = schurWeight q (1 - η * (1 + q ^ 2)) (q ^ 2 - η * (1 + q ^ 2)) (partitionShape lam) := by
  have hN := regular_of_genericUnits hg
  constructor
  · intro h n lam
    obtain ⟨σ, hσ, hσW⟩ := exists_markov hqi hg η
    obtain ⟨T⟩ := QOU.SchurWeyl.HeckeSimpleModules.nonempty_syt (partitionShape lam)
    have h1 := hW n ⟨lam, T⟩
    rw [markov_unique hqi hN h hσ, hσW] at h1
    exact h1.symm
  · intro h
    refine (τ.isMarkov_iff hqi hN hW η).2 fun n S => ?_
    rw [h n S.1, ← lemma_3_4_special hqi hg η S]
    exact sum_congr rfl fun T _ => by rw [h (n + 1) T.1]

end

end QOU.WenzlPath
