import { proof } from "../../schema/builders";

export default proof({
  label: "prf:artin-pure-braid-generators",
  of: "prop:artin-pure-braid-generators",
  title: "Proof that Artin's braids generate the pure braid group",
  uses: ["prop:artin-pure-braid-generators", "def:braid-group"],
  cites: ["artin1925"],
  lean: { ref: "qou:QOU.BraidsAndKnots.PureBraid.ker_braidPerm_eq_closure",
    validation: "not_checked",
  },
});
