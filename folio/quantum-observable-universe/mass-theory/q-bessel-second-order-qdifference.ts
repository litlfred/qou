import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-bessel-second-order-qdifference",
  of: "prop:q-beta-c-k-recursion-from-habiro-q-difference",
  uses: [
    "prf:q-bessel-c-k-recurrence-cfinite",
  ],
  lean: {
    ref: "qou:QOU.Nuclear.QBeta.qbessel_second_order_recurrence",
    validation: "validated",
  },
  computation: {
    engine: "sympy",
    script: "computations/qbeta/qbessel_second_order_qdifference_equation.py",
    witness: "computations/qbeta/qbessel-second-order-qdifference-equation.witness.json",
    status: "verified",
  },
  authorNotes: [
    {
      kind: "status",
      body: "Wires up the Lean proof of the second-order q-difference equation for the q-Bessel function to its computation and limits."
    }
  ]
});
