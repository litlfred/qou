import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-hankel-lattice-orthogonality-inversion",
  of: "thm:q-hankel-lattice-orthogonality-inversion",
  title: "Proof: orthogonality, inversion and Plancherel for the $q$-Hankel kernel on cuts",
  uses: [
    "thm:q-hankel-lattice-orthogonality-inversion",
    "lem:hahn-exton-second-order-qdifference",
  ],
});
