import { proof } from "../../schema/builders";

export default proof({
  of: "prop:exchange-stokes",
  label: "prf:exchange-stokes",
  lean: {
    ref: "qou:QOU.BraidsAndKnots.ExchangeStokes.exchange_stokes",
    validation: "leanok",
  },
  cites: ["artin1925"],
  uses: ["prop:exchange-stokes", "prop:photon-vertex-cube-commutator"],
});
