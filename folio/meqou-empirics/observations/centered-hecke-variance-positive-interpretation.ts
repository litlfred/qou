import { remark } from "../../schema/builders";

export default remark({
  interprets: "meqou-standard-model:prop:centered-hecke-variance-positive",
  label: "rem:centered-hecke-variance-positive-interpretation",
  title: "Non-degeneracy of the fluctuation limit from positive centred variance",
  tags: [
    "q-clt",
    "variance",
    "non-degeneracy",
    "interpretation",
  ],
  uses: ["meqou-standard-model:prop:centered-hecke-variance-positive"],
  authorNotes: [
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): QCltMarkovSecondMoment; classical CLT open" },
    { kind: "note", date: "2026-12-09", body: "Relocated from block prose by Tranche 11 voice-leak drain (qou-6dtd): (`QCltMarkovSecondMoment.tau_S_sq`) | (`QCltCut.q_eq_one_of_fourth_limit`)" },
  ],
});
