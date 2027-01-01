import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hecke-hook-idempotent-photon-pair",
  title: "The central (2,1) idempotent of H₃ and the hook part of a product of two vertex elements",
  lean: {
    ref: "qou:QOU.EightfoldWay.GammaGammaQuarkHookAndColemanGlashow.bare_vacuum_vs_chiral_photon_pair_hook21_population",
  },
  uses: ["meqou-foundations:prop:three-fold-quantum-schur-weyl-channels", "prop:hook-block-of-three-strands", "prop:baryon-octet-decomposition"],
  cites: ["iwahori1964", "wenzl1988"],
  tags: ["eightfold-way", "hecke-algebra", "idempotent", "reading"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-8imb cluster 1). Covers GammaGammaQuarkHookAndColemanGlashow (hook-idempotent part). Inputs flagged: H₃ is modelled by an explicit six-term normal form; the trivial and sign idempotents and the elements γ± = 1 ± (q or q⁻¹)hV are defined; reading γ± as photons of opposite helicity and the projected coefficients as quark channels is a name, not derived; the (q − 1)³ valuation identities of the same module are not used here. Sorry-free; CommRing, with LinearOrder and IsStrictOrderedRing for positivity." },
  ],
});
