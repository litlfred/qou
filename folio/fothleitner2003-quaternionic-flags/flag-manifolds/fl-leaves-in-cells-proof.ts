import { proof } from "../../schema/builders";

export default proof({
  label: "prf:fl-leaves-in-cells",
  sketch: true,
  title: "Proof of Proposition 5.6",
  of: "prop:fl-leaves-in-cells",
  uses: ["prop:fl-leaves-in-cells", "def:fl-tetraplectic-leaf", "prop:fl-bruhat-quatrisson-flag", "rem:erratum-e5-4-lean"],
  cites: ["fothleitner2003", "lu1999", "soibelman1991"],
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "The last claim (the leaves through sigma P_w are the sigma-translates of the leaves through P_w) is now proved for every n from Ad_sigma Lambda = Lambda alone, without Lemma 5.5 (bean qou-skf0). The block stays a sketch: the first claim (each leaf in one Z_w) is unwritten, and the factorisation F_w rests on Lemma 5.5, false for n >= 3 (erratum E5.2)." },
  ],
});
