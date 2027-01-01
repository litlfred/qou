# Stage B: the two masses, and which functionals meet the four requirements (2026-12-31)

**Assignment.** Swarm manager #2 assigned this as stage B of the owner's message "work the uniified mass formula confjuecture" (2026-12-31 ~22:05Z). Stage A, a separate session, proves or refutes `conj:knot-mass-formula-unified`. Stage B asks what should replace it:

1. How the closed braid trace (M1) and the colour–fidelity tower (M2) are related.
2. Which functionals satisfy the four requirements of `rem:mtower-derivation-gap`.

**Ground rules.** Formalise first and use exact arithmetic. No functional is chosen because its value is closer to a mass. Every free choice goes to the owner on a card. Nothing in the paper changes in this PR.

## 0. The two objects

- **M1** is the mass of `def:mass-identity` and `thm:mass-is-closed-trace`: the closed braid trace, valued in the ground ring. The block says that no norm, absolute value or logarithm is applied.
- **M2** is `def:mass-tower-colour-fidelity`: 𝓜(W) = Σ_k w_k (f(x_k(W)) − f(1)), with f(x) = −Li₂^q(−x), x_k = 1/R̂_k and w_k = [k+1]_q/[2]_q^k. Its vacuum value is 0 and it is ≤ 0. It is invariant on braid classes but is not a Markov invariant, and it is provisionally adopted.

The four requirements of `rem:mtower-derivation-gap` are:
- (i) framed Markov and conjugation invariance;
- (ii) extensivity on the prime (connected-sum) decomposition;
- (iii) vacuum-loop subtraction;
- (iv) a derived slot functional f.

## Literature and corpus (read first)

**On main:**
- `rem:mtower-assumed-principles`, item 2, says the whole-word tower is not additive under # because R̂_k is multiplicative and f is not a logarithm of its argument. Extensivity is imposed piece by piece (item 3), and cluster decomposition is that same rule applied to split components (item 4).
- `docs/audits/2026-12-04-mass-tower-unknowns-ledger.md` §2 says the same, with f(xy) ≠ f(x) + f(y) − f(1). Its section "N17: the logarithm in the slot functional is forced" (from `QOU/MassTheory/SlotLogUniqueness.lean`) shows a slot cost additive over independent slot sites is a multiple of log(1 + t). That is additivity over the sites of one slot, not over pieces of a link.
- `docs/audits/2026-12-01-mtower-f17-relaxable-principles.md`, row 3, already lists "replace f by the extensive coordinate u = −ln x" as a relaxation, and records that the resulting binding is pair-additive (⁴He/²H ≈ 6). Row 11 records that f(R̂) is quadratic in ln R̂ and so superextensive.

**External:**
- Multiplicativity under connected sum of link invariants normalised to 1 on the unknot: Jones 1987, Ann. Math. 126.
- The Cauchy equation on a multiplicative semigroup: Aczél 1966, *Lectures on Functional Equations*, ch. 2.

**What is new here** is the boundedness obstruction in §1, which holds for every bounded slot functional and not only for −Li₂^q, together with the classification in §2 stated as an existence and uniqueness question.

## 1. Proved: a bounded slot functional is never extensive (Lean, no `sorry`)

Lean file: `QOU/MassTheory/ExtensiveSlotFunctional.lean`, over ℝ.

Let a chart y be multiplicative under # with y(unknot) = 1, and let S be the set of its values. Then S contains 1 and is closed under products, because L # L # ⋯ # L realises them. Requiring the slot form to be extensive on every connected sum means, colour by colour:

  f(xy) = f(x) + f(y) − f(1) for all x, y ∈ S.

| Lean name | statement |
|---|---|
| `pow_sub_eq_of_mul` | f(yⁿ) − f(1) = n·(f(y) − f(1)) on S |
| `eq_of_bounded_of_pow` | if f(yⁿ) − f(1) is bounded in n, then f(y) = f(1) |
| `const_of_bounded_of_extensive` | if f is bounded on S and extensive on S, then f is constant on S |
| `log_extensive` | log is extensive on the positive reals (and unbounded there) |

Checked with lean-direct: Lean 4.35.0, `LEAN_NUM_THREADS=1`, `-DautoImplicit=false -s 65536`, against the restored mathlib-v4-35-0 cache. Exit 0. `#print axioms` gives propext, Classical.choice and Quot.sound only.

**Consequences.**
- (a) The slot functional of M2 is bounded on (0, 1]: 0 ≤ f ≤ f(1). It is strictly increasing. So for any multiplicative chart with a non-vacuum value, the whole-word slot form is not extensive. M2's extensivity therefore cannot come from its formula; it can only be imposed by piece-locality, as `rem:mtower-assumed-principles` item 3 does. This sharpens the corpus statement "f is not a logarithm": no bounded f could be extensive.
- (b) **Requirement (ii) is incompatible with any global bound.** If F is extensive and F(L) ≠ 0, then F(L^{#n}) = n·F(L), which is unbounded. `def:mass-tower-colour-fidelity` uses two rules for a composite link, and they cannot both hold:
  - On a composite link it multiplies the charts of the prime pieces, R̂_k(L₁ # L₂) := R̂_k(L₁)·R̂_k(L₂), "keeps x_k ≤ 1 on every piece", and states −f(1)[2]_q² ≤ 𝓜 ≤ 0. Under this reading 𝓜(L₁ # L₂) = Σ_k w_k(f(x₁x₂) − f(1)), and §1 shows that this differs from 𝓜(L₁) + 𝓜(L₂) whenever a piece has a non-vacuum chart value.
  - Its cluster-decomposition paragraph and `rem:mtower-assumed-principles` item 3 say that a connected sum carries no binding, which needs 𝓜(L₁ # L₂) = 𝓜(L₁) + 𝓜(L₂). Under this reading the bound holds only for each prime piece.

  So the block needs one reading, stated once. The production pieces are prime, so no number changes either way. The wording is the owner's call and is not changed here.

## 2. Existence and uniqueness under (i)–(iv)

**Claim (Aczél, not formalised here).** Take a slot form Σ_k w_k (f(y_k) − f(1)) with:
- (i) each chart y_k a positive Markov and conjugation invariant;
- (ii) the form extensive on every connected sum;
- (iii) vacuum value 0;
- (iv) f continuous on the positive reals.

Suppose also that the values of the charts fill an interval, colour by colour. Then f − f(1) = λ·log. So the functionals that satisfy all four are exactly

  F(L) = Σ_k λ_k log y_k(L), where each y_k is a multiplicative, positive Markov invariant with y_k(unknot) = 1.

If the weights w_k are kept as derived (the Markov state of P_k), the λ_k reduce to one overall λ.

**Free parameters (to the owner on a card; none is picked here):**
1. The charts y_k. The obvious candidates are the moduli of the normalised coloured traces, |Ĵ_k(L)| or |Ĵ_k(L)|². At k = 1 this is M1 itself, normalised to 1 on the unknot, which `prop:braid-trace-never-zero` keeps away from 0. Any other multiplicative invariant would also qualify, so this choice is open.
2. The scale and sign of λ (one real number; its sign is a single bit).
3. The power (modulus or square), which is absorbed into λ.

Requirement (iv) then reduces to the logarithm. This agrees with the slot-level result on main (`SlotLogUniqueness`, every morphism Ĝ_m → Ĝ_a is a multiple of log), now applied to the whole chart rather than to one slot site.

**What fails for the log-of-coloured-traces class:**
- |Ĵ_k| can exceed 1, so the sign condition M ≤ 0 and the bound of M2 are lost. By §1(b) that loss is forced by (ii) for any extensive functional.
- The x_k of M2 cannot be used as charts, because they are not Markov invariants. The corpus gives the example: σ₀² and σ₀σ₁σ₀ close to the same Hopf link but have different R̂₁.
- Two things are not checked here:
  - convergence of Σ_k w_k log|Ĵ_k(q)| at real q (w_k decays geometrically, but the growth of log|Ĵ_k| in k at a given q is not established here);
  - non-vanishing of Ĵ_k for k ≥ 2 at real q (`prop:braid-trace-never-zero` covers the braid trace).
- As a diagnostic only, not used to rank: f17 row 3 records that the log chart gives pair-additive binding, ⁴He/²H ≈ 6.

## 2b. The Koszul-determinant lead (owner: "could be log, or probably Koszul determininat or so from complex?")

**Sources.**
- Huynh and Lê, arXiv math/0503296, Theorem 1: for a braid β whose closure is a knot, the coloured Jones polynomial in every colour N is one evaluation E_N of 1/det_q(I − qρ′(β)), where ρ′ is the deformed reduced Burau matrix. The ordinary determinant gives the Alexander polynomial. The proof rests on the quantum MacMahon master theorem (Garoufalidis–Lê–Zeilberger), which is Koszul duality between symmetric and exterior powers: Σ_k (−1)^k tr Λ^k · Σ_n tr S^n = 1.
- This paper is not in `folio/references/` or `library/` as far as I found. The corpus already uses the MacMahon/zeta form for Jones-type invariants in `docs/audits/2026-08-31-noncommutative-cumulant-structure-exists-colored-jones.md` (log ζ = −log det is a connected-cycle expansion).
- Already in the paper: the slot functional F(x) = h ln det(1 + xJ/q) (`rem:mtower-ladder-log-det`) and the trace-log on M(−ρ).

**Answers.**
1. *Is −log of that determinant an additive functional of the kind §2 asks for?* At q = 1, yes, and it is a member of the §2 class, not a new one. The ordinary determinant gives the Alexander polynomial, which is multiplicative under connected sum (the Seifert matrices form a block sum). So −log|Δ_K| is extensive, with vacuum value 0 and Markov invariance, and it is the §2 form with chart y = |Δ| and a single λ. For q ≠ 1, the coloured Jones polynomial E_N(1/det_q) is multiplicative under connected sum after normalisation, so log|J_N| is again in the §2 class. But E_N is a linear evaluation on a q-Weyl algebra, not a ring homomorphism, so log det_q itself is not defined before E_N is applied. The additive object is log of the evaluated invariant, not an operator log.
2. *Does Koszul exactness force additivity?* No, not by itself. Exactness, through the MacMahon identity, makes the determinant multiplicative on direct sums: it is the K₁ determinant of a short exact sequence. That is multiplicativity. Additivity appears only after taking a logarithm, which §1 and §2 already force once extensivity is required. So Koszul duality explains why the chart is multiplicative and why −log det is a power-sum (trace-log) series, −log det(I − X) = Σ_n tr Xⁿ/n. It does not single out one chart, so it fixes none of the free choices in §2.
3. *Obstacles, confirmed.* The theorem covers knots, not links, so it does not reach the multi-component nuclear words. The x_k of `def:mass-tower-colour-fidelity` are fidelity ratios built from multiplicity traces, not Burau entries, so M2 is not of this form. Like every extensive functional (§1(b)), the log-determinant is unbounded.
4. *What it adds.* It is a concrete, literature-backed chart for card B: the Alexander or coloured-Jones log-determinant. It also gives the trace-log reading (Σ tr Xⁿ/n) that links the additive side to the multiplicative closed trace, the "log" the owner suggested. Whether a colour sum Σ_k w_k log|J_k| converges, and which chart to choose, stay free choices for the owner.

## 3. How M1 and M2 are related

- **M2 is not a function of the coloured closed traces alone.** The normalised coloured trace ω̂_k(W) = Σ_J [J+1]_q t_J / [k+1]_q^n enters x_k squared, but x_k also needs Σ_J [J+1]_q t_J²/d_J. The individual multiplicity-space traces t_J are invariants of the braid's conjugacy class. They are not determined by the Markov trace, which is only their [J+1]-weighted sum. So M2 depends on M1 (at k = 1), on the coloured traces, and on finer data from the channels.
- **No homomorphism forces f at the level of the word.** The logarithm is forced only within one slot (N17 / `SlotLogUniqueness`). At the level of the word, §1 shows a bounded f cannot be a homomorphism. M2's extensivity is piece-locality (N18), an adopted principle.
- **"Multiplicative with unit 1" against "additive with unit 0"** does suggest a logarithm, and §2 makes this precise: the extensive functionals built from Markov-invariant charts are λ Σ λ_k log y_k, and their k = 1 term is λ log|M1|.
- **Under the owner's rulings of 27 and 28 December** (the mass is the braid trace, with no geometric factor), M2 is not the mass. It is a functional of braid classes, closer to a binding or cost functional. log|M1| is not the mass either, because `def:mass-identity` states that no norm, absolute value or logarithm is applied. Both are derived functionals of the mass, not the mass.

## 4. Items for the owner (cards; none adopted)

1. Whether to name M2 a binding/cost functional instead of a mass tower, to agree with the 27–28 December rulings.
2. Whether to pursue the class from §2 (log of coloured Markov traces) as the derived extensive functional. Its free choices are the charts y_k and the scale and sign λ. It gives up the bound and the sign of M2, and §1(b) shows that any extensive functional must give them up.
3. Which composite rule `def:mass-tower-colour-fidelity` states (§1(b)): multiply the charts, which keeps the bound but gives up additivity under #; or add the masses, which keeps additivity but confines the bound to prime pieces. No production number moves.

Default if the owner says nothing: nothing in the paper changes, and this audit and the Lean lemma stand as a record.
