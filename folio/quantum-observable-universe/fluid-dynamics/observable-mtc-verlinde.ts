import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:observable-mtc-verlinde",
  title: "Fusion rules, Verlinde formulas and the $\\mathrm{SL}_2(\\mathbb{Z})$ relations at $q = e^{i\\pi/N}$",
  lean: {
    ref: "qou:QOU.HeckeTemperleyLieb.TLGluedBraided.fusion_verlinde_sl2",
    validation: "leanok",
  },
  proofs: ["prf:observable-mtc-verlinde"],
  uses: ["prop:observable-mtc-modular", "def:observable-mtc"],
  cites: ["verlinde1988", "turaev1994"],
  tags: ["modular-tensor-category", "root-of-unity", "temperley-lieb", "verlinde", "s-matrix", "fusion-rules"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-23",
      body: "Lean (bean hkmt), with $k = N - 2$, $q = -A^2$ and $t = \\iota A$: `fusion_verlinde_sl2` is items 1 to 4 over a commutative ring under the unit conditions of `isModularFamily`; `qint_of_isPrimitiveRoot` gives these conditions when $-A^2$ is a primitive $2N$-th root of unity. The values of item 4 are `genusDim_level_one`, `genusDim_level_two`, `genusDim_four_level_three` and `genusDim_four_level_four`. The general statements are `MathlibExt.IsModularFamily.verlinde_formula` and `MathlibExt.IsModularData.dimSq_mul_N`, `sum_S_mul_S`, `sum_S_twist_S`, `gauss_mul_gauss`, `genus_formula`; `IsModularFamily.exists_isModularData` supplies their data over every local ring. Lean writes $S_{ij}$, $d_i$ and $\\theta_i$ as $(-1)^{ij}[(i+1)(j+1)]$, $[i+1]$ and $\\iota^{i^2} A^{i(i+2)}$ in the quantum integers of $A^2 = -q$; these are the numbers of the statement.",
    },
  ],
});
