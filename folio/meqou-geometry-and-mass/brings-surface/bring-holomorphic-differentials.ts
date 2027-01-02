import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:bring-holomorphic-differentials",
  title: "The holomorphic differentials of Bring's surface as a representation of S5",
  lean: { ref: "qou:RiemannSurfaceField.bring_forms_representation" },
  uses: ["rem:brings-curve"],
  tags: ["brings-surface", "riemann-surface", "holomorphic-differentials", "symmetric-group", "representation"],
  proofs: ["prf:bring-holomorphic-differentials"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-27",
      body: "Bean `qou-hdif`. Lean, sorry-free: `QOU/Transcendental/BringsSurface/BringForms/Representation.lean` (`bring_forms_representation`), with the algebra of the residue over a commutative ring in `MathlibExt/BringResidueForm.lean` (`exists_isResidue`, `IsResidue.comp`, `IsResidue.scale`) and the points of the curve in `MathlibExt/BringResidueForm/PowerSums.lean`. The example with the transposition is read off from (i) and (iii).",
    },
  ],
});
