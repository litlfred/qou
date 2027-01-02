import { remark } from "../../schema/builders";

export default remark({
  label: "rem:collatz-contact-boundary",
  title: "The contact threshold $2$ fails on the attractor of $q$-Collatz",
  uses: [
    "meqou-foundations:thm:q-affine-convergence",
    "def:collatz-contact-boundary",
    "meqou-foundations:def:skein-two-q-adic-valuation",
    "meqou-foundations:def:reeb-bundle",
  ],
  tags: ["collatz", "contact-boundary", "counterexample"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Was rem:collatz-contact-boundary, a refuted biconditional still labelled as a conjecture (tracking qcz9, qou-ifot; Lean stub qou:QOU.BringsSurface.collatz_contact_boundary). Old block in the fsh-guts Recycle Bin (retired-blocks/speculative-open-problems/collatz-contact-boundary-2026-12-27). Owner card 2026-12-27: \"Make it a remark\".",
    },
  ],
});
