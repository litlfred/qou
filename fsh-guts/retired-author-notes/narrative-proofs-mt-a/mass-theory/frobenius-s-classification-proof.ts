import { proof } from "../../schema/builders";

export default proof({
  label: "prf:frobenius-s-classification",
  title: "Proof of Frobenius S-eigenvalue classification of the 3-term mass formula",
  uses: ["prop:frobenius-s-classification"],
  authorNotes: [
    { kind: "note", date: "2026-12-07", body: "Moved out of the proof (a numerical evaluation at the proton pin is not part of the argument): on the proton chain uud at the proton pin, Phi_1^- ~ 0.0526 against h_A^2 Phi_3 ~ 0.00912, a ratio ~ 5.77." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): (Lean, over a\ngeneric field: `chi_swap`, `barHom_hmul`, `primitives_barHom`,\n`chiRatio_inverts`.)" },
  ],
});
