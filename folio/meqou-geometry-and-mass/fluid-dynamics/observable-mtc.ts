import { definition } from "../../schema/builders";

export default definition({
  label: "def:observable-mtc",
  defines: ["observable-mtc"],
  lean: { ref: "qou:QOU.HeckeTemperleyLieb.TLGluedMonoidal.TLMonObj", validation: "leanok" },
  title: "Observable modular tensor category at $q = e^{i\\pi/N}$",
  tags: ["modular-tensor-category", "mtc", "root-of-unity", "anyons"],
  uses: [
    "meqou-foundations:rem:hopf-non-cocommutativity",
    "rem:berry-vortex-moduli",
  ],
  cites: ["andersen1992", "turaev1994", "kitaev2006"],
  authorNotes: [
    { kind: "note", date: "2026-12-27", body: "The endomorphism algebras of the tensor powers now link to prop:tilting-modules-tensor-powers, item 4 (Temperley–Lieb diagrams are a basis, over every commutative ring), instead of citing Turaev 1994, Ch. XII." },
    {
      kind: "status",
      date: "2026-12-23",
      body: "Parameter corrected from $q = e^{2\\pi i/N}$ to $q = e^{i\\pi/N}$ (bean hkmt). With the quantum integers of this paper, $[n]_q = (q^n - q^{-n})/(q - q^{-1})$, a primitive $N$-th root of unity gives $N/2 - 1$ simple objects for even $N$ and a degenerate $S$-matrix for odd $N$; the $N - 1$ simple objects and the modularity stated in the remark belong to $q$ of order $2N$, which is also the parameter of prop:root-of-unity-truncation. `lean.ref` is the category `TLMonObj`, the Temperley--Lieb algebras modulo the trace radical glued along two more strands, with direct summands added. The equivalence with the quotient of the tensor powers of the $U_q(\\mathfrak{su}_2)$-representation rests on the endomorphism algebras, which are proved (note of 2026-12-27); Turaev 1994, Ch. XII, is no longer cited for them.",
    },
  ],
});
