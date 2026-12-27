import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:neutral-v-line-is-a-dirac-pairing",
  title: "A neutral weak line is the same as a Dirac pairing of the vacuum with a lepton, integrality on colour singlets does not give it, and no doublet-equivariant datum fixes it",
  lean: { ref: "qou:QOU.StandardModel.NeutralVLineSearch.dirac_nu_iff_neutral_vLine" },
  uses: ["prop:neutral-lepton-fixes-charges", "rem:weak-isospin-sign-scope"],
  tags: ["hypercharge", "neutral-line", "dirac-neutrino", "schur"],
  proofs: ["prf:neutral-v-line-is-a-dirac-pairing"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster M part 2). Covers NeutralVLineSearch and NeutralVLineCoev. Commutative ring; integral domain where stated. . Sorry-free, no measured value." },
  ],
});
