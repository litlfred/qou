import { remark } from "../../schema/builders";

export default remark({
  label: "rem:standard-model-strands-suffice",
  title: "The strands can account for every dualisable object",
  tags: ["axioms", "existence", "sector"],
  interprets: "def:standard-model",
  lean: { ref: "qou:QOU.StandardModel.exists_bound_model", validation: "leanok" },
  uses: [
    "def:standard-model",
    "prop:strength-of-the-line",
    "meqou-foundations:def:quantum-observable-universe",
    "meqou-foundations:def:strand-degree",
    "meqou-foundations:def:rigid-monoidal-category",
    "meqou-foundations:def:independent-strands",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Owner card answer 2027-01-01, relayed by the swarm manager: \"A Add it as a remark (Recommended)\". The theorem gives S1, S2 and the last clause of S0 for an explicit datum; it does not state the carriers of V and W. Bean qou-vwl3." },
  ],
});
