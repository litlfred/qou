import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:confinement-level-exists",
  authorNotes: [
    { kind: "status", date: "2026-12-24", body: "Restated for the level read from the block terms of the trace (owner card 2026-12-24 01:31Z, \"Restate on block energies\", then \"Go ahead, merge on pass\"; bean qou-31mb). Lean: `confinement_level_exists`, over any commutative ring." },
    { kind: "caveat", date: "2026-12-08", body: "The Lean declaration confinement_level_exists models $J^\\ell(q)$ as the left ideal spanned by the block idempotents $e_\\lambda$ with $E(\\lambda, q) \\leq E_\\ell(q)$, over an arbitrary ring. It takes as hypotheses that the $e_\\lambda$ sum to $1$ (semisimplicity at generic $q$) and that every block energy is at most $E_m(q)$ (the definition of $E_m$); the semisimplicity of $H_n(q)$ on the generic locus is not formalised here." },
  ],
  title: "Existence of the confinement level, and its bound by the top level $m$",
  lean: { ref: "qou:QOU.HeckeTL.BlockEnergyLevel.confinement_level_exists",
    validation: "not_checked",
  },
  uses: ["meqou-foundations:def:hecke-normal-form", "def:confinement-level"],
  tags: ["existence", "confinement", "filtration"],
});
