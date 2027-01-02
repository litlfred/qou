import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:hecke-basis-for-every-coxeter-group",
  title: "The standard basis of the Hecke algebra of every Coxeter group",
  lean: { ref: "qou:QOU.IwahoriHecke.Generic.linearIndependent_Tw" },
  proofs: ["prf:hecke-basis-for-every-coxeter-group"],
  uses: ["prop:hecke-standard-basis", "prop:coxeter-strong-exchange"],
  cites: ["humphreys1990", "iwahori1964", "geckpfeiffer2000"],
  tags: ["hecke-algebra", "coxeter-group", "standard-basis"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "KG backfill (bean qou-xlfx, group 4). Lean: HeckeTemperleyLieb/GenericHeckeBasis.lean has linearIndependent_Tw (independence) and the basis basisTw, for parameters that agree on conjugate generators; GenericHeckeAlgebra.lean has the elements T_w, the rule of part 2 and spanning; TwGeneralCoxeter.lean and TwRegularRepGeneral.lean are the case of one parameter q. CoxeterDihedralOrder.lean has dihedralExact_full (st has order exactly m(s,t) for finite m) and bond_ne_zero_of_pow_eq_one (the infinite case). The example is on this page only." },
  ],
});
