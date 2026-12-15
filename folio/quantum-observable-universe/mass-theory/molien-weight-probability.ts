import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:molien-weight-probability",
  title:
    "The Molien weight $f^\\lambda q^{-\\kappa_\\lambda}\\dim_q(\\lambda)/[n]_q!$ is a probability measure on partitions for $q > 1$",
  tags: ["molien", "fake-degree", "q-plancherel", "wedderburn", "lean"],
  lean: {
    ref: "qou:QOU.MassTheory.MolienWeightProbability.molienWeight_isProbability",
    validation: "not_checked",
  },
  cites: ["steinberg1964"],
  uses: [],
  proofs: ["prf:molien-weight-probability"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): original wording: \"the functionals $\\Phi_k = \\sum_{\\mathrm{depth}(\\lambda) = k} w_\\lambda(q)\\log|P_\\lambda|$ of [the curvature-rank residue functional](#conj:plancherel-term-7-formulation) sum over $k$\" The conjecture refers back to this proposition." },
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split out of conj:plancherel-term-7-formulation (bean qou-j4cz): its checkable content, positivity and normalisation of the Molien weight, proved in Lean (molienWeight_pos, sum_molienWeight_eq_one, molienWeight_isProbability; strata: sum_stratumMass_eq_one, sum_molienPhi).",
    },
  ],
});
