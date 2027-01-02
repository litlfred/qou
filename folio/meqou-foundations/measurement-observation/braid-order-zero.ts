import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braid-order-zero",
  title: "At order zero in the Planck factor a braid is its permutation",
  interprets: "def:probe-increment",
  tags: ["observation", "braid", "planck-constant", "permutation", "interpretation"],
  uses: ["def:probe-increment", "def:quantum-planck-constant"],
  cites: ["humphreys1990"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Lean `MathlibExt/ForthAndBack.lean`: `square_eq`, `sub_eq_of_same_class` and `h_eq_planck`; that the braid relations with the squares present the symmetric group is cited (J. E. Humphreys, Reflection Groups and Coxeter Groups, section 1.9, for type A). Owner card answer 2027-01-02, verbatim option \"Yes, both (Recommended)\": the Copenhagen sentence is marked as a reading, not as a result." },
  ],
});
