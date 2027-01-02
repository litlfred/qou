import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:averages-inside-a-body",
  title: "Averages inside a body",
  tags: ["exterior-power", "degree", "hecke", "trace", "pre-transcription"],
  proofs: ["prf:averages-inside-a-body"],
  lean: { ref: "qou:QOU.BraidsAndKnots.SumOverJoinings.averages_inside_a_body", validation: "leanok" },
  uses: ["prop:two-eigenvalue-strand", "def:hecke-strand", "def:strand-degree"],
  cites: ["jimbo1986", "woronowicz1989"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Owner card 2027-01-02 11:06:14Z, \"May the proposition 'Averages inside a body' go into the foundations, with its proof and the 'in words' paragraph?\", answer \"Yes, add it (Recommended)\"; option text: the letter T for a process is changed, since T is the time. Lean: QOU/BraidsAndKnots/SumOverJoinings.lean, averages_inside_a_body, items 1 to 4; that the sum runs over shortest words is the definition joinings, by QOU.Hecke.TwBasis.Tw. Bean qou-flv1." },
  ],
});
