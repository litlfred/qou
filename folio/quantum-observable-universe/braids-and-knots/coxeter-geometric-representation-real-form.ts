import { remark } from "../../schema/builders";

export default remark({
  interprets: "prop:coxeter-geometric-representation",
  label: "rem:coxeter-geometric-representation-real-form",
  title: "The real form of the geometric representation, and the unconditional braid relations",
  uses: [
    "prop:coxeter-geometric-representation",
    "prop:coxeter-tits-residue-collapse",
    "prop:coxeter-parabolic-transversal",
  ],
  cites: ["humphreys1990"],
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-11",
      body:
        "Moved from the statement of prop:coxeter-geometric-representation (owner standing rule 2026-12-11, rule 3). The proposition used to state the representation over ℝ with ⟨α_i, α_j⟩ = −cos(π/m_ij) and a trigonometric periodicity argument; the Lean (`QOU.Machinery.CoxeterParabolic.coxeter_geometric_representation`) proves it over AlgebraicClosure ℚ with a chosen primitive 2m-th root of unity, i.e. some Galois conjugate −cos(kπ/m). The real form is Humphreys' (humphreys1990 §5.3–5.4), cited here, not formalised; formalising the real specialisation is bean qou-kc16. The closing paragraph on the braid and far-commutation relations is proved in Lean as `braid_at_pair_unconditional` (m = 3) and `far_commute_at_pair_unconditional` (m = 2) in HeckeTemperleyLieb/CoxeterGeometricRepresentationFull.lean.",
    },
  ],
  tags: ["coxeter", "geometric-representation", "hecke-algebra"],
});
