# Stray axioms: where bean qou-zfhp stands, and the 38 left in content-block siblings

Measured 2026-12-05 on main (after merge of origin/main into claude/project-thread-4sc0os),
by a comment- and string-aware scan of every `.lean` file under `folio/` (fsh-guts excluded).

## 1. The original nine (bean qou-zfhp): done in the library

PR #10961 (merged) left the Lean library (`folio/*/lean/**`) with **zero** `axiom` declarations.
`b1_holds_at_row` is now class `B1PerRowConjecture` with no instance (open conjecture, so the
epic stays open). The three Gröbner–Shirshov tensor axioms were removed. Re-confirmed today:
0 axiom declarations under `lean/`.

## 2. What is left: 38 axioms in 15 content-block sibling files (bean qou-i6cn)

The audit of 2026-12-03 counted 43 in 19 files; today it is 38 in 15.

| class | meaning | axioms |
|---|---|---|
| **F — FALSE** | the axiom is false, so its file can prove `False` | `partitionTranspose_involutive` (cpt-orbit-closure-density) |
| **P — provable as stated** | true statement about concrete definitions; replace by a proof | `q_factorial_exceeds_at_5`, `q_factorial_bounded_below_5` (skein-finiteness-bound; their only Ref is "computations output", i.e. a numeric check standing in for a proof), `single_term_limit` (q-momentum), `partitionCount_eq_fintype_card_partition_small` (a8), `QCasimir_comm_E_axiom`, `QCasimir_comm_F_axiom` (q-casimir; Kassel VI.4, a ring calculation) |
| **C — opaque carrier / data** | `axiom X : Type` or `axiom f : A → B`; replace by Mathlib type or by a parameter | `Partition`, `hookLengths`, `partitionTranspose`, `HeckeNormalForm`, `barNormalForm`, `isPairProductionOutput` (bar-involution-invariance); `PartitionMVF`, `partitionTransposeMVF` (mass-volume-factorization); `MarkovTrace`, `AlgElement.embed_succ`, `AlgElement.mul` (vertex-algebra-relations); `wenzlSchurElementValue` (macdonald-hook-telescope); `qBetaLadderCoefficients`, `qBetaCandidatePoleLocation` (q-beta gate); `IsNormalForm` (torus-knot-shell-binding) |
| **S — specification on opaque data** | properties of an opaque operation; bundle with it into a named class (Jones/Wenzl existence as an explicit hypothesis) | `markov_conjugation`, `markov_stabilisation`, `markov_nondegenerate`, `observability`, `self_dual_curvature` (vertex-algebra-relations); `hookLengths_transpose`; `wenzlNormalizationOfShape_eq_telescope`; `y_lambda_recipe_correct_axiom` (JonesMarkovCoefficient is opaque) |
| **D — degenerate statement** | hypotheses unused, unsatisfiable, or the conclusion is about an opaque symbol; restate before anything else | `spectral_decomposition_of_braiding` (three `Prop` arguments, never used; conclusion is provable without them), `plancherel_via_recipe_axiom` (hypothesis asks a finite Nodup list to contain every list summing to n, including the infinitely many with trailing zeros, so it can never hold), `y_lambda_cyclotomic_via_recipe_axiom` (conclusion is an opaque `Prop`), `A_max_diverges_classical_axiom`, `A_max_vanishes_strong_deformation_axiom` (about `opaque A_max_approx := 0`), `figure_eight_b_zero_iff_row_or_col_axiom` (about `opaque skewSYTCount`), `division_terminates_unique` (about opaque `IsNormalForm`), `tannaka_krein_reconstruction` |

Counts: F 1, P 6, C 15, S 8, D 8 = 38.

### The false axiom, checked

`Partition n` is `abbrev … := List ℕ` (no partition condition), and
`partitionTranspose [0] = []`, `partitionTranspose [] = []`. So `partitionTranspose` is not
involutive. Lean, 0 axioms:

```lean
theorem not_involutive :
    ¬ ∀ x : Partition 0, partitionTranspose (partitionTranspose x) = x := by
  intro h; exact absurd (h [0]) (by decide)
```

(`[1,2] ↦ [2,1] ↦ [2,1]` also fails.) Nothing outside the file uses it.

## 3. Proposed batches

1. **Batch 1 (precision fix, no content change):** fix F by restricting to genuine partitions
   (Mathlib `Nat.Partition` or a sortedness/positivity hypothesis) and proving involutivity;
   prove the two q-factorial inequalities (`[6]_q > [2]_q` and `[3]_q < [2]_q²`, true for all
   q > 1, so `q < 2` is dropped as unused).
2. **Batch 2:** prove `single_term_limit`, the small partition counts, the two Casimir commutators.
3. **Batch 3 (needs owner tap: changes what the blocks assume):** C and S into named classes
   carrying the opaque data plus its properties (e.g. `JonesMarkovTraceSpec` for the
   vertex-algebra file), with `-- Ref:` to Jones 1987 / Wenzl 1988.
4. **Batch 4 (needs owner tap, content):** restate the D statements.
