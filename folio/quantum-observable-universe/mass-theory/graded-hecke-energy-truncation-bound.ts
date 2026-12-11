import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:graded-hecke-energy-truncation-bound",
  tracking: ["qou-31mb"],
  renamedFrom: ["prop:graded-hecke-energy-truncation-bound"],
  title:
    "Graded Hecke energy truncation bound: $P_K(q)$ has at most $\\ell(K, q_0) + 1$ nonzero grades",
  uses: [
    "rem:mass-spectrum-generating-function",
    "conj:gs-graded-markov-trace-existence",
  ],
  cites: ["khovanovlauda2009", "brundankleshchev2009"],
  tags: [
    "graded-hecke-energy",
    "confinement-level",
    "truncation",
    "stratified-cache",
    "computational-bound",
    "klr-module",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding was a carrier with no possible instance (it forced every mass spectrum to vanish above the level), so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-31mb. The sketch remark rem:graded-hecke-energy-truncation-bound-sketch went to fsh-guts (retired-blocks/mass-theory/). The sibling .lean keeps only ConfinementLevel, which def:confinement-level uses." },
    { kind: "status", date: "2026-12-01", body: "Demoted from proposition to conjecture: uses `conj:gs-graded-markov-trace-existence` (owner: propagation runs both ways). Flip back when `conj:gs-graded-markov-trace-existence` is proved." },
    { kind: "caveat", date: "2026-11-29", body: "The Lean declaration graded_hecke_energy_truncation_bound proves the vanishing of the coefficients outside $[0, \\ell(K,q)]$ by projecting the fields vanishes_above and vanishes_below of the hypothesis class GradedMarkovTraceDescent, so it assumes the conclusion; the bound for the graded dimensions of Hom spaces into the KLR module $\\mathfrak{M}_K$ is not formalised." },
    {
      kind: "caveat",
      date: "2026-09-06",
      body: "The scope note was added because this block's premise read as though the atomic word satisfied the braid hypothesis. The producer's docstring has carried the averaged-letter misnomer note since 2026-08-25 (PR #5765).",
    },
  ],
});
