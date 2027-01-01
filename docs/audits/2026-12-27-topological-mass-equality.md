# When does the topological mass split exactly? (tmvac)

`conj:topological-mass` asks for `‖m(ϱ)‖ = ‖tr_desc(ϱ)‖ + Σ_i ‖tr_trans(ϱ, p_i)‖`.

## 1. State on main

The three modules named in the bean no longer define their content trivially. They were made
parametric on 2026-10-10: the cat-transient lemma derives the split of the trace, the holonomy lemma
derives the triviality of discs, and the transient localisation is stated as an inequality. Nothing
needs to be retired. Two carriers have no instance, by design: `TransientLocalisationNormEquality` and
`TopologicalDecompositionMassOf`. This work gives neither of them an instance.

## 2. New results

| Statement | Lean |
|---|---|
| If the equality holds for every combination of two cycles, the pieces are proportional | `MassEqualityRigidity.pieces_proportional` |
| Then a purely descended cycle with regular trace forces every transient trace to vanish | `MassEqualityRigidity.piece_eq_zero` |
| Two-strand Hecke algebra, trace of left multiplication, Markov expectation as descent: the inequality is strict for `T + T⁻¹` | `MassEqualityRigidity.hecke_two_strict` |
| On a jet level of finite rank, `tr_trans(ϱ, p_i) = d_i · tr_desc(ϱ)`, and the equality holds for every cycle | `JetLevelTrace.jet_level_mass` |

## 3. Which reading of the trace gives what

| Reading | Transient trace | Equality |
|---|---|---|
| Trace of left multiplication, finite jet level | `d_i` times the descended trace | holds |
| Habiro evaluation of the coloured invariants (`prop:descended-level-zero`) | zero at every level | holds, with no transient contribution |
| Markov trace with its own conditional expectation | zero | holds, with no transient contribution |
| Trace of left multiplication on `H_2(q)`, Markov expectation as descent | not proportional | fails |

The last row is not the tower of the paper. It shows that no argument from the idempotent splitting
alone can prove the conjecture.

## 4. What stays open

- The tower over an algebra of infinite rank, where the trace needs a regularisation.
- `lem:topological-mass-dilogarithm` identifies the transient norm with a quantum dilogarithm. On a
  finite jet level the transient trace is a whole multiple of the descended trace, so the
  identification cannot come from this trace. The lemma works with a multiplicative integral, and it
  is not changed here.
- `TransientLocalisationNormEquality`, for the multiplicative integral.

## 5. Prior work

- Corpus: `mass_decomposition_eq_iff` settles one cycle at a time;
  `transient_trace_eq_zero_of_global_compat` is the case of a trace-preserving descent.
- That equality in the triangle inequality means a common ray, and that the regular trace on a free
  extension is the rank times the trace below, are standard facts. The proofs here are self-contained.
