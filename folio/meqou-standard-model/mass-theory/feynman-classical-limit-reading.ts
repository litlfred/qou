import { remark } from "../../schema/builders";

export default remark({
  label: "rem:feynman-classical-limit-reading",
  title: "What the values at $q = 1$ suggest for the path integral (a reading)",
  interprets: "prop:feynman-classical-limit",
  uses: [
    "prop:feynman-classical-limit",
    "meqou-geometry-and-mass:prop:feynman-categorical-trace",
    "meqou-geometry-and-mass:def:q-energy",
    "meqou-annexes:prop:classical-limit-stpart",
    "meqou-annexes:rem:classical-limit-functor-question",
  ],
  tags: ["path-integral", "feynman", "classical-limit", "reading"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Conjecture drain of 2027-01-02 (owner card tap 10:12Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQMDY8Cz6KtHks2s75LNNrS7y, option \"Apply all, two PRs\"; old text in fsh-guts retired-text/habiro-mass-theorems-2027-01-02): split off from conj:feynman-classical-limit (its items 3, 4 and part of 5)." },
  ],
});
