import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:lepton-ladder-relation",
  title: "The muon and tau words are rungs of one ladder in $H_3(q)$",
  lean: { ref: "qou:QOU.ParticleSPolyRelations.lepton_ladder_relation" },
  uses: ["def:muon", "def:tau-lepton", "def:photon", "def:hecke-normal-form"],
  cites: ["kassel2008", "bokutchen2015pbw"],
  tags: ["lepton", "muon", "tau", "hecke-algebra", "groebner-shirshov", "s-polynomial"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-04",
      body: "Lean, sorry-free, over any commutative ring and any $h$, in the concrete model `QOU.HeckeH3Model`: `QOU.ParticleSPolyRelations.lepton_ladder_relation`, `lepton_ladder_recurrence`, `vertex_cubic`, `muon_eq_trefoil_vertex`, `tau_eq_vertex` (`QOU/StandardModel/ParticleSPolyRelations.lean`). Found by the S-polynomial table of the particle words, `computations/probes/spoly_particle_table/` (pre-registered); all 112 compositions of that table are proved in `QOU/StandardModel/ParticleSPolyTable.lean`. The particle-word assignments are ansätze; the identities are statements about the words.",
    },
  ],
});
