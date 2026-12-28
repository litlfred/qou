import { example } from "../../schema/builders";

export default example({
  label: "ex:frobenius-pairing-su2",
  lean: { ref: "qou:QOU.BraidKnot.SU2PeterWeyl.frobenius_pairing_every_item" },
  title: "The Frobenius pairing on $\\mathcal{O}(\\mathrm{SU}(2))$",
  interprets: "def:frobenius-pairing",
  uses: ["ex:quantum-universe-su2"],
  tags: ["frobenius", "su2", "example", "pairing"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "Bean qou-elxi. Lean: QOU/Transcendental/BraidKnotOctonion/FrobeniusPairingSU2.lean, with the Haar integral on the unit quaternions; the algebra (BraidKnotOctonion/SU2PeterWeyl.lean, SU2SchurOrthogonality.lean, SU2FrobeniusPairing.lean) holds for every invariant mean. The page now says which dual space the pairing reaches and that the sum for the coevaluation is infinite." },
  ],
});
