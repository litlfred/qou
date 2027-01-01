import { proof } from "../../schema/builders";

export default proof({
  label: "prf:categorical-self-duality",
  title: "Proof of Categorical self-duality",
  uses: ["prop:categorical-self-duality", "def:categorical-instanton"],
  lean: { ref: "qou:QOU.CategoricalSelfDuality.Bogomolny.categorical_self_duality",
    validation: "leanok",
  },
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean theorem `QOU.CategoricalSelfDuality.Bogomolny.categorical_self_duality` proves the bound and the equality case over an ordered commutative ring: with a symmetric positive-definite pairing preserved by $\\star_q$ and $F = F^+ + F^-$, $\\star_q F^\\pm = \\pm F^\\pm$, the two parts are orthogonal, $S - \\int F\\wedge_q F = 2\\langle F^-, F^-\\rangle \\geq 0$, and equality holds exactly when $F^- = 0$." },
  ],
});
