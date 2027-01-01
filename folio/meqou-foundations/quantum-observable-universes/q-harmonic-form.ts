import { definition } from "../../schema/builders";

export default definition({
  label: "def:q-harmonic-form",
  defines: ["q-harmonic-form"],
  title: "Particle (eigenform of the $q$-Laplacian)",
  tags: ["particle", "harmonic"],
  lean: { ref: "qou:QOU.QEigenform",
    validation: "leanok",
  },
  uses: ["def:categorical-q-ext-deriv"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-08-07",
      body:
        "**§7c base-ring note (archimedean specialisation).** `QEigenform'` " +
        "extends `ReebDecomposition M`, whose components are `M → ℝ`, and adds " +
        "`q_laplacian : M → ℝ`. The specialisation is inherited rather than " +
        "gratuitous: the record is by construction the *archimedean " +
        "realisation* of an eigenform of $\\Delta_q$, evaluated pointwise. " +
        "The Lean module docstring already records this, but the " +
        "`wall-side-correct` criterion reads the acknowledgement only from " +
        "this manifest and the `.md` — never from the `.lean` — so the note " +
        "has to live here to count.",
    },
  ],
});
