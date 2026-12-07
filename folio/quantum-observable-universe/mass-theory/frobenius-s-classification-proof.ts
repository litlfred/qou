import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-s-classification",
  title: "Proof of Frobenius S-eigenvalue classification of the 3-term mass formula",
  uses: ["prop:frobenius-s-classification"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Numerical check, not part of the argument: on the proton chain uud at the proton pin, Phi_1^- ~ 0.0526 against h_A^2 Phi_3 ~ 0.00912, a ratio ~ 5.77." },
    { kind: "note", date: "2026-11-20", body: "Lean, over a generic field: `chi_swap`, `barHom_hmul`, `primitives_barHom`, `chiRatio_inverts`." },
  ],
});
