import { corollary } from "../../schema/builders";

export default corollary({
  label: "cor:sm-flavour-weight",
  title: "The flavour weight of the sixteen states",
  tags: ["hypercharge", "isospin", "flavour", "one-generation"],
  proofs: ["prf:sm-flavour-weight"],
  lean: { ref: "qou:QOU.StandardModel.FlavourWeightFromStrands.flavour_weight_from_strands", validation: "leanok" },
  uses: ["meqou-foundations:prop:characters-and-weights", "def:standard-model"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Approved by the owner on a card in the swarm manager's session, 2027-01-01 (relayed), verbatim option \"A Approve all (Recommended)\". Bean qou-flv1." },
  ],
});
