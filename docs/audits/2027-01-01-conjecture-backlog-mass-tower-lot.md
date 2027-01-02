# Conjecture backlog: the mass-tower lot of eleven (2027-01-01)

**Owner, verbatim:** "then drain math conjecture backlog". This is milestone b9cj / epic qou-cj90, lot assigned by swarm manager #2.

Each conjecture gets one verdict:

| code | meaning |
|---|---|
| P | provable now |
| R | false, or not well posed as stated |
| D | already proved or published |
| S | mixes mathematics with a physical reading |
| B | blocked |
| X | an external conjecture |

No content block changes in this PR. Each proposed change to a block is given as exact before/after text for an owner card.

## Triage table

| label | verdict | reason | next step |
|---|---|---|---|
| `conj:per-braid-mass-tower` | **R** | §1 | card: retire |
| `conj:archimedean-remainder-exponential-decay` | **R** (not well posed) | §2 | card: retire or restate |
| `conj:borromean-bloch-group-element` | **R** (not well posed) | §3 | card: split into an exact coefficient and a definition |
| `conj:bring-figure-eight-depth-2-witness` | D + S | the identity is classical (Milnor; Thurston); "embedded in Bring" is an identification | prove the Cl₂ identity; card |
| `conj:bring-trilog-depth-3-witness` | D + B | Li₃(e^{iθ}) = Cl₃(θ) + i S₃(θ) is definitional; the class in 𝒫₃/𝒫₂ is open | as above |
| `conj:canonical-closure-torus-chain` | B (narrowed) | needs the bridge numbers of L9n10, L11a252, L9a21, L11n202 to be 3 | exact 2-bridge test |
| `conj:seifert-gram-jacobian` | S | the determinant ratio is proved; the Gram-Jacobian reading is an identification | card: split |
| `conj:hbar-derivative-reading` | S | the 4₁ Kashaev asymptotic is proved (Andersen–Hansen); the muon reading is an identification | card: split |
| `conj:hecke-monodromy-step-two` | S | Hecke monodromy of a flat connection is a theorem for KZ (Drinfeld–Kohno); "the aether connection is one" is an identification | card: split |
| `conj:gb-depth-period-correspondence` | B | τ_arch at real q₀ gives values not known to be periods; needs a q → 1 definition | missing definition |
| `conj:stokes-dt-bps-bridge` | X | external programme (Garoufalidis–Gu–Mariño; Kontsevich–Soibelman) | stays external |

## 1. `conj:per-braid-mass-tower`: R

**Statement.** 𝔪(W) = |tr_M(W)| − Σ_n (Σ_{ξ ∈ 𝒮₁^{(n)}} Li₂^q(−|tr ξ|) + z² Σ_{pairs} Li₂^q(−|tr ξξ′|)).

**Why it fails.**
- By `def:mass-identity` the mass is the closed trace, so this formula can only hold if the tower sum vanishes.
- On main, `NegLi2qPositive.neg_Li2q_neg_pos` gives −Li₂^q(−x) > 0 for 0 < x < max(q, q⁻¹). So one singlet with a trace in that range already makes the tower sum positive.
- **Lean, new, no `sorry`:** `QOU/MassTheory/PerBraidMassTowerNotMass.lean`, over any ordered commutative ring.
  - `tower_pos`: if every term of the tower is ≥ 0 and one level-1 term is > 0, the tower sum is > 0.
  - `not_mass_of_pos_entry`: then |tr W| − tower ≠ |tr W|.
  - Checked with lean-direct: Lean 4.35.0, `-DautoImplicit=false -s 65536`. Axioms: propext, Classical.choice, Quot.sound.
- The argument is the same as Stage A's refutation of the unified formula (`unifiedRHS_eq_iff_tower_eq`, #22267).

**Defects in the block itself.**
- Its Lean is a self-assuming projection: `mass_factorisation` is a class field equal to the conclusion.
- The `.md` subtracts the tower; the Lean adds it.
- `mark_z` is convention C, 1/(q^{1/2} + q^{−1/2}), which was excised on 2026-08-09.

**Strongest true statement.** 𝔪(W) = |tr W| − tower holds exactly when the tower vanishes, and the tower is positive as soon as one singlet trace lies in (0, max(q, q⁻¹)).

**Proposed card.** Retire to fsh-guts, as was done for `conj:knot-mass-formula-unified` ("A Recycle Bin"). The reason: it contradicts `def:mass-identity` by the lemma above.

## 2. `conj:archimedean-remainder-exponential-decay`: R, not well posed

- The statement bounds R_N = 𝔔_β^{(N)} − 𝔔_β^{exact}. Neither object has a definition on main: the Q_β c_k ladder that defined the truncation was retired (#20378, #20411, #20431).
- The Lean class `ArchimedeanRemainderExponentialDecay (remainder : ℕ → ℝ)` takes the remainder as an arbitrary parameter. As a statement about an arbitrary sequence it is false (take remainder ≡ 1), so it carries content only once a specific sequence is named, and the block names none.
- The "geometric ceiling" ħ_q^{2(N+1)}/(1 − ħ_q²) is asserted, not derived.
- **Strongest true statement:** only the arithmetic identity ħ_q^{2(N+1)}/(1 − ħ_q²) = C e^{−cN} with c = −2 ln ħ_q and C = ħ_q²/(1 − ħ_q²), which is trivial.
- **Blast radius:** `categorical-chain-convergence-mechanisms` is conditional on this block, and `transfer-beta-decay-q-beta-spectral-intro` cites it.
- **Proposed card:** retire it, with the consumer re-scoped; or restate it against a named sequence once one exists. The default is to leave it as it is.

## 3. `conj:borromean-bloch-group-element`: R, not well posed

- **What it asserts:** r₂^{(2)}[ℬ₃] = r₂[ℬ₃]·(h⁴ coefficient of tr_M(ℬ₃, q)) = 8G·(−3/4) = −6G.
- **r₂^{(2)} is not defined.** The block calls it "the order-h² correction" of an expansion of log Φ_q into "higher-Bloch regulators R_k". It fixes neither the expansion variable (h, q − 1 or log q), nor which part of R_k is meant, nor the sum over the shapes of the triangulation.
- Under the standard expansion, log(z; q)_∞ = Σ_n B_n ħ^{n−1}/n! · Li_{2−n}(z) with q = e^ħ, the order-ħ² term involves Li₀(z) = z/(1 − z), which is algebraic at the octahedral shape z = i. Equality with −6G would then make Catalan's constant algebraic. Its irrationality is itself open, so this is a strong reason to doubt the claim, not a refutation.
- **The coefficient −3/4 depends on the normalisation.** This part is exact. With the Jones polynomial of the Borromean rings, V(t) = −t³ + 3t² − 2t + 4 − 2t⁻¹ + 3t⁻² − t⁻³ (V(1) = 4), t = q² and h = q − q⁻¹, one has t + t⁻¹ = h² + 2 and V = −u³ + 3u² + u − 2 with u = t + t⁻¹, so
  V(q²)/4 = 1 + h²/4 − (3/4)h⁴ − h⁶/4   (sympy, exact).
  So in this normalisation h⁴ = −3/4 exactly, but h² = 1/4 ≠ 0. The corpus's own 50-digit witness (`borromean-markov-trace-h-expansion-50dps`, chart `wenzl_jm`) reports a₂ ≈ 1.2·10⁻⁸ and a₄ ≈ −0.7500009817. That is a fitted value that differs from −3/4 by about 10⁻⁶, far above its working precision, so in that chart −3/4 is not established.
- **Strongest true statements:**
  - Vol(ℬ₃) = 8G (Thurston).
  - The h⁴ coefficient of V(q²)/4 is exactly −3/4, with h² coefficient 1/4.
- **Proposed card:** replace the conjecture by
  - (a) a proposition stating the exact expansion of V(q²)/4 in h, with a sympy or Lean proof; and
  - (b) a remark that the regulator reading is undefined until r₂^{(2)} is defined.

  The default is to leave it as it is.

## 4. The D, S, B and X items

### `bring-figure-eight-depth-2-witness`
- As q → 1, Li₂^q → Li₂, and Im Li₂(e^{iθ}) = Cl₂(θ).
- Cl₂(2π/3) = (2/3)Cl₂(π/3), so Vol(4₁) = 6Λ(π/3) = 3Cl₂(2π/3) = 2Cl₂(π/3).
- This is classical (Milnor 1982; Thurston 1978). The Bring embedding is an identification. The Lean is a stub; the Cl₂ identity is the provable part.

### `bring-trilog-depth-3-witness`
- Li₃(e^{iθ}) = Cl₃(θ) + i S₃(θ), where S₃ is the polynomial Clausen-type function. This holds by definition.
- Open: that Cl₃(2π/5) gives a non-zero class in 𝒫₃/𝒫₂, and the meaning of τ_arch at a root of unity.

### `canonical-closure-torus-chain`
- Schubert's additivity of bridge number, b(K₁ # K₂) = b₁ + b₂ − 1, extended to links (Doll; Schultens), and Milnor's inf ∫κ = 2π·b give the statement, if each of the four nucleon links has b = 3.
- The missing step is that none of the four is 2-bridge. Tracking: qou-72du.
- **Progress (exact, sympy).** The closures are 3-braids, so b ≤ 3. Each nucleon word is given in the block, with its averaged letters resolved to one sign. The reduced Burau matrix at t = −1 gives H₁ of the double branched cover as coker(B − I). Results:

  | link | branch | det | H₁ | 2-bridge test |
  |---|---|---|---|---|
  | L9a21 | σ⁻¹ | 50 | ℤ/50 (cyclic) | inconclusive |
  | L11a252 | σ | 124 | ℤ/124 (cyclic) | inconclusive |
  | L9n10 | σ | 28 | ℤ/28 | not 2-bridge |
  | L11n202 | σ⁻¹ | 24 | ℤ/24 | not 2-bridge |

  - The determinants of L9a21 and L11a252 match the block. H₁ is cyclic in all four cases, so homology does not exclude 2-bridge for any of them.
  - L9n10 and L11n202 are non-alternating (as the block states, from the link tables), and every 2-bridge link is alternating (the Conway normal form gives an alternating diagram), so b = 3 for both.
  - **L9a21 and L11a252: settled, not 2-bridge** (`docs/audits/2027-01-01-nucleon-links-bridge-number.md`; probes in `computations/probes/bridge/`). Every 2-bridge link with p = 50 (6 classes) and p = 124 (16 classes) was built as a rational tangle and compared in exact arithmetic.
    - Neutron (det 124): its Kauffman bracket, compared up to ±A^k and mirror, matches none of the 16 candidates.
    - Proton (det 50): the bracket matches exactly one candidate, S(50,19). But the linking form of the double branched cover separates them: the braid closure lies in a non-square class mod 50 (13/50), while S(50,19) lies in a square class. So the double covers are not homeomorphic, and the closure is neither S(50,19) nor a mutant of it. The form was computed by two independent routines.
    - This rests on one standard theorem: a Goeritz matrix presents the double cover with linking form ±G⁻¹ (Gordon–Litherland).
  - So all four nucleon links have b = 3. This confirms, independently and reproducibly, the block's own claim for L9a21 (its proof, Step 3, already states it), and adds L11a252. L11a252 was not needed: the block's Step 1 meridian count covers the σ branch.
  - **Correction, 2027-01-01 13:30Z: the verdict stays B, not P.** An earlier line in this audit said B → P. That was wrong: I had not read the block's proof, whose "What is missing" list is still open after this computation. The missing items are:
    - (i) that b(L) meridians generate the group of L (standard: a bridge presentation is a meridional presentation; citable, not yet cited);
    - (ii) that for LINKS the bridge number of a connected sum equals the sum minus one (Schubert 1954 proves it for knots). The upper bound is elementary; the equality for links is what Step 3, protons on the σ⁻¹ branch, needs, and I have not located a reference for links;
    - (iii) that the polygonal closure is isotopic to a smooth link (routine);
    - (iv) that the braid closures are the table links L9n10, L11a252, L9a21, L11n202. The bridge numbers above are computed from the braids, so item (iv) only matters for the names.
  - Missing step, narrowed: item (ii), bridge additivity for links, or another proof of b ≥ 2A+1 on the σ⁻¹ branch with protons.
  - Caveat: the table names (L9a21 …) were not checked against LinkInfo (no network). The verdict is about the braid closures given in the block.

### `seifert-gram-jacobian`, `hbar-derivative-reading`, `hecke-monodromy-step-two`
Each is a proved mathematical part plus an identification:
- the determinant ratio;
- the Andersen–Hansen asymptotic for 4₁;
- Drinfeld–Kohno for KZ.

The card would split each into a proposition or citation plus an identification remark.

### `gb-depth-period-correspondence`
Blocked: τ_arch on grouplikes must be defined as a q → 1 standard part before "⊆ 𝒫_n" has a meaning.

### `stokes-dt-bps-bridge`
External (Garoufalidis–Gu–Mariño; Kontsevich–Soibelman); not worked on.

## Rules kept

- No fitted or selected quantity was added.
- No float64 was used: sympy exact, plus Lean.
- The beans on open conjectures stay open.
- No change of kind, wording or retirement is applied here.
