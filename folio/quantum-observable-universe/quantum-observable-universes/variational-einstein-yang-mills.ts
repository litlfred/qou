import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:variational-einstein-yang-mills",
  title: "Einstein and Yang–Mills equations of the categorical action",
  tags: ["variational", "yang-mills", "einstein"],
  uses: [
    "def:categorical-action",
    "prop:variational-equations",
    "prop:palatini-trace-reversal",
    "prop:qou-canonical-action",
  ],
  tracking: ["qou-veym", "qou-4fpv"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Split from prop:variational-equations (owner card 2026-12-11, \"Apply all\"; standing rule 2026-12-11 \"Yes, standing rule (Recommended)\": narrow and conjecture the rest). Items 1 and 2 were the gravity and non-abelian gauge readings of that proposition; its Lean proves only the abelian finite case and the transport equation, which stay there. Tracking: qou-veym (derivation), qou-4fpv (possible degree-(n-1) q-correction).",
    },
  ],
});
