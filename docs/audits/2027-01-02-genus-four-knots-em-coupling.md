# N76: what "the two torus knots of genus 4 set the electromagnetic coupling" assumes (2027-01-02)

Research only: no page, label, row or register changes. The owner decides on a card.

Lean: [`QOU/Electromagnetism/GenusFourKnotsEMCoupling.lean`](../../folio/quantum-observable-universe/lean/QOU/Electromagnetism/GenusFourKnotsEMCoupling.lean),
namespace `QOU.Electromagnetism.GenusFourKnotsEMCoupling`. Mathlib-only imports. Compiled with Lean
**v4.24.0** against the Mathlib in `/home/claude/qou/.lake/packages` (main pins v4.35; no v4.35
toolchain was available in this container), `lean -DautoImplicit=false`, exit 0, no warnings.
`#print axioms` on every main theorem: `[propext, Classical.choice, Quot.sound]` (Mathlib's
`decide`/`Finset` machinery; no `classical` tactic in the file). No `sorry`, no `axiom`, no
`native_decide`, no `Matrix`, no `LinearMap`, no division or fraction. No measured value enters any
statement or proof, and no verdict below uses closeness to the measured α.

## 1. The choice

Named choice N76 (PR #22610, merged 2027-01-01 23:46Z; row in
`folio/meqou-foundations/introduction/intro-named-choices.md`) bundles two assumptions:

- **(A)** the two torus knots of genus 4, `T(2,9)` and `T(3,5)`, set the coupling: the integers of
  `1/α = q [9]_q [10]_q` (cleared: `[9]_q [10]_q α = q⁻¹`, `prop:em-coupling-projection`) are their
  crossing numbers 9 and 10;
- **(B)** a knot of the model lies on Bring's surface `M₀`: a Seifert surface of smallest genus
  embeds in `M₀` (`prop:torus-knot-generators`, last paragraph).

Proved already (`QOU.Torsion.torus_knot_generators`): a smallest Seifert surface of `K` embeds in
`Σ_G` iff `g(K) ≤ G` (algebraic half in Lean, topology cited); the torus knots with `g ≤ 4` are
six; exactly two have `g = 4`.

## 2. Literature checked

| Source | What it gives | Verdict |
|---|---|---|
| Seifert 1935 (`seifert1935`), Rolfsen (`rolfsen1976`) | `g(T(p,q)) = (p−1)(q−1)/2` | cited; re-checked in Lean as arithmetic |
| Murasugi, *Knot theory and its applications* (`murasugi1996`; Murasugi 1991, Trans. AMS 326) | `c(T(p,q)) = min(p(q−1), q(p−1))` | cited, as in the proof of `prop:em-coupling-projection` |
| Braden–Northover, SIGMA 8 (2012) 065 (held: `library/arxiv-1206.6004v2`, duplicate `sigma12-065`) | Bring's curve: genus 4, automorphism group `S₅` of maximal size | cited; nothing on knots or couplings |
| Corpus: `2026-12-04-bring-degree-five-forcing.md` (#11360), `2026-12-04-icosahedral-bring-index-two.md` (#11369), `FibonacciAtRootOfUnity` (#11371) | Bring is the least-genus `S₅` surface; degree-5 forcing | forces the **surface** (hence the number 4), says nothing about which knots lie on it or set α |
| Corpus: N64 (`W₄` lattice as spacetime), N70 (Bring–Reeb resolvent) | Bring enters the action and the tower | neither mentions Seifert surfaces of particle knots |
| Corpus: `force-carrier-bring-uniqueness-proof` | "The selection rule is a hypothesis" (`g(K) = g(Σ₄)`) | agrees with (A) being assumed; owner card 2027-01-01 21:43Z already stopped citing it as the reason |
| Corpus: `2026-12-24-alpha-from-the-postulates.md`, `CouplingNotFixedByAxioms.lean` | α is not fixed by the QOU definitions without Cal_q; the indices 9, 10 are listed as assumed | consistent; that file is about `q`, not the indices |
| Corpus: `2026-12-13-ew-genus-budget.md` (N12) | the electroweak window `g < 4` reduced to one genus budget `Σ g = −χ(Σ₄) = 6` | a budget of this kind is the only corpus device that ties carrier genera to `Σ₄`; none exists for the EM pair |

`scripts/corpus-search.ts` (run from `/home/claude/qou`) returned no seeds for "torus knot genus four
electromagnetic coupling", "torus knot generators", "fine structure constant" (the graph host was
refused by the network proxy); greps of `docs/audits/`, `folio/`, `library/*/sections/` replaced it.
No held or external source derives a coupling constant from crossing numbers of torus knots, or
asks particle knots to embed their Seifert surfaces in a fixed surface.

## 3. Axioms checked

W0–W1, N0–N2, W2–W3 (`def:quantum-observable-universe`) and S0–S2 (`def:standard-model`) are
categorical: strands, degrees, coherence, exterior powers, duals, one generation, three copies. None
mentions a surface, a Seifert genus, a crossing number or a selection of knots. Bring's surface
enters only through named choices (N64, N70, N72) and the definition `def:brings-surface`. No
counted named choice other than N76 states (A) or (B).

## 4. Verdict on (A): **free** (proved)

| Theorem | Content |
|---|---|
| `common_solution_forces_equal` | over any commutative ring with `q qi = 1`: one `α` with `D₁ α = qi` and `D₂ α = qi` forces `D₁ = D₂` |
| `qInt_at_one`, `denominators_at_one` | `[n]` at `q = 1` is `n`; `[9][10] = 90`, `[7][8] = 56`, `[2][3] = 6` |
| `CouplingModel`, `model_9_10`, `model_7_8`, `model_2_3` | three models over `ZMod 101`: same half step `s = 3`, inverse `34`, `q = 9`, `q⁻¹ = 45`, singlet eigenvalue `−s⁻¹`, inverse of `q − q⁻¹`; index pairs `(9,10)`, `(7,8)`, `(2,3)` |
| `index_reading_free` | the three agree on every premise datum, their couplings differ (`40`, `54`, `30`), and no `α` solves two of the relations |
| `six_pairs_distinct_products` | even granting (B), the six knots on `M₀` give 15 pairs with 15 different crossing products |
| `genus_four_pair_eq_top_two_crossings` | the genus-4 pair is also the pair of largest crossing number among the six |
| `knot_invariants`, `genus_three_pair` | `c = 9, 10` and braid index `2, 3` on the genus-4 pair; `T(2,7)`, `T(3,4)` are the genus-3 pair, `c = 7, 8` |

So (A) contains two independent choices, each shown free by a pair of models that differ only in it:

1. **which knots** (genus-4 pair versus, e.g., genus-3 pair: `model_9_10` vs `model_7_8`);
2. **which invariant of those knots** is read (crossing number versus braid index, on the *same*
   `T(2,9)`, `T(3,5)`: `model_9_10` vs `model_2_3`).

The premises of `prop:em-coupling-projection` fix only the numerator `q⁻¹` and the shape
"`q⁻¹` over a product of two `q`-integers"; they leave the two integers open. (A) does not reduce to
a smaller statement: "saturating" (`g = g(M₀)`) is exactly the selection rule the corpus already
calls a hypothesis, and "two largest crossing numbers on `M₀`" is a second rule that happens to
pick the same pair (`genus_four_pair_eq_top_two_crossings`) — a coincidence of two choices, not a
derivation of either. The models are the model-theoretic minimum (the premise data of the block as
fields); a freeness proof against a fully formalised QOU class does not exist in the corpus, and
none is needed: no axiom has a field that reads a knot's crossing number.

## 5. Verdict on (B): **reduces** to `g(K) ≤ 4` on the particle knots; that bound is **free**, and (B) is **idle** in every N76 row

| Theorem | Content |
|---|---|
| (existing) `QOU.Torsion.torus_knot_generators` | (B) ⇔ `g(K) ≤ 4` (algebraic half in Lean, topology cited) |
| `genus_unbounded` | `T(2, 2G+3)` is a coprime torus knot of genus `G + 1` for every `G` |
| `t_2_11_off_bring` | `T(2,11)` has genus 5 and is not among the six |
| `genus_eq_four_iff` | among **all** coprime `2 ≤ m < n`, genus 4 ⇔ `(2,9)` or `(3,5)`; no bound assumed |
| `genus_four_pair_ignores_dictionary`, `two_dictionaries_same_pair` | any set of torus knots containing both genus-4 knots has the same genus-4 part; the six of `M₀`, with or without `T(2,11)`, give the same pair |
| `n76_verdict` | bundle of the above |

- **Reduction.** By part 2 of `prop:torus-knot-generators`, (B) is exactly the bound `g(K) ≤ 4`.
- **Not forced; false if read for all knots.** Axiom S0 gives a Hecke strand `V` of degree 2; every
  word `σ^n` on two copies is a morphism of the braided category, and its closure `T(2,n)` is
  evaluated by the trace. `genus_unbounded` gives such knots of every genus. So "every knot of the
  category lies on `M₀`" fails in every Standard Model; (B) can only be a restriction on which knots
  the dictionary (N26, N12) names as particles. As such it is free: two dictionaries, the six of
  `M₀` and the six plus `T(2,11)`, satisfy the same axioms and differ only there.
- **Idle.** (A) can be stated with no surface: "the torus knots of genus 4" is a well-defined pair
  among all torus knots (`genus_eq_four_iff`). No number in the N76 rows changes if (B) is dropped.
  (B) does supply the *motivation* for the number 4 (= `g(M₀)`, and the surface itself is forced by
  the `S₅` least-genus results), but the motivation is not used by any computation.

"No derivation exists" is not claimed for either: (A) and (B) are proved independent of the
premises, which is stronger.

## 6. Rows that would change

The 15 ACCURACY rows that name N76 (5 on N76 alone):

| Line on main | Row | Other choices |
|---|---|---|
| 24 | Fine-structure constant 1/α (Form C) | — |
| 841 | Fine-structure α⁻¹ (2-loop Bloch-B₃ Form C) | — |
| 842 | Fine-structure α⁻¹ (Schwinger Form B) | — |
| 843 | Rydberg constant (Form C) | — |
| 844 | Rydberg constant (Form B) | — |
| 33, 938, 943 | Water latent heat (three rows) | OHRYD |
| 999, 1000 | Free-neutron lifetime (outer; inner box, 5/3 arm) | AXCAB |
| 1001 | Free-neutron lifetime (shared-G arm) | AXCAB, GSHARE |
| 1003 | Triton K₃ mirror half-life | AXCAB |
| 1004 | ¹³⁷Cs first-forbidden half-life | AXCAB |
| 1024 | Triton half-life (D-state + Δ MEC) | AXCAB, TRITMEC |
| 1260 | ⁸Be Gamow width | BALL |

Under options 1 and 2 below no number and no status moves: the rows stay Selected on N76; only the
N76 text, the last sentence of `prop:torus-knot-generators`, one sentence of
`prop:em-coupling-projection` and the `GENUS4` label in `scripts/selected_choices.py` (if the name
changes) would be edited. Under option 3 every one of the 15 rows becomes a family.

## 7. Card the owner would face

*"N76 bundles two assumptions. (A), which two integers set α, is proved free: the same premises admit (9,10), (7,8) or (2,3). (B), that particle knots lie on Bring's surface, is just g ≤ 4, is not forced, and no N76 row uses it. How should N76 read?"*

1. **Name (A) free, drop (B) from N76 (Recommended).** N76 says "the crossing numbers of the torus
   knots of genus 4 are the two integers; proved free (`index_reading_free`)". (B) leaves N76 and
   stays, marked idle for α, as the sentence in `prop:torus-knot-generators` (where N12's window
   also uses it). No number or status moves; count stays 13.
2. **Name both free, keep N76 as is.** Add "proved free" with the Lean names to the N76 row; keep
   (B) inside it. No number moves.
3. **Show the family.** As with `k_H`: the α, Rydberg and downstream rows list the readings (for
   example the 15 crossing pairs of the six knots on `M₀`) with none selected. Fifteen rows lose
   their single value; large downstream change.
4. **Leave as is.** Record this audit only.
