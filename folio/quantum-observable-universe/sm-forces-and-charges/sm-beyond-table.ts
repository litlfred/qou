import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beyond-standard-model",
  title: "Beyond the Standard Model: what three rows add",
  tags: ["assumptions", "scope", "left-right"],
  interprets: "def:standard-model",
  uses: ["def:standard-model", "prop:independent-strands-meet", "prop:strand-degree-properties", "prop:sm-handedness"],
  cites: ["pati-salam1974"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap by Carl 2026-12-29 16:48:11Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMLj4A68CqEfMem7EtZi5WiC), option \"Both, and tidy N and F\": rows F6 and F19 and the premise of row F8 move here from the register, labels unchanged. The card also named F10; it stays in the register whole, because the axioms allow its mass terms (checked against S1: the state at (0,0) is the empty strand). The paragraphs on the second doublet and on the Majorana mass are by hand; the one-charge statement also compiles in a standalone Lean file that is not in the repository." },
  ],
});
