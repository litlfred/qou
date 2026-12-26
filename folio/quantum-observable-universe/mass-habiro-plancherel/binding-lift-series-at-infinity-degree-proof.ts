import { proof } from "../../schema/builders";

export default proof({
  label: "prf:binding-lift-series-at-infinity-degree",
  of: "prop:binding-lift-series-at-infinity-degree",
  title: "Proof: A formal series at infinity for the binding q-lift operator, and its degrees",
  uses: ["prop:binding-lift-series-at-infinity-degree"],
  lean: { ref: "qou:QOU.QBeta.cCoeff_natDegree" },
});
