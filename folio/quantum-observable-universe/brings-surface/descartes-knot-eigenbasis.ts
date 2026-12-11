import { corollary } from "../../schema/builders";

export default corollary({
  authorNotes: [
    { kind: "note", date: "2026-12-11", body: "Wording corrected (2026-12-11 merge follow-up, owner card \"All 9 (Recommended)\"): the status note of this date said \"ordered field\"; the Lean (`not_root_of_unity`, `qInt_pos` in `DescartesKnotEigenbasisInputs.lean`) is stated over an ordered commutative ring (`[CommRing K] [LinearOrder K] [IsStrictOrderedRing K]`) with $q\\,q_i = 1$, and the note now says so." },
    { kind: "status", date: "2026-12-11", body: "Owner ruling 2026-12-11 (Formalise now); partial, the main step is cited. The corollary applies `prop:knot-eigenbasis-complete`, itself a cited result [jimbo1986] (Schur–Weyl duality for U_q(sl2), semisimplicity of H_n(q), detection by the Jones–Markov trace, Alexander's theorem), which is not re-proved in Lean. New Lean, sorry-free, for the inputs this corollary checks: `QOU.BringsSurface.DescartesKnotEigenbasis.descartes_knot_eigenbasis_inputs` in `QOU/BringsSurface/DescartesKnotEigenbasisInputs.lean`. Over any commutative ring with q·qi = 1 the braiding Ř of V ⊗ V satisfies the Hecke relation (Ř − q)(Ř + q⁻¹) = 0, is invertible, and satisfies the braid relation on V ⊗ V ⊗ V; in any ordered commutative ring a positive q ≠ 1 with an inverse qi is not a root of unity and every quantum integer is positive. Tracked in bean `qou-iext`. The older `QOU.Archimedean.descartes_knot_eigenbasis` is kept." },
    { kind: "status", date: "2026-12-11", body: "Fix round after independent review (2026-12-11): the lean field (formerly `QOU.Archimedean.descartes_knot_eigenbasis`) is dropped. That declaration does not formalise the cited result (see the caveat or status note), so it could not serve as the Lean proof of the statement; the block is case (c), proved by the citation in provedIn, and its Lean formalisation is tracked by bean qou-qy9v. The sibling .lean file is kept as a partial model." },
    { kind: "caveat", date: "2026-12-07", body: "The Lean declaration descartes_knot_eigenbasis fixes $q$ real, positive and different from $1$, but its trace is a placeholder that does not depend on the Hecke algebra, so the detection statement it proves carries no information about $V^{\\otimes n}$; the corollary is not formalised." },
    { kind: "status", date: "2026-12-11", body: "Result-completeness drain (owner standing rule 2026-12-11, citation as proof): the statement now names the decomposition, detection and spanning it means; the decomposition is provedIn jimbo1986 (as in prop:feynman-eigenbasis-decomposition), detection and spanning are argued in the proof. The Lean declaration is still a placeholder (caveat above); formalisation is tracked by bean qou-qy9v." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). Underlying combinatorial content stays generic to any commutative ring with the same $q$-data." },
  ],
  label: "cor:descartes-knot-eigenbasis",
  title: "Knot eigenbasis completeness for a Descartes universe",
  tags: ["archimedean-universe", "knot-invariant", "hecke-algebra", "schur-weyl"],
  uses: [
    "cor:descartes-braid-structure",
    "thm:jones-markov-trace",
    "prop:knot-eigenbasis-complete",
  ],
  cites: ["jimbo1986", "jones1987"],
  provedIn: {
    cite: "jimbo1986",
    locator: "main theorem specialised to N = 2: U_q(sl_2) and H_n(q) double-centralise on V^{⊗n} (dim V = 2), decomposing V^{⊗n} over two-row partitions λ ⊢ n (ℓ(λ) ≤ 2); detection and spanning in prf:descartes-knot-eigenbasis",
  },
  computation: {
    engine: "sympy",
    script: "computations/probes/archimedean_knot_eigenbasis_probe.py",
    witness: "computations/probes/archimedean-knot-eigenbasis-probe.witness.json",
    status: "verified",
  },
});
