import { remark } from "../../schema/builders";

export default remark({
  label: "rem:wigner-coefficient-derivation-argument",
  renamedFrom: ["prf:wigner-coefficient-derivation"],
  interprets: "conj:wigner-coefficient-derivation",
  title: "Proof of Wigner coefficient $[5]_q! \\cdot m_e$ from Frobenius reciprocity",
  uses: ["conj:wigner-coefficient-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:wigner-coefficient-derivation. The block is now conj:wigner-coefficient-derivation (bean qou-nvth), so this text is the argument towards it, not a proof." },
  ],
});
