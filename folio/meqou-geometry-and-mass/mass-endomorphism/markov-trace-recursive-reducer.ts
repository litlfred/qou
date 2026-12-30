import { proposition } from "../../schema/builders";

/**
 * Existence and termination of a recursive symbolic Markov-trace
 * reducer for arbitrary words in $H_n(q)$, building on the
 * Hecke-quadratic + Markov-axiom + cyclic-trace data.
 *
 * The algorithm:
 *
 *   1. Expand the input braid word β ∈ B_n into the canonical
 *      Hecke basis {T_w : w ∈ S_n} via iterated Hecke quadratic.
 *      (`gb_filtration_jet_tracker.HeckeElement`).
 *   2. For each basis element T_w, compute tr_M(T_w) by recursion
 *      on the Coxeter length ℓ(w):
 *      • base case: ℓ(w) = 0 ⇒ tr_M = 1.
 *      • if w doesn't use σ_{n-2} (the highest generator of H_n),
 *        truncate to S_{n-1} and recurse with smaller ambient
 *        algebra.
 *      • otherwise, take the reduced word in which σ_{n-2} occurs
 *        exactly once, cyclically rotate, drop σ_{n-2} via the
 *        Markov axiom (gaining a factor of z), and expand the rotated
 *        remainder in the basis of H_{n-1}. Each call lowers the
 *        ambient n, so termination is guaranteed.
 *   3. Sum c_w · tr_M(T_w) over the basis expansion.
 *
 * Memoisation on `(perm, n)` makes repeated atom evaluations
 * fast: the basis of S_n has finitely many elements, each computed
 * once per ambient n.
 *
 * Establishes the **disjoint-product property** for tr_M on
 * commuting clusters in H_n: if α uses only generators σ_{i<k} and
 * β uses only σ_{j>k+1} (separated by an unused generator slot),
 * then tr_M(α ⊗ β) = tr_M(α) · tr_M(β). Verified empirically on the
 * deuteron's H_6 disjoint cluster σ₁⁷σ₂⁴ ⊕ σ₄⁶σ₅⁴σ₄⁻¹.
 */
export default proposition({
  label: "prop:markov-trace-recursive-reducer",
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "lean.ref now points to markov_trace_recursive_reducer, which states the whole proposition over any commutative ring: the evaluator trWord satisfies every axiom, it is the only function of positive words that does, and both product laws. The algorithm in the statement now names the reduced word it uses: the Markov axiom strips the top letter only when that letter occurs once, which the word s_k ... s_{n-1} u with u in S_{n-1} guarantees (σ₂σ₁σ₂ shows that an arbitrary reduced word does not). The script already used this word.",
    },
    {
      kind: "note",
      date: "2026-12-07",
      body: "The restricted axiom set (stripping, stability and cyclicity on words of H_n, plus the Hecke quadratic, braid and far-commutation relations) is the one the Lean formalisation uses.",
    },
    {
      kind: "status",
      date: "2026-12-07",
      body: "Lean (sibling `.lean`, sorry-free; axioms propext, Classical.choice, Quot.sound): `markovTrace_disjointProduct` (the shared-strand law, by Ocneanu's reduction `HeckeRel.reduce`: a function on positive words that satisfies the in-context Hecke, braid and far-commutation relations and vanishes on words using the top generator at most once vanishes everywhere); `markovTrace_unique` (two traces with the same z and h agree on every positive word); the computable evaluator `trWord` (structurally recursive, so Lean checks its termination) with `trWord_isMarkovTrace`, `exists_isMarkovTrace` and `isMarkovTrace_eq_trWord` (a Markov trace exists for every z and h over any commutative ring, and every Markov trace equals `trWord`); `markovTrace_shift` and `markovTrace_disjointProduct_split`. Not formalised: the O(ℓ(β)·n!) complexity bound, and correctness of `markov_trace_recursive.py` itself.",
    },
  ],
  title:
    "Existence of a recursive symbolic Markov-trace reducer for $H_n(q)$ with disjoint-product property",
  proofs: ["prf:markov-trace-recursive-reducer"],
  uses: [
    "prop:markov-trace-axiomatic-closed-form",
    "meqou-foundations:thm:jones-markov-trace",
  ],
  cites: ["jones1987", "kassel1995", "wenzl1988"],
  computation: {
    engine: "sympy",
    script:
      "computations/markov/markov_trace_recursive.py",
    // markov-trace-axiomatic-multi-atom.witness.json was declared here too,
    // and disagreed with the one above by 17%.  It is the output of a
    // DIFFERENT script (markov_trace_axiomatic_multi_atom.py, not this
    // block's declared `script`), it has not been regenerated since the
    // Markov parameter moved to z = q^3/(q^2+1), and its own
    // `convention_status` field reads DEPRECATED_NON_CANONICAL — "DO NOT use
    // for mass predictions".  A block citing a witness that disowns itself
    // is how the convention-C values reached this proposition's table.
    // Dropped as backing; the file stays in the tree as a record.
    witness: [
      "computations/markov/markov-trace-recursive.witness.json",
    ],
    status: "verified",
    requires: ["sympy"],
  },
  lean: {
    ref: "qou:QOU.BraidKnot.markov_trace_recursive_reducer",
    validation: "not_checked",
  },
  tags: [
    "markov-trace",
    "axiomatic-reduction",
    "recursive-algorithm",
    "disjoint-product",
    "memoisation",
    "termination",
  ],
});
