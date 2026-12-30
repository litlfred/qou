import { remark } from "../../schema/builders";

export default remark({
  label: "rem:haar-integral-hypotheses",
  title: "Existence of an invariant integral",
  tags: ["haar-integral", "cosemisimple", "root-of-unity", "pre-transcription"],
  interprets: "def:quantum-universe",
  uses: ["def:quantum-universe", "def:frobenius-hopf-aether"],
  cites: ["larson-sweedler1969", "sweedler1969", "klimyk-schmudgen1997"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "The invariant integral is now part of axiom W1, not of def:quantum-universe (owner card tap 2026-12-29 13:28:18Z)." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Haar integral remark, with hypotheses\". Cited background; the existence of the Haar integral is a hypothesis, not a consequence of the axioms (since 2026-12-29 part of axiom W1 of def:quantum-observable-universe). Section locators in Sweedler and Klimyk-Schmuedgen unverified." },
  ],
});
