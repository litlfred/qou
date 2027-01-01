import { definition } from "../../schema/builders";

export default definition({
  authorNotes: [
    { kind: "status", date: "2026-12-25", body: "Owner ruling 2026-12-25 17:24Z (Carl's tap on card cmsg_01CLiYvjTLE97k3bqmy2GDQM12NT1y6m9HzyrsCSMn2ijc): the atom is the Hecke image of a braid word (Borromean blocks plus connector), not a single T_w; the Borromean word is pure, so its image is a sum of several T_w. Matches QOU.BraidKnot.AtomWord, which stores generator lists." },
  ],
  label: "def:atom-word",
  defines: ["atom-word", "atom", "branch-link"],
  title: "Atom word via Gröbner normal form, and its branch links",
  lean: { ref: "qou:QOU.BraidKnot.AtomWord",
    validation: "leanok",
  },
  uses: ["def:confinement-level", "lem:pn-crossing-trace-average", "def:borromean-baryon"],
  cites: [],
  tags: [
    "atom",
    "hecke-word",
    "branch-link",
    "groebner-normal-form",
    "block-decomposition",
    "categorical",
  ],
});
