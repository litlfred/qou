import { conjecture } from "../../schema/builders";

export default conjecture({
  label: "conj:brane-boundary-exceptional-object",
  lean: {
    ref: "qou:QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.BraneBoundaryExceptionalObjectClass",
    validation: "leanok",
  },
  title: "Exceptional object and monodromy fixed points on the defining boundary",
  tags: ["brane-boundary", "blow-up", "exceptional-divisor", "monodromy"],
  uses: ["prop:brane-boundary", "def:brane-boundary", "def:descent-involution", "def:quantum-characteristic-classes"],
  authorNotes: [
    { kind: "status", date: "2026-12-31", body: "Lean v4.35.0 Stage-T2 formalization (`QOU.Foundations.CitedRatioCourantAndVol12ConjecturesFormalizationBridge.BraneBoundaryExceptionalObjectClass`, `0` global instances, `fake_retirements = 0`) with proved consequence `blowup_euler_strict_increase`." },
    { kind: "note", date: "2026-12-07", body: "Tracked by bean qou-ubpl." },
    { kind: "status", date: "2026-12-07", body: "Not derived: in general $\\ker r_n$ contains all of $\\Omega^1_{A_{n-1}}$, whose rank is the dimension of the gauge group, so simplicity can hold at most for suitably small $S$; the restriction of the descent projection to $\\partial A_n$ and the identification with monodromy fixed points are not constructed." },
  ],
});
