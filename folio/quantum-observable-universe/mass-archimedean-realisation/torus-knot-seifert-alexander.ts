import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-knot-seifert-alexander",
  title: "The Seifert form of $T(2, 2g+1)$ is unimodular and its continuant divides $X^{2n}-1$",
  lean: {
    ref: "qou:QOU.Mass.TorusKnotPages.torus_knot_seifert_alexander",
    sorryFree: true,
    validation: "not_checked",
  },
  proofs: ["prf:torus-knot-seifert-alexander"],
  tags: ["knot-theory", "torus-knots", "seifert-form", "alexander-polynomial", "lean-formalised"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Split out of prop:canonical-closure-torus-chain by the result-completeness drain (owner standing rule 2026-12-11, verbatim \"Yes, standing rule (Recommended)\", rule 4): this is the part of that result the Lean proves. The rest is now conj:canonical-closure-torus-chain (bean qou-72du). Lean compiled single-threaded against the v4.24.0 cache; axioms propext, Classical.choice, Quot.sound; no sorry." },
  ],
});
