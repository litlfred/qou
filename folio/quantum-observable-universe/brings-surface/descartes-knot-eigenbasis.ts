import { corollary } from "../../schema/builders";

export default corollary({
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Owner ruling 2026-12-11 (Formalise now); partial, the main step is cited. The corollary applies `prop:knot-eigenbasis-complete`, itself a cited result [jimbo1986] (Schur–Weyl duality for U_q(sl2), semisimplicity of H_n(q), detection by the Jones–Markov trace, Alexander's theorem), which is not re-proved in Lean. New Lean, sorry-free, for the inputs this corollary checks: `QOU.BringsSurface.DescartesKnotEigenbasis.descartes_knot_eigenbasis_inputs` in `QOU/BringsSurface/DescartesKnotEigenbasisInputs.lean`. Over any commutative ring with q·qi = 1 the braiding Ř of V ⊗ V satisfies the Hecke relation (Ř − q)(Ř + q⁻¹) = 0, is invertible, and satisfies the braid relation on V ⊗ V ⊗ V; in any ordered field a positive q ≠ 1 is not a root of unity and every quantum integer is positive. Tracked in bean `qou-iext`. The older `QOU.Archimedean.descartes_knot_eigenbasis` is kept." },
    { kind: "caveat", date: "2026-12-07", body: "The Lean declaration descartes_knot_eigenbasis fixes $q$ real, positive and different from $1$, but its trace is a placeholder that does not depend on the Hecke algebra, so the detection statement it proves carries no information about $V^{\\otimes n}$; the corollary is not formalised." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "cor:descartes-knot-eigenbasis",
  lean: { ref: "qou:QOU.BringsSurface.DescartesKnotEigenbasis.descartes_knot_eigenbasis_inputs",
    validation: "not_checked",
  },
  title: "Knot eigenbasis completeness for a Descartes universe",
  tags: ["archimedean-universe", "knot-invariant", "hecke-algebra", "schur-weyl"],
  uses: [
    "cor:descartes-braid-structure",
    "thm:jones-markov-trace",
    "prop:knot-eigenbasis-complete",
  ],
  computation: {
    engine: "sympy",
    script: "computations/probes/archimedean_knot_eigenbasis_probe.py",
    witness: "computations/probes/archimedean-knot-eigenbasis-probe.witness.json",
    status: "verified",
  },
});
