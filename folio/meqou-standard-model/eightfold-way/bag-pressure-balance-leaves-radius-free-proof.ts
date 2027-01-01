import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bag-pressure-balance-leaves-radius-free",
  of: "prop:bag-pressure-balance-leaves-radius-free",
  title: "Proof that the pressure balance of a bag leaves its radius free",
  uses: ["prop:bag-pressure-balance-leaves-radius-free"],
  lean: { ref: "qou:QOU.Nuclear.BagRadiusUndetermined.bag_radius_not_function" },
});
