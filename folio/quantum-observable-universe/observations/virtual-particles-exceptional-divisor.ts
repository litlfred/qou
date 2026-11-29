import { remark } from "../../schema/builders";

export default remark({
  authorNotes: [
    {
      kind: "caveat",
      date: "2026-11-29",
      body: "Scope (owner ruling 2026-11-29, option \"A + B\"): the off-shell picture and the $\\Delta E\\cdot\\Delta t \\gtrsim \\hbar$ lifetime in this remark are an analogy with the standard account, not the framework's reading. In QOU an unseen intermediate is a virtual subword (`def:virtual-subword`): it changes no observable and carries no propagator. See `def:tau-decay-q-value` and `rem:braid-closure-physical-reading`.",
    },
  ],
  label: "rem:virtual-particles-exceptional-divisor",
  title: "Virtual particles as excitations of the exceptional divisor",
  interprets: "def:recursive-brane-tower",
  uses: [
    "def:recursive-brane-tower",
    "prop:vertex-is-exceptional-divisor",
    "rem:heisenberg-commutator",
  ],
  tags: [
    "virtual-particles", "exceptional-divisor", "brane-tower",
    "propagator", "off-shell", "interpretation",
  ],
});
