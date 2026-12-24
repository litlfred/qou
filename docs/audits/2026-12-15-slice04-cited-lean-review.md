# Slice 04: independent check of the cited-result Lean (2026-12-15)

Owner card tap 15:49:25Z, option "Also formalise the 8", on "What should happen to the 23 slice-04 beans asking to formalise cited results?".

An independent reviewer checked the nine blocks that already carry a `lean.ref`. For each, it asked whether the Lean states and proves the result the block claims. Paths below are relative to `folio/quantum-observable-universe/`.

| bean | block | verdict | finding |
|---|---|---|---|
| qou-cphx | prop:borromean-markov-trace-closed-form | FULL | `lean/QOU/MassTheory/Backing/BorromeanHeckeTrace.lean:76` proves the cleared closed form `(h²+4)·trM = 4+h²−3h⁴−h⁶` with the concrete H₃ trace. The block is a direct computation, not a cited theorem. |
| qou-r5wd | prop:jonquiere-cyclotomic-tate-rationality | FULL after repoint | `jonquiere_tate_rationality_complex` (`lean/QOU/Transcendental/BraidKnotOctonion/JonquiereCyclotomicTateRationalityReal.lean:30`) states the displayed formula over ℂ for n ≥ 2, K ≥ 2. Its axioms are propext, Classical.choice and Quot.sound, re-checked by the author. This PR repoints `lean.ref` to it. |
| qou-d6of | prop:bn-mtc-action | PARTIAL | `fluid-dynamics/bn-mtc-action.lean:118` covers n = 2 only, with the representation assumed. Missing: the B_n → Aut(V^{⊗n}) construction, and c² ≠ id for simple objects. |
| qou-i8u9 | prop:q-gaussian-obstruction-at-q0 | PARTIAL | `quantum-observable-universes/q-gaussian-obstruction-at-q0.lean:26` proves only that a sequence with an assumed lower bound is unbounded. Missing: the Bożejko–Speicher theorem and the Touchard moments. |
| qou-urho | prop:universal-braid-branching | PARTIAL | `mass-endomorphism/universal-braid-branching.lean:287` proves the telescoping from an assumed single-step branching rule. Missing: that rule for H_k(R,q), and the base characters. |
| qou-xx66 | lem:nucleon-borromean-topology | PARTIAL | `lean/QOU/MassTheory/nucleon_borromean_topology.lean:49` assumes Vol(Hopf) = 0 and repeats it in the conclusion. Missing: a geometric volume, which Mathlib cannot express. |
| qou-hqpv | prop:wedderburn-trace-identity | NONE | `lean/QOU/BraidsAndKnots/PlancherelViaRecipe.lean:114`: the identity is a class field and holds for any data. Nothing ties it to H_n(q). |
| qou-lby1 | prop:y-lambda-recipe-from-partition | NONE | `lean.ref` resolves to a class-field projection (`lean/QOU/BraidsAndKnots/y_lambda_recipe_from_partition.lean:49`). The sibling proves Z_n = (1+q²)^n (`mass-theory/y-lambda-recipe-from-partition.lean:753`), but the recipe identification is still a class field. |
| qou-vs34 | prop:macdonald-hook-telescope | NONE (uninhabitable class) | `mass-theory/macdonald-hook-telescope.lean:82` defines `wenzlNormalizationOfShape` as `opaque … := 0`. The class field at line 120 then claims `0 = ((1−X)/(1−Q))^n`, which fails at n = 0, so the class has no instance and the theorem is vacuous. |

**Closable:**
- qou-cphx, now.
- qou-r5wd, once this PR merges.

**Defects to fix, not cite:** qou-hqpv, qou-lby1 and qou-vs34 are vacuous Lean, and qou-vs34's class is uninhabitable. Each is a new finding against the corresponding bean.
