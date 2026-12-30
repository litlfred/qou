import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:torus-link-simplicial-volume-zero",
  title: "Every torus link has simplicial volume zero",
  lean: {
    ref: "qou:QOU.LinkCarrier.volume_torus",
  },
  uses: ["thm:closed-braid-simplicial-volume"],
  proofs: ["prf:torus-link-simplicial-volume-zero"],
  cites: ["gromov1982"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-24",
      body: "Proved in Lean with standard axioms (issue #18702). The statement over any commutative ring is `MathlibExt.CrossingChains.smul_vol_torus_mem`, the double sum is `sum_quad`, and the inverse word is `smul_vol_invWord_mem`; `volume_torus` is the statement for the norm. Lean numbers the strands from zero, so its `m` is $n - 1$. Gromov's theorem is mentioned as the known general result and is not used.",
    },
  ],
  tags: ["simplicial-volume", "torus-link", "closed-braid"],
});
