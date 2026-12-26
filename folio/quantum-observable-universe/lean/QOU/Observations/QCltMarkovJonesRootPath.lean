import HeckeTemperleyLieb.TLPathModel
import Mathlib.Data.Real.Basic

/-!
# The path (RSOS) representation of the Temperley–Lieb tower at a positive real eigenvector

`HeckeTemperleyLieb.TLPathModel` builds the path model of a finite graph `A` over every commutative
ring, for an eigenvector of `A` with entries `ν_a²`, `ν_a` units. This file is its specialisation to
a real vector `ν > 0` with `Σ_{x ∼ a} ν_x² = δ ν_a²` for every vertex `a` (so `μ = ν²` is a
Perron–Frobenius vector of `A` with eigenvalue `δ`) and a base vertex `v₀`, with `ν⁻¹` for the
inverse.

* `Eop ν i`: the generator `e_i`, with amplitude `ν_b ν_x / ν_a²` (`Eop_apply`);
* `repE`: the path representation of `TL_{n+1}(δ)` as operators;
* **`pathTower`**: `τ_n = (δ^{n+1}ν(v₀)²)⁻¹ Σ_p w(p) ρ(·)_{pp}` is a `MarkovTower δ δ⁻¹`
  (`pathTower_apply`).

At `A = A_{k−1}`, `ν_j² = sin((j+1)π/k)`, `δ = 2cos(π/k)` this is the path model of
Goodman–de la Harpe–Jones (*Coxeter graphs and towers of algebras*, 1989), used in
`QCltMarkovJonesRoot`.

No `sorry`, no axiom, no empirical input.

-- Ref: [jones1983] https://doi.org/10.1007/BF01389127
-/

namespace QOU.Observations.QCltMarkovJonesRootPath

open Finset QOU.MathlibExt.TemperleyLieb QOU.MathlibExt.TemperleyLiebMarkov

export QOU.MathlibExt.TemperleyLiebPath (Valid Path pa pb pc pa_ne_pb pc_ne_pb upd Agree wt wt_nonneg sum_single_upd)

variable {V : Type*} [Fintype V] [DecidableEq V] {A : V → V → Prop} [DecidableRel A] {n : ℕ}
  (hA : ∀ a b, A a b → A b a) (ν : V → ℝ)

/-- The path-model generator `e_i`: nonzero only when `h_i = h_{i+2} =: a`, where it moves
`h_{i+1} = b` to every neighbour `x` of `a` with amplitude `ν_b ν_x / ν_a²`. -/
noncomputable def Eop (i : Fin n) : Module.End ℝ (Path A n → ℝ) :=
  QOU.MathlibExt.TemperleyLiebPath.Eop ν ν⁻¹ i

theorem Eop_apply (i : Fin n) (v : Path A n → ℝ) (p : Path A n) :
    Eop ν i v p = if p.1 (pa i) = p.1 (pc i) then
      ν (p.1 (pb i)) / ν (p.1 (pa i)) ^ 2 *
        ∑ x ∈ univ.filter (A (p.1 (pa i))), ν x * v (upd p i x)
    else 0 := by
  rw [Eop, QOU.MathlibExt.TemperleyLiebPath.Eop_apply, div_eq_mul_inv, ← inv_pow]; rfl

variable {ν} {δ : ℝ} (hν : ∀ a, 0 < ν a) (heig : ∀ a, ∑ x ∈ univ.filter (A a), ν x ^ 2 = δ * ν a ^ 2)

include hν in
omit [Fintype V] [DecidableEq V] in
theorem mul_inv_nu (a : V) : ν a * ν⁻¹ a = 1 := mul_inv_cancel₀ (hν a).ne'

/-- The path representation as operators. -/
noncomputable def repE (n : ℕ) : TLFin ℝ δ n →ₐ[ℝ] Module.End ℝ (Path A n → ℝ) :=
  QOU.MathlibExt.TemperleyLiebPath.repE hA (mul_inv_nu hν) heig n

theorem repE_e (i : Fin n) : repE hA hν heig n (e ℝ δ adjFin i) = Eop ν i :=
  QOU.MathlibExt.TemperleyLiebPath.repE_e hA (mul_inv_nu hν) heig i

/-- **A Markov trace on the Temperley–Lieb tower from a graph with a positive eigenvector**:
`τ_n(x) = (δ^{n+1} ν(v₀)²)⁻¹ Σ_p w(p) ρ(x)_{pp}`, `ε = δ⁻¹`. -/
noncomputable def pathTower (v₀ : V) (hδ : δ ≠ 0) : MarkovTower δ δ⁻¹ :=
  QOU.MathlibExt.TemperleyLiebPath.pathTower hA (mul_inv_nu hν) heig v₀ (mul_inv_cancel₀ hδ)

theorem pathTower_apply (v₀ : V) (hδ : δ ≠ 0) (x : TLFin ℝ δ n) : (pathTower hA hν heig v₀ hδ).τ n x =
    (δ ^ (n + 1) * ν v₀ ^ 2)⁻¹ * ∑ p, wt ν v₀ p * repE hA hν heig n x (Pi.single p 1) p := by
  rw [mul_inv, ← inv_pow, ← inv_pow]; rfl

end QOU.Observations.QCltMarkovJonesRootPath
