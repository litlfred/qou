import { proof } from "../../schema/builders";

export default proof({
  label: "prf:markov-weight-vanishing-order",
  of: "prop:markov-weight-vanishing-order",
  title: "Proof: The Markov weight of a Young shape vanishes at $z = q^3/(q^2+1)$ at least once for every cell of content $-2$",
  uses: ["prop:markov-weight-vanishing-order"],
  lean: { ref: "qou:QOU.Nuclear.SecondOrderGPMTCabledAlphaAndCarbon12.convDFactor_pow_dvd_wClearedNumerator" },
});
