import { remark } from "../../schema/builders";

export default remark({
  label: "rem:haar-integral-hypotheses",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.HaarIntegral.haar_integral_every_item" },
  title: "Existence of an invariant integral",
  tags: ["haar-integral", "cosemisimple", "root-of-unity", "pre-transcription"],
  interprets: "def:quantum-universe",
  uses: ["def:quantum-universe", "def:frobenius-hopf-aether"],
  cites: ["larson-sweedler1969", "sweedler1969", "klimyk-schmudgen1997"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxk. Lean: CompactQuantumMetrics/HaarIntegralExistence.lean. The theorem for finite Hopf algebras (MathlibExt/HopfModuleTheorem.lean, LarsonSweedler.lean, LarsonSweedlerAntipode.lean) is over every commutative ring; the equivalence with cosemisimplicity (MathlibExt/CosemisimpleIntegral.lean, CosemisimpleHopf.lean) is over a field, because a direct sum of simple subcoalgebras needs one. Corrected: the condition on q is that no quantum integer [k]_{q^2} vanishes. At q = 1 or q = -1 in characteristic zero q is a root of unity, but the integral exists." },
    { kind: "status", date: "2026-12-29", body: "The invariant integral is now part of axiom W1, not of def:quantum-universe (owner card tap 2026-12-29 13:28:18Z)." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Haar integral remark, with hypotheses\". Cited background; the existence of the Haar integral is a hypothesis, not a consequence of the axioms (since 2026-12-29 part of axiom W1 of def:quantum-observable-universe). Section locators in Sweedler and Klimyk-Schmuedgen unverified." },
  ],
});
