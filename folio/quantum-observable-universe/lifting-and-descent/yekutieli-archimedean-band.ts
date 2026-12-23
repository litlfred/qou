import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:yekutieli-lifting-condition",
  label: "rem:yekutieli-archimedean-band",
  title: "Archimedean band of the gerbe extension",
  tags: ["archimedean", "gerbe", "yekutieli"],
  uses: ["ex:c-quantum-observable-universe"],
  cites: ["hartshorne-1977"],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Owner, 2026-12-23, card \"Restate the lifting proposition so that every part is proved?\": \"Split it into two theorems\". The paragraph on closed surfaces comes from `prop:yekutieli-lifting`, where it was a cited part of the statement." },
  ],
});
