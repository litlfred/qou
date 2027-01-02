import { definition } from "../../schema/builders";

export default definition({
  label: "def:categorical-action",
  title: "Categorical action",
  tags: ["action", "categorical", "compositional", "string-diagram"],
  lean: { ref: "qou:QOU.CategoricalAction",
    validation: "not_checked",
  },
  uses: ["def:quantum-observable-universe"],
  defines: ["categorical-action"],
  examples: ["ex:categorical-action-notation-su2", "rem:physicist-translation", "meqou-standard-model:ex:photon-wavefront"],
  authorNotes: [
    { kind: "status", date: "2026-12-28", body: "The Hopf–Haar object is now assumed to have a dual, since the rigidity condition no longer asks for one when it has infinite rank (owner card 2026-12-28 01:07Z, \"Limit rigidity to finite objects\"; bean qou-z3rb)." },
  ],
});
