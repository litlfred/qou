import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beta-decay-skein-separation",
  title: "Beta decay: the weak vertex is not a nucleon word",
  interprets: "def:beta-decay-skein",
  uses: ["def:beta-decay-skein", "meqou-empirics:prop:gamma-gamma-generates-particles", "meqou-foundations:def:fixed-strand-q-ilp"],
  authorNotes: [
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"A: electron strand (Recommended)\": strand 4 carries one of the electron's three strands, the partner of the antineutrino. That the other two take no part is stated as a choice." },
    { kind: "status", date: "2026-12-25", body: "Split from def:beta-decay-skein (bean cldt, clarity-defn-tight, set 3): the moved text is unchanged apart from a one-line lead-in; the definition keeps its defining content and points here." },
    { kind: "note", date: "2027-01-02", body: "Owner card answer 2027-01-02, verbatim option \"Yes (Recommended)\": the lepton strands are there before the decay, as inactive pairs, written as a choice. It applies the ruling of 2026-12-27." },
  ],
});
