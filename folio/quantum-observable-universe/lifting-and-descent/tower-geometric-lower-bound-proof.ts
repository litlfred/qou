import { proof } from "../../schema/builders";

export default proof({
  label: "prf:tower-geometric-lower-bound",
  title: "Proof of the geometric lower bound on the brane-tower weight above $k = 3$",
  uses: ["prop:tower-geometric-lower-bound"],
  cites: ["fomin1994", "stanley1988-differential-posets"],
  authorNotes: [
    {
      kind: "note",
      date: "2026-12-23",
      body: "The count of standard tableaux of size k by involutions is proved from the up and down operators instead of cited.",
    },
  ],
});
