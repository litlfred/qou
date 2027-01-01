import { proof } from "../../schema/builders";

export default proof({
  label: "prf:q-cell-fcc-deficit-closed-form",
  of: "prop:q-cell-fcc-deficit-closed-form",
  title: "Proof of the closed form for the FCC $q$-cell deficit",
  uses: ["prop:q-cell-fcc-deficit-closed-form"],
  lean: {
    ref: "qou:QOU.Nuclear.QTetFccDeficitClosedForm.q_cell_fcc_deficit_closed_form_full",
  },
});
