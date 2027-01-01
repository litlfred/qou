import { proposition } from "../../schema/builders";

export default proposition({
  authorNotes: [
    { kind: "refined-framing", date: "2026-12-27", body: "Uniqueness restated with the level 0 part given (owner card 2026-12-27, \"Yes, correct all five\"). The statement assumed that $\\mathrm{End}_{\\mathbf{C}}(A_0)$ is spanned over $R$ by the identity and asked for $\\varphi(\\mathrm{id}_{A_0}) = 1$; with $\\varepsilon_0 \\circ \\eta_0 = 1$ that assumption forces $A_0 \\cong \\mathbf{1}$ (Lean: `UnitCounitTower.unit_counit_eq_id_of_spanned`). `vacuum_state_exists_unique` now takes the level 0 part as its hypothesis; `existsUnique_compatible` proves that every functional at level 0 extends to exactly one descent-compatible family." },
    { kind: "note", date: "2026-12-11", body: "Hypothesis (H) stated (owner standing rule 2026-12-11, rule 2): the existence step used that ascent preserves units and retraction preserves counits, which lem:descent gives only for A = O(G). lean.ref moved to `UnitCounitTower.vacuum_state_exists_unique`, which builds the vacuum functional from units and counits under (H), proves it normalised and descent compatible, and derives uniqueness through `vacuum_functional_unique` (axioms propext, Quot.sound). G_q-invariance is not formalised; the proof shows G_q acts trivially." },
    { kind: "note", date: "2026-12-07", body: "lean.ref moved from `invariant_functional_unique`, which takes the Schur property as a hypothesis, to `vacuum_functional_unique`, which takes the statement's hypothesis (level 0 spanned by the identity) and the normalisation and derives equality with the trace family." },
    { kind: "refined-framing", date: "2026-12-07", body: "Statement corrected (owner: \"Fix all as proposed\", 2026-12-07). $G_q$ acts trivially by conjugation on each $\\mathrm{End}_{\\mathbf{C}}(A_n)$, so every functional is invariant and invariance cannot single one out; uniqueness now holds among descent-compatible functionals, given $\\mathrm{End}_{\\mathbf{C}}(A_0) = R \\cdot \\mathrm{id}$. The previous text read: \"There exists a unique $R$-linear functional $\\varphi \\colon \\mathcal{A}_\\infty \\to R$ with $\\varphi(\\mathrm{id}) = 1$ that is $G_q$-invariant [...] In the archimedean realisation, $G_q = \\mathrm{SU}_q(2)$ and $\\varphi$ is the unique normalised $\\mathrm{SU}(2)$-invariant state on the $C^*$-algebraic direct limit.\"" },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration invariant_functional_unique proves that a descent-compatible family of linear functionals is a scalar multiple of the Frobenius trace, given a Schur-type condition at level zero as hypothesis; existence of the state, its normalisation and positivity, and $G_q$-invariance are not formalised." },
  ],
  label: "prop:vacuum-state",
  examples: ["ex:vacuum-state-su2"],
  title: "Existence and Uniqueness of the Vacuum State",
  tags: ["vacuum-state", "invariant", "frobenius-trace"],
  lean: { ref: "qou:QOU.Torsion.UnitCounitTower.vacuum_state_exists_unique",
    validation: "not_checked",
  },
  uses: [
    "def:direct-limit-algebra",
    "def:quantum-gauge-group",
    "lem:descent",
  ],
  proofs: ["prf:vacuum-state"],
});
