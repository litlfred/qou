import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:controlled-flip-inactive-pairs",
  title: "Inactive pairs do not turn a braid into a controlled flip",
  tags: ["toffoli", "strand-types", "isospin", "hecke-algebra", "proton-number"],
  lean: { ref: "qou:QOU.InformationTheory.ExtraStrands.no_controlled_flip_inactive" },
  uses: ["prop:flip-amplitude-and-part", "def:categorical-proton", "def:categorical-neutron"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Module QOU.InformationTheory.ToffoliExtraStrands, over commutative rings, sorry-free. act_lower: combinations of braids commute with the lowering operator. pair_crossing: the inactive pair is multiplied by -1/q. Inactive.killed: inactive pairs and neutrons are sent to zero. no_controlled_flip: the statement for every state sent to zero; no_controlled_flip_inactive: the statement of the block.",
    },
  ],
});
