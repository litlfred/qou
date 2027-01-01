import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:chirality-writhe-ribbon-derivation",
  title:
    "Ribbon-framed chirality factor $1 + w \\langle c\\rangle_\\beta \\cdot h$ from ribbon-twist framing (writhe $w$)",
  lean: {
    ref: "qou:QOU.SchurWeyl.JucysMurphySpectrum.ribbon_framed_trace_remainder",
    validation: "leanok",
  },
  uses: ["meqou-foundations:prop:hoefsmit-seminormal-form", "prop:chirality-self-pairing-values"],
  cites: ["mathas1999", "kassel1995", "jones1987"],
  proofs: ["prf:chirality-writhe-ribbon-derivation"],
  computation: {
    engine: "mpmath",
    script: "computations/chirality_avg_content.py",
    witness: "computations/chirality-avg-content.witness.json",
    status: "experimental",
  },
  tags: [
    "chirality",
    "writhe",
    "ribbon",
    "kauffman-framing",
    "derivation",
    "term-5",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-23", body: "Closed form of the framing change, no remainder. Lean: `framing_change_exact` in `QOU/BraidsAndKnots/RibbonTwistExact.lean`, applied to `trace_mul_fullTwist_zpow`." },
    {
      kind: "status",
      date: "2026-12-22",
      body: "`lean.ref` now names one theorem for the whole proof: `ribbon_framed_trace_remainder` (`BraidKnotOctonion/RibbonFramedTrace.lean`). For every weighted sum of the irreducible characters of $H_n(q)$, every $\\beta \\in H_n(q)$ and every integer $w$ it computes the trace of $\\beta \\Delta_n^{2w}$ to first order in $h$ with the explicit second-order term, over any commutative ring in which $q$ and the $1 - q^m$, $m \\neq 0$, are units. The action of the full twist on each block is proved there, not assumed, so `provedIn` is removed.",
    },
    {
      kind: "status",
      date: "2026-12-22",
      body: "The cited input of the status note below (Ram 1997 Thm 3.23: the seminormal modules are the irreducible $H_n(q)$-modules, pairwise non-isomorphic) is now proved in Lean as `QOU.SchurWeyl.seminormal_irreducibles` (`BraidKnotOctonion/SeminormalIrreducibles.lean`, bean qou-jyax closed).",
    },
    {
      kind: "status",
      date: "2026-12-14",
      body: "Step 1, the full twist acting on $V_\\lambda$ by $q^{2\\kappa_\\lambda}$, is proved for every shape in `QOU.BraidKnot.SeminormalGeneral.fullTwist_eq_smul` (Hoefsmit scalars: `fullTwist_hoefsmitData`), ring-first: the Jucys–Murphy elements act diagonally (`murphy_sgen`, from `gen_wt_gen`), the full twist is their product (`QOU.SchurWeyl.BraidMonoidTwist.halfTwist_sq_eq_murphy`), and the contents of a tableau sum to $\\kappa_\\lambda$ (`sum_cont_eq`). Steps 2–3 are `RibbonTwistRemainder.lean`: $(q+1)^2(q^{-1}+1)^2(q^{2m} - 1 - m h) = h^2 r_m$ with $r_m$ an explicit Laurent polynomial ($r_m(1) = 8m^2$), summed over the channels. The regularity of $y_\\lambda$ and $\\chi^\\lambda(\\beta)$ at $q = 1$ is a hypothesis of the statement.",
    },
    { kind: "status", date: "2026-12-01", body: "Status unchanged. Removed `conj:e-infinity-page-identifications` from uses: the first-order writhe expansion of the ribbon-twist factor does not use the E-infinity page identification (transitive step of the 2026-12-01 propagation pass)." },
    {
      kind: "note",
      date: "2026-08-08",
      body: `[Superseded 2026-12-14: applies to the older \`ChiralityWritheRibbon.lean\`; the \`lean.ref\` now names the ring-first \`RibbonTwistRemainder.lean\`, which uses no order and no logarithm.] **Base ring (§7c) — \`ℝ\` is load-bearing.** \`RibbonTwistEigenvalue\` carries \`q_pos : 0 < q\` as a class field, and \`log_q_first_order\` takes \`0 < q\` and expands a logarithm to first order. An ordering hypothesis in the class signature and a \`log\` in the statement are archimedean by construction; the \`linarith\` / \`nlinarith\` in the proofs consume that order.`,
    },
  ],
});
