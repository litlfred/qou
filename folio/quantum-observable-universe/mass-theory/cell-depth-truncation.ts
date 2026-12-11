import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:cell-depth-truncation",
  title:
    "Cell-depth truncation of a trace: the depth-$k$ parts vanish above $k_\\star(x)$, any weighted sum stabilises there, and the truncated $\\Phi_q$ product never stabilises",
  lean: {
    ref: "qou:QOU.MassCore.CellDepthTruncation.tower_stable",
  },
  uses: ["prop:cellular-depth-filtration"],
  cites: ["kazhdan-lusztig1979"],
  tags: ["phi-q", "truncation", "gb-depth", "a-function", "trace", "kazhdan-lusztig"],
  authorNotes: [
    { kind: "caveat", date: "2026-12-11", body: "Lean coverage: items 1–3 in the paper's form are trace_strata (strata identified with τ(E_k x) by stratum_eq_trace, k_⋆ read off the characters), for any R-linear trace τ = Σ y_μ χ_μ with χ_μ(e_λ z) = δ_λμ χ_λ(z) and Σ e_λ = 1 (trace_strata_of_characters, via the factorisation τ(e_λ x) = y_λ χ_λ(x) of trace_factor); item 4 is kstar_eq_choose_of_isUnit (k_⋆ = C(n,2) on every unit, with a(λ) = Σ C(λ_i,2) ≤ C(n,2) proved by aDepth_le); item 5 is phiTrunc_succ_ne / no_stable_phi_tower. Cited, not formalised: the construction of H_n(K,q) itself (that it is split semisimple, so its traces are combinations of characters, and that T_w and braid images are units), and that Σ C(λ_i,2) is Lusztig's a-function of the Kazhdan–Lusztig cell of shape λ." },
    { kind: "note", date: "2026-11-24", body: "Relocated from block prose (paper-commentary-audit drain): item 4 invokes Kazhdan–Lusztig cell facts cited in the proof that are not formalised in the Lean sibling." },
    { kind: "note", date: "2026-11-20", body: "Relocated from the block prose by the reading-order drain (qou-d4kh, owner ruling: every chapter strict): Item 5 shows that the identification of the level-$K'$ partial sum with $\\sum_i\\Phi_q^{[\\le K']}(z_i)$ in [Brane-tower truncation depth = NF support depth (centre stratification)](#conj:phi-q-categorical-truncation) cannot hold together with items 1–2." },
    {
      kind: "status",
      date: "2026-11-16",
      body: "Proved core of conj:phi-q-categorical-truncation (issue #8094), with GB-depth fixed as Lusztig's a-function (owner ruling 2026-11-16). Items 1-3 hold for any depth function; item 4 shows the truncation removes nothing on T_w and braid images; item 5 shows the per-level Phi_q identity of the conjecture cannot hold together with stabilisation. No production number moves: production evaluates the full Phi_q product and reads no k_star. Sibling .lean sorry-free, lean-direct exit 0.",
    },
  ],
});
