import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:flavour-mu-tau-structural",
  title: "Structural facts behind the PMNS probes: the Hecke mode recursion, the Baxterised diagonal, and the forced charged-lepton subgroup of S4",
  lean: { ref: "qou:QOU.StandardModel.FlavourMuTau.forced_charged_lepton_subgroup" },
  uses: ["rem:ckm-coupling-line-stabiliser", "prop:spin-labels"],
  tags: ["pmns", "mu-tau", "hecke", "s4"],
  proofs: ["prf:flavour-mu-tau-structural"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster E part 1). Covers FlavourMuTauStructural (namespace QOU.StandardModel.FlavourMuTau; audit docs/audits/2026-12-13-quark-ratio-and-pmns-resolution-results.md). Numerical mixing values of the probes are not restated. Sorry-free, no measured value." },
  ],
});
