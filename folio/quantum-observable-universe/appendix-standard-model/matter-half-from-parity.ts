import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:matter-half-from-parity",
  title: "Why matter is one half of the exterior algebra of the five lines",
  lean: { ref: "qou:QOU.StandardModel.MatterHalfFromParity.reachable_iff_same_parity" },
  uses: ["prop:quark-hypercharge-from-determinant"],
  cites: ["baez-huerta2010", "furey2016"],
  tags: ["appendix", "standard-model", "matter", "exterior-algebra", "antiparticle"],
  proofs: ["prf:matter-half-from-parity"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers MatterHalfFromParity. Finite combinatorics on subsets of Fin 5, charges in a commutative ring. Remaining input: one generation is the fermionic Fock space of V + W* and interactions act by fermion bilinears. Sorry-free." },
  ],
});
