# Is the Drinfeld/KZ associator a source of our accuracy errors? Preregistered test

Date: 2026-12-06. Thread request (owner): the Heisenberg commutator measures non-commutativity
and has a quadratic correction; the Drinfeld/KZ associator would then fail at cubic order. Could
part of the mass, binding, Q_β and c₃ gaps be an unaccounted associator error?

## Literature checked

* Drinfeld, *Quasi-Hopf algebras* and *On quasitriangular quasi-Hopf algebras and a group closely
  connected with Gal(Q̄/Q)* (held: `library/drinfeld1991-quasitriangular`). The associator Φ is
  an *exact* solution of pentagon and hexagon; it has no defect. Its degree-2 term is
  ζ(2)/(2πi)²·[A,B] and its degree-3 term is the ζ(3) term.
* Kohno 1987 (held: `library/kohno1987-aif`) and Drinfeld: the KZ monodromy is gauge-conjugate
  to the R-matrix braid representation. Etingof–Kazhdan: the quantisation does not depend on the
  associator up to equivalence.
* Le–Murakami 1996 (held: `library/le-murakami-1996-universal-vassiliev-kontsevich`), Bar-Natan
  q-alg/9606021 (held), Furusho (rationality and pentagon-implies-hexagon): rational associators
  exist; the set of associators is a torsor under GRT₁, whose lowest generator σ₃ sits in degree 3.
  That is the only cubic freedom: ζ(3) for KZ, 0 for the even rational choice.
* Alekseev–Podkopaeva–Ševera (cited in `2026-12-05-rational-associator-natural-denominators.md`):
  exact even rational associator through degree 8, pentagon, hexagon and inversion defects
  **exactly zero** mod degree 9; degree 3 needs no odd part.
* In-corpus precedent: `computations/qbeta/qbeta_kd_monodromy_reading_closed_probe.py`
  (bean `qou-pdix` branch 3) already closes the monodromy reading by trace invariance.

Verdict of the literature: there is no "associator failure at cubic order". The associator
defect is zero at every order. What exists at cubic order is a choice inside a torsor
(ζ(3) vs 0), which acts by conjugation on the braid image.

## Preregistered predictions (fixed before the numbers in T3 were looked at)

* **P1.** In the 2-dim irreducible H₃(q) representation (the carrier of the Q_β, V³ and Markov
  trace computations) the braid relation holds with zero matrix defect, exactly, at all orders
  in h = ln q. Falsifier: any nonzero entry.
* **P2.** Every Q_β/c_k input is a trace of a word in this representation, hence unchanged under
  the gauge conjugation that a change of associator induces. So an associator error cannot
  move Q_β, c₃, m_n or binding rows that are Markov traces. Falsifier: a trace that changes
  under exact rational conjugation.
* **P3.** Size match is **not** evidence. ζ(3)h³/(2π)³ is multiplied by a Lie-word eigenvalue of
  unspecified sign and size, so a "sign and size match" with c₃u³ can be arranged by that factor,
  which is a fit. Therefore no sign/size claim is registered, and a closeness of the two raw
  magnitudes will not be read as support.
* **P4.** Where an associator could still enter: only a quantity that is **not** a trace, e.g.
  an open-path or Stokes quantity (the surviving reading of `qou-pdix`), or the n=3 KZ pullback
  (class `KZPullbackGenerators`, bean `qou-undc`). That is a different test, not run here.

## Results (`computations/qbeta/qbeta_associator_defect_cubic_probe.py`, exact Fractions, q = 11/10)

| test | result |
|---|---|
| T1 braid defect in H₃(q) 2-dim rep, and both Hecke quadratic relations | zero matrices (P1 holds) |
| T2 trace of V³ and σ₀σ₁σ₀ under 5 random rational gauge conjugations | identical (P2 holds) |
| T3 display only, proton q₀: ζ(3)h³/(2π)³ = 5.505e-6, \|c₃\|u³ = 1.088e-6, ratio 5.06 | ratio 5.06, not evidence (P3) |

A first draft of the probe had a wrong projector parameter and reported a spurious nonzero
braid defect; it was corrected to the Temperley–Lieb value p = 1/[2]² and rerun. T1 and T2 are
theorems; the probe is a check of them at one exact q, not a proof for all q.

## Conclusion (negative, scope (a))

The associator is not a source of the Q_β, c₃, mass or binding gaps **as they are computed
here**, because those are traces on the Hecke representation, where the associator is trivial
and any torsor choice is a gauge. This does not exclude an associator effect in a
non-trace quantity (P4). The sharper related fact: c₃ is defined as the residual, so a
cubic coefficient cannot be "predicted" by ζ(3) without choosing the Lie-word factor.

## What would change this

An observable computed as an open-path/Stokes holonomy or through the n=3 KZ pullback that
is shown to differ between associators in the torsor. Recommendation (judgement): do not
pursue further on traces; fold P4 into `qou-undc`. If nothing is done, nothing changes.

## Addendum: exact Lie-word factor and z_D backups

Probe `computations/qbeta/qbeta_associator_lie_word_factor_probe.py` (exact over Q). Convention
(sign is convention-dependent, size is not): connection (1/(2πi))(A dz/z + B dz/(z−1)), A = h t₁₂,
B = h t₂₃, t = P − 1/2 on C²⊗C² (eigenvalues 1/2, −3/2, which matches R = exp(h t) and q = e^h).
Cubic term of Φ_KZ: −ζ(3)/(2πi)³ ·h³· W₃, W₃ = [t₁₂,[t₁₂,t₂₃]] + [[t₁₂,t₂₃],t₂₃].

**Preregistered (before the run):** the factor is the eigenvalue of W₃ on the spin-1/2 sector,
q-independent; the claim "associator cubic term explains c₃" needs |λ| ≈ 0.1976 (= |c₃|u³ /
(ζ(3)h³/(2π)³)) and compatible sign. Backups z_D^k (k = 1, 2, 3) and q-dependent forms are reported
and flagged numerology unless the exact factor supports them.

**Results.** W₃ is symmetric, traceless, and zero on the spin-3/2 sector. On the spin-1/2 sector
its eigenvalues are exactly ±6 (tr W₃² = 144, λ² = 36). So |λ| = 6, which is **30.4× the needed
0.1976** (a different t-normalisation, e.g. σ·σ/4, rescales it by 1/8 to 0.75, still 3.8×, and
that normalisation does not match q = e^h). The cubic coefficient −ζ(3)/(2πi)³ is also purely
imaginary for real h, so a sign comparison with the real c₃ is not even type-compatible.

| backup | value at proton q₀ | vs needed 0.1976 | status |
|---|---|---|---|
| exact \|λ\| | 6 | ×30.4 | fails |
| z_D | 0.6127 | +210 % | fails |
| z_D² | 0.3754 | +90 % | fails |
| z_D³ | 0.2300 | +16.4 % | fails; the −1.07 % seen with a typed c₃ = −2.0693 vanished when c₃ was taken live (`c3_proton_extracted`, −1.7605), which confirms it was numerology |
| 2 z_D, 1/[2]_q², (q²−1)/(q²+1) | 1.225, 0.2473, 0.1040 | far / +6 % / −55 % | q-dependent forms enter at order h⁴+, not as a cubic coefficient; fail |

Conclusion: the exact factor does not support any z_D variant. Also, since W₃ enters traces only
through gauge conjugation (T2), it does not shift a Markov trace at all. Scope (a); nothing wired.

## Addendum 2: non-trace check (open-path holonomy eigenphase), preregistered

The non-trace quantity the corpus names (qou-pdix, open-path / Stokes reading) is the holonomy of
the KZ connection along the open path 0 to 1. In the sl2 spin-1/2^3 rep this is Φ itself,
restricted to the 2-dim multiplicity space. Its class function is the eigenphase θ. Unlike a
Markov trace of a braid word, θ is not invariant under a change of associator (Φ changes by a
GRT₁ element, not a conjugation).

Predictions, written before the run:
* **P5.** With X = log Φ truncated at degree 3, X = a·K + i·b·W₃ with K = [t₁₂,t₂₃], a = −h²/24,
  b = ζ(3)h³/(2π)³. If tr(K·W₃) = 0 on the multiplicity space (K antisymmetric, W₃ symmetric),
  then X² is scalar and θ² = a²κ² + 36 b², where ±iκ are the eigenvalues of K. So the cubic
  associator term does **not** shift θ at order h³ (no cross term); it enters only at order b²,
  i.e. h⁶, relatively ≈ 18 b²/(a²κ²).
* **P6.** That relative shift (KZ vs even-rational associator) is the full size of "associator
  choice" on θ through cubic order. Falsifier: tr(KW₃) ≠ 0.
* **P7.** This says nothing about which value of θ the ladder needs (α is underived, qou-pdix),
  so no accuracy claim follows; it only bounds how much the associator choice can move it.

### Addendum 2 results (`computations/qbeta/qbeta_associator_holonomy_eigenphase_probe.py`)

* tr(K·W₃) = 0 exactly, and in fact {K, W₃} = 0 as an 8×8 matrix identity, so P5's premise holds.
  κ² = 3 (tr K² = −12 over the 4-dim spin-1/2 sector).
* θ (even rational, through degree 3) = 7.857005e-4; θ (KZ, through degree 3) = 7.863945e-4.
  Relative shift 8.832e-4, against the predicted 18b²/(aκ)² = 8.836e-4 (P5, P6 hold).
* So the associator choice (ζ(3) vs 0) moves the open-path holonomy eigenphase by about 9 parts in
  10⁴, entirely through the b² term. No h³ effect on θ. Truncated at degree 3: higher-degree terms
  of Φ are not included, and the difference between associators at degree 4 is not computed here.
* P7 stands: this is a bound on how much the choice can move the phase, not a derivation of the
  phase the ladder needs. It is therefore the first place in this thread where the associator
  genuinely matters, but only for a quantity whose target value (α, qou-pdix) is itself underived.
  Scope (a); nothing wired.

### Correction (2026-12-06, gate fix)

The first run typed c₃ = −2.0693 and u = 0.00852 as literals. The non-exact compute gate flagged
the literals; with c₃ read live (`qbeta_utils.c3_proton_extracted()` = −1.76045) and u derived
from q (u = b·ℏ_q²), the needed factor is 0.1976 (not 0.2325), and the figures above are updated.
Conclusions are unchanged and the z_D³ near-match disappeared (1.07 % → 16.4 %), as flagged.
The typed c₃ came from stale prose, not from the producer.
