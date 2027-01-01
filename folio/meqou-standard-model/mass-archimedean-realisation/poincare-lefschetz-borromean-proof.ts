import { proof } from "../../schema/builders";

export default proof({
  label: "prf:poincare-lefschetz-borromean",
  title: "Proof of Lefschetz duality, Alexander duality and the simplicial volume for the Borromean complement",
  uses: ["prop:poincare-lefschetz-borromean"],
  cites: ["lefschetz1926", "gromov1982", "thurston1978"],
});
