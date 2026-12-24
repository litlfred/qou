import { generatedFigure } from "../../schema/figure-provenance";

export default generatedFigure({
  authorNotes: [
    { kind: "note", date: "2026-12-22", body: "Owner cards 2026-12-22: 'Signed network, class level' (09:47Z) and 'Place after that result' (10:17Z). Replaces the word-level current-crowding drawing, which is not braid-invariant (computations/probes/collision_network_class_level/RESULTS.md, H1)." },
  ],
  label: "fig:collision-network-class",
  caption:
    "Two nucleons joined by a bond of exponent $m = 1, 2, 3$, as one signed network. Each crossing of $W(3,3;m) = (\\sigma_0\\sigma_1^{-1})^3(\\sigma_3\\sigma_4^{-1})^3(\\sigma_2\\sigma_3^{-1}\\sigma_1^{-1}\\sigma_2^{-1})^m$ is a conductor of $+1$ (solid) or $-1$ (dashed): its crossing sign times the side of the shading it crosses. The effective resistance between the marked regions is $-322$, $-145/81$, $-838/905$, the same on every tested rewriting of the word; no currents are drawn.",
  uses: ["prop:electrical-collision-rewrite-bridge"],
  tags: ["electrical-network", "collision", "goldman-kauffman", "braid-invariant"],
});
