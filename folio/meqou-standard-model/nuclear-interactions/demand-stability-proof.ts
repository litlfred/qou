import { proof } from "../../schema/builders";

export default proof({
  label: "prf:demand-stability",
  title: "Proof of the demand characterisation of nuclear and atomic stability",
  uses: ["prop:demand-stability", "def:demand-profile", "def:derived-atom", "rem:periodic-table-demand"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (narrative drain, #14441): \"That these meanings single out the nuclei observed to be stable is the content of the [periodic-table demand conjecture](#rem:periodic-table-demand), and the argument below does not prove it.\" The conjecture already links back to prop:demand-stability." },
  ],
});
