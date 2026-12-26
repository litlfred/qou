import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:higgs-prefactor-split",
  title: "The 1/6 in 6 m_H = [3]_q v splits into a spin-one mean and a classical-point premise",
  lean: { ref: "qou:QOU.StandardModel.HiggsPrefactorDecomposition.six_mH_iff_half_mean" },
  uses: ["thm:higgs-plancherel-and-spectral-quartic"],
  tags: ["higgs", "higgs-mass", "quantum-dimension", "named-premise"],
  proofs: ["prf:higgs-prefactor-split"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster C part 2). Covers HiggsPrefactorDecomposition (issue #14072). Commutative ring; part 3 over a domain of characteristic zero. Premise class HiggsPrefactorPremises has no global instance (Higgs carrier ruling 2026-12-26: T(2,8) carries the Higgs doublet, h its bar-even part; 4₁ is the mass mechanism). Sorry-free, no measured value." },
  ],
});
