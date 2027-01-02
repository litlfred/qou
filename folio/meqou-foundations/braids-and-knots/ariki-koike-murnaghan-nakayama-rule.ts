import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:ariki-koike-murnaghan-nakayama-rule",
  title: "The Murnaghan–Nakayama rule for the Ariki–Koike algebra",
  lean: { ref: "qou:ArikiKoike.halverson_ram_theorem_2_15" },
  proofs: ["prf:ariki-koike-murnaghan-nakayama-rule"],
  uses: ["prop:ariki-koike-simple-modules"],
  cites: ["halverson_ram_1998", "ram1991"],
  tags: ["ariki-koike-algebra", "character", "murnaghan-nakayama-rule", "border-strip"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 1). Lean: BraidKnotOctonion/ArikiKoike/Characters.lean, halverson_ram_theorem_2_15 (part 1). Parts 2, 3 and 4 are halverson_ram_theorem_2_17_block, halverson_ram_theorem_2_17_zero and halverson_ram_theorem_2_17_pos in SkewDeltaFormula.lean. The chains of Lean are chains of sets of boxes; if a set is not a shape the term is zero. Lean proves the sum over the orders for an element z with units c_b - z, this page for a variable z. The examples and the remark on q = 1 are not in these files; q = 1 itself is excluded by the assumptions, and the formulas of parts 2 and 3 are specialised." },
  ],
});
