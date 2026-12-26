import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:oq-su2-hopf-bijective-antipode",
  title: "O_q(SU(2)) is a Hopf algebra with bijective antipode over any commutative ring",
  lean: { ref: "qou:QOU.AlgebraicSubstrate.OqSU2.hopf_statement" },
  uses: ["def:quantum-gauge-group"],
  cites: ["woronowicz1987-twisted-su2", "woronowicz1987", "klimyk-schmudgen1997"],
  tags: ["quantum-su2", "hopf-algebra", "antipode", "ring-first"],
  proofs: ["prf:oq-su2-hopf-bijective-antipode"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-26",
      body: "KG backfill, bean `qou-gr5j`. Lean, sorry-free, over any commutative ring and any unit q: `CompactQuantumMetrics/OqSU2Coassoc.lean` (`coprod_coassoc`, `coprod_coassoc_apply`), `OqSU2Hopf.lean` (`generators_induction`, `conv_closed`, `conv_eq_character`, `counit_rTensor`, `counit_lTensor`, `antiLin`, `antiLin_antiLin`, `antipode_law_left`, `antipode_law_right`, `coAntipode_law_left`, `coAntipode_law_right`, `isCoAntipode`, `instHopf`); bundled as `hopf_statement` in `OqSU2StructureStatements.lean`.",
    },
  ],
});
