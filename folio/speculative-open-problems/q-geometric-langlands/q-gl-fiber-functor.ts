import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:q-gl-fiber-functor",
  tracking: ["cj463"],
  proofs: ["prf:q-gl-fiber-functor-sketch"],
  title: "Normalisation of the $q$-Langlands correspondence",
  uses: [
    "conj:q-geometric-langlands",
    "prop:normalised-linear-equivalence",
    "prop:fibre-functor-not-normalisation",
  ],
  cites: ["gaitsgory-raskin2024-glc1"],
  tags: ["geometric-langlands", "fiber-functor", "whittaker-normalisation"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Restated (bean cj463). The earlier wording claimed that the Hecke action and the fibre functor determine the equivalence up to a unique isomorphism; prop:fibre-functor-not-normalisation is a counterexample. Its Hom formula also paired a functor with values in modules with a representation category. The uniqueness is now prop:normalised-linear-equivalence, and the open part is the normalising object. The Lean reference to the class q_gl_fiber_functor is removed, because that class has a trivial instance." },
  ],
});
