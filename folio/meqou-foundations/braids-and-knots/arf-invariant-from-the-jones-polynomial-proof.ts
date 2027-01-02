import { proof } from "../../schema/builders";

export default proof({
  label: "prf:arf-invariant-from-the-jones-polynomial",
  of: "prop:arf-invariant-from-the-jones-polynomial",
  title: "Proof: The Jones polynomial at $t = i$ is the sign of the Arf invariant",
  uses: ["prop:arf-invariant-from-the-jones-polynomial"],
  lean: { ref: "qou:QOU.LinkCarrier.jones_theorem_19" },
});
