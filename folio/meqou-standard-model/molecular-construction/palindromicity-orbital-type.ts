import { proposition } from "../../schema/builders";

/**
 * The word-length histogram of the quotient atom is symmetric whenever the
 * normal form has the largest possible number of terms.
 */
export default proposition({
  label: "prop:palindromicity-orbital-type",
  renamedFrom: ["conj:palindromicity-orbital-type"],
  proofs: ["prf:palindromicity-orbital-type"],
  title: "The word-length histogram of the quotient atom is symmetric",
  lean: {
    ref: "qou:QOU.Molecular.PalindromicHistogram.palindromicity_statement",
    validation: "leanok",
  },
  uses: ["conj:shell-closure-nf-term-count"],
  cites: ["iwahori1964", "jones1987"],
  tags: ["normal-form", "palindromicity", "hecke-algebra", "quotient-atom"],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-01",
      body: "Conjecture restated as a proposition on the owner's card of 2027-01-01. The conjecture said that the symmetry breaks at $Z = 5$; it does not, and the cited Lean gives the full histograms at $Z = 5$ and $6$. The two tables, one of them with a defect of $2\\ell$ for each sub-shell, are in the Recycle Bin. The reference to `conj:shell-closure-nf-term-count` is for the definition of the atom and the proved counts at $Z = 5$ and $6$, not for the open statement. Independent computation: PR #22453. Bean qou-cj07.",
    },
  ],
});
