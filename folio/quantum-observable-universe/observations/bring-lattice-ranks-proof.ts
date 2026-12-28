import { proof } from "../../schema/builders";

export default proof({
  label: "prf:bring-lattice-ranks",
  title: "Proof that symmetric sublattices in the homology of Bring's surface have rank divisible by four",
  uses: ["prop:bring-lattice-ranks"],
  cites: ["riera-rodriguez-1992"],
});
