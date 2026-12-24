# Flavour texture parameters: results (2026-12-13)

Preregistration: [`2026-12-13-flavour-texture-derivation-preregistration.md`](2026-12-13-flavour-texture-derivation-preregistration.md)
(commit `25fa1211c`, before any compute). Probe:
[`computations/standard_model/flavour_residual_symmetry_bring_probe.py`](../../computations/standard_model/flavour_residual_symmetry_bring_probe.py),
witness `flavour-residual-symmetry-bring.witness.json`. Exact arithmetic (sympy,
algebraic numbers), no measured value read, `selected = none`.

## Summary

| Parameter (class) | Verdict | Why |
|---|---|---|
| Generation group (`BringA4SeesawPMNSClass`, "Bring-A₄") | **named premise** | Aut(Bring) = S₅ acts on H⁰(K) as the 4-dim irrep V₄⊗sign. No 3-dim summand exists for S₅ or A₅. A 3-dim summand appears only after choosing a point stabiliser S₄ ⊂ S₅ (then H⁰(K) = sign ⊕ 3′, 3′ the octahedral rotation rep). The choice of the fifth point is the premise. |
| Tri-bimaximal pattern (same) | **named premise** | In S₄ on 3′ there are four residual-symmetry PMNS patterns (below). TBM is one of them; the choice G_e = Z₃ over Z₄ is a premise. Preregistered rule: not unique ⇒ not derived. |
| Reactor correction (t₁, t₂) | **free on this route** | Every non-degenerate pattern has θ₁₃ = 0 or the fully democratic row; θ₁₃ ≠ 0 needs a symmetry-breaking input. Matches the literature (residual S₄ gives θ₁₃ = 0). |
| CKM steps a_u, a_d, c_d, w₂₃ (`ComplexSkewCayleyJarlskogClass`) | **not reachable by residual symmetry**, scope (a) | Quark residual pairs in the same S₄ give only V = 1 (up to permutation) or large mixing (4/9, 1/3, 1/4 moduli). No small hierarchical CKM. |
| φ₁ = π/2, z₁₃ = 0 | **named premises** (already proved consequences, not derivations) | The Lean proves J is maximal at φ₁ = π/2; choosing the maximum is a selection principle. z₁₃ = 0 is the nearest-neighbour texture. |
| y_μ = 3 y_s, y_d = 3 y_e (`HeavyQuarkGeorgiJarlskogBridgeClass`) | **leading order only; the second follows from the first** | See T4. |
| y_b = y_τ, y_t = g_U, c₁₀ | **named premises** (not attacked here) | Minimal 5̄ Higgs; top-gauge unification; c₁₀ is logged across four arms ([3]², 9, [3]²−1, [3]) in `heavy_quark_unification_rg_probe.py`. |
| m_{D,i}, M_R | not attacked | M_R is the shared k = 14 threshold (ledger §3b.3). |

## T1. The group on H⁰(Σ₄, K)

The canonical map of the genus-4 Bring curve is its embedding in the hyperplane
{Σx = 0} ≅ P³, so H⁰(K) ≅ V₄ ⊗ χ for a character χ of S₅. The transposition
(12) has exactly 6 fixed points on the curve: on x₁ = x₂ = a the resultant
eliminating x₅ is 36(4a³ + 3a²y + 2ay² + y³)², the cubic has discriminant −200,
and each root gives two distinct points (gcd of degree 2). The −1 eigenspace has
no curve points. Eichler: tr((12) | H⁰(K)) = 1 − 6/2 = **−2** = χ_{V₄⊗sign}.
Cross-check: the 3-cycle acts freely, trace 1 on both candidates;
Riemann–Hurwitz 6 = 2(2·1 − 2) + 6.

Restrictions: A₅ → 4-dim irreducible (so golden-ratio mixing, which needs the
3 of A₅, is **not** available on this route); S₄ (point stabiliser) → sign ⊕ 3′;
A₄ → 1 ⊕ 3.

## T2. PMNS patterns in S₄ on 3′ (and on 3; identical)

G_e cyclic with three distinct eigenvalues (types (3,1), (4)); G_ν one of the 4
Klein subgroups with three distinct characters. Moduli |U|² up to permutation:

| G_e | pattern | name |
|---|---|---|
| Z₃ | (2/3, 1/3, 0; 1/6, 1/3, 1/2; 1/6, 1/3, 1/2) | tri-bimaximal |
| Z₃ | all 1/3 | democratic (trimaximal both ways) |
| Z₄ | (1/2, 1/2, 0; 1/4, 1/4, 1/2; 1/4, 1/4, 1/2) | bimaximal |
| Z₄ | (1, 0, 0; 0, 1/2, 1/2; 0, 1/2, 1/2) | one angle zero |

Four patterns, so the decision rule gives **named premise**. Comparison
boundary only (not used above): none of the four has sin²θ₁₃ ≈ 0.022, so the
charged-lepton correction (t₁, t₂) carries θ₁₃ on any choice.

## T3. CKM patterns in the same group

Four patterns: identity/permutation, (1/9, 4/9, 4/9 circulant), (1/3, ½ ± √3/6
mix), bimaximal. Preregistered rule: no pattern other than the identity has all
off-diagonal moduli below 1/2, so the hierarchical CKM is not a residual-symmetry
output here. Scope (a): this route, this group. It does not exclude a CKM
from symmetry breaking.

## T4. Georgi–Jarlskog exactness

For M_d = [[0, A], [A, B]], M_e = [[0, A], [A, −3B]], ε = A/B:

- exact: det M_e = det M_d (so m_e m_μ = m_d m_s), tr M_e = −3 tr M_d;
- m_μ/m_s = (3 + √(9 + 4ε²))/(1 + √(1 + 4ε²)) = 3 − 8ε²/3 + O(ε⁴), equal to 3 only at ε = 0;
- m_d/m_e = m_μ/m_s **exactly** (from the determinant).

Consequences for `HeavyQuarkGeorgiJarlskogBridgeClass`: (i) the field
`down_three_electron_eq` is implied by `muon_three_strange_eq` together with the
texture's determinant equality, so the class carries one redundant field; (ii)
read literally (exact equalities) both fields hold in the 1–2 texture only with a
massless first generation. The honest exact content is trace −3 and equal
determinants; "= 3" is a leading-order statement in ε².

## T5. Arm reporting

`ckm-full-3gen-jarlskog.witness.json` has five arms, `selected = none`. The
scorecard row (§3.4a) takes |V_ub| and J_CP from `common_2gev_tbm_q0_framed`
(−0.15σ, +0.18σ; the unframed arm gives −3.41σ, −1.65σ) and |V_cb|, δ_CKM from
`common_2gev_tbm_unframed` (+0.09σ; the framed arm gives +1.78σ). Taking each
observable from the arm that scores best is selection against the target at
the reporting layer. Not changed here: it moves a scored row, so it waits on
the owner. The scored arms also take a_u, a_d from measured 2 GeV quark masses
(√(m_u/m_c)/2, √(m_d/m_s)/2), so the CKM row is conditional on measured quark
masses, not only on the class.

## Literature

Lam 2008 (S₄ minimal for TBM residual symmetry); Altarelli–Feruglio 2006 (A₄,
`altarelli-feruglio2006`); Harrison–Perkins–Scott 2002 (`harrison2002`);
Everett–Stuart 2009 (A₅ golden ratio); Georgi–Jarlskog 1979
(`georgi-jarlskog1979`). Not ingested (arxiv blocked); the residual-symmetry
enumeration here is recomputed, not quoted.

## Proposed N-table rows (not applied)

- **N55** (was N-flavour-1) choice of point stabiliser S₄ ⊂ Aut(Bring) (generation 3′).
- **N56** (was N-flavour-2) charged-lepton residual subgroup G_e = Z₃ (TBM) vs Z₄ (BM).
- **N57** (was N-flavour-3) reactor correction (t₁, t₂), free.
- **N58** (was N-flavour-4) CKM nearest-neighbour steps and φ₁ = π/2 (maximal-J principle).

## Applied on owner card 2026-12-13 ("Also fix scorecard CKM arm")

- N-table rows admitted as N55-N58 (`intro-named-choices`), counted 16 -> 20.
- `HeavyQuarkGeorgiJarlskogBridgeClass`: field `down_three_electron_eq` replaced by the exact
  texture fact `determinant_reciprocity : y_mu y_e = y_s y_d`; `y_d = 3 y_e` is now the theorem
  `HeavyQuarkGeorgiJarlskogBridgeClass.down_three_electron` (domain, `y_s != 0`). The
  `muon_three_strange_eq` docstring states it is leading order.
- `bringA4SeesawPMNS_consistent` docstring cleaned (no change to the witness values).
- Scorecard: every scored CKM observable from arm 1 `common_2gev_tbm_unframed` (Addendum A of the
  preregistration). `|V_ub|` -0.15 -> -3.41 sigma, `J_CP` +0.18 -> -1.65 sigma.

## Identification versus choice (owner note 2026-12-13; audit PR #14074 §6, group G8)

The owner separates an **identification** (a term definition such as "the photon is the four-term
element", which is not a Lean-provable claim and is not Conditional on anything) from a **choice** (a
premise that could have been otherwise and that a derivation could remove). Applied to the rows this
thread owns:

| Row / class field | Kind | Why |
|---|---|---|
| `v_ud_cayley`: `cabibbo_ud_cayley`, `cabibbo_us_cayley` (`WeakAxialAndCabibboCayleyClass`) | **identification**, and a falsified one | The two fields only define `|V_ud|^2 := [2]^2/([2]^2+4h^2)`. Over a field with nonzero denominator an instance exists by setting the value to that ratio, so "Derived" here would be a definition, not a result. The content is the claim that the physical Cabibbo weight *is* this ratio, and that claim disagrees with superallowed data at +17.2 sigma (`+0.55 %`; `|V_us|` `-9.3 %`). It cannot become Derived by proof; it can be relabelled as an identification and scored as one. The coefficient `4` on `h^2` (the collision-channel weight) is a **choice** with no derivation in the block. |
| `v_ud_cayley`: `axial_num_depletion`, `axial_den_sq` (same class, used by `g_a_*`) | identification + choice | "g_A is the `(2,1)` reflection-block depletion" is an identification; the `5/3` normalisation is the SU(6) quark-model value, a cited premise. |
| `ComplexSkewCayleyJarlskogClass` (CKM, N58) | choice | Nearest-neighbour steps, `z13 = 0` and `phi1 = pi/2` could be otherwise; T3 shows no residual symmetry selects them. |
| `BringA4SeesawPMNSClass`: `seesaw_i` | identification (standard result) | `M_R m_nu = m_D^2` is the leading-order type-I seesaw, a theorem of the heavy-Majorana setup; the scale `M_R` is a choice. |
| `BringA4SeesawPMNSClass`: `pmns_*` with `(t1, t2)` | choice (N56, N57) | Tribimaximal needs `G_e = Z_3`; the reactor generator is free. |
| `HeavyQuarkGeorgiJarlskogBridgeClass`: `bottom_tau_eq` | identification | `y_b = y_tau` is what it means for `b` and `tau` to sit in one SU(5) `5-bar`. |
| same: `muon_three_strange_eq` | choice | The `-3` Clebsch needs the `45` Higgs coupling to the second generation (Georgi–Jarlskog); and it is leading order only (T4). |
| same: `determinant_reciprocity` | consequence of the texture | Exact given the `1-2` texture zero, which is itself a choice. |
| same: `top_gauge_yukawa_eq`, `charm_quadratic_step` | choice | Gauge–Yukawa unification and the `c10` step are premises with no derivation here. |

## Conditional -> Derived: what each flavour row is waiting on (owner ask 2026-12-13)

A row becomes Derived only with a real instance of its class, built from the model's own objects,
in sorry-free Lean. For the flavour rows that is blocked as follows.

| Row | Class | What an instance needs | Can it be built now? |
|---|---|---|---|
| `|V_ud|` (Cayley) | `WeakAxialAndCabibboCayleyClass` | nothing beyond the definition | trivially, so the row is an identification, not a conditional; it misses data at +17.2 sigma |
| `g_A^(0)` | same | the `(2,1)` depletion identification and the cited `5/3` | as above: identification plus cited premise |
| three-generation CKM | `ComplexSkewCayleyJarlskogClass` | `a_u, a_d, c_d, w23` | only from measured quark-mass ratios (N58); a pure-`q0` arm exists but misses `V_us` by -6.9 sigma |
| seesaw + PMNS | `BringA4SeesawPMNSClass` | `M_R`, `m_D,i`, `(t1, t2)` | no: `(t1, t2)` is N57 and `m_D,i` are inputs |
| `m_t`, `m_c`, `m_b` | `HeavyQuarkGeorgiJarlskogBridgeClass` | `g_U`, `c10`, the texture | no: gauge–Yukawa unification and `c10` are choices; the `-3` Clebsch is leading order |

So none of the five can become Derived by proof alone. The honest moves are: label `V_ud` and `g_A`
as identifications (the owner's new category), and keep the other three Conditional on the named
choices N55-N58 plus the remaining premises in the table above.
