import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:quasi-spin-seniority-energy",
  proofs: ["prf:quasi-spin-seniority-energy"],
  title: "Racah's seniority energy from the quasi-spin relations",
  lean: {
    ref: "qou:QOU.Nuclear.QuasiSpinSeniorityStaggering.pairing_eigen",
  },
  cites: ["racah1943", "kerman1961"],
  tags: ["pairing", "seniority", "quasi-spin", "ring-first"],
});
