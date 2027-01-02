import { remark } from "../../schema/builders";

export default remark({
  interprets: "def:quaternionic-spectral-resolvents",
  label: "rem:spectral-dynamics",
  title: "Spectral dynamics and the $\\mathrm{Sp}(1)$ action",
  uses: [
    "def:quaternionic-spectral-resolvents",
    "meqou-foundations:def:quantum-planck-constant",
    "meqou-foundations:ex:q-reeb-flow",
    "meqou-foundations:rem:q-harmonic-physical",
  ],  simulator: { ref: "sim:quantum-brings-surface" },
  rendered: [
    { mime: "image/svg+xml", url: "rendered/spectral-dynamics-0.svg", blockIndex: 0, hash: "d26fb204fa2e" },
  ],

});
