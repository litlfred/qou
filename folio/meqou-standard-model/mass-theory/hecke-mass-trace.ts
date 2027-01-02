import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-mass-trace",
  renamedFrom: ["conj:hecke-mass-trace"],
  proofs: ["prf:hecke-mass-trace"],
  title: "The mass of a braid cycle is the Markov trace of its Hecke mass element",
  tags: [
    "hecke-algebra",
    "mass",
    "markov-trace",
    "fibre-functor",
    "topological-decomposition",
  ],
  lean: { ref: "qou:QOU.Braiding.HeckeMassTrace.hecke_mass_trace",
    validation: "leanok",
  },
  uses: [
    "meqou-geometry-and-mass:def:mass-identity",
    "def:hecke-mass-element",
    "meqou-foundations:thm:markov-trace-ring-level",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body: "**Proved and restated in the ground ring (bean qou-skf0).** The conjecture equated the mass with the absolute value of the trace. Since def:mass-identity takes values in R, no absolute value belongs in the statement, and the missing step (the fibre functor preserves the norm) disappears. Hypotheses made explicit: A is a quotient of the Hecke algebra to which the Markov trace descends, and Delta is a map of right A-modules. The dependence on conj:topological-mass is removed: the splitting of the trace is linearity. The conjecture class HeckeMassTraceContext, which had no instance, is retired to fsh-guts. No computed value changes.",
    },
    {
      kind: "status",
      date: "2026-11-20",
      body: "Demoted from `prop:hecke-mass-trace` (owner ruling 1(a), 2026-11-20, PR #8526 comment 7041693067; bean qou-tm3c). The block cites the topological decomposition of mass, which became [conj:topological-mass](#conj:topological-mass) in #8555. The argument [prf:hecke-mass-trace-sketch](#prf:hecke-mass-trace-sketch) also asserts, without proof, that the fibre functor preserves the norm. The trace-level split $\\mathrm{tr}_M(\\Phi_{\\mathrm{mass}}) = \\mathrm{tr}_M(\\Phi^{\\mathrm{desc}}) + \\sum_i \\mathrm{tr}_M(\\Phi^{\\mathrm{trans}}_i)$ needs only linearity of $\\mathrm{tr}_M$ once the element splits. It is proved in `QOU.Braiding.trace_split_of_phi_split`.",
    },
  ],
  // Production: the canonical mass table evaluates tr_M(Φ_mass(β)) per atom via
  // the canonical Markov trace (compute_tr_m_canonical → Rust MPFR kernel) and
  // then takes the absolute value, a step of the comparison with measurement.
  // The archimedean MeV evaluation for composites relies on the documented
  // vol-density / Borromean machinery
  // (see docs/audits/2026-06-20-wire-proved-mass-binding-into-production.md).
  computation: {
    engine: "python",
    script: "computations/canonical_mass_table_extended.py",
    witness: "computations/canonical-mass-table-extended.witness.json",
    status: "verified",
    requires: ["pyhecke_native"],
  },
});
