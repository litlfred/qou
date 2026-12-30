import { proof } from "../../schema/builders";

export default proof({
  label: "prf:mi-sw-abelianisation-cartan",
  title: "Proof of the weight split of the SU(2) connection",
  uses: ["lem:mi-sw-abelianisation-cartan"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "(Superseded: this describes the Lean before 2026-12-11.) Relocated from the block prose by the one-voice drain (qou-6dtd): The Lean declaration has exactly this conditional shape: from the hypotheses that the off-diagonal components vanish and that the Cartan component and $\\lambda_{\\mathrm{SW}}$ both equal $X\\,dz$ locally, it derives $A=\\mathrm{cartanEmbed}(X\\,dz)$ and $A^0=\\lambda_{\\mathrm{SW}}$. Neither the triviality of the bundle nor the identification of the Cartan coefficient with the Higgs eigenvalue is formalised." },
    { kind: "note", date: "2026-12-14", body: "Formal counterpart (moved from prose): matrix statement = mi_sw_cartan_weight_split" },
  ],
});
