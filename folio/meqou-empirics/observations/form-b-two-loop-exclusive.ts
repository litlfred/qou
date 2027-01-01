import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:form-b-two-loop-exclusive",
  title: "Form B and the two-loop fine-structure conjecture have no common solution",
  lean: { ref: "qou:QOU.Transcendental.StandardModel.AlphaEmFormBFormCExclusive.formB_formC_exclusive" },
  uses: ["def:em-coupling-form-b-additive", "conj:alpha-em-two-loop-bloch-schwinger"],
  proofs: ["prf:form-b-two-loop-exclusive"],
  tags: ["alpha-em"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of conj:em-coupling-form-b-additive by the one-rule ruling of 2027-01-01 (owner card tap 16:52:05Z, decision cmsg_01CLiYvjTLE97k3bqmy2GDQM74SCekX9hU3DFztbkaTRYE, \"Yes, all five, one PR each\"). The statement and its Lean were already on main inside that block. Bean qou-cuye. No number changes." },
  ],
});
