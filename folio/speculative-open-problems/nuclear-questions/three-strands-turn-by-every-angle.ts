import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:three-strands-turn-by-every-angle",
  title: "The commutator of two neighbouring crossings generates a turn, by every angle",
  lean: { ref: "qou:QOU.Transcendental.EigenphaseEveryAngle.exists_turn_trace_eq" },
  uses: ["meqou-foundations:def:hecke-normal-form"],
  proofs: ["prf:three-strands-turn-by-every-angle"],
  tags: ["q-beta", "eigenphase", "hecke-algebra", "commutator", "model-choice"],
  authorNotes: [
    { kind: "status", date: "2027-01-02", body: "Lean, sorry-free. Items 1 to 3 over any commutative ring in `QOU/Nuclear/EigenphaseAnyAngle.lean` (`commutator_sq`, `commutator_cube`, `turn_mul`, `turn_mul_inv`, `conic_mul`, `turn_quadratic`, `turn_quadratic_eq`, `conic_point`, `rho_commutator_sq`, `rho_turn_quadratic`, `chi21_turn`); item 4 over the reals in `QOU/Transcendental/Nuclear/EigenphaseEveryAngle.lean` (`exists_turn_trace_eq`). Bean qou-pdix." },
  ],
});
