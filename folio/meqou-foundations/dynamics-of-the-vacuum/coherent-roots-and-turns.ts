import { remark } from "../../schema/builders";

export default remark({
  label: "rem:coherent-roots-and-turns",
  title: "Full turns and roots of $q$ for coherent strands",
  tags: ["hecke", "crossing", "full-turn", "kummer"],
  lean: { ref: "qou:QOU.StandardModel.coherent_turns", validation: "leanok" },
  uses: ["def:coherent-strands", "prop:coherent-strands", "def:strand-force", "thm:volume-form-root-of-q"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap by Carl 2027-01-01 21:59:09Z (card cmsg_01CLiYvjTLE97k3bqmy2GDQMPkPeSSTMmRhLCpDUMTB2qX), option \"Yes, Lean and a short remark, one PR\". Lean: QOU/StandardModel/CoherentRootsAndTurns.lean (CrossingRatio.turn, turn_ratio_iff, root_torsor, sixthRootEquiv), any commutative ring or commutative group, no sorry." },
  ],
});
