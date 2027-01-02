import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braid-order-zero",
  title: "At order zero in the Planck factor a braid is its permutation",
  interprets: "def:observation",
  tags: ["observation", "braid", "planck-constant", "permutation", "interpretation"],
  uses: ["def:observation", "def:quantum-planck-constant"],
  cites: ["artin1925"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Lean `MathlibExt/ForthAndBack.lean`: `square_eq`, `sub_eq_of_same_class` and `h_eq_planck`; that the symmetric group is the quotient of the braid group by the squares of the generators is cited. Owner card answer 2027-01-02, verbatim option \"Yes, both (Recommended)\": the Copenhagen sentence is marked as a reading, not as a result." },
  ],
});
