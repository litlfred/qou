import { remark } from "../../schema/builders";

export default remark({
  label: "rem:quark-charge-and-content-sums-scope",
  title: "What charge sums, linking numbers and quark content leave undetermined",
  lean: { ref: "qou:QOU.EightfoldWay.QuarkMassExtractionGatesAndStrongCouplingScaleReframing.four_simultaneous_intra_nucleon_eem_exclusions" },
  uses: ["meqou-standard-model:thm:cottingham-charge-sq-and-jucys-murphy-hyperfine", "prop:light-quark-split-needs-em-coupling"],
  tags: ["standard-model", "light-quarks", "electromagnetic-shift", "meson-content", "scope"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers Sections 1 and 2 of QuarkMassExtractionGatesAndStrongCouplingScaleReframing. IntraNucleonSelfChannel4BPremise, ContentToHyperbolicBraid4CPremise and HeavyQuarkLeptonPairingConventionPremise have no instance. Sorry-free." },
  ],
});
