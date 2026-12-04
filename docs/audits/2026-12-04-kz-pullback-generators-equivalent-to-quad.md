# `KZPullbackGenerators` (n = 3) is equivalent to the Hecke quadratic

**Date:** 2026-12-04 · **Base:** main `356ceb31a` · **Issue:** #11169 · **Bean:** `qou-undc` (parked
alternatives B and C), parent context `qou-d0qq`
**Lean:** [`QOU/MassTheory/KZPullbackHypothesis.lean`](../../folio/quantum-observable-universe/lean/QOU/MassTheory/KZPullbackHypothesis.lean)

The owner ruled on 2026-12-03 (option A) that `KZPullbackGenerators` stays the single compiled open
input for `n = 3`, with no instance, and parked B (construct the connection) and C (seek a common
conjugator). This note was asked for under "more gap closing": try to construct the generators or
say exactly what blocks it. The answer is that the class, as compiled, does not carry the open
content it is named for.

## 1. Literature first

| Source | Held? | What it gives here |
|---|---|---|
| Kohno, Ann. Inst. Fourier 37 (1987), Thm 1.2.8, Rem 1.3.14 | `library/kohno1987-aif` | KZ monodromy of `𝔰𝔩₂` on `V^{⊗n}` factors through `H_n(q)`; holds at any coupling where the R-side images are diagonalisable, so at real `q₀ > 1` (bean `qou-d0qq`, 2026-10-11). |
| Drinfeld, quasitriangular quasi-Hopf algebras (1990/91) | `library/drinfeld1991-quasitriangular` | The associator side of Drinfeld–Kohno. |
| Toledano Laredo, review of Kohno–Drinfeld (math/0205185) | `library/arxiv-math-0205185v1` | Statement of the theorem as an equivalence of braided categories, not of individual generators. |
| Cherednik 1991, KZ and Dunkl operators | `library/cherednik1991-kz-dunkl` | Not needed. |
| Cohen–Suciu, holonomy Lie algebras of pure braid groups | not held, cited from memory only | `P₃ ≅ F₂ × ℤ`; the holonomy Lie algebra `t₃` is the free Lie algebra on two generators plus a central line. Not used in any Lean statement. |
| Farb–Margalit, *Primer on Mapping Class Groups*, half-twists | not held | Two half-twists braid iff their arcs share exactly one endpoint, and then they are simultaneously conjugate to `(σ₁, σ₂)`. Used only in the reading of option C below. |

None of these sources states anything about a *single* generator being conjugate to "some element
satisfying the quadratic": in every source the KZ side is a specific representation, never an
existential witness. That difference is the whole finding.

## 2. Preregistered predictions (written before the Lean check)

* **P1.** `KZPullbackGenerators T q ↔ ∀ i, T.g i * T.g i = (q − q⁻¹) • T.g i + 1`. Expected true,
  by `k := T.g i`, `u := 1` in one direction and `quad_of_kz` in the other.
* **P2.** Every `HeckeMonodromy T q ε` instance gives the class. Expected true from P1 and the
  `quad` field.
* **P3.** The existing rank-one Laurent model (`HeckeMonodromy.LaurentModel.tower`, commutative,
  `g = q`) inhabits the class. Expected true from P2.
* **P4 (option C, reading only).** A common conjugator `u` for the substrate generators is
  equivalent to the braid relation in `B₃` (Farb–Margalit), so C would not add content beyond the
  `braid` field it was meant to supply. Not formalised.

## 3. Results

_(filled in after the Lean check; see §3 below once verified.)_
