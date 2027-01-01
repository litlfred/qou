import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:circle-modes-miss-atomic-shells",
  renamedFrom: ["conj:orbital-fourier-decomposition"],
  title: "Fourier modes along a knot do not count the shells of an atom",
  proofs: ["prf:circle-modes-miss-atomic-shells"],
  lean: {
    ref: "qou:MathlibExt.CircleModeCount.circle_modes_miss_shells",
    validation: "leanok",
  },
  uses: ["thm:two-component-seifert-orbital-and-spin-stats"],
  tags: ["quantum-numbers", "orbital", "shell", "fourier", "normal-bundle", "knot"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "Replaces `conj:orbital-fourier-decomposition` (owner card tap 2026-12-28T19:53:58Z, \"Replace it, merge when checks pass\"), which derived $(n, \\ell, m, s)$ from Fourier modes of the normal bundle of a trefoil. Lean counts finitely supported functions $\\mathbb{Z} \\to R$ over a nontrivial commutative ring $R$, with a finite index set for the $cr$ components. Text only, not in Lean: the passage between sines and cosines and the powers $z^k$. Old text and Lean files in fsh-guts under retired-blocks/orbital-fourier-decomposition.",
    },
  ],
});
