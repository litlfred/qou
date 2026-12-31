import { remark } from "../../schema/builders";

export default remark({
  label: "rem:koide-fibre-generation-weight-readings",
  interprets: "prop:koide-fibre-generation-weight",
  title: "Readings of the Koide fibre weight that the proposition does not prove",
  uses: ["prop:koide-fibre-generation-weight", "meqou-foundations:def:quantum-observable-universe"],
  authorNotes: [
    { kind: "status", date: "2026-12-26", body: "Split out of prop:koide-fibre-generation-weight (fix7, owner standing rule 2026-12-11 case 3): the q-dependent claims and the step 2, 4 and 5 readings, which the backing Lean `QOU.MassTheory.Backing.KoideFibreGenerationWeight` does not cover. Some are formalised elsewhere (named below); the rest are not proved here." },
    { kind: "status", date: "2026-12-30", body: "Integrated PR #21902 (QOU.StandardModel.N69N28N47ActiveNTableClosureBridge; theorem n5_koide_sharp_single_volume_rule_obstruction): sharp Koide lower bound m_tau > 13.927824 m_mu approaching (2 + sqrt(3))^2 = 7 + 4 sqrt(3), > 6.9639x above any single volume rule (m_tau <= 2 m_mu)." },
  ],
});
