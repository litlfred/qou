import { conjecture } from "../../schema/builders";

/**
 * Each QOU mass-formula coefficient is a shadow price (LP dual
 * variable) of a Frobenius positivity constraint on a single
 * Wedderburn block, not a fitted parameter.
 *
 * Conjecture: the factorisation and the
 * identification of coefficients with duals are not derived.
 * Intended derivation loop:
 *   operator-selection-lp → shadow prices → mass coefficients
 *   (mass-categorical-descent is a conjecture and is not a dependency)
 *   wedderburn-trace-identity → normalization → trace budget
 *
 * At each Hecke level k, the mass-formula coefficient for
 * partition λ ⊢ k is c_λ = y_λ^* · m_e, where y_λ^* is the
 * optimal dual variable of the Frobenius constraint
 * ⟨Φ, π_λ⟩_F ≥ 0.  The factorisation y_λ^* = C_λ · S_λ(Z,N,A)
 * with q-integer C_λ and content-sum-driven S_λ gives every
 * QOU mass coefficient (across all six terms of
 * def:six-term-mass-expression) as an algebraic q-rational
 * — no AME-style fitted parameters.
 */
export default conjecture({
  label: "conj:mass-coefficient-shadow-price",
  tracking: ["qou-963q", "qou-3f2n"],
  renamedFrom: ["prop:mass-coefficient-shadow-price"],
  title:
    "Mass-formula coefficients as shadow prices of the Frobenius positivity constraints",
  uses: [
    "conj:wigner-coefficient-derivation",
    "prop:operator-selection-lp",
    "prop:wedderburn-weight-canonical",
  ],
  tags: [
    "mass-formula",
    "shadow-price",
    "lp-duality",
    "frobenius-positivity",
    "wedderburn",
    "derived-coefficient",
  ],
  authorNotes: [
    { kind: "status", date: "2026-12-11", body: "Lean: the earlier encoding stored the factorisation as class fields over free data, so it said nothing about the claim; it is in fsh-guts at retired-lean/empty-conjecture-lean-2026-12-11/ (owner card 2026-12-11, \"Retire Lean + beans (Recommended)\"). The conjecture stands with no Lean link until its objects exist; the missing objects are tracked by qou-963q." },
    { kind: "status", date: "2026-12-07", body: "Open conjecture; the work to prove, refute or narrow it is tracked by bean qou-3f2n." },
    { kind: "status", date: "2026-12-07", body: "Conjecture: the factorisation u*_lambda = C_lambda S_lambda, the independence of the scaling functions and the identification of each mass-formula coefficient with one dual are asserted, not derived. The usable proved part (the partition-indexed program and its dual) is the Evidence paragraph." },
    { kind: "caveat", date: "2026-11-29", body: "The lean.ref names the class MassCoefficientShadowPrice, which carries the coefficients $C_\\lambda$ as data; no declaration proves that each coefficient is the shadow price of the corresponding partition-indexed Frobenius positivity constraint." },
    { kind: "caveat", date: "2026-10-11", body: "Two inconsistent definitions of $C_\\lambda$: `rem:unified-iterative-correction` uses $C_\\lambda = m_e\\,H_q(\\lambda)$ (the $q$-hook product), while `conj:mass-coefficient-shadow-price` carries $C_\\lambda = w_\\lambda\\,h/2$ as the class field `C_eq`. At $(2,2)$ these give $6.2893$ MeV and $m_e w h/2 = 0.00887$ MeV; no stated map relates them. Neither is derived: the hook value is asserted universal and fails for six of the seven mass-formula coefficients, and the factorisation $u^*_\\lambda = C_\\lambda S_\\lambda(Z,N,A)$ is a class field the stated LP cannot produce, since its dual constraints carry no $(Z,N)$." },
    { kind: "refined-framing", date: "2026-09-05", body: "The program in the statement is the per-partition one ($p(n)$ Frobenius constraints), not `prop:operator-selection-lp`, which indexes its constraints by NF basis element ($n!$ of them; six against three at $n=3$). The NF-indexed program's net-constraint dual is identically zero, so any $a_K$ recovered by dividing by it is undefined; the per-partition duals are a separate question that the committed $H_3$ solve does not contradict. The six-term formula runs on the closed-form chirality/writhe route, not on the LP; the shadow-price reading is a parallel interpretation. `hecke_core_legacy.lp_shadow_price` solves no program: it is the closed form $w_\\lambda/d_\\lambda - 1/[k]_q!$, whose subtrahend is $\\min_\\lambda(w_\\lambda/d_\\lambda)$ and is not a dual variable." },
    { kind: "caveat", date: "2026-08-22", body: "**The Frobenius shadow prices are fine at $H_3$; the *net-constraint* one is identically zero, and that is what the $a_K$ extraction divides by.** (i) The partition-indexed LP (`a-K-via-lp-dual-full.witness.json`, proton) gives $y^*_{[3]} = y^*_{[2,1]} = 1.0$, $y^*_{[1,1,1]} = 0$, so $c_\\lambda = y^*_\\lambda m_e$ is **not** contradicted and the factorisation $u^*_\\lambda = C_\\lambda S_\\lambda$ is satisfiable with $S_\\lambda$ a unit on both nonzero blocks. (ii) The net-constraint dual $y_0^*$ is **exactly zero**, forced in $\\mathbb{Q}(q)$ by the trace-form radical (Lean: `y_0_eq_zero_of_radical`) and confirmed by both committed f64 solves, so the dual objective $n_{\\mathrm{target}} \\cdot y_0^*$ vanishes for every target, and every extraction routing $a_K$ through it ($a_K^{\\mathrm{dual\\_ratio}}$, $a_K^{\\chi\\text{-active}}$) is undefined. Both scripts return `null` and record why. **The open question is whether $a_K$ is recoverable from this LP at all**, not whether the coefficients vanish. Separately, `aK_via_lp_dual_full.py` reports that under convention D the $\\ell(\\lambda) \\ge 3$ blocks vanish identically, so this LP needs re-posing on the two-row quotient; that is why $[1,1,1]$ is zero above, and the re-posing is open. `validation` is `validated`: the Lean is a §3b conditional carrier whose `factor` field is a hypothesis, its three theorems are sorry-free consequences, and nothing here shows the class uninhabited." },
    { kind: "note", date: "2026-06-22", body: "The charge-type scaling function $S_\\lambda$ (left here as \"Z-dependent\") is identified — formalize-first, no fit — with the free-vs-atom **$H_{3A}$ q-Reeb phase** $|\\Delta\\theta_\\lambda|$, not a partition-only $Z(Z-1)$ count. The bare $\\sum_{\\text{charge}} C_\\lambda\\,Z(Z-1)\\,m_e$ misses the $^3$H$-^3$He split by $22.6\\times$ (the GAP-A-4 $H_3$-collapse obstruction: $p\\equiv n\\equiv{}^3$He at $H_3$); the atomic q-Reeb phase reproduces it to $\\sim118\\%$ (right order). The Coulomb channel $\\sinh(\\log q)=h/2$ is already the factor in $C_\\lambda=\\tilde w_\\lambda\\,h/2$. See `docs/audits/2026-06-22-charge-slambda-reeb-phase-crack.md`." },
  ],
});
