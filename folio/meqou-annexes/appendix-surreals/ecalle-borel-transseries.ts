import { remark } from "../../schema/builders";

export default remark({
  label: "rem:ecalle-borel-transseries",
  title: "Beyond a single series: trans-series",
  interprets: "def:ecalle-borel-resummation",
  cites: ["arxiv-2302.08363v2"],
  uses: ["def:ecalle-borel-resummation"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Split from def:ecalle-borel-resummation (bean cldt, clarity-defn-tight): the trans-series paragraph, unchanged apart from its opening clause." },
  ],
});
