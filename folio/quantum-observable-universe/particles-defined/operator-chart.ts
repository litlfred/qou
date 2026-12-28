import { definition } from "../../schema/builders";

export default definition({
  label: "def:operator-chart",
  title: "Operator on a chart",
  tags: ["braided-category", "braid-group", "chart", "definition"],
  defines: ["operator-chart"],
  uses: ["def:copies-operator"],
  lean: { ref: "qou:QOU.StandardModel.OperatorChart.Chart.operator", validation: "leanok" },
  authorNotes: [
    {
      kind: "status",
      date: "2026-12-28",
      body:
        "Owner 2026-12-28 18:27:56Z: *\"postpone to later the \"photon operator on a chart\", I guess we need things like are \"(families of) operator X on a chart\" or set of defintions. maybe consoludat somewhere? options?\"* Card tap 18:31:58Z, option *\"One section after the definitions\"*. Lean `QOU.StandardModel.OperatorChart` (`Chart`, `Chart.operator`, `wordChart_operator`, `photonChart_app`).",
    },
  ],
});
