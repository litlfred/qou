import { proof } from "../../schema/builders";

export default proof({
  label: "prf:koide-finite-q-sector-drift",
  of: "prop:koide-finite-q-sector-drift",
  title: "Proof of at finite q the trace-weighted sector balance misses Koide's two thirds by a gap proportional to (q squared minus 1) squared",
  lean: { ref: "qou:QOU.StandardModel.KoideFiniteQSectorDriftExclusion.tl3_convD_schur_weyl_sector_ratio_equivalence" },
  uses: ["prop:koide-finite-q-sector-drift"],
});
