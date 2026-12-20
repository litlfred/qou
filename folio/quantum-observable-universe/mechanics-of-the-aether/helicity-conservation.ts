import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:helicity-conservation",
  renamedFrom: ["prop:helicity-conservation"],
  lean: { ref: "qou:QOU.FluidDynamics.helicity_conservation", validation: "not_checked" },
  title: "Categorical helicity conservation",
  uses: [
    "rem:braid-fluid",
    "conj:discrete-vortex-spectrum",
    "prop:closure-unseen-subword",
    "prop:alexander-theorem",
    "prop:markov-theorem",
  ],
  cites: ["moffatt-ricca-helicity", "komendarczyk2008", "moffatt1969", "alexander1923", "markov1936", "birman1974"],
  tags: ["helicity", "topological-invariant", "conservation", "fluid-dynamics", "knot"],
});
