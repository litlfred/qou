import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-new-observations",
  title: "What a new observation would change",
  tags: ["completeness", "assumptions", "fundamental-strand"],
  uses: ["prop:sm-constituents-complete", "meqou-foundations:prop:fundamental-strand-degree", "meqou-foundations:def:fundamental-object", "def:standard-model", "meqou-annexes:rem:sm-term-completeness-by-formula", "rem:sm-fc-other-forces"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 15:32:19Z: \"with the current completeness theroems we can make a statement like 'with these strands, the SM is complete' or so... if new empirics come, then need new strands/non-fundamenetal strands\"; tap 15:32:34Z, option \"Yes, with the new axioms\". Narrowed to what prop:sm-constituents-complete and prop:fundamental-strand-degree prove: a new strand need not be fundamental, and independence of V and W stays an assumption." },
  ],
});
