import { remark } from "../../schema/builders";

export default remark({
  label: "rem:neutron-inner-box-coefficients",
  title: "Leading-log coefficients of the inner radiative box in integer units",
  lean: { ref: "qou:QOU.StandardModel.NeutronInnerRadiativeBox.leadingLogCoeff_eq_four_iff" },
  uses: ["prop:quark-hypercharge-from-determinant"],
  cites: ["marciano-sirlin2006"],
  tags: ["appendix", "standard-model", "hypercharge", "radiative-correction", "neutron"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "KG backfill (bean qou-oz1r cluster A). Covers NeutronInnerCharges (namespace QOU.StandardModel.NeutronInnerRadiativeBox, moved from the Transcendental tree). Commutative ring, integer units, no fractions. Here Y is normalised by Q = I3 + Y/2. Sorry-free." },
  ],
});
