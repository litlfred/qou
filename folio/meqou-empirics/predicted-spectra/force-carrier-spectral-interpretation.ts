import { remark } from "../../schema/builders";

export default remark({
  label: "rem:force-carrier-spectral-interpretation",
  uses: ["meqou-standard-model:rem:force-knot-identification", "meqou-standard-model:prop:em-coupling-projection", "meqou-geometry-and-mass:prop:torus-knot-generators", "meqou-geometry-and-mass:ex:chi-minus-six-derivation"],
  title:
    "What is fixed once the genus-four pair is chosen",
  interprets: "meqou-standard-model:prop:force-carrier-bring-uniqueness",
  tags: [
    "interpretation",
    "force-carrier",
    "no-fitting",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02, relayed by the swarm manager: \"Say that 9 and 10 in the formula for alpha rest on choices (genus 4, knots with the genus of the surface, N76), instead of 'three results force' them?\" \"Yes, correct it (Recommended)\". The page said that three independent results force the denominator. Texts and reasons: docs/audits/2027-01-02-weak-vertex-repairs-and-genus-four-pair.md." },
    {
      kind: "note",
      date: "2026-12-30",
      body:
        "Wave-11 integration of PR #22009 (QOU.StandardModel.PlanckBlackbodyWienAndRelativisticStatisticsBridge; " +
        "witness planck-blackbody-wien-and-relativistic-statistics.witness.json): Stefan-Boltzmann " +
        "pi^2/60, Wien 1.76x peak shift, 7/8 Fermi/Bose statistics, and 3.87e-151 dual-engine " +
        "precision on CMB (2.72548 K) and Solar photosphere (502 nm vs 883 nm).",
    },
  ],
});
