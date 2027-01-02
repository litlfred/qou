import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:two-sided-hecke-algebra-characters",
  title: "The characters of the two-sided Hecke algebra",
  lean: { ref: "qou:QOU.SchurWeyl.MixedTensor.chi_std_eq_tableaux" },
  proofs: ["prf:two-sided-hecke-algebra-characters"],
  uses: ["prop:two-sided-hecke-algebra-on-mixed-tensors", "prop:quantum-schur-weyl-duality"],
  cites: ["halverson1995", "halverson1996", "geckpfeiffer2000", "ram1991"],
  tags: ["two-sided-hecke-algebra", "character", "murnaghan-nakayama-rule", "rational-schur-function"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-5dio, group 4). Lean: BraidKnotOctonion/MixedTensor. Part 1 is TwoHecke.trace_ext (TraceDetermined.lean), part 2 frobenius and part 3 chi_std_eq_tableaux (Frobenius.lean). The modules are those of the page before. Lean lists the blocks from the last to the first and removes the hooks in the order of that list; the values do not depend on the order, by part 2. The weight of Lean is written with the numbers of rows and of joined rows, which is the same number. The examples are not in Lean." },
  ],
});
