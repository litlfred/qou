import { remark } from "../../schema/builders";

export default remark({
  label: "rem:tower-quantum-pressure-pointer",
  title: "Quantum pressure resolved by level",
  tags: ["quantum-pressure", "tower", "fluid-dynamics"],
  uses: ["lem:group-like-quantum-stress", "prop:tower-quantum-pressure"],
  authorNotes: [
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim: \"Pointer to tower pressure (Recommended)\"." },
  ],
});
