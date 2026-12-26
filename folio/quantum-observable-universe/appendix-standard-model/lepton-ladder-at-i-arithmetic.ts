import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-at-i-arithmetic",
  title: "At a square root of -1 the reduced two-strand ring masses of the electron, muon and tau words form an arithmetic ladder",
  lean: { ref: "qou:QOU.StandardModel.T26.LeptonMassAtI.ladder_at_i_arithmetic" },
  uses: ["def:mass-identity"],
  tags: ["leptons", "ring-mass", "root-of-unity", "tau"],
  proofs: ["prf:lepton-ladder-at-i-arithmetic"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r clusters F-M). Covers T26LeptonMassAtI (namespace QOU.StandardModel.T26.LeptonMassAtI). Commutative ring with i*i = -1. The reduced masses J are the N = 2 ring masses of NeutrinoKnotWordRingMass divided by q^2 + 1. Sorry-free, no measured value." },
  ],
});
