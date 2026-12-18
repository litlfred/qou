import { proof } from "../../schema/builders";

export default proof({
  label: "prf:wigner-coefficient-derivation-sketch",
  sketch: true,
  of: "conj:wigner-coefficient-derivation",
  renamedFrom: ["prf:wigner-coefficient-derivation", "rem:wigner-coefficient-derivation-argument"],
  title: "Proof of Wigner coefficient $[5]_q! \\cdot m_e$ from Frobenius reciprocity",
  uses: ["conj:wigner-coefficient-derivation"],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Was the proof of the former prop:wigner-coefficient-derivation. The block is now conj:wigner-coefficient-derivation (bean qou-nvth), so this text is the argument towards it, not a proof." },
  ],
});
