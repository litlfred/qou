import { remark } from "../../schema/builders";

export default remark({
  label: "rem:joined-pair-is-assumed",
  title: "That the pair is joined is an assumption",
  interprets: "thm:joined-nucleons-sixteen",
  uses: ["thm:joined-nucleons-sixteen", "prop:side-by-side-least", "cor:two-nucleon-reading-order", "def:fixed-strand-q-ilp"],
  tags: ["assumption", "joining", "q-ilp"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Owner card 2026-12-28 17:26Z: chapter opened as a draft PR, with the joining of the two particles as a stated assumption. Open question tracked in bean qou-jn16: derive the joining condition.",
    },
  ],
});
