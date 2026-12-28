import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:spin-isospin-group-in-su4",
  renamedFrom: ["conj:wigner-su4-from-spin-isospin"],
  title: "Spin and isospin inside Wigner's $\\mathrm{SU}(4)$",
  proofs: ["prf:spin-isospin-group-in-su4"],
  lean: {
    ref: "qou:MathlibExt.KroneckerSLTwo.su2_su2_in_su4",
    validation: "leanok",
  },
  uses: ["prop:wigner-spin-isospin-singlet"],
  cites: ["wigner1937"],
  tags: ["wigner-su4", "spin-isospin", "kronecker-product", "supermultiplet"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Replaces `conj:wigner-su4-from-spin-isospin` (owner card tap 2026-12-28T20:49:17Z, \"Replace it, merge when checks pass\"). Kept and proved: the statement on the groups. Dropped: the claim that the closure constant $A \\cdot 8G$ of helium-4 is a singlet projection coefficient, because that coefficient was never defined. Lean states the items for linear maps over every domain with an involution, with `SU` the maps of determinant one that preserve the standard hermitian form; the page is the case $\\mathbb{C}$. Text only, not in Lean: that $U$ acts on $\\Lambda^4$ by $\\det U$. Old page, numerical probe and Lean class in fsh-guts under retired-blocks/wigner-su4-from-spin-isospin.",
    },
  ],
});
