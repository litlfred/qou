import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:borromean-point-reflection-fcc",
  title: "The point reflection of the Borromean rings puts nucleon contacts on the FCC lattice",
  lean: { ref: "qou:QOU.Nuclear.BorromeanPointReflection.point_reflection" },
  uses: ["def:borromean-baryon", "prop:straight-contacts-force-fcc"],
  proofs: ["prf:borromean-point-reflection-fcc"],
  tags: ["fcc-lattice", "nuclear-geometry", "borromean", "provable"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Owner card tap 2026-12-28 16:59:53Z, option \"Point reflection of the rings\" on \"Open a pull request with which wording for N48?\". Issue #21336. That the contacts of a nucleon are kept by the reflection is a premise (N48), not derived. That three such ellipses are the Borromean rings is quoted as a standard fact and is not in the Lean." },
  ],
});
