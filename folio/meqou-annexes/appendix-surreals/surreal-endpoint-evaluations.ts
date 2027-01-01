import { definition } from "../../schema/builders";

export default definition({
  label: "def:surreal-endpoint-evaluations",
  title:
    "Heat-death and Big Bang evaluations as standard parts at the named surreals $1 + \\varepsilon$ and $\\omega$",
  lean: { ref: "qou:QOU.AppendixSurreals.standardPart", validation: "not_checked" },
  tags: [
    "surreal-numbers",
    "standard-part",
    "named-infinity",
    "big-bang",
    "heat-death",
  ],
  uses: [
    "meqou-foundations:def:surreal-standard-part-functor",
    "meqou-foundations:def:surreal-named-blowup-calculus",
  ],
  cites: ["conway1976"],
  authorNotes: [
    { kind: "note", date: "2027-01-01", body: "Split out of the former `conj:bigbang-heatdeath` (now the reading `rem:bigbang-heatdeath`) under the owner's one rule of 2027-01-01 (card tap \"Apply all, one PR per group\", decision cmsg_01CLiYvjTLE97k3bqmy2GDQMTYxy6EDPi1j9JpaMqRgHPy). The Lean ref is the standard-part map the two evaluations compose with; `QOU.AppendixSurreals.rational_bigBang_heatDeath_endpoints` evaluates $c_q$ and $\\hbar_q$ at both points. No Lean `def` of the two composites exists yet." },
  ],
});
