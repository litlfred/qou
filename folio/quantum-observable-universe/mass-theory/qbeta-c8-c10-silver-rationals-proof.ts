import { proof } from "../../schema/builders";

export default proof({
  label: "prf:qbeta-c8-c10-silver-rationals",
  title: "Proof of the silver-ratio values of $c_8, c_9, c_{10}$",
  uses: [
    "prop:qbeta-c8-c10-silver-rationals",
    "prop:hoefsmit-binding-amplitude",
    "prop:q-beta-c3-hopf-three-fold-markov",
  ],
});
