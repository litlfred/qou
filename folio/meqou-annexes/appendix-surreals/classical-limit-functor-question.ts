import { remark } from "../../schema/builders";

export default remark({
  label: "rem:classical-limit-functor-question",
  title: "Reading: the classical limit as a standard part, and what is not yet stated",
  tags: ["surreal-numbers", "classical-limit", "standard-part", "open-problem", "reading"],
  uses: [
    "prop:classical-limit-stpart",
    "meqou-foundations:def:classical-limit-functor",
    "meqou-foundations:def:classical-limit-obstruction",
  ],
  cites: ["berarducci-mantova2018"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split out of the former `conj:classical-limit-stpart` under the owner's card of 2027-01-01 (\"A Yes, one rule (Recommended)\"). The former statement asserted an isomorphism with a functor that was never defined; this remark records it as a reading and names what a statement would need." },
  ],
});
