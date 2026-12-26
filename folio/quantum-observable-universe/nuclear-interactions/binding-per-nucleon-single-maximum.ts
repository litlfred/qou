import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:binding-per-nucleon-single-maximum",
  title: "Volume, surface and Coulomb energy give the binding per nucleon exactly one maximum",
  lean: { ref: "qou:QOU.Nuclear.AlphaClusterFccSaturationAndPeak.virial_saturation_unique_peak_and_turnover" },
  proofs: ["prf:binding-per-nucleon-single-maximum"],
  uses: [],
  cites: ["weizsacker1935", "bethe1936"],
  tags: ["binding-energy", "liquid-drop", "saturation"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-v1a8, alpha cluster). Lean, sorry-free, over an ordered commutative ring with the denominators cleared: `virial_saturation_unique_peak_and_turnover` with `perNucleonTimesU_cross_diff_eq` (`QOU/Nuclear/AlphaClusterFccSaturationAndPeak.lean`). The Lean coefficient `aCsym` is $a_C$ here." },
  ],
});
