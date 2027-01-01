import { proposition } from "../../schema/builders";

/** The e-restricted partitions are the component of the empty partition under the good-node operators. */
export default proposition({
  label: "prop:restricted-partitions-crystal",
  title: "The restricted partitions are the crystal component of the empty partition",
  proofs: ["prf:restricted-partitions-crystal"],
  lean: { ref: "qou:QOU.BraidKnot.MurphyRestricted.restricted_partitions_crystal", validation: "leanok" },
  uses: ["prop:hecke-simple-modules-restricted"],
  cites: ["ariki2007finite", "kashiwara1991"],
  tags: ["crystal-graph", "partitions", "root-of-unity", "simple-modules", "hecke-algebra"],
  authorNotes: [
    { kind: "status", date: "2026-12-27", body: "Bean qou-frbn. lean.ref now names one theorem that states every item, in lean/BraidKnotOctonion/RestrictedCrystalStatement.lean; no sorry, standard axioms only." },
    { kind: "status", date: "2026-12-23", body: "Issue #18503, bean qou-mmcr. Lean, MathlibExt/MisraMiwa: part 1 is Maya.low_iff with Rows.Low.unique and Rows.Low.unique_left, part 2 is Rows.exists_strings and Rows.total_eq, part 3 is Rows.Low.restricted_iff and Rows.reach_iff. Part 4 is simple_classification_crystal (BraidKnotOctonion/MurphyCrystal.lean). e = infinity is e = 0 in Lean. The identification with Kashiwara's B(Lambda_0) is prop:basic-module-crystal-base." },
  ],
});
