import { definition } from "../../schema/builders";

/**
 * Constituent magnetic moment on a three-strand spin-flavour state (issue #10950).
 * No sibling .lean: the definition lives in the library tree
 * (QOU/StandardModel/NucleonMagneticMoment.lean; no-shadowing rule, AGENTS.md §0a).
 */
export default definition({
  label: "def:constituent-magnetic-moment",
  title: "Constituent magnetic moment of a three-strand state",
  defines: ["constituent-magnetic-moment"],
  lean: { ref: "qou:QOU.StandardModel.NucleonMagneticMoment.muP" },
  uses: ["prop:baryon-octet-decomposition"],
  tags: ["magnetic-moment", "nucleon", "spin-flavour"],
});
