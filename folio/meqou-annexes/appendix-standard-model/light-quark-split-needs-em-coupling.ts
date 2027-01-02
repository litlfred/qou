import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:light-quark-split-needs-em-coupling",
  title: "Isospin splittings do not fix m_d − m_u without the electromagnetic coupling",
  lean: { ref: "qou:QOU.EightfoldWay.LightQuarkSplitWeakIsospinAndBruhatPsl27.dashen_light_quark_split_nonidentifiable" },
  proofs: ["prf:light-quark-split-needs-em-coupling"],
  uses: ["prop:strange-ratio-from-kaon-pion-core","meqou-standard-model:ident:flavor-split-aether-mass"],
  cites: ["dashen1969"],
  tags: ["standard-model", "light-quarks", "isospin-breaking", "dashen", "identifiability"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb, cluster 9). Covers Part I of LightQuarkSplitWeakIsospinAndBruhatPsl27 and light_quark_rank1_shift_and_cal3_circularity of QuarkMassExtractionGatesAndStrongCouplingScaleReframing. ElectromagneticDashenCouplingPremise has a consistency witness only. Sorry-free; CommRing." },
  ],
});
