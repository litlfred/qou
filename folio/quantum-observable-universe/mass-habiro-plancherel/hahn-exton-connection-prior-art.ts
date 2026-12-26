import { remark } from "../../schema/builders";

export default remark({
  label: "rem:hahn-exton-connection-prior-art",
  title: "Prior art: a connection formula for the Hahn--Exton $q$-Bessel function",
  interprets: "conj:q-beta-c-k-recursion-from-habiro-q-difference",
  cites: ["morita2011"],
  lean: { ref: "qou:QOU.HahnExtonConnection.connection_formula",
    validation: "not_checked",
  },
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "The Lean now proves Morita's connection formula (Theorem 1, eq. (4)) for 0 < |p| < 1 with s² not a power of p: QOU.HahnExtonConnection.connection_formula (QOU/Transcendental/QCalculus/HahnExtonConnection.lean)." },
  ],
  tags: ["q-bessel", "hahn-exton", "connection-formula", "q-borel", "confluence", "prior-art"],
});
