import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-relation",
  title: "The muon and tau words are rungs of one ladder in $H_3(q)$",
  lean: { ref: "qou:QOU.ParticleSPolyRelations.lepton_ladder" },
  uses: ["def:muon", "def:tau-lepton", "def:photon", "def:hecke-normal-form"],
  cites: ["kassel2008", "bokutchen2015pbw"],
  tags: ["lepton", "muon", "tau", "hecke-algebra", "groebner-shirshov", "s-polynomial"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body: "Lean, sorry-free, over any commutative ring and any $h$, in the concrete model `QOU.HeckeH3Model`: the whole statement is `QOU.ParticleSPolyRelations.lepton_ladder` (recurrence, rung identifications, relation, and the two evaluations as ring identities with $q q^{-1} = 1$), from `lepton_ladder_relation`, `lepton_ladder_recurrence`, `lepton_ladder_cyclotomic`; `vertex_cubic`, `muon_eq_trefoil_vertex`, `tau_eq_vertex` (`QOU/StandardModel/ParticleSPolyRelations.lean`). Found by the S-polynomial table of the particle words, `computations/probes/spoly_particle_table/` (pre-registered); all 112 compositions of that table are proved in `QOU/StandardModel/ParticleSPolyTable.lean`. The particle-word assignments are ansätze; the identities are statements about the words.",
    },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): QOU.ParticleSPolyRelations.lepton_ladder" },
    { kind: "note", date: "2026-12-14", body: "The cyclotomic identification Phi_12, Phi_20 is not formalised (moved from prose)." },
  ],
});
