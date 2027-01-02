import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:generic-aether-hilbert-bring-genus-and-loop-koszul",
  title:
    "Generic $(r_V, r_W)$ Hilbert--Poincaré Koszul inversion, uniqueness of Bring's genus-$4$ complete-intersection curve, and loop-Koszul Jacobi prefix cancellation",
  lean: {
    ref: "qou:QOU.Core.GenericAetherHilbertSeriesAndBringThetaFactorizationBridge.generic_aether_hilbert_bring_genus_and_loop_koszul_package",
  },
  uses: [
    "meqou-foundations:def:brings-surface",
    "meqou-foundations:def:aether-parameter",
  ],
  cites: ["bring1786", "edge1978", "polishchuk-positselski2005"],
  proofs: ["prf:generic-aether-hilbert-bring-genus-and-loop-koszul"],
  tags: [
    "koszul-duality",
    "hilbert-series",
    "brings-surface",
    "complete-intersection",
    "jacobi-triple-product",
    "q-geometry",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-30",
      body: "Machine-checked over any commutative ring `R` (`0 sorry`, standard Lean axioms `[propext, Classical.choice, Quot.sound]`, zero `[Field]` binders) in `QOU/Core/GenericAetherHilbertSeriesAndBringThetaFactorizationBridge.lean` (`generic_aether_hilbert_bring_genus_and_loop_koszul_package`). Kept strictly particle-free in Volume IB (`q-geometry`); numerical evaluation and physical sector readings live in Volume III (`rem:generic-aether-hilbert-bring-genus-and-loop-koszul-comparison`).",
    },
  ],
});
