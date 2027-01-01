import { remark } from "../../schema/builders";

export default remark({
  label: "rem:root-of-unity-truncation-fluid-reading",
  title: "A reading of the root-of-unity truncation for the $q$-deformed fluid model",
  interprets: "prop:root-of-unity-truncation",
  uses: ["prop:root-of-unity-truncation", "conj:vorticity-lower-bound", "conj:q-aubin-lions", "conj:ns-counterexample", "conj:critical-exponent", "meqou-foundations:def:blowup-yekutieli", "conj:regularity-breakdown", "conj:q-ns-wellposedness", "prop:core-levi-form", "conj:levi-degeneracy"],
  tags: ["root-of-unity", "truncation", "regularity", "accumulation-point"],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Text moved out of the former conj:root-of-unity-truncation when it became a cited proposition (owner card tap 2027-01-01 19:27:13Z, \"Yes, seven; N46 one waits\" (card cmsg_01CLiYvjTLE97k3bqmy2GDQMPyPu1Uriaj5NtVuDurG8f2), under the one-rule relabelling of the same day; old text in the Recycle Bin at `fsh-guts/retired-blocks/one-rule-2027-01-01-mass-loose/`). No number changed." },
  ],
});
