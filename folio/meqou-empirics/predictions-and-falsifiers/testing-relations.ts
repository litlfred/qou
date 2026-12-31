import { remark } from "../../schema/builders";

export default remark({
  label: "rem:testing-relations",
  title: "How experiment tests the relations of the Standard Model",
  tags: ["comparison", "falsifiability", "beyond-standard-model"],
  interprets: "meqou-standard-model:rem:beyond-by-relation",
  uses: ["meqou-standard-model:rem:beyond-by-relation", "meqou-standard-model:rem:joined-strands-su5", "rem:beyond-standard-model-evidence", "rem:w-r-searches"],
  cites: ["nath2006", "takenaka2020-superk", "macro2002-monopoles", "cms2020-dijet", "atlas2019-dilepton", "janot-jadach2020", "kamlandzen2024", "pdg2024"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 17:46:32Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMN7C4zLocC4tKDAfGuzprPo) \"how to rule for/against empirically?\"; 17:47:30Z (cmsg_01CLiYvjTLE97k3bqmy2GDQM42hsaC6NiUEFjcVhLwmKgf) \"formalize and write up.\" Numbers read in the sources: nath2006 (arXiv hep-ph/0601023) eqs. 161 to 164 and the text after them; the others in the abstract or the limit table of the arXiv version." },
    { kind: "status", date: "2026-12-30", body: "Integrated PR #21906 (witness computations/standard_model/jwst-dja-population-allsky-patch.witness.json): 254 unique DJA v4.5 JWST/NIRSpec spectra across 10 all-sky fields + dense GOODS-S (N=68) & Abell 2744 (N=18) patches breaking sub-10 meV (G395H Paschen hbar*Omega_QP < 0.0099 eV, all-sky Balmer < 0.0294 eV, |Delta alpha/alpha| < 3.76e-5, |Delta q/q_0| < 5.51e-6, pure isotropic null)." },
  ],
});
