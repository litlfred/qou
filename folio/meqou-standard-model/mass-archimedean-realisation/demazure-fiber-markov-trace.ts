import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "The sentence that cited D_w(lambda) as the character of the Demazure module is gone from the statement: it is now prop:demazure-character-formula, with a proof." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "Bean `qou-iicg`: the tableau expansion of $D_{w_0}(\\lambda)$ is proved in Lean, no longer cited. `Demazure.fiber_trace` (`HeckeTemperleyLieb/DemazureFiberTrace.lean`) builds $D_w(\\lambda)$ from the Demazure operators on $\\mathbb{Z}[x_0, \\dots, x_{n}]$ (`MathlibExt/DemazureOperator.lean`, `HeckeTemperleyLieb/DemazureCharacter.lean`), over any ordered commutative ring, with the ratio stated without dividing. The statement now defines $D_w(\\lambda)$ by the operators; that it is the character of the Demazure module is cited (kashiwara1990-duke) and not used.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fix round 3 after independent review (the round 2 lean.ref still worked under the class DemazureModel, which has no instance). New lean.ref demazure_trace_at_w0_eq_y_of_ssyt_sum takes the Demazure character D, the longest word w0 and y_lambda as explicit arguments, with no class, so the tableau expansion hD is its only hypothesis on D; the bridge demazureFiberMarkovTrace_eq_traceOf (rfl) relates it to the class-based functional. The proof says that mu is the shape of lambda and that the Lean allows any exponents e. Locators: macdonald1995 I (5.12) kept; fulton-harris1991 Thm. 6.3 kept for the character of S_lambda C^n only; the highest-weight identification of S_lambda C^n is cited to fulton-harris1991 without a theorem number, because no locator could be checked (the book is not in library/ and its reference record lists no contents).",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fix round 2 after independent review. New Lean demazure_at_w0_equals_y_lambda_of_ssyt_sum (new lean.ref) indexes the tableau sum by Mathlib SemistandardYoungTableau and proves the non-emptiness from l(lambda) <= n (highestWeight, row i filled by i), so the cited tableau expansion hD is the only hypothesis; the proof says so. Locators: the character of the irreducible GL_n-module is s_lambda, fulton-harris1991 Thm. 6.3 (replaces the bare kashiwara1991, which is not a source for it); s_lambda as the SSYT sum, macdonald1995 I (5.12). The identification of the Demazure module at w_0 with V(lambda) is argued in Step 1. Lean bean qou-iicg.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Fix round after independent review (the non-vanishing of D_{w_0} was the class field schur_nonzero, with no instance). The lean.ref is now demazure_at_w0_equals_y_lambda_of_tableau_sum, which derives D_{w_0} != 0 for q > 0 from its tableau expansion (hypothesis hD over a non-empty finite set) and does not use schur_nonzero. The hidden hypothesis l(lambda) <= n is stated, and the range is q > 0. The tableau expansion D_{w_0} = s_lambda = sum over SSYT is cited (kashiwara1991, macdonald1995); its Lean formalisation is bean qou-iicg.",
    },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rules 3 and 4): the statement is narrowed to what the Lean demazure_at_w0_equals_y_lambda proves, saturation at w_0 for q > 1. The Lean takes the non-vanishing of D_{w_0} at q > 1 as the DemazureModel field schur_nonzero; the narrative proof derives it (Step 1). The share for w < w_0, its q = 1 limit and the LP/SDP sentence moved to rem:demazure-fiber-share.",
    },
    {
      kind: "note",
      date: "2026-11-24",
      body: "Formalisation audit (`qou-x60n`, `qou-z9ws`): `2026-08-30-context-classes-hand-adjudicated.lean` records the single-partition witness for the retired `QOU.BraidsAndKnots.demazure_fiber_markov_trace` context wrapper.",
      see: "docs/audits/2026-08-30-context-classes-hand-adjudicated.lean",
    },
    {
      kind: "caveat",
      date: "2026-11-16",
      body: "The Lean sibling carried `axiom demazure_principal_specialization_eq_schur_axiom`, asserting that every `DemazureModel` instance has `D_{w0}(λ)` equal to one opaque value. That axiom was inconsistent: two instances with constant characters 1 and 2 both satisfy `schur_nonzero`, and the axiom then proves `1 = 2` (checked lean-direct: a `theorem : False` compiled against it). The identity is now the class field `schur_recovery`, so it constrains a given instance rather than all of them. The statement also called $V_\\lambda$ an $S_n$-module; Demazure characters belong to highest-weight $\\mathrm{GL}_n$-modules, now stated.",
    },
    {
      kind: "note",
      date: "2026-08-08",
      body:
        "**§7c base-ring note.** Two independent reasons the Lean sibling " +
        "stays on `ℝ`. (i) **Ordering**: every substantive declaration " +
        "carries `(q : ℝ) (hq : q > 1)` — the principal-specialisation " +
        "`x_i ↦ q^{i-1}` and the `schur_recovery` field of `DemazureModel` " +
        "are stated in the `q > 1` regime, and `q > 1` has no " +
        "generic-`CommRing` form. (ii) **`opaque`**: `yLambda` and " +
        "`demazureCharacter` are `opaque`, and a polymorphic `opaque` is a " +
        "*family of unrelated constants*, which would misrepresent the " +
        "specific Markov coefficient being named — the same ground on which " +
        "`markov_identification` was refuted in the 2026-08-08 audit §8. " +
        "Reclassified from WEAK to MED by that audit §7 for the `>` it was " +
        "missing; the `>` is genuine.",
    },
  ],
  label: "prop:demazure-fiber-markov-trace",
  title:
    "Demazure-fiber Markov-trace functional $T^{\\mathrm{Dem}}(\\lambda; w) = y_\\lambda \\cdot D_w(\\lambda) / D_{w_0}(\\lambda)$",
  lean: {
    ref: "qou:Demazure.fiber_trace",
    validation: "leanok",
  },
  computation: {
    engine: "sympy",
    script: "computations/demazure_markov_trace.py",
    witness: "computations/demazure-markov-trace.witness.json",
    status: "verified",
    requires: ["sympy"],
  },
  uses: ["meqou-foundations:prop:demazure-fiber-principal-specialisation", "prop:macdonald-hook-telescope"],
  proofs: ["prf:demazure-fiber-markov-trace"],
  cites: ["lecouvey2007", "macdonald1995"],
  tags: [
    "demazure",
    "markov-trace",
    "resonance",
    "kashiwara-graph",
    "weight-lattice",
    "wenzl-bridge",
    "crystal-basis-shortcut",
  ],
});
