import { proof } from "../../schema/builders";

export default proof({
  label: "prf:jucys-murphy-central-elements-qou",
  title: "Proof of Elementary symmetric polynomials in Jucys–Murphy elements are central in $H_n(q)$ with closed-form spectrum on each Wedderburn block",
  uses: ["prop:jucys-murphy-central-elements-qou", "meqou-foundations:prop:hoefsmit-seminormal-form"],
  authorNotes: [
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): The companion witness [`alpha-5-jucys-murphy-central.witness.json`](../../../computations/alpha/alpha-5-jucys-murphy-central.witness.json) **refutes** this ansatz at $\\ell = 5$" },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the voice-leak drain (qou-d4kh, option 3): LP-dual characterisation of `prop:mass-formula-iterative-lp-dual` [label does not resolve to any block]" },
  ],
});
