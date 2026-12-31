import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quantum-observable-universe",
  label: "rem:qou-axioms-notes",
  title: "Reading the axioms",
  uses: [
    "def:quantum-observable-universe", "def:quantum-universe", "def:snake-identity",
    "def:fundamental-object", "def:strand-degree", "prop:weight-model", "thm:comodule-universe",
  ],
  cites: ["reshetikhin-turaev1990", "zhang1998", "walton-wang2016", "bichon2003", "noether1918", "noether1921"],
  tags: ["quantum", "observable", "category-theory"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Split from def:quantum-observable-universe so that the definition states only the axioms (owner, 2026-12-29 09:24Z: \"don't let the axioms statements get bogged down in defintions.\")." },
  ],
});
