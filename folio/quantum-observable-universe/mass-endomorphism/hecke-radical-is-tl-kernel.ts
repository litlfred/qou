import { theorem } from "../../schema/builders";

export default theorem({
  label: "thm:hecke-radical-is-tl-kernel",
  title:
    "The trace radical of the Hecke algebra is the Temperley--Lieb kernel, up to the " +
    "involution $\\sigma_i \\mapsto -\\sigma_i^{-1}$",
  tags: ["temperley-lieb", "radical", "two-row-markov-trace", "trace-convention", "hecke"],
  lean: {
    ref: "qou:QOU.MassTheory.Backing.HeckeRadicalIsTlKernel.hecke_radical_is_tl_kernel",
    validation: "not_checked",
  },
  uses: ["prop:convention-d-kills-antisymmetriser"],
  proofs: ["prf:hecke-radical-is-tl-kernel"],
  cites: ["temperley-lieb1971", "jones1987", "jimbo1986"],
});
