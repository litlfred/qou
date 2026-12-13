# Does the braid mirror act on the Hurwitz dart walk as Bring's reflection?

Follow-up to E3 (PR #14207, issue #14203). If yes, the √−1 torsor of the mirror's lifts
to SL(2) would be tied to Bring's orientation bit (the pair of size-5 S₅-orbits on
H₁(X; F₂) that complex conjugation exchanges).

## 0. Preregistration (committed before any computation)

**Objects.** Darts = S₅; the {5,4} map with `rotS`, `flipA`, `faceL`
(`HurwitzDartWalkAndChevalleyWeilA5.lean`). The walk of a braid word β on a triple
τ = (a, b, c) with abc = 1 is `fullClosedWalk β τ`: optimal walks to the three
entries of β·τ and to the inverse of their product. Its class κ(β·τ) ∈ H₁(X; F₂)
depends only on the image triple β·τ; for some triples it also depends on the walk
table, so κ is taken as the **set** of classes over all optimal walks. Base
τ_B = `tauBring` = (flipA, rotS, faceL⁻¹).

**Bring's reflection.** r(x) = x c₀⁻¹ on darts, where c₀ rotS c₀⁻¹ = rotS⁻¹ and
c₀ flipA c₀⁻¹ = flipA (E3 probe: it is complex conjugation, the unique
anticonformal automorphism commuting with S₅). Write α(g) = c₀ g c₀⁻¹ and r_* for
its action on H₁.

**Braid mirror.** β̄: every σᵢ^{±1} replaced by σᵢ^{∓1}.

**Tests and predictions** (words: all words in σ₀^{±1}, σ₁^{±1} of length ≤ 8):

- **P1 (reflection = change of triple).** r_* κ(β·τ) = κ(β·α(τ)) for all β, as sets.
  *Prediction: holds.* Reason: α fixes the base dart, fixes the straight step and
  the U-turn, swaps left and right turns, so it carries optimal walks to optimal
  walks, and α commutes with the Hurwitz action.
- **P2 (mirror at a fixed triple).** κ(β̄·τ_B) = r_* κ(β·τ_B) for all β.
  *Prediction: fails* (some β gives disjoint sets). The mirror changes the braid,
  the reflection changes the triple.
- **P3 (mirror with a fixed change of triple).** Is there a triple τ′ (searched over
  all triples with entries of orders 2, 4, 5 and product 1) with
  κ(β̄·τ′) = r_* κ(β·τ_B) for all β? *No prediction.* This is the honest form of the
  question: a yes means the mirror is the reflection up to a fixed relabelling.
- **P4 (inversion).** The literature identifies the complex-conjugate dessin by
  inverting the monodromy generators (Jones–Wolfart 2016; Girondo–González-Diez
  2012). On triples, Φ(a, b, c) = (c⁻¹, b⁻¹, a⁻¹) satisfies Φ∘σ₀ = σ₁⁻¹∘Φ and
  Φ∘σ₁ = σ₀⁻¹∘Φ (Hurwitz moves). *Prediction: holds as a group identity* (Lean,
  any group). Report whether Φ(τ_B) and α(τ_B) lie in the B₃-orbit of τ_B, up to
  simultaneous conjugation.

**Answer rule.** The coordinator's question is "yes" iff P2 holds, or P3 finds a τ′
that works for every word, or P4 plus an orbit relation gives a word-independent
identification. Otherwise "no" (scope (a): for this walk construction).

## 1. Literature

- Hurwitz action of the braid group on tuples with product 1 and its role as braid
  monodromy: Völklein, *Groups as Galois Groups* (1996) Ch. 9–10; Fried–Völklein,
  *The inverse Galois problem and rational points on moduli spaces*, Math. Ann. 290
  (1991). Complex conjugation on Hurwitz spaces acts on branch-cycle descriptions
  by inverting generators (with a reordering for real branch points), loc. cit.
- Dessins: the complex-conjugate dessin has monodromy (x⁻¹, y⁻¹); a regular dessin
  is reflexible iff an automorphism of the group inverts both generators.
  Jones–Wolfart, *Dessins d'Enfants on Riemann Surfaces* (2016) §§2–3;
  Girondo–González-Diez, *Introduction to Compact Riemann Surfaces and Dessins
  d'Enfants* (2012) Ch. 4. Bring's {5,4} map is reflexible (the E3 probe found c₀).
- Not held in `library/` (arXiv unreachable here); cited from the standard texts.

## 2. Results

*(filled after the run)*
