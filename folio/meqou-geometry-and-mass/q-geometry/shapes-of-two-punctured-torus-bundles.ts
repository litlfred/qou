import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:shapes-of-two-punctured-torus-bundles",
  title: "Exact shapes of the punctured-torus bundles $R^4L$ and $R^6L$",
  lean: { ref: "qou:QOU.Archimedean.LeptonBundleNahm.tauClass_mem_blochGroup" },
  proofs: ["prf:shapes-of-two-punctured-torus-bundles"],
  uses: ["prop:gluing-equations-give-a-bloch-class", "prop:gluing-matrices-of-punctured-torus-bundles", "cor:figure-eight-bloch-class", "meqou-standard-model:def:muon", "meqou-standard-model:def:tau-lepton", "meqou-standard-model:prop:lepton-connector-monodromy"],
  tags: ["bloch-group", "gluing-equations", "punctured-torus-bundle", "lepton", "shape-field"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "KG backfill (bean qou-1j0b, group 2). Lean: (a) is muSolution and muClass_mem_blochGroup in LeptonBundleNahm, (b) is tauSolution and tauClass_mem_blochGroup in LeptonBundleNahmTauR6L. Lean uses s = 1 - u, with s^3 - 6s^2 + 8s - 4 = 0 and 3s^4 - 13s^3 + 25s^2 - 22s + 8 = 0, and polynomial formulas for the shapes. The form with u on the page is equivalent and was found while writing. Irreducibility of the polynomials is not in Lean. Which root gives positive imaginary parts for R^6L is tau_selector, and the Transcendental file LeptonBundleNahmTauSelector supplies the real root of the resolvent sextic that it needs. The approximate roots on the page are only to say which root is meant." },
  ],
});
