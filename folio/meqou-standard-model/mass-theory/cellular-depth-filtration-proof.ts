import { proof } from "../../schema/builders";

export default proof({
  label: "prf:cellular-depth-filtration",
  title: "Proof of the cell-depth filtration properties",
  uses: ["prop:cellular-depth-filtration", "meqou-foundations:prop:hecke-semisimple-criterion"],
  authorNotes: [
    { kind: "note", date: "2026-11-28", body: "Moved from prose (qou-vbjg): exact n<=5 KL cell check recorded on issue #8094." },
  ],
});
