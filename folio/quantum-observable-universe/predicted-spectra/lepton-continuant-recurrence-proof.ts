import { proof } from "../../schema/builders";

export default proof({
  label: "prf:lepton-continuant-recurrence",
  title: "Proof of Continuant recurrence for the lepton tower $T_{2,n}$",
  uses: ["prop:lepton-continuant-recurrence"],
  authorNotes: [
    { kind: "note", date: "2026-11-21", body: "Electron ruling (owner, 2026-11-21): the odd-n tower of sigma_0^n indexes lepton generations only in the backup trefoil reading; the electron is sigma_0 sigma_1 sigma_0 in B_3 and the muon and tau words are not ruled." },
  ],
});
