import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-fc-assumptions",
  title: "What is assumed",
  tags: ["assumptions", "scope", "sector"],
  interprets: "def:standard-model-sectors",
  uses: ["def:standard-model-sectors", "prop:sector-independence", "prop:transcription-fibre-rank-two"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (project thread, 03:50 to 03:57 ET): \"in Vol 2 or so we just defined weak is grade ..., strong is ...\", \"important to indicate maybe other forces, what assumption we have etc.\", \"use this language to simplify Vol 2 exposition, rewrite SM in terms of this\", \"also 8-fold should be similar\", \"apply in Vol 2 to help organize particles more\". Epic qou-x2v3." },
  ],
});
