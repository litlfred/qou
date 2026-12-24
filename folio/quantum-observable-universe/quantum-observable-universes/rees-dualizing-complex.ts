import { theorem } from "../../schema/builders";

export default theorem({
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-24",
      body:
        "Item 4 over a field is Yekutieli and Zhang 1999, Theorem 6.2; its first part corrects Van den Bergh's Theorem 8.6, which leaves out " +
        "the shift. Here $R$ is any commutative ring, with length in place of dimension, and item 3 does not assume the Auslander condition; the source " +
        "assumes it. For $R \\to A$ finite the rigid complex $\\tilde\\omega[1]$ of `thm:rees-rigid-dual` is an example. Over a ring " +
        "that is not a field, the existence of $X$ restricts $R$. A balanced $X$ forces $R$ to have finite injective dimension over itself. The " +
        "Macaulay condition forces $R$ to have finite length, because it gives the module $R = \\tilde A / \\tilde A_{>0}$ a finite " +
        "dimension; so item 3 has content only for artinian $R$.",
    },
    {
      kind: "note",
      date: "2026-12-24",
      body:
        "The source writes $(A \\otimes_{\\tilde A} X \\otimes_{\\tilde A} A)[-1]$. Read as a derived tensor product on both sides, this " +
        "is not the complex meant: for $\\tilde A = X = k[t]$ it has cohomology in two degrees. The proof in the source works with the " +
        "part of internal degree zero of $X$ with $t$ inverted, and this is the definition here.",
    },
    {
      kind: "note",
      date: "2026-12-24",
      body:
        "In Lean: the complex $X'$ is `RingFiltration.specialize`; items 1 and 2 are `specialize_isRigidDualizing` and " +
        "`specialize_isAuslander`, item 3 is `specialize_isMacaulay`, item 4 is " +
        "`IsBalancedDualizing.isRigidDualizing`, and `specialize_of_balanced` puts them together. The files are in " +
        "`MathlibExt/DGBimodule/`.",
    },
  ],
  label: "thm:rees-dualizing-complex",
  title: "The dualizing complex of a filtered algebra from that of its Rees algebra",
  proofs: ["prf:rees-dualizing-complex"],
  lean: { ref: "qou:QOU.QuantumObservableUniverses.rees_dualizing_complex",
    validation: "not_checked",
  },
  uses: ["def:graded-dualizing-complexes", "thm:balanced-dualizing-rigid"],
  cites: ["yekutieli-zhang1999-auslander-dualizing"],
  tags: ["dualizing-complex", "rees-algebra", "filtration"],
});
