import BraidKnotOctonion.MarkovTraceInstance

/-!
# `QOU.SchurWeyl.MarkovTraceUniqueWenzl` — the Markov trace with a given parameter, and its weights

Bundles the two halves the paper's `thm:markov-trace-instance` needs:

* **uniqueness** (`HeckeCoset.markovTrace_unique`, generic `[CommRing K]`): two normalised Markov
  trace families on the Hecke tower `H_{n+1}(K, q)` with the same parameter `z` agree;
* **existence and closed form at `z_D = q³/(q²+1)`** (`SeminormalRep.ocneanuMarkovTrace`,
  `SeminormalRep.eq_wtrace_of_markov`): a Markov trace family with parameter `z_D` exists, and every
  one is the weighted seminormal trace `x ↦ ∑_{|ν| = n+1} w_ν · tr(ρ_ν x)`, with `w_ν` the
  hook–content weight `ocneanuWeight q z_D ν`.

Base: a field `K`, `q ≠ 0`, `q² + 1 ≠ 0`, and `q²` not a root of unity (the seminormal
representations need it). Nothing archimedean, no fitted value.

-- Ref: [wenzl1988] Wenzl, Hecke algebras of type A_n and subfactors, Invent. Math. 92 (1988).
-- Ref: [jones1987] https://doi.org/10.2307/1971403
-/

namespace QOU.SchurWeyl.MarkovTraceUniqueWenzl

open QOU.SchurWeyl QOU.SchurWeyl.SeminormalRep

variable {K : Type*} [Field K]

/-- **The Markov trace at a given parameter, and its weights at `z_D`.** -/
theorem markov_trace_unique_wenzl (q : K) (hq0 : q ≠ 0)
    (hq2 : GenericParameter.NotRootOfUnity q) (hq21 : q ^ 2 + 1 ≠ 0)
    (hgen : ∀ i : ℕ, 0 < i → (q ^ 2 : K) ^ i ≠ 1) :
    (∀ (z : K) (T S : HeckeCoset.MarkovTraceFamily K q q⁻¹ z) (n : ℕ) (x : Hecke K q q⁻¹ n),
        T.tr n x = S.tr n x)
    ∧ Nonempty (HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1)))
    ∧ (∀ (T : HeckeCoset.MarkovTraceFamily K q q⁻¹ (q ^ 3 / (q ^ 2 + 1))) (n : ℕ)
        (x : Hecke K q q⁻¹ n),
        T.tr n x = ∑ ν : {ν : YoungDiagram // ν.cells.card = n + 1},
          ocneanuWeight q (q ^ 3 / (q ^ 2 + 1)) ν.1
            * ∑ S, seminormalRep q hq0 hq2 n ν.2 x S S) :=
  ⟨fun _ T S => HeckeCoset.markovTrace_unique T S,
    ⟨ocneanuMarkovTrace q hq0 hq2 hq21 hgen⟩,
    fun T n x => eq_wtrace_of_markov q hq0 hq2 hq21 hgen T n x⟩

end QOU.SchurWeyl.MarkovTraceUniqueWenzl
