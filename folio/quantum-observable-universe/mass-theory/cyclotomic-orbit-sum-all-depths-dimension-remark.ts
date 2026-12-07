import { remark } from "../../schema/builders";

export default remark({
  label: "rem:cyclotomic-orbit-sum-all-depths-dimension",
  interprets: "prop:cyclotomic-orbit-sum-all-depths",
  title: "What the orbit sum says about the dimension count at prime $K$",
  uses: ["prop:cyclotomic-orbit-sum-all-depths", "conj:cyclotomic-dimension-synthesis-all-depths"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Moved here from the statement of prop:cyclotomic-orbit-sum-all-depths (owner-approved): the independence and dimension-count paragraph is not part of the orbit-sum identity and is stated as upper bounds, with attainment left to the dimension-synthesis conjecture." },
  ],
});
