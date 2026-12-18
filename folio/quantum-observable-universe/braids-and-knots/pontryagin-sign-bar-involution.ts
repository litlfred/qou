import { remark } from "../../schema/builders";

export default remark({
  interprets: "thm:pontryagin-dual-coxeter-character",
  label: "rem:pontryagin-sign-bar-involution",
  title: "The sign character and the bar involution",
  uses: [
    "thm:pontryagin-dual-coxeter-character",
    "def:bar-involution",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Moved from the statement of thm:pontryagin-dual-coxeter-character, where it was not proved (owner card 2026-12-11, Q2/3 \"Yes, both (Recommended)\").",
    },
  ],
  tags: ["pontryagin", "sign-character", "bar-involution"],
});
