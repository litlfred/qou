import { remark } from "../../schema/builders";

export default remark({
  label: "rem:averages-of-a-nucleon",
  title: "Which averages are automatic for a nucleon",
  uses: [
    "meqou-foundations:prop:averages-inside-a-body",
    "meqou-foundations:def:hecke-strand",
  ],
  authorNotes: [
    {
      kind: "status",
      date: "2027-01-02",
      body:
        "Owner card 2027-01-02 11:16:14Z, \"May the remark go in that averages are automatic for the colour of a nucleon, " +
        "but not for its proton/neutron label?\", answer \"Yes, add it (Recommended)\". An argument from the proposition, " +
        "not itself in Lean. The flavour strand is the one of the owner's card of 2027-01-01. It does not decide the letter " +
        "between a proton and a neutron. Bean qou-flv1.",
    },
  ],
});
