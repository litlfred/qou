# C9-Λ round 6: which release rule is forced? (preregistration)

Date 2026-12-03. Thread "Find a forcing principle for C9-Λ", owner choice
"A. Derive the release rule" (22:59Z). PR #11124, issue #10846.

## 0. The question

The nine-strand release is (Lean `release_decomposition`, sorry-free)

    release = Λ · (2 ln q + ln Z_L − ln Z_Ω),

with `Z_L`, `Z_Ω` the weights of the six-strand lepton word `V0² V1`
(`V0 = σ0σ1⁻¹`, `V1 = σ1σ2⁻¹`) in the charged sector L (2 ups) and the
neutral sector Ω (3 ups). On the ruled unit `Λ = m_e/(−ln τ_e)` the
measured Q_β needs `release/Λ = 0.565508`, i.e. `ln Z_L − ln Z_Ω = 0.35683`.
Known rules: R1 closure (0.2087 Λ, −63.1 %), R2 conserved K-charge
(1.5751 Λ, +178.5 %), R3 sector trace without K-weight (1.7838 Λ, +215.4 %).
This round asks which rule the literature forces, not which one fits.

## 1. Literature first (owner ruling 2026-12-03, "look lit first")

Held in `library/`:

1. **Wenzl 1988**, *Hecke algebras of type A_n and subfactors*, Invent. Math. 92,
   eq. (3.1) (`library/wenzl1988/sections/page-025.md`): every Markov trace on
   H_∞(q) satisfies `tr(x y) = tr(x) tr(y)` for `x ∈ H_m`, `y ∈ H_{m,n}` (the
   copy on strands m+1..n). Ocneanu's trace is multiplicative on split words.
2. **Jones 1987 / Ocneanu (HOMFLY)**: the trace is defined by `tr(x g_n) = z tr(x)`;
   with the conditional expectation `E_n : H_{n+1} → H_n` it is unique given z.
   Corpus: `arxiv-0911.4494v2` (geometry of Markov traces) restates this.
3. **Quantum trace vs Markov trace** (Jimbo; Turaev, *Quantum invariants*, Ch. I):
   on `V^{⊗n}` the Markov trace is the quantum trace `Tr(K_{2ρ} ·)` summed over
   all weight spaces. Restricting to one weight space (fixed up count) is not a
   Markov trace; it is a charge-resolved functional. The K-insertion is
   `q^{2u − n}` on the weight space with u ups (`kWeight`).

What this fixes, before any number:

- **F1 (one Markov trace).** If the lepton factor is the Markov trace of its own
  block, Wenzl (3.1) splits the nine-strand trace as core × lepton, and the
  lepton word is the same in both sectors, so `Z_L = Z_Ω`. This is R1.
- **F2 (one charge-resolved functional).** If one functional resolves charge on
  the whole nine strands (K-insertion on every sector), up and strand counts are
  conserved and the K-weights cancel (`uniform_release_eq_lepton_ratio`). This is R2.
- **Mixed rules** (core resolved, lepton not, or the reverse) are not one
  functional. R3 is mixed. No held source forces a mixed rule.

## 2. Candidates scored (all on the ruled unit)

| rule | Z_L / Z_Ω | forced by |
|---|---|---|
| R1 | 1 | F1 (Wenzl 3.1) |
| R2 | t_L / (q² t_Ω) | F2 |
| R3 | t_L / t_Ω | none (mixed) |
| R4a, R4b | square roots of R2, R3 (amplitude, not probability) | none |
| R5 | t_L / (q t_Ω) (K_ρ instead of K_{2ρ}) | none |
| R6 | sector probabilities t_u / full quantum trace | equals R3 (normaliser cancels) |
| R7, R7q | R3 divided by weight-space dimension, C(6,u) and q-binomial | none |

## 3. Predictions (written before the probe)

- P1. Only R1 and R2 are forced; R1 misses by −63.1 %, R2 by +178.5 %. No forced
  rule closes C9-Λ on the ruled unit. Scope (a).
- P2. R6 equals R3 exactly (common normaliser).
- P3. No unforced rule lands within 5 %. If one does, it is reported post hoc and
  not proposed.
- P4. The needed shift is a fraction α of the R2 shift; α is reported and not
  rounded to a simple number.

Note: the arithmetic of R2 and R3 was known from earlier rounds when this was
written, and a quick check of the R4/R5 values was run while drafting. The
content fixed here is the forcing classification (§1), not the numbers.
