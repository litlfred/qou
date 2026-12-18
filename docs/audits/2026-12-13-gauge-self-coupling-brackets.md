# Gauge self-couplings as Lie brackets of gauge words (2026-12-13)

Beans `qou-cr2v` (W W γ, W W Z), `qou-v1me` (four electroweak quartics), `qou-5e3y` (g g g, g g g g).
Epic `qou-4iop`, milestone `qou-bukc`. Scope (a): exact computation and Readings, plus compiled Lean for
the algebra. Nothing wired, nothing Derived as physics, no measured value in any statement.
Preregistration: `computations/probes/gauge_self_coupling/PREREGISTRATION.md` (committed before the run,
commit 651cf52438). Probe: `gauge_self_coupling_probe.py`, results `gauge_self_coupling_results.json`.
Lean: `QOU/StandardModel/GaugeSelfCouplingBracket.lean`.

Photon (owner ruling 2026-11-20): `γ = 1 + φ₀σ₀ + φ₁σ₁ + φ₀₁·σ₀σ₁⁻¹`; the neutral photon is `1 + φ₀₁V`,
`V = σ₀σ₁⁻¹`. Hecke convention `σ² = hσ + 1`, `h = q − q⁻¹`.

## Answer first

Under **Reading B** (a gauge word `X` acts by its bracket `[X, −]`; the triple vertex of `X, Y, Z` is
`τ(X[Y, Z])` for a cyclic trace `τ`; the quartic is `τ([X, Y][Z, U])`):

1. **All 3-strand self-couplings reduce to one bracket.** `σᵏ = f_k σ + f_{k−1}` with
   `f_k = (qᵏ − (−q⁻¹)ᵏ)/(q + q⁻¹)`, so `[σ₀ᵃ, σ₁ᵇ] = f_a f_b [σ₀, σ₁]` (Lean `bracket_pow`, generic ring).
   The one non-abelian direction is `[σ₀, σ₁] = σ₀σ₁ − σ₁σ₀ = L₊ − L₋`, the difference of the two photon
   twists of the γγ alphabet. `f₂ = h` (gluon pair), `f₄ = h(q² + q⁻²)` (W), `f₆ = h(q⁴ + 1 + q⁻⁴)` (Z).
2. **W W γ is nonzero.** `τ(V[σ₀⁴, σ₁⁴]) = −f₄²(q² + 1 + q⁻²)` in the (2,1) block (exact compute;
   Lean `wwgamma_reduces` proves `τ(x[s⁴,t⁴]) = f₄²·τ(x[s,t])` for any trace that is
   linear over the ring, so the value reduces to the generator triple `−(q² + 1 + q⁻²)`,
   which is computed, not yet in Lean). The vertex is `φ₀₁` times that. Order `h²` at `q = 1`
   (prediction P7 held). Mirror W words `σ⁻⁴` give the same value; one W and one mirror flip the sign.
3. **W W Z vanishes for the knot word `Z = σᵢ⁶`, for every cyclic trace** (Lean `wwz_vanish`,
   `trace_mul_comm_vanish`). On three strands every Z word sits on a pair already used by a W, and words on
   one pair commute. This is a scope-(b) exclusion **inside Reading B**, by cyclicity. Consequence: a
   nonzero W W Z needs a Z vertex object with a component along `L₊ − L₋` (the analogue of `W³ = [W⁺, W⁻]`);
   the T(2,6) closure word alone is not that object. Sent to the Z-word bean `qou-faa1`.
4. **The W words are not charge eigenstates of the photon.** `ad(traceless V)` has eigenvalues `0, ±λ`
   with `λ² = (q⁴ − 3q² + 1)(q⁴ + q² + 1)/q⁴` (`−3` at `q = 1`). Its charged eigenvectors are nilpotent;
   every single-pair word is semisimple in the block, so none is charged. Charged W± would be the
   nilpotents of the block, not single-pair knot words. (Observation: `λ²` changes sign at `q` equal to the
   golden ratio; recorded, not used.)
5. **Quartics are fixed by the triples** (prediction P6). Every quartic obeys the sl₂ identity
   `τ([A,B][C,D]) = 2(τ(AD)τ(BC) − τ(AC)τ(BD))` on the block, so W W W W `= −2f₄⁴[3]`, g g g g (3 strands)
   `= −2f₂⁴[3]` (with `[3] = q² + 1 + q⁻²`), W W γ γ, W W γ Z, W W Z Z nonzero when the Z sits across the
   W's, and W W Z Z with Z's on the W's own pairs `= 0`. Exact values in the json.
6. **g g g with su(3) structure constants cannot live on three strands.** The derived Lie algebra of
   `H₃(q)` is `sl₂` (dim 3), already the colour negative `qou-ni4b`; `f^{abc}` needs dim 8. On **four**
   strands the gluon words `σᵢ²` (i = 0, 1, 2) generate the full `sl₃` (dim 8) in the (3,1) block (P5
   held; two adjacent words give only 4). That is a candidate home for g g g, but choosing four strands and
   the (3,1) block is a Reading with selection risk, and it differs from the corpus colour, which is the
   commutant action on W (N34, Schur–Weyl). Owner decision; nothing adopted.

All seven preregistered predictions held. The factorisation in item 1 was noticed after the run; it is
proved in Lean, not inferred from the json.

## What this does not settle

* **Reading A** (Jimbo duality): the gauge `U_q(sl₂)` acts as the commutant of `H_n` on `V^{⊗n}`, so braid
  words are gauge singlets and the self-coupling is the q-bracket of `U_q(sl₂)`. Standard, not computed.
  Readings A and B put the gauge algebra on different tensor factors; the corpus has not chosen.
* `g_WWγ = e`: no fermion–photon vertex is normalised in the same trace, so the ratio is not defined here.
* Free factors (for the N table, not adopted): the overall trace weight (any Markov trace restricts to
  `y_(2,1)` times the block trace, so vertex **ratios** are trace-independent), the photon weight `φ₀₁`,
  and the placement of W on adjacent pairs (the Reading itself).
* The sibling tower-vertex test (PR #14078) found that placement, not the knot, decides class change; it
  did not test brackets. This is a different angle and agrees: single-pair knots carry one scalar `f_k`.

## Literature (first)

* Standard Model curvature `F = dA + g[A, A]`; general W W V vertex: K. Hagiwara, R. D. Peccei,
  D. Zeppenfeld, K. Hikasa, Nucl. Phys. B282 (1987) 253.
* Wedderburn: derived Lie algebra of `∏ M_{d_λ}` is `∏ sl(d_λ)`.
* I. Marin, "L'algèbre de Lie des transpositions", J. Algebra 310 (2007) 742–774; "Infinitesimal Hecke
  algebras", C. R. Acad. Sci. Paris (2003): Lie algebra generated by braid generators in an irreducible
  representation is `sl(V_λ)` (or so/sp for `λ = λ'`).
* M. Jimbo, Lett. Math. Phys. 11 (1986) 247 (Hecke–`U_q(gl_N)` duality).
* Not re-fetched (arxiv.org blocked; none in `library/`). Details from memory; check before any citation
  enters content.

## Addendum A: chirality sandwiches are the charged W directions

Input from the Yukawa/D thread (PR #14082): the sandwich `Π_L(s) X Π_R(s)`, `Π_L = s + q⁻¹`,
`Π_R = q − s`, has a component along `[σ₀, σ₁]`. Preregistered as P8–P10 (addendum to the
preregistration, committed before `sandwich_probe.py` ran). All three held.

* **P8 (Lean, generic ring):** `Π_R(s)Π_L(s) = 0` by the Hecke relation, so every sandwich squares to zero
  (`sandwich_sq`) and is an `ad s` eigenvector with eigenvalue `q + q⁻¹` (`sandwich_ad`); the mirror
  sandwich `Π_R X Π_L` has `−(q + q⁻¹)`. So the sandwiches are exactly the nilpotent charged directions
  that item 4 says W± must be, taken with respect to the Cartan `σ₀`.
* **P9:** with `E = Π_L(σ₀)σ₁⁴Π_R(σ₀)`, `F = Π_R(σ₀)σ₁⁴Π_L(σ₀)` and `Z = σ₀⁶`:
  `τ(Z[E, F]) = h³(q² + q⁻²)³ f₄² … ≠ 0` (exact value in `sandwich_results.json`; order `h³` at `q = 1`).
  So W W Z is **nonzero** once W± are sandwiches and Z sits on the sandwich pair. Item 3 and P9 together say:
  the Z knot word works as the neutral partner only if the W's are chiral sandwiches, not bare `σᵢ⁴`.
* **P10:** `τ(V[E, F]) ≠ 0` (order `h³`), but the neutral photon `V` is **not** along the `σ₀` Cartan, so
  under this choice photon and Z do not share a Cartan direction (`ad V` does not preserve the charges of
  E, F). In the SM γ and Z both lie in the Cartan span{W³, B}; the `sl₂` block has a one-dimensional
  Cartan, so the second neutral direction (hypercharge) has to come from outside the block (the centre,
  invisible to brackets). Recorded as a mismatch; it is the γ–Z mixing gap `qou-4b84`.

Reading note: the chirality factors build in "left only" for the charged current, which is the V−A gap
`qou-hlx7`. That is a suggestive match, not a derivation; nothing adopted.
