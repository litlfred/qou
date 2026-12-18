import { remark } from "../../schema/builders";

export default remark({
  label: "rem:gb-spectral-sequence-first-page",
  title: "The first page of the length spectral sequence and the nil-Coxeter algebra",
  interprets: "prop:gb-spectral-sequence",
  uses: ["prop:gb-spectral-sequence", "def:hecke-normal-form"],
  cites: ["weibel1994", "geckpfeiffer2000"],
  tags: ["spectral-sequence", "hochschild", "nil-coxeter", "coxeter-length"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Owner card 2026-12-11 (\"Formalise part 1, cite Weibel\"): this was part (2) of prop:gb-spectral-sequence. It is not formalised and the Weibel citation does not prove it (Weibel gives E_1 = H(gr C); identifying gr C with the Hochschild complex of the nil-Coxeter algebra is specific to H_n). Moved here under the owner standing rule of 2026-12-11 (rule 3). No proved block depends on it. Lean formalisation tracked in bean qou-6ks0.",
    },
    { kind: "note", date: "2026-12-14", body: "The first-page description is not formalised (moved from prose)." },
  ],
});
