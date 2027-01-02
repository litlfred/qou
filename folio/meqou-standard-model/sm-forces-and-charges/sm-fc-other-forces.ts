import { remark } from "../../schema/builders";

export default remark({
  label: "rem:sm-fc-other-forces",
  title: "Other possible forces",
  tags: ["beyond-standard-model", "force", "open-question"],
  cites: ["pati-salam1974", "georgi-glashow1974"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "meqou-foundations:def:strand-degree", "rem:sm-axioms-account", "meqou-foundations:def:strand-force", "prop:further-line", "rem:joined-strands-su5"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (project thread, 03:50 to 03:57 ET): \"in Vol 2 or so we just defined weak is grade ..., strong is ...\", \"important to indicate maybe other forces, what assumption we have etc.\", \"use this language to simplify Vol 2 exposition, rewrite SM in terms of this\", \"also 8-fold should be similar\", \"apply in Vol 2 to help organize particles more\". Epic qou-x2v3." },
  ],
});
