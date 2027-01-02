import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:plane-partitions-in-a-box",
  title: "Plane partitions in a box",
  lean: { ref: "qou:QOU.Mathlib.MacMahonBox.qEhrhart_grid" },
  proofs: ["prf:plane-partitions-in-a-box"],
  uses: [],
  cites: ["stanley1999", "chapoton2016"],
  tags: ["plane-partitions", "q-ehrhart-polynomial", "schur-polynomial", "ring-first"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 11). Lean: BraidKnotOctonion/MacMahonBox.lean. Item 1 is macMahon and item 2 is qEhrhart_grid; both number the rows and columns from 0. Lean takes another way to item 1: it uses the hook formula for the principal value of a Schur polynomial (PrincipalSchurHook.lean) in place of the quotient of determinants. Not in Lean: the example. The general theorem that every finite poset has one q-Ehrhart polynomial, and its reciprocity, are in MathlibExt/PPartitionReciprocity.lean and have no page yet. A script that is not in the repository checks both items for a, b, k up to 3." },
  ],
});
