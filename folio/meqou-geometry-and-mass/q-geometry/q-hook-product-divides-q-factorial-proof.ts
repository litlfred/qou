import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hook-product-divides-q-factorial",
  of: "prop:q-hook-product-divides-q-factorial",
  title: "Proof: The $q$-dimension of a partition is a polynomial with integer coefficients",
  uses: ["prop:q-hook-product-divides-q-factorial"],
  lean: { ref: "qou:QOU.Mass.StaircaseMinimisers.hookProd_dvd_qfact" },
});
