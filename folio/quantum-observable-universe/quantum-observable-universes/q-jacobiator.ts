import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:q-jacobiator",
  lean: { ref: "qou:QOU.QJacobiator.q_jacobiator",
    validation: "not_checked",
  },
  title: "Jacobiator of the q-Lie bracket",
  tags: ["q-deformation", "lie-bracket", "leibniz-algebra"],
  uses: ["def:categorical-q-lie-bracket"],
  proofs: ["prf:q-jacobiator"],
  rendered: [
    { mime: "image/svg+xml", url: "rendered/q-jacobiator-0.svg", blockIndex: 0, hash: "1aac21e2c547" },
  ],
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "(Resolved 2026-12-07: QOU.QJacobiator.q_jacobiator now proves the Jacobiator formula for horizontal fields, and not_leibniz the Leibniz conclusion; the Darboux example is cited \\cite{geiges2008}; Lean statement pending.) The Lean declaration jacobiator_nonzero proves that $-q^{-1}(1 - q^{-1})\\,c \\neq 0$ for $q \\neq 1$ and $c \\neq 0$ in a domain; the Jacobiator formula for horizontal vector fields, the non-degeneracy of the Levi form and the conclusion that the bracket is not Leibniz are not formalised.",
    },
  ],
});
