import { proof } from "../../schema/builders";

export default proof({
  label: "prf:demazure-fiber-markov-trace",
  title: "Proof of the Demazure-fiber Markov-trace functional properties",
  uses: ["prop:demazure-fiber-markov-trace", "meqou-foundations:prop:macdonald-hook-content-telescope"],
  cites: ["macdonald1995"],
  authorNotes: [
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): original wording: \"*What the Lean assumes.* The Lean theorem `demazure_trace_at_w0_eq_y_of_ssyt_sum` uses no class: it takes the Demazure character $D$ (at the principal specialisation), a word $w_0$ for the longest element and the coefficient $y_\\lambda$ as explicit arguments, and its one hypothesis on $D$ is the cited tableau expansion `hD`: $D_{w_0}(\\lambda) = \\sum_{T \\in S} q^{e(T)}$ for a finite set $S$ containing every semistandard tableau of shape $\\mu$ with entries below $n$, where $\\mu$ is the shape of $\\lambda$ (Mathlib's tableaux are $0$-indexed, so entry $k$ stands for $k+1$). In the cited expansion $e(T)$ is the sum of the entries; the Lean allows any exponents, which is more general. The non-emptiness of $S$ in Step 1 is not assumed: the Lean proves it from $\\ell(\\lambda) \\le n$, stated as \"the first column of $\\mu$ has length at most $n$\", with the same tableau as Step 1.\"" },
    { kind: "note", date: "2026-12-14", body: "Relocated from prose (jargon/one-voice drain, group A, #14394): formal status of the cited input: \"Two classical facts are cited, with Lean statements pending. First, the\"" },
  ],
});
