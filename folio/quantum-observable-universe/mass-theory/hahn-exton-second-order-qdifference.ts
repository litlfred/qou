import { lemma } from "../../schema/builders";

export default lemma({
  label: "lem:hahn-exton-second-order-qdifference",
  title: "Second-order $q$-difference equation for the Hahn--Exton $q$-Bessel generating function",
  lean: {
    ref: "qou:QBesselContiguityRecurrence.qbessel_second_order_recurrence",
    validation: "validated",
  },
  uses: ["rem:q-bessel-c-k-recurrence-cfinite"],
  proofs: ["prf:q-bessel-second-order-qdifference"],
  tags: ["q-bessel", "hahn-exton", "q-difference", "fibre-level"],
});
