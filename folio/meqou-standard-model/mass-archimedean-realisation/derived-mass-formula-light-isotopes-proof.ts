import { remark } from "../../schema/builders";

export default remark({
  label: "rem:derived-mass-formula-light-isotopes-provenance",
  interprets: "def:derived-mass-formula-light-isotopes",
  title: "Provenance of the terms of the derived light-isotope mass formula",
  uses: ["def:derived-mass-formula-light-isotopes", "rem:wedderburn-functional-atomic-reading"],
  authorNotes: [
    { kind: "note", body: "Witness: the canonical evaluation is in derived-only-formula.witness.json under fsh-guts/deprecated/computations/." },
  ],
});
