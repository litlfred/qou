# Parts of five open investigations that have no Lean statement

Owner decision card, 2026-12-23 07:13:53Z, option chosen: "Restate as Lean statements". The card said
"Each becomes a provable target; unstatable parts go to the bin." The statable parts are now the
theorems named below. The parts listed here were left out because they are not mathematical
statements.

| Bean | What cannot be stated | Why | What was proved instead |
|---|---|---|---|
| `qou-rf43` | Where the binding errors against AME2020 come from, ranked by size | A comparison with measured energies; measured values stay out of formal statements | `QOU/MassTheory/VertexPowerChainSign.lean`: the sign of the chain three-body term for all pairs of vertex powers |
| `qou-slfm` | That the horizon area of the model is the area in the Bekenstein-Hawking law | The corpus has no definition of the area apart from the laws it is meant to satisfy | `QOU/Core/HorizonLockContent.lean`: the three laws have exactly one solution for every puncture entropy, so they do not restrict it |
| `qou-pa4q` | Which q-step is the right one for the physics | A choice of convention. The bean's table of its effect on the pinned q is a comparison with measured values | `QOU/Core/QStepFreedom.lean`: the choice is one free coefficient, and what each natural condition forces |
| `qou-hpwf` | Reading 3: the match of the short model is a coincidence | "Coincidence" is not a property of the two elements | `QOU/Nuclear/ShortModelDeltaReadings.lean`: readings 1 and 2 are decided |
| `qou-jq13` | Regenerate two stale witnesses on interleaved words; run two full-tower weights side by side | Compute jobs, not statements. They stay on the bean as work | `BraidKnotOctonion/MarkovTraceIsJimboTrace.lean`: one operator gives the trace for every strand number |
