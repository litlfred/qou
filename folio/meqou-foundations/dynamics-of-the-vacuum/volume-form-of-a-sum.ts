import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:volume-form-of-a-sum",
  title: "The volume form of a sum gives both laws and the crossing law",
  tags: ["fundamental-strand", "volume-form", "crossing"],
  proofs: ["prf:volume-form-of-a-sum"],
  lean: { ref: "qou:QOU.DynamicsOfTheVacuum.volume_form_of_a_sum", validation: "leanok" },
  uses: ["thm:volume-form-stationary", "prop:exterior-states-of-a-sum", "def:independent-strands", "def:fundamental-object"],
  cites: ["he-vanoystaeyen-zhang2013"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card tap 2027-01-01 20:35:25Z, option \"Yes, Lean and a page, one PR\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQM9mvgFVaRPmxYgEKArcmiaU). Second lead of bean qou-pvfg. Lean: QOU/BraidsAndKnots/JointVolumeForm/Interleaving.lean and Laws.lean and the block file, no sorry, any commutative ring." },
  ],
});
