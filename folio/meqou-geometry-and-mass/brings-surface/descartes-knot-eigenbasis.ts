import { corollary } from "../../schema/builders";

export default corollary({
  authorNotes: [
    { kind: "status", date: "2026-12-22", body: "The general-field statement split off on 2026-12-18 is now prop:descartes-knot-eigenbasis-general-q, proved in characteristic $0$." },
    { kind: "status", date: "2026-12-18", body: "Statement narrowed to what the Lean proves (owner standing rule 2026-12-11, rules 2 and 4: state the hidden hypotheses, keep the proved part), after independent review R9 found the statement wider than the Lean: the base is now $\\mathbb{R}$ with $q > 0$, $q \\neq 1$ (the Lean's `DescartesData`; the vanishing of $V_\\lambda$ for three-row shapes and the simplicity of $V_\\lambda$ use the order on $\\mathbb{R}$), $n \\ge 1$ (the Lean's $n = m + 1$), and $V_\\lambda$ is the multiplicity space, simple over the $U_q(\\mathfrak{gl}_2)$ image. The general-field statement and the $U_q(\\mathfrak{sl}_2)$ reading of $V_\\lambda$ moved to conj:descartes-knot-eigenbasis-general-q, tracked by qou-qy9v. The 2026-12-11 notes below are superseded where they differ." },
    { kind: "status", date: "2026-12-11", body: "Fill-lean (bean qou-qy9v): proved here. The Lean theorem `descartes_knot_eigenbasis_schurWeyl` proves the decomposition, detection and spanning for every $n$ at a Descartes parameter, from the library's quantum Schur--Weyl duality (`QuantumGLIsotypic`, Jimbo's theorem at $N = 2$) and the convention-D Markov trace; the citation in provedIn is replaced by that proof. Earlier notes (citation-only status, placeholder-Lean caveat) are in fsh-guts at retired-blocks/brings-surface/2026-12-11-fill-lean-W2." },
    { kind: "note", date: "2026-12-11", body: "Scope of the Lean: $V_\\lambda$ is the multiplicity space $M_\\lambda$, proved simple and pairwise non-isomorphic over the image of $U_q(\\mathfrak{gl}_2)$, with $K$-graded character $s_\\lambda(1, q^2)$; its plain dimension $\\lambda_1 - \\lambda_2 + 1$ is not proved (the statement does not use it). The step that the $U_q(\\mathfrak{gl}_2)$ and $U_q(\\mathfrak{sl}_2)$ images on $V^{\\otimes n}$ coincide is argued in the proof only." },
    { kind: "note", body: "Lean sibling: archimedean specialisation over $\\mathbb{R}$ (AGENTS.md §7c). The library results it instantiates hold over any field with $q$ not a root of unity (simplicity of $M_\\lambda$: an ordered field)." },
  ],
  label: "cor:descartes-knot-eigenbasis",
  lean: { ref: "qou:QOU.Archimedean.descartes_knot_eigenbasis_schurWeyl", validation: "not_checked" },
  title: "Knot eigenbasis completeness for a Descartes universe",
  tags: ["archimedean-universe", "knot-invariant", "hecke-algebra", "schur-weyl"],
  uses: [
    "cor:descartes-braid-structure",
    "meqou-foundations:thm:jones-markov-trace",
    "meqou-foundations:prop:knot-eigenbasis-complete",
  ],
  cites: ["jimbo1986", "jones1987"],
  computation: {
    engine: "sympy",
    script: "computations/probes/archimedean_knot_eigenbasis_probe.py",
    witness: "computations/probes/archimedean-knot-eigenbasis-probe.witness.json",
    status: "verified",
  },
});
