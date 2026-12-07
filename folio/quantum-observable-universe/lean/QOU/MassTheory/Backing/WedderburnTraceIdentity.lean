import BraidKnotOctonion.MarkovTraceInstance

/-!
# `prop:wedderburn-trace-identity` — `Σ_λ d_λ y_λ(q) = 1` for the Markov-trace weights

`Hecke K q q⁻¹ n` is `H_{n+1}(q)` (generators `σ_0, …, σ_{n-1}`). For `q` not a root of unity
with `q² + 1 ≠ 0`, every Markov trace family `T` on the Hecke tower at the parameter
`z = q³/(q² + 1)` decomposes over the seminormal (Wedderburn) blocks as
`T(x) = Σ_{λ ⊢ n+1} y_λ(q) · χ^λ(x)` with `y_λ` the Ocneanu weights, and those weights satisfy
`Σ_λ f^λ y_λ(q) = 1` with `f^λ` the number of standard Young tableaux. In particular
`T(1) = 1` and `χ^λ(1) = f^λ`.

Scope: the hypothesis "`q` not a root of unity" is stronger than the statement's
`[k]_q ≠ 0` for `2 ≤ k ≤ n`; the case `q = 1` and roots of unity of order `> n` are not covered.

-- Ref: [leitner2026] quantum-observable-universe/mass-theory/wedderburn-trace-identity.md
-/

namespace QOU.MassTheory.Backing.WedderburnTraceIdentity

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep QOU.Mathlib

variable {K : Type*} [Field K]

/-- **`prop:wedderburn-trace-identity`** at generic `q`. -/
theorem wedderburn_trace_identity (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (hq21 : q ^ 2 + 1 ≠ 0)
    (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) (n : ℕ) :
    (∀ x : Hecke K q q⁻¹ n, T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1 * (seminormalRep q hq0 hq2 n ν.2 x).trace) ∧
    (∀ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      (seminormalRep q hq0 hq2 n ν.2 1).trace = (numStandardYoungTableaux ν.1 : K)) ∧
    T.tr n 1 = 1 ∧
    ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
      (numStandardYoungTableaux ν.1 : K) * ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1 = 1 := by
  have hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1 := fun i hi => by
    rw [← pow_mul]; exact hq2 (2 * i) (by omega)
  refine ⟨fun x => by rw [eq_wtrace_of_markov q hq0 hq2 hq21 hgen T n x, wtrace_apply],
    fun ν => ?_, by rw [eq_wtrace_of_markov q hq0 hq2 hq21 hgen T n 1, wtrace_one q hq0 hq2 hq21 hgen],
    sum_dim_weight_eq_one q hq0 hq21 hgen (n + 1)⟩
  rw [map_one, Matrix.trace_one, numStandardYoungTableaux_eq_natCard, Nat.card_eq_fintype_card]

end QOU.MassTheory.Backing.WedderburnTraceIdentity
