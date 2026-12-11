import { corollary } from "../../schema/builders";

export default corollary({
  authorNotes: [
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
