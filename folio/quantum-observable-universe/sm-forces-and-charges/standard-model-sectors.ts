import { definition } from "../../schema/builders";

export default definition({
  label: "def:standard-model-sectors",
  title: "The three sectors of the Standard Model",
  defines: ["standard-model-sectors", "weak-force", "strong-force", "hypercharge-force"],
  tags: ["sector", "force", "weak", "strong", "hypercharge"],
  lean: { ref: "qou:MathlibExt.ForceOfAStrand.ThreeStrands", validation: "leanok" },
  uses: ["def:strand-degree", "def:strand-sector", "def:fundamental-object", "def:flavoured-quantum-observable-universe"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 (project thread, 03:50 to 03:57 ET): \"in Vol 2 or so we just defined weak is grade ..., strong is ...\", \"important to indicate maybe other forces, what assumption we have etc.\", \"use this language to simplify Vol 2 exposition, rewrite SM in terms of this\", \"also 8-fold should be similar\", \"apply in Vol 2 to help organize particles more\". Epic qou-x2v3." },
  ],
});
