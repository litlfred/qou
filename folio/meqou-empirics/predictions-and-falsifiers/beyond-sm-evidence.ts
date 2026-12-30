import { remark } from "../../schema/builders";

export default remark({
  label: "rem:beyond-standard-model-evidence",
  title: "Evidence on the rows beyond the Standard Model",
  tags: ["comparison", "left-right"],
  interprets: "meqou-standard-model:rem:beyond-standard-model",
  uses: ["meqou-standard-model:rem:beyond-standard-model", "rem:w-r-searches", "meqou-annexes:rem:left-right-one-coupling-comparison", "prose:proton-decay-and-rare-fcnc-falsifiers"],
  cites: ["pdg2024"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner card tap by Carl 2026-12-29 16:48:11Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMLj4A68CqEfMem7EtZi5WiC), option \"Both, and tidy N and F\": evidence table for the rows of rem:beyond-standard-model. No new number: each is taken from the linked block." },
  ],
});
