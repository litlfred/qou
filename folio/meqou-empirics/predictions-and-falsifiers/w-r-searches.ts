import { remark } from "../../schema/builders";

export default remark({
  label: "rem:w-r-searches",
  title: "Searches for a right-handed W boson",
  tags: ["comparison", "left-right", "collider"],
  interprets: "meqou-standard-model:rem:beyond-standard-model",
  uses: ["meqou-standard-model:rem:beyond-standard-model", "meqou-standard-model:def:standard-model", "meqou-annexes:rem:left-right-one-coupling-comparison"],
  cites: ["pati-salam1974", "senjanovic-mohapatra1975", "cms2022-wr-heavy-neutrino", "atlas2023-wr-heavy-neutrino"],
  authorNotes: [
    { kind: "status", date: "2026-12-29", body: "Owner Carl 2026-12-29 16:47:18Z (cmsg_01CLiYvjTLE97k3bqmy2GDQMLU5tFEyzyiQXtyaTxbxjJ1): \"need rmk in Empirics Vol 3\". Limits read from the arXiv texts of 2112.03949 and 2304.09553. A web search on 2026-12-29 found no newer direct search in this channel; the 2026 PDG review could not be opened from the session." },
  ],
});
