import { proof } from "../../schema/builders";

export default proof({
  label: "prf:row2-coulson-bent-and-bcs-alpha-preformation",
  title:
    "Proof of the row-$2$ Coulson--Bent valence-simplex rehybridization and cleared BCS Kramers pair-condensation laws",
  of: "thm:row2-coulson-bent-and-bcs-alpha-preformation",
  uses: [
    "thm:row2-coulson-bent-and-bcs-alpha-preformation",
    "meqou-foundations:def:aether-parameter",
    "def:borromean-baryon",
  ],
  lean: {
    ref: "qou:QOU.Chemistry.CoulsonBentRow2Hybridization.coulson_bent_and_bcs_kramers_package",
    validation: "leanok",
  },
});
