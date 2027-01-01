# The Koszul row of the muon, its torsion, and the charge line

1 January 2027. Scope: what the Koszul pair of a strand gives for the muon when it is read as a torsion, with the time operator, the photon and a charge line added, and whether the self-crossing of the charge line is fixed by q. Nothing here changes a page, a number or a production formula, and no measured value is used.

**Short answer.** None of these readings derives the muon law m_μ/m_e = V/ħ². The pairing of the muon with itself, the twisted Dirac operator and the torsion all leave the undressed muon free. A row whose letters must keep the charge has at most a simple pole. The full turn λ of the charge line with itself is not fixed by q.

The pass and fail conditions (T1 to T4) were written down before the computations. "Lean" means proved over a commutative ring, without `sorry`, in one of these files:

- `MathlibExt/KoszulPair/Row.lean`: the row, its loop values, time, averaging;
- `MathlibExt/KoszulPair/ChargedWords.lean`: words that keep the charge, the clock, a charged axis;
- `MathlibExt/TwistedTorsion/MappingTorus.lean`: the torsion of a mapping torus, natural in the ring, without a basis;
- `MathlibExt/TwistedTorsion/BraidWithAxis.lean`: a three-strand braid together with its axis;
- `MathlibExt/CategoryTheory/LineCrossing.lean`: the crossing of a charge line is free.

"By hand" means argued here and not in Lean. The numbers come from scripts that are not part of this pull request.

## Results against the conditions

| | Question | Result |
|---|---|---|
| T1 | Does pairing the muon with itself fix the undressed muon B? | **No.** With P = [A ⊗ B*] or any Ext of A, B, every equation scales with B (by hand) |
| T2a | Index of the twisted Dirac operator d + ∂ | **Only B.** (d + ∂)² = ⟨n⟩ in degree n (main), a unit by hypothesis, so only degree 0 is left |
| T2b | Torsion of the Koszul complex itself | **No volume.** In every degree n ≥ 1 the alternating product of det(d∂ + ∂d), which is the torsion of d times that of ∂, is ⟨n⟩^(−k) (exponent in Lean, `koszul_torsion_exponent`; the rest by hand) |
| T2c | Milnor torsion of RL, R⁴L, R⁶L | **Natural in the ring** (Lean `torsionNum_along`, `torsionDen_along`), and it grows with the right volume (numbers below; the limit itself is a cited theorem) |
| T2d | From torsion to mass | **Fails.** The manifold, the complex embedding, mass or log mass, and the unit must all be chosen |
| T3a | Kashaev and torsion from one complex? | **Partly.** See below |
| T4 | Photon row | **Fails.** Neutral: factor 0. Charged: the double pole is gone |

## The row read by loop values is a circle torsion

Let κ_i be the weights of the quantum trace on the letters of Y and t a unit. Then

P_Y(t) = det(1 − tK) = Σ (−t)^j [k choose j], natural in the ring and in t (Lean `circle_eq_sum`, `circle_natural`; that the sums over
subsets are the quantum binomials is standard).

- **V:** P(t) = (1 − qt)(1 − t/q). At t = 1 it is **−q(1 − 1/q)²** (Lean). So the area form and the quantum integer [2] give the double pole with no weight put in by hand.
  But the coefficient is −q, not 1: the law is A = −B/(qħ²), not A = B/ħ². The two agree only at q = −1.
- **W:** P(t) = (1 − t)(1 − q²t)(1 − t/q²). At t = 1 it is 0. In every odd degree the row is 0 at t = 1, because Λ^j and Λ^(k−j) have the same loop value (Lean `euler_odd`).
  So a neutral dressing by W, or by V and W together, forces B = 0.
- **At a zero** the complex is not acyclic. The kernel and the cokernel are the same weight line. With matching bases the torsion is the product of the other factors:
  −(q − 1/q)² for W at t = 1 (Lean `circle_W`), and 1 − q⁻² for V at t = 1/q. So this regularised W would again bring a double pole, and "V only" is not proved by this.
- This uses main's loop value +[2], which comes from T_V = +u³. The other solution T_V = −u³ gives the loop −[2] and no pole at q = 1.

## Time and the weight 1/q

T is θⁿu^(n(n−1)) on SⁿY (main). It is cⁿ for every n only if u² = 1 (Lean `time_weight_iff`). So T gives no letter weight.
With T inserted, the V row has the factor v − 1 once, v² = q (Lean `euler_time_two`): a simple pole, 1/ħ. T fails as a source of the law.

## Charge and G_m

- **The clock has only a sign left.** A clock can be changed by a monoidal automorphism of the identity (main), which on charge n is cⁿ. W0 says that an antiparticle keeps the time of its particle, so c² = 1 (Lean `clock_sign`). So T_(Lⁿ) = (±1)ⁿu^(n²), with u the crossing of L with itself.
- **Winding gives the point of G_m.** The double braiding with the anchor L^m is a character: a letter of charge n gets e·λ^(mn), where λ = u² is the double braiding of L with itself and e is a root of unity from the exchange of L with V (e² = 1) or W (e³ = 1), by their volume forms. T alone is not a character: it is quadratic in n.
- **S0 restricts λ and does not fix it.** L is an elementary line, so λ is not a root of unity. Any other such λ also occurs, with the same q (next section). S1 gives the charges (−2, 3) to (W, V) in units of k, so the point is e·λ^(3km) for a V letter and e·λ^(−2km) for a W letter.
- **A charged anchor (m ≠ 0) never makes a W or V letter neutral** (Lean `anchor_ne_one`). So the factor 1 − t of the W row is not 0, and "V only" is not forced. With a neutral anchor (m = 0) the point is t = 1 and the W row is 0.
- The axioms do not give m.
- **A problem for the present muon law** (Lean `keep_le_one`, `keep_opposite`, `keep_neutral`). Adding a V letter changes the electric charge: the two letters differ by one unit.
  If every dressed state must keep the muon's charge, only words with the two letters in equal number survive for a neutral V, and the series is 1/(1 − s²).
  For V with its S1 charge only powers of the chargeless letter survive, 1/(1 − s). Both are simple poles. In general, two letters of different charge leave at most one word of each length, so the pole is never double. If the isospin must be kept too, only n = 0 and 2 survive (by hand).
  So 1/ħ² needs letters that are blind to charge. That is a further assumption in the law.

## λ is not fixed by q

**Result.** S0 to S2 do not fix λ, the full turn of L with itself, in terms of q. Any model gives a family with the same q and different λ. The Lean is `LineCrossing.lean`.

**The change.** Let every object be a sum of parts of definite charge, kept by every morphism. For a unit u of R put β′ = u^(mn)β and T′ = u^(n²)T on charges m, n.

| Axiom | Why it survives | Status |
|---|---|---|
| Braiding, Time | naturality, both hexagons, and balance hold | Lean `rescaled`, `Time.rescaled` |
| V, W and their q | charge 0, so their crossings and times do not change; N0 to N2, W2, W3, independence and the sign and cube-root conditions e are as before | Lean `crossing_of_neutral`, `time_neutral`; the list by hand |
| W0 | charge −n has the same square as n | Lean `time_dual` |
| Frame, W1 | the aether has charge 0 and the universal frame does not mention the crossing. So A, its product and its integral are the same | by hand |
| S0 for L | λ′ = u²λ. Choose u so that λ′ is not a root of unity | Lean `turn_line` |
| S1, S2 | they compare objects, and 3x + 2y = 0 is unchanged. The exterior powers of W_x and V_y are the same objects; their scalars change by u^(x²), u^(y²) and the W–V exchange by u^(xy) | by hand |

**Why morphisms keep the charge.** L goes around a charge-n object of ⟨V, W, L⟩ by eλ^n with e⁶ = 1. So a morphism between charges m and n is killed by λ^(6m) − λ^(6n) (Lean `hom_zero_of_turn`). This needs those differences to cancel on morphisms, for example R a domain and torsion-free morphisms.

**Two models.** Take the December 29 model of V, W, L over ℚ with q = 64 and λ = 4 (checked by hand there, not in Lean). With u = 3/2 it becomes a model with q = 64 and λ = 9. Neither is a root of unity (Lean `two_values`).

**Leads on main.**
- Anomalies: linear or cubic in the charges, all multiples of 3x + 2y. λ does not occur.
- Witt class: ties levels only at roots of unity, which S0 excludes for L.
- Weak mixing (rem:weak-mixing-angle-what-is-missing): this is the same freedom. Under its exchange reading a charged doublet pair has λ^(9k²) = q^r with r = g′²/g², so sin²θ_W = r/(1 + r) is free because λ is. That reading is a premise there.
- One channel for all five strands: if antisymmetric pairs of charged V and of charged W cross by the same factor, then with q = s⁶, u^(5k²) = s, so **λ^(15k²) = q** (Lean `one_channel_iff`, `one_channel_line`). Under the exchange reading this is r = 3/5, sin²θ_W = 3/8. It is an extra premise. Main says so, and both models above break it at k = 1.

Only λ^(k²) enters the matter: k and λ are not separately visible there.

## The photon (def:photon)

- The photon is a class of elements of H₃, not a strand, so there is no row "for the photon" without a choice. Two readings were tested.
- A neutral letter of weight 1 gives A(1 − s)²(1 − 1) = B, so B = 0. Without the letter's weight this is the divergent count of photons of no cost.
- Twisting the V row by the vertex gives (1 − p)² + (3 + h²)p (main). At p = 1 this is 3 + h², so the double pole is gone.
- γ(φ) commutes with both crossings only for φ = 0 (by hand: compare the coefficient of σ₀σ₁σ₀). So only the bare photon, the identity, acts on the Koszul complex. It changes nothing.

## Milnor torsion of the bundles

τ_N is det(T − ∂φ(x_i)/∂x_j)/det(T − 1) with coefficients S^(N−1)V, T the lift of trace −2. Numerator and denominator belong to one complex (Lean `torsionMap_coboundary`).

- **RL:** τ_N = 6, 36, 726, 72900 for N = 2, 4, 6, 8, as in the December 18 report. With the charge variable, τ_2(z) = z² + 4z + 1 and τ_3(z) = (z − 1)(z² − 5z + 1), checked at three points.
- **R⁴L:** τ_2 = 6 + 4x² + 4x³ − x⁴ − x⁵ up to the printed relation, where x⁶ = 6x⁴ − 8x² − 4. **R⁶L:** 2τ_2 lies in ℤ[x], x of degree 8. Both by integer relation search, not proved.
- **Growth** (numbers, not a proof):

| | from the torsion | own volume |
|---|---|---|
| RL | 2.03009 (second difference at N = 20) | 2.02988 |
| R⁴L | 3.1766 to 3.1772 (N up to 40) | 3.17729 |
| R⁶L | 3.3743 to 3.3794 (N up to 40) | 3.37760 |

- **Theorem used** (cited, not proved here): log|τ_N| ~ N² Vol/4π. Closed: Müller. Cusped: Menal-Ferrer and Porti. At every point t of the unit circle: Bénard, Dubois, Heusener and Porti. This is the one archimedean step. Its proof uses Ruelle zeta functions.
- **The Koszul row enters here.** For N ≥ 2, S^(N−1)V ⊗ V = S^N V ⊕ S^(N−2)V when [N] is a unit, so τ(S^(N−1)V ⊗ V) = τ_(N+1)τ_(N−1) (checked to 60 digits at t = i for all three words). Hence
  **|τ(X ⊗ V)/τ(X)²| → exp(Vol/2π)** for X = S^(N−1)V, if the theorem holds with an error whose second difference tends to 0.
  One more V letter multiplies the torsion by the same number that one more colour multiplies the Kashaev invariant by.

## Kashaev

For the figure-eight the volume is the growth of all τ_N, and the one-loop factor 3^(−1/4) belongs to N = 3: the cofactor of z − 1 in τ_3 at z = 1 is −3.
Both come from one manifold with one representation. The Kashaev sum is a different object: there q is a root of unity and the colour is tied to it, while in the torsion q = 1. I know no derivation of the sum from the torsions, and the later terms of its series are not torsions of this complex.
R⁴L and R⁶L have no Kashaev invariant here, since they are not given as knots in the sphere.

Milnor's other two readings: his volume formula gives the figure-eight as 2 · 3Λ(π/3), two regular ideal tetrahedra. In K-theory the class is 2[ζ₆] in the Bloch group. Both give the same volume and neither gives a mass.

## The anchor: a braid with its axis

Definition: a particle word β with its axis, one charge holonomy s around the strands and x around the axis. Its abelian torsion is det(x − M), M the reduced Burau map. All in Lean (`axis_periodic`, `axis_word`, `axis_word_neg_one`):

| | det(x − M) | at s = −1 |
|---|---|---|
| electron σ₀σ₁σ₀ | x² − s³ | x² + 1 |
| muon σ₀⁴σ₁⁻¹ | x² − (s⁴ − s³ + s² − s + 1 − s⁻¹)x − s³ | x² − 6x + 1 |
| tau σ₀⁶σ₁⁻¹ | x² − (s⁶ − s⁵ + … + 1 − s⁻¹)x − s⁵ | x² − 8x + 1 |

- **What holds.** One definition covers all three words. It tells them apart, and at s = −1 it is the characteristic polynomial of R⁴L and R⁶L. Without the axis the muon and tau words are torus links.
- **Charge** on the axis only rescales x (`axis_scale`). So L alone gives no volume; the volume needs a non-abelian Y on the axis.
- **The electron is degenerate in the geometric part.** Its word is periodic, so there is no hyperbolic representation: the torsion with S^kV from a hyperbolic structure is undefined and the volume is 0. Its charge part x² − s³ is fine.
- **What fails.** S0 and S1 give a charge to the strands, not an axis. An anchor in the muon is a new assumption, and its charge m is free, and λ is free except that it is not a root of unity. It still gives no rule from torsion to mass, and with "mass = volume" the electron would weigh 0.

- Main's nine-strand electron anchor is unrelated: it fixes a temperature for neutron decay. Only the word is shared.

## Operators on the Koszul complex

T, d and ∂ are on main. "Natural" means by naturality of T or of the crossing. Everything in this table without "Lean" or "main" is by hand or standard.

| Operator | Chain map? | Effect on index and torsion | Involution? |
|---|---|---|---|
| T, and d_T = T − 1 | yes, natural; commutes with d + ∂ | inserted in the row: simple pole for V (Lean) | no, infinite order |
| M between S^p and Λ^j | no: it commutes with d up to b^(2j)/a^(2p) | — | no |
| G_m, winding around L | yes | replaces P(1) by P(t) (Lean) | no |
| Photon γ(φ) | only the bare one | none | — |
| Partial derivatives of the volume form | they are the maps ∂ | ∂ contracts the row, main | square to 0 |
| Volume form on Λ^k | pairs Λ^j with Λ^(k−j) | (1 − s⁻¹)^k s^k = (−1)^k(1 − s)^k (Lean `dual_row`) | — |
| Cap and cup | pair the row of Y with that of its dual | index of the pair is B · B*; Milnor duality | the dual is one only up to the double dual, which T identifies with the identity |
| Δ, antipode S | S(Y) is braided Hopf with crossing β/b, Λ(Y) with −β/a: **not the same crossing** | none found | S² = (a/b)^(n(n−1)) on SⁿY: the full twist, so T without its θⁿ |
| Bar, q ↦ 1/q | semilinear | fixes P_V(1) = 2 − [2]; does **not** fix (1 − 1/q)² | yes |
| Frame coaction δ | yes, natural | none: it adds a factor A | — |
| Average over frames, E = (∫ ⊗ 1)δ | yes, natural; commutes with T, d, ∂ | keeps only the invariant part (below) | E² = (∫1)E, a projection if ∫1 = 1 |

Here a and −b are the eigenvalues of the crossing β. So only bar is an involution without conditions.

## The universal frame and its integral

E_X = (∫ ⊗ 1)δ_X averages a state over all frames. It is natural in X, so it commutes with T, d and ∂, and the averaged row is again exact in degrees n ≥ 1 (Lean `average_row`, with ⟨n⟩ a unit). So its index is the invariant part of B, and again nothing fixes B.

It removes the dressing (by hand, for q not a root of unity). SⁿV and SⁿW have no invariant state for n ≥ 1. So a singlet B averages to itself, and a B that carries one V index keeps one state, at n = 1. The double pole is gone in both cases.
So the dressed states counted in 1/ħ² are not invariant under a change of frame.

## Open

- Any rule from a torsion or a class to a mass, with its unit.
- The multiplicativity τ(S^(N−1)V ⊗ V) = τ_(N+1)τ_(N−1) in Lean.
- A model of S0 to S2 in Lean. The one used here was checked by hand.
- A base change statement in the `GluingRing` of the Bloch group thread.

## Literature

- W. Müller, https://arxiv.org/abs/1003.5168, Theorem 1.1. P. Menal-Ferrer, J. Porti, https://arxiv.org/abs/1110.3718, introduction.
- L. Bénard, J. Dubois, M. Heusener, J. Porti, https://arxiv.org/abs/1912.12946, Theorem 1.1. H. Goda, https://arxiv.org/abs/1604.07490.
- Main: `computations/probes/muon_conditional_2026_12_18/reports/attackA-torsion.md` (the torsion as a muon functional, tested and failed on December 18).
