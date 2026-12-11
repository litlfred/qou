import { remark } from "../../schema/builders";

export default remark({
  label: "rem:braiding-dirac-transcription",
  title: "The braiding Dirac operator after transcription",
  interprets: "prop:braiding-dirac-twist-defect",
  cites: [
    "reshetikhin-turaev1990",
    "kassel1995",
    "lyubashenko1995",
    "majid1995",
    "kraehmer2004",
    "heckenberger-kolb2003",
    "kustermans-murphy-tuset2001",
  ],
  uses: [
    "prop:braiding-dirac-twist-defect",
    "prop:transcription-naturality-tannakian-comparison",
    "thm:su2-emergence",
  ],
  tags: ["dirac", "twist", "transcription", "casimir"],
});
