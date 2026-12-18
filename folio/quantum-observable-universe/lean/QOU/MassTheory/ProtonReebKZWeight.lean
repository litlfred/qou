/-
Copyright (c) 2026 QOU contributors. All rights reserved.
-/
import Mathlib.Algebra.Module.LinearMap.End
import Mathlib.Algebra.Module.Pi
import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic

/-!
# The Reeb weight on the proton weight space, from the KZ identification

Audit: `docs/audits/2026-11-21-proton-two-twelve-count-survey.md` §4. Issue #8967.

The two-term route writes `−12 = −k²·3`, where `3 = dim W_p`
(`ProtonWeightSpaceDim.dim_proton_weight_space`) and `k` is the weight of the Reeb part
`R` of the Dirac operator on `W_p`, provided `R∘R` is scalar there. This file asks what the
corpus's one concrete realisation of `R` gives.

That realisation is `LagrangianKZIdentification.arnold_euler`: on the KZ sector, under the
postulates P1–P3 of that file, the Reeb part is the Euler contraction
`R = ½ Σ_{i≠j} M_{ij} = Σ_{i<j} M_{ij}`, with pair residue `M_{ij} = 2κ (P_{ij} − c)` in the
Lean KZ normalisation (`docs/audits/2026-10-11-drinfeld-kohno-sl2-via-emvz.md` §5.2,
`q = e^{2πiκ}`). The constant `c` is not fixed by the Hecke factorisation: `kzBraidRep`
satisfies the Hecke quadratic for every `c`.

`W_p` is spanned by the three states with one `e₂`, indexed by the position of the `e₂`.
A transposition `P_{ij}` moves that position by `Equiv.swap i j`.

## Results

* `transpositionSum_eq_ones`: `Σ_{i<j} P_{ij}` on `W_p` is the all-ones matrix `J`.
* `shifted_sq`: `(J − s·1)² = (3 − 2s)·J + s²·1`.
* `shifted_sq_scalar_iff`: `(J − s·1)²` is scalar iff `2s = 3`. With `s = 3c` this is
  `c = 1/2`, the traceless (𝔰𝔩₂) Casimir `P − ½`. So `R∘R` is scalar on `W_p` exactly in the
  𝔰𝔩₂ normalisation, and at no other `c`.
* `reeb_sq_sl2`: at `c = 1/2`, `R∘R = 9κ²·1` on `W_p`, and its trace is `27κ²`.
* `trace_eq_neg_twelve_iff`: `27κ² = −12 ↔ 9κ² = −4`, i.e. `k² = −9κ² = 4`.

So `k = 2` holds iff `κ² = −4/9`. Nothing in this file fixes `κ`. The corpus ties `κ` to the
pinned `q₀` by `q = e^{2πiκ}`; that evaluation is a comparison, done in the audit, not here.

Base ring: any field (§7c). `CharZero` only where `2 ≠ 0` is used. No empirical number.
-/

namespace QOU.MassTheory.ProtonReebKZWeight

/-- The transpositions `(i, j)`, `i < j`, of three strands. -/
def pairs : List (Fin 3 × Fin 3) := [(0, 1), (0, 2), (1, 2)]

/-- How many transpositions `P_{ij}` send the state with `e₂` at position `b` to the
state with `e₂` at position `a`. -/
def pairCount (a b : Fin 3) : ℕ :=
  (pairs.filter fun p => Equiv.swap p.1 p.2 b = a).length

theorem pairCount_eq_one : ∀ a b : Fin 3, pairCount a b = 1 := by decide

variable {K : Type*} [CommRing K]

/-- `Σ_{i<j} P_{ij}` on `W_p = Fin 3 → K`, as a linear endomorphism. -/
def transpositionSum : Module.End K (Fin 3 → K) where
  toFun v a := ∑ b, (pairCount a b : K) * v b
  map_add' v w := by funext a; simp [mul_add, Finset.sum_add_distrib]
  map_smul' r v := by
    funext a
    simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    refine Finset.sum_congr rfl fun b _ => by ring

/-- The all-ones linear endomorphism `J(v)_a = Σ_b v_b` on `Fin 3 → K`. -/
def J : Module.End K (Fin 3 → K) where
  toFun v _ := ∑ b, v b
  map_add' v w := by funext _; simp [Finset.sum_add_distrib]
  map_smul' r v := by funext _; simp [Finset.mul_sum]

theorem transpositionSum_eq_ones :
    (transpositionSum : Module.End K (Fin 3 → K)) = J := by
  apply LinearMap.ext; intro v; funext a
  simp [transpositionSum, J, pairCount_eq_one]

theorem J_sq : (J : Module.End K (Fin 3 → K)) * J = (3 : K) • J := by
  apply LinearMap.ext; intro v; funext a
  simp [J, Module.End.mul_apply, Fin.sum_univ_three]
  ring

theorem shifted_sq (s : K) :
    (J - s • (1 : Module.End K (Fin 3 → K))) * (J - s • 1) =
      (3 - 2 * s) • J + (s ^ 2) • (1 : Module.End K (Fin 3 → K)) := by
  apply LinearMap.ext; intro v; funext a
  fin_cases a <;> simp [J, Module.End.mul_apply, Fin.sum_univ_three] <;> ring

/-- `(J − s·1)²` is a scalar endomorphism iff `2s = 3`. -/
theorem shifted_sq_scalar_iff (s : K) :
    (∃ μ : K, (J - s • (1 : Module.End K (Fin 3 → K))) * (J - s • 1) =
        μ • (1 : Module.End K (Fin 3 → K))) ↔ 2 * s = 3 := by
  rw [shifted_sq]
  constructor
  · rintro ⟨μ, hμ⟩
    have h01 := congrArg (fun f : Module.End K (Fin 3 → K) => f (Pi.single 1 1) 0) hμ
    simp [J, Fin.sum_univ_three] at h01
    linear_combination -h01
  · intro h
    refine ⟨s ^ 2, ?_⟩
    have : (3 : K) - 2 * s = 0 := by linear_combination -h
    rw [this, zero_smul, zero_add]

/-- The Reeb part on `W_p`: `R = Σ_{i<j} 2κ(P_{ij} − c) = 2κ (J − 3c·1)`. -/
def reeb (κ c : K) : Module.End K (Fin 3 → K) :=
  (2 * κ) • (transpositionSum - (3 * c) • 1)

theorem reeb_eq (κ c : K) :
    reeb κ c = (2 * κ) • (J - (3 * c) • (1 : Module.End K (Fin 3 → K))) := by
  simp [reeb, transpositionSum_eq_ones]

/-- For `κ ≠ 0`, `R∘R` is scalar on `W_p` iff `2c = 1` (the 𝔰𝔩₂ normalisation). -/
theorem reeb_sq_scalar_iff [IsDomain K] [CharZero K] (κ c : K) (hκ : κ ≠ 0) :
    (∃ μ : K, reeb κ c * reeb κ c = μ • (1 : Module.End K (Fin 3 → K))) ↔ 2 * c = 1 := by
  rw [reeb_eq, smul_mul_assoc, mul_smul_comm, smul_smul]
  have h3 : (3 : K) ≠ 0 := by norm_num
  constructor
  · rintro ⟨μ, hμ⟩
    rw [shifted_sq] at hμ
    have h01 := congrArg (fun f : Module.End K (Fin 3 → K) => f (Pi.single 1 1) 0) hμ
    simp [J, Fin.sum_univ_three] at h01
    have hsub : (3 : K) - 2 * (3 * c) = 0 := h01.resolve_left hκ
    have hfac : (3 : K) * (1 - 2 * c) = 0 := by linear_combination hsub
    have h12 : (1 : K) - 2 * c = 0 := (mul_eq_zero.mp hfac).resolve_left h3
    linear_combination -h12
  · intro h
    obtain ⟨ν, hν⟩ := (shifted_sq_scalar_iff (K := K) (3 * c)).2 (by linear_combination 3 * h)
    exact ⟨(2 * κ) * (2 * κ) * ν, by rw [hν, smul_smul]⟩

/-- At `2c = 1`, `R∘R = 9κ²·1` on `W_p`. -/
theorem reeb_sq_sl2 (κ c : K) (hc : 2 * c = 1) :
    reeb κ c * reeb κ c = (9 * κ ^ 2) • (1 : Module.End K (Fin 3 → K)) := by
  have hlin : reeb κ c = κ • ((2 : K) • J - (3 : K) • (1 : Module.End K (Fin 3 → K))) := by
    rw [reeb_eq]
    apply LinearMap.ext; intro v; funext a
    simp only [LinearMap.smul_apply, LinearMap.sub_apply, Module.End.one_apply,
      Pi.smul_apply, Pi.sub_apply, smul_eq_mul]
    linear_combination -3 * κ * v a * hc
  rw [hlin, smul_mul_assoc, mul_smul_comm, smul_smul]
  apply LinearMap.ext; intro v; funext a
  fin_cases a <;> simp [J, Module.End.mul_apply, Fin.sum_univ_three] <;> ring

/-- Its trace on `W_p` is `27κ²`. -/
theorem trace_reeb_sq_sl2 [Nontrivial K] (κ c : K) (hc : 2 * c = 1) :
    LinearMap.trace K (Fin 3 → K) (reeb κ c * reeb κ c) = 27 * κ ^ 2 := by
  rw [reeb_sq_sl2 κ c hc, map_smul, Module.End.one_eq_id, LinearMap.trace_id,
    Module.finrank_fin_fun, smul_eq_mul]
  push_cast
  ring

/-- The `−12` of the production identity, read as `τ(R∘R)` on `W_p`, holds iff `9κ² = −4`.
In the `−k²·3` reading, `k² = −9κ²`, so this is `k² = 4`. -/
theorem trace_eq_neg_twelve_iff [IsDomain K] [CharZero K] (κ c : K) (hc : 2 * c = 1) :
    LinearMap.trace K (Fin 3 → K) (reeb κ c * reeb κ c) = -12 ↔ 9 * κ ^ 2 = -4 := by
  rw [trace_reeb_sq_sl2 κ c hc]
  have h3 : (3 : K) ≠ 0 := by norm_num
  constructor
  · intro h
    have hfac : (3 : K) * (9 * κ ^ 2 - (-4)) = 0 := by linear_combination h
    exact sub_eq_zero.mp ((mul_eq_zero.mp hfac).resolve_left h3)
  · intro h; linear_combination 3 * h

end QOU.MassTheory.ProtonReebKZWeight
