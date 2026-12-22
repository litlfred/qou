import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:coxeter-geometric-representation-real",
  title: "The real geometric representation of a Coxeter system",
  lean: {
    ref: "qou:QOU.Core.CoxeterGeometricGeneric.coxeter_geometric_representation_real",
    validation: "leanok",
  },
  uses: ["prop:coxeter-geometric-representation"],
  cites: ["humphreys1990"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body: "Promoted from rem:coxeter-geometric-representation-real-form (bean qou-kc16). Lean: the construction runs over any commutative ring given form coefficients with a Chebyshev periodicity certificate at each bond (QOU/Core/CoxeterGeometricGeneric.lean: GeomCoeff, reflEndG, reflEndG_isLiftable, geomRepG; the reflections are written as additive endomorphisms of B →₀ R with R-linearity proved separately, reflEndG_smul, so the file stays at pre-transcription stage T2); the real coefficients -cos(pi/m) and their certificate are the one archimedean step, coxeter_geometric_representation_real (QOU/Transcendental/HeckeTemperleyLieb/CoxeterGeometricRepresentationReal.lean). Not in Lean: the reading of f_i, f_j as reflections in lines meeting at angle pi/m and of f_i f_j as a rotation by 2pi/m, which stays in the remark. Axioms propext, Classical.choice, Quot.sound.",
    },
  ],
  tags: ["coxeter", "geometric-representation", "real-form"],
});
