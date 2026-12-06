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
| T3 display only, proton q₀: ζ(3)h³/(2π)³ = 5.505e-6, \|c₃\|u³ = 1.280e-6, ratio 4.30 | same order of magnitude, ratio 4.30, not evidence (P3) |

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
