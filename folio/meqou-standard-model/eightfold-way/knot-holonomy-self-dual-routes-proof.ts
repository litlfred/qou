import { proof } from "../../schema/builders";

export default proof({
  label: "prf:knot-holonomy-self-dual-routes",
  of: "prop:knot-holonomy-self-dual-routes",
  title: "Proof that the symmetric square of a knot holonomy fails the gate",
  uses: ["prop:knot-holonomy-self-dual-routes"],
  lean: { ref: "qou:MathlibExt.SymSq.knot_holonomy_self_dual_routes_every_item" },
});
