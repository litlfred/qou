import { definition } from "../../schema/builders";

/**
 * When the bond loops of a cell close: the choice under conj:quartet-bonds-close-loop.
 * The Lean class has the invariance of the antisymmetric state as an instance.
 */
export default definition({
  label: "def:closes-only-on-zero-weight",
  renamedFrom: ["conj:closes-only-on-zero-weight"],
  title: "Bond loops close only on a spin–isospin singlet",
  lean: { ref: "qou:QOU.Nuclear.QuartetSingletClosure.ClosesOnlyOnZeroWeight" },
  uses: ["prop:invariant-cell-empty-or-full"],
  tags: ["nuclear-binding", "wigner-quartet"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Kind conjecture -> definition, owner card tap 2027-01-02 09:58:06Z, option \"Yes, all three\", on the card \"Open one math PR that settles three observation conjectures?\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMN3T6FeLVHaTkdRXtFGg1Ey). When the bonds of a cell close was never defined; the page now defines it, and the choice is the symmetry group. No number changed. Verdicts: `docs/audits/2027-01-02-three-observation-conjectures.md`. The previous text is in the Recycle Bin at `fsh-guts/retired-blocks/observation-conjectures-2027-01-02/`." },
    {
      kind: "status",
      date: "2026-12-18",
      body: "Tracked by bean qou-h1e0: what proves, refutes or supersedes this conjecture. Audit docs/audits/2026-12-18-quartet-singlet-closure.md.",
    },
  ],
});
