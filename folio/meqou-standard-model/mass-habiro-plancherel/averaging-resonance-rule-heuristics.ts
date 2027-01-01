import { remark } from "../../schema/builders";

export default remark({
  label: "rem:averaging-resonance-rule-heuristics",
  interprets: "def:averaging-resonance-rule",
  title: "Reading: the averaging rung as a rung singled out by the averaged crossing",
  uses: [
    "def:averaging-resonance-rule",
    "meqou-foundations:def:bar-involution",
  ],
  tags: ["averaging-resonance", "half-fill-cyclicity", "reading"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split off from the former conj:averaging-resonance-rule under the owner's one-rule card of 2027-01-01 (relayed by swarm manager #2, verbatim option: \"A Yes, one rule (Recommended)\"): the two unproved heuristics are kept here, marked as a reading. Bean qou-cjl3." },
  ],
});
