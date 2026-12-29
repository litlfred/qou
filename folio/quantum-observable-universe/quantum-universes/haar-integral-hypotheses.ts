import { remark } from "../../schema/builders";

export default remark({
  label: "rem:haar-integral-hypotheses",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.HaarIntegral.haar_integral_every_item" },
  title: "Existence of a Haar integral",
  tags: ["haar-integral", "cosemisimple", "root-of-unity", "pre-transcription"],
  interprets: "def:quantum-universe",
  uses: ["def:quantum-universe", "def:frobenius-hopf-aether"],
  cites: ["larson-sweedler1969", "sweedler1969", "klimyk-schmudgen1997"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Bean qou-elxk. Lean: CompactQuantumMetrics/HaarIntegralExistence.lean. The theorem for finite Hopf algebras (MathlibExt/HopfModuleTheorem.lean, LarsonSweedler.lean, LarsonSweedlerAntipode.lean) is over every commutative ring; the equivalence with cosemisimplicity (MathlibExt/CosemisimpleIntegral.lean, CosemisimpleHopf.lean) is over a field, because a direct sum of simple subcoalgebras needs one. Corrected: the condition on q is that no quantum integer [k]_{q^2} vanishes. At q = 1 or q = -1 in characteristic zero q is a root of unity, but the integral exists." },
    { kind: "note", date: "2026-12-10", body: "Owner card 2026-12-10, verbatim option: \"Haar integral remark, with hypotheses\". Cited background; the existence of the Haar integral is a hypothesis of def:quantum-universe, not a consequence of the other axioms. Section locators in Sweedler and Klimyk-Schmuedgen unverified." },
  ],
});
