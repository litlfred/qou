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

P1–P3 hold, sorry-free, in `KZPullbackHypothesis.lean`:

| Declaration | Statement | Prediction |
|---|---|---|
| `KZPullbackGenerators.iff_quad` | class `↔ ∀ i, T.g i² = (q − q⁻¹)•T.g i + 1` | P1, confirmed |
| `KZPullbackGenerators.of_heckeMonodromy` | `[HeckeMonodromy T q ε] → KZPullbackGenerators T q` | P2, confirmed |
| `KZPullbackGenerators.laurentModel` | the rank-one Laurent tower over `ℤ[q, q⁻¹]` satisfies the class | P3, confirmed |

Verification: `lean -DautoImplicit=false -s 65536` exit 0 on the file, its import
`HeckeTemperleyLieb/HeckeMonodromy.lean` and `OcneanuTrace.lean`; `lean-library-sweep.py --report`
shows 0 dirty modules in the import closure of `HeckeTemperleyLieb.HeckeMonodromy`. `#print axioms`
on `iff_quad` and `laurentModel`: `propext, Classical.choice, Quot.sound`. The witness is a
`theorem`, not an `instance`, in line with the 2026-12-03 ruling (no instance for the substrate).

**What this means.** The class has the same content as `HeckeMonodromy.quad`. `quad_of_kz` and
`heckeMonodromy_of_kz` remain correct but derive nothing the quadratic did not already state. The
claim the module docstring names (the substrate connection is the `𝔰𝔩₂` KZ connection pulled back
along the root map at level `k + 2 = iπ / ln q`) is not in the type. It is blocked by the same
thing recorded in `qou-d0qq` on 2026-10-11: the framework side has no connection object
(`QFlatConnection` is trivial in its content sibling), so there is nothing to pull back or compare.

**Options B and C, re-read.** B (construct the connection) is the genuinely open item and needs a
framework connection object first. C (common conjugator) would supply the `braid` field, and by
P4 is equivalent to the braid relation in `B₃`, so it is a reformulation, not new content.

**Classical recovery.** `iff_quad` is the standard remark that a polynomial relation is invariant
under conjugation: being conjugate to *some* solution of `x² = hx + 1` is the same as being one.
No new formula is recovered.

## 4. Decision for the owner

The class is a named open input that is already inhabited. Whether to strengthen it (tie `k` to the
proved KZ braid representation `kzBraidRep` through a representation `A → End(V^{⊗3})`), keep it with
the equivalence recorded, or retire it to `fsh-guts` is put to the owner in the project thread. If
nothing is decided, the class stays as it is, with the three theorems above documenting what it
says.

## 5. Owner ruling and the strengthened class (2026-12-04)

The owner chose **strengthen** (card ~00:57Z; recorded in `docs/coordination/owner-rulings.md`).
The new class is
[`QOU/Transcendental/MassTheory/KZPullbackGeneratorsKZ.lean`](../../folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/KZPullbackGeneratorsKZ.lean):

    class KZPullbackGeneratorsKZ (T : MarkovTrace R A) (φ : A →+* End(V^{⊗3})) (ι : Fin 2 → ℕ) (c : ℂ) (t : ℝ)
      conj_kz : ∀ j, ∃ u, φ (T.g (ι j)) = u · kzGen3 c t j · u⁻¹

where `kzGen3 c t j = kzHeckeRep 2 c t (σ_j) = e^{2πiκc} θ_κ(σ_j)` is the corpus's KZ monodromy
generator on `V^{⊗3}`, `V = ℂ²`, at coupling `κ(t) = t/(2πi)`, `q = e^t` (`kzGen3_eq`, by
`kzHeckeRep_σ`). It lives on the transcendental side because `kzBraidRep` is analytic.

Derived, sorry-free (axioms `propext, Classical.choice, Quot.sound`):

| Declaration | Statement |
|---|---|
| `kzGen3_quad` | `K_j² = (q − q⁻¹)K_j + 1`, `q = e^t` |
| `kzGen3_braid` | `K₀K₁K₀ = K₁K₀K₁` |
| `image_quad` | under the class, each `φ (T.g (ι j))` satisfies the same quadratic |
| `image_braid_of_common` | with one conjugator for both generators (option C) the images braid |

Unlike the old class, this one is not discharged by an arbitrary Hecke tower: `φ` must send each
generator to a conjugate of the specific KZ matrix. It is inhabited by the KZ tower itself, so the
open content is which tower and which `φ`: no instance is given for the substrate, and building a
framework connection that realises `φ` remains bean `qou-d0qq`. The old class is kept, with its
equivalence to the quadratic recorded.

Verification: the 200-module import cone of the new file was compiled from source with
`scripts/lean-direct-cone.sh` (199 ok or up to date), then the file with
`lean -DautoImplicit=false -s 65536`, exit 0.
