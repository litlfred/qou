import { proof } from "../../schema/builders";

export default proof({
  label: "prf:inductive-gb-reduction",
  title: "Proof of Inductive Gröbner--Shirshov reduction",
  uses: ["prop:inductive-gb-reduction", "prop:nuclear-groebner-reduction"],
  lean: { ref: "qou:QOU.Interactions.inductive_gb_reduction_every_item" },
});
