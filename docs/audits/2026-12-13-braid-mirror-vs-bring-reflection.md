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

Probe: `computations/probes/braid_mirror_bring_reflection/braid_mirror_bring_reflection_probe.py`
(exact F₂ bitmasks, under 5 s; output `.out.json` beside it). Lean:
`MathlibExt/HurwitzInversionMirror.lean` (any group, sorry-free, axioms `propext` only).

Setup checks: the complex is 30 vertices, 60 edges, 24 faces and dim H₁(X; F₂) = 8. Every
walk in `optWalkTable` is one of the optimal walks. The reflection c₀ is unique,
c₀ = (0, 1, 4, 3, 2). The B₃-orbit of τ_B has 720 triples. Each triple's class set has
1 to 24 elements.

Each word test is a test on a pair of triples, so a breadth-first search over pairs covers
every word of every length, not only length ≤ 8.

| Test | Prediction | Result |
|---|---|---|
| **P1**, preregistered r(x) = x c₀⁻¹ | holds | **fails at the empty word** |
| P1 with the dart map α(x) = c₀ x c₀⁻¹ (post hoc) | — | holds on all 720 triples |
| **P2**, mirror at fixed τ_B | fails | **fails at the empty word**, so also for length ≤ 8 |
| **P3**, search over τ′ (120 triples of orders 2, 4, 5) | none | **0 work** with r. Post hoc: 0 with α, 0 with no reflection |
| **P4**, Φ∘σ₀ = σ₁⁻¹∘Φ, Φ∘σ₁ = σ₀⁻¹∘Φ | holds | holds (Lean, any group; checked on all 14 400 triples of S₅) |
| P4 orbit question | report | Φ(τ_B) and α(τ_B) both lie in the orbit of τ_B, without conjugation |
| P4 post hoc: κ(β^Φ·Φτ_B) against r_*κ, or against κ itself | — | both fail at the empty word |

**P1 prediction was wrong, and the reason is clear.** r and α differ by left translation by
c₀ (r(x) = c₀⁻¹ α(x)). S₅ acts nontrivially on H₁, so r_* and α_* differ. The walk class
satisfies α_* κ(t) = κ(α t) because α fixes the base dart, keeps the move costs (it swaps
left and right turns, both cost 3), and commutes with the Hurwitz action. The preregistered
r does not satisfy it.

**Why P2 fails at once.** The mirror fixes the empty braid, but κ(τ_B) is not fixed by the
reflection: κ(τ_B), r_*κ(τ_B) and α_*κ(τ_B) are three different classes. A stronger
negative follows from the pair search. The pairs (β·τ_B, β̄·τ_B) form only 720 pairs,
not 720², so the mirror induces a well-defined permutation M of the orbit. The question
is then whether κ∘M = r_*∘κ. That holds on 52 of the 720 triples (172 if we ask only that
the class sets meet). With α it holds on 108 (180 meet). No τ′ does better than 52.

**Answer (rule in §0): no, for this walk construction (scope (a)).** The braid mirror does
not act on the dart-walk classes as Bring's reflection, at τ_B or after any fixed change of
triple. What does hold:

1. The reflection acts on the walk as a change of triple, by α, and α(τ_B) is in the braid
   orbit of τ_B.
2. Inversion Φ intertwines the Hurwitz action with mirror-then-swap. That is an exact group
   identity, and on monodromy triples it is the standard complex-conjugate dessin.

So the identification the coordinator asked about exists one level up, on triples. The
mod-2 walk class, which depends on the optimal-walk atlas, does not carry it. This does not
link the √−1 torsor of the mirror's lifts (E3) to Bring's orientation bit.

## 2b. Triple level (post hoc, not preregistered)

Run after the answer above, on the owner's "continue". The mirror's permutation M of the
720-triple orbit was compared with 600 structured maps. Each map is conjugation by one of the
120 darts h, composed with one of: nothing, α, Φ, Δ∘Φ, or Δ∘α (Δ is the half twist).
Exactly one map matches on every triple:

  **M = conj(flipA·c₀) ∘ Δ ∘ Φ**,  with flipA·c₀ = (1, 0, 4, 3, 2).

Lean (`deltaPhi_s0`, `deltaPhi_s1`, any group): Δ∘Φ intertwines each generator with its
inverse, so it is the braid mirror on triples. Conjugation commutes with the Hurwitz action.
The probe's search only fixes which h lands on τ_B.

Further facts about M:
- M is an involution with 32 fixed triples.
- M commutes with α.
- No map of the form conj ∘ α, or conj ∘ Δ ∘ α, matches. So on triples the mirror is the
  complex-conjugate dessin (inversion Φ) up to the half twist and one inner conjugation by an
  element that contains c₀. It is not Bring's reflection α.

Reading: the mirror is an anticonformal operation on the cover (inversion of monodromy is
complex conjugation, Jones–Wolfart), which is the expected half of a yes. But the walk class
in §2 is not equivariant for it, so the orientation bit in H₁ stays unlinked. A link would
need a class map κ′ with κ′∘Φ = (reflection)_*∘κ′. Building that is a new construction, not
a test of the existing one.

## 2c. Why the walk class cannot see the mirror (post hoc)

Probe: `walk_class_decomposition_probe.py` (output `.out.txt`). Each row counts the triples t
in the orbit of τ_B where the class set of f(t) equals the action applied to the class set of t.

| Map f | Compared with | Equal | Sets meet |
|---|---|---|---|
| one Hurwitz move (any of the four) | identity | 92 / 720 | 182 |
| Δ | identity | 84 / 720 | 180 |
| Φ | identity | 0 / 720 | 96 |
| conj(flipA·c₀) | left translation | 0 / 720 | 72 |
| α | α_* | **720 / 720** | 720 |

So the walk class is **not a braid invariant**: a single generator changes it on 628 of the
720 triples. It is a function of the triple that depends on the optimal-walk atlas. It also
does not follow conjugation, because the walk is based at the identity dart. The only symmetry
it carries exactly is α, which keeps the base dart and the move costs.

So the question "does the mirror act as the reflection on the walk" is not well posed for
this κ: no braid operation, mirror or not, acts on it. The union of class sets over the whole
orbit (206 of the 256 classes) is α-invariant and not r-invariant.

A class that could carry the mirror has to be braid-invariant to begin with. One option is a
class of the Hurwitz cover itself, the 720-sheeted orbit over the braid group, rather than of
an atlas walk on Bring. That is a new construction and needs the owner's call.

## 4. Preregistration II: braid monodromy on the Hurwitz cover (owner chose "build it", 2026-12-13)

Committed before any computation for this part.

**Object.** Let S ⊂ B₃ be the stabiliser of τ_B. Its index is 720, the orbit size. Each β ∈ S
gives a Hurwitz automorphism φ_β of the free group on x₀, x₁, x₂. It fixes x₀x₁x₂ and satisfies
τ_B∘φ_β = τ_B, so it lifts to the (2,4,5) cover X → P¹ with monodromy τ_B, which is Bring's
surface. That gives ρ: S → GL(H₁(X; F₂)). This is the braid-monodromy representation on the
Hurwitz cover. Unlike the atlas walk, it is functorial in β by construction.

Concretely, X has these cells:
- vertices S₅;
- edges (v, i) from v to v·τᵢ, where i = 0, 1, 2;
- 2-cells: the 120 lifts of x₀x₁x₂, plus the puncture fillings x₀², x₁⁴, x₂⁵ (60 + 30 + 24).

A check that must pass: χ = −6, so dim H₁ = 8.

A move s from t to s·t gives a chain map C(X_{s·t}) → C(X_t), sending the edge (v, i) to the
lift at v of φ_s(xᵢ). Composing these along a loop of the orbit's Schreier graph gives ρ on the
Schreier generators of S.

**Mirror.** m(σᵢ) = σᵢ⁻¹ preserves S (§2b: M fixes τ_B). So ρ(m γ) is defined.

**Bring's reflection on X.** Take g = c₀, which satisfies g τ₀ g⁻¹ = τ₀⁻¹ and g τ₁ g⁻¹ = τ₁⁻¹.
Set R₀: vertex v ↦ g v g⁻¹, and send the edge (v, i) to the lift at R₀(v) of ψ(xᵢ), where
ψ(x₀) = x₀⁻¹, ψ(x₁) = x₁⁻¹ and ψ(x₂) = x₁x₀. Deck maps L_k commute with ρ, so every
anticonformal map L_k R₀ gives the same conjugation.

**Predictions.**
- **P5:** dim H₁ = 8, and ρ commutes with the deck group S₅. *Holds.*
- **P6 (the link):** ρ(m γ) = R₀ ρ(γ) R₀⁻¹ for every Schreier generator γ. *Prediction:
  holds.* Complex conjugation on a Hurwitz space acts on braid monodromy through the
  anticonformal involution of the fibre (Fried–Völklein 1991).
- **P7 (control):** ρ(m γ) = ρ(γ) for every γ. *Prediction: fails.* If both P6 and P7 hold,
  the mirror does not distinguish orientation here, and that is reported as such.
- **P8 (non-vacuity):** the size of the image ρ(S), by closure up to 10⁶ elements.
  If the image is trivial, P6 is vacuous.

**Answer rule.** "Yes, the mirror acts as Bring's reflection on the Hurwitz cover" iff P6
holds, P7 fails, and P8 is nontrivial. Then the mirror's action on H₁(X; F₂) is
conjugation by R₀, which swaps the two size-5 S₅-orbits (the orientation bit, E3 §2).

## 5. Results II: the Hurwitz cover gives no class at all

Probes: `hurwitz_cover_monodromy_probe.py` (F₂) and `hurwitz_cover_monodromy_modp_probe.py`
(F₇; 7 is prime to |S₅|, so signs are visible). Both are exact.

| Test | Prediction | Result |
|---|---|---|
| P5: dim H₁ = 8 (χ = −6), ρ commutes with the deck group | holds | holds, over F₂ and F₇ |
| P6: ρ(m γ) = R₀ ρ(γ) R₀⁻¹ | holds | holds on all 721 Schreier generators, **but vacuously** |
| P7 (control): ρ(m γ) = ρ(γ) | fails | **holds**, also vacuously |
| P8: size of ρ(S) | report | **1, over F₂ and over F₇** |
| R₀ | — | an involution on H₁, rank(R₀ + 1) = 4 over F₂; it does not commute with deck maps |

**Answer by the rule in §4: no, and vacuous.** ρ is trivial, so the Hurwitz cover carries no
braid-invariant class that the mirror could act on.

**Why it is forced, not an accident of τ_B.** With three branch points on P¹ the Hurwitz space
has dimension 0: triangle covers are rigid (Belyi). The pure mapping class group of the
thrice-punctured sphere is trivial (Farb–Margalit, *A Primer on Mapping Class Groups*, 2012,
Prop. 2.3). So every β ∈ S acts on π₁(P¹ − 3 points) as an inner automorphism, by some h with
τ_B(h) central in S₅, hence τ_B(h) = 1. Conjugation by a loop of the cover acts trivially on
H₁(X°), and so also on H₁(X). This holds over any coefficients and for any triple.

The braid group therefore acts on triangle covers only through the finite set of triples:
the 720-triple orbit, on which §2b shows the mirror is conj(flipA·c₀)∘Δ∘Φ. For a homology
action one needs at least four branch points.

**Even braids (owner's question).** Every braid fixing τ_B is even and pure: the states
(triple, parity) and (triple, permutation) each number 720, so the triple determines both.
So restricting to even or pure braids changes nothing in ρ, which stays trivial.

On the walk class (`even_words_walk_probe.py`):
- Even words reach 360 of the 720 triples.
- No two-letter word preserves the class set: the best, σ₀⁻¹σ₁⁻¹ and σ₁σ₀, do so on 136 of
  the 720 triples.
- The mirror-versus-reflection test on even braids holds on 26 of 360 pairs with r, and 54
  with α.

**Where the orientation link could still live:**
1. On the finite orbit itself, where the mirror is already identified (§2b).
2. On a four-point Hurwitz space, where braid monodromy on H₁ is genuinely nontrivial.
   One example is adding a fourth branch point of order 1, which is not part of the (2,4,5)
   structure. That changes the object and needs the owner's call.

## 7. Preregistration III: the √−1 torsor on the finite orbit (owner chose "Test the finite orbit for the bit", 2026-12-13)

Committed before any computation for this part.

**Objects.**
- G_O: the image of B₃ in Sym(O), generated by the permutations S₀ and S₁ of σ₀ and σ₁
  on the 720-triple orbit O.
- M: the mirror permutation from §2b, an involution with M(τ_B) = τ_B.
- C: the centraliser of G_O in Sym(O). This is the deck group of the orbit's Schreier graph:
  maps β·τ_B ↦ β·y, for each y whose stabiliser equals that of τ_B.
- α: Bring's reflection on triples. It commutes with the Hurwitz action, so α ∈ C.
- T = M·C: the set of all permutations that conjugate S₀ to S₀⁻¹ and S₁ to S₁⁻¹.

**The analogy being tested.** In E3, the mirror on the image of B₃ in SL(2) is conjugation
by J, which has det −1. Its lifts into SL(2) are zJ with z² = −1, and they square to −1, the
image of the full twist. Here the question is whether the finite orbit shows the same shape.

**Facts to report, with no prediction:**
- **F1:** |G_O|, |Z(G_O)|, |C|. Whether α ∈ C (expected by construction), and whether α ∈ G_O.
- **F2:** whether the mirror is inner in G_O, that is, whether T ∩ G_O is nonempty.
- **F3:** if it is inner, the set of squares g² for g ∈ T ∩ G_O. These are central in G_O.
- **F4:** whether α is one of those squares.

**Answer rules.**
- "The finite orbit carries a √−1 torsor" iff F2 holds and every implementer squares to one
  and the same nontrivial central element. This is the zJ shape.
- "It is linked to the orientation bit" iff, in addition, that central element is α: the
  square root of the reflection implements the mirror.
- Otherwise the answer is no, scope (a), for this orbit.

## 8. Results III: the mirror is outer on the orbit's braid group

Probe: `finite_orbit_torsor_probe.py` (sympy Schreier–Sims, exact; about 35 s).

| Fact | Result |
|---|---|
| F1: \|G_O\| | 1 119 744 000 000 = 2¹⁵·3⁷·5⁶; transitive; S₀ and S₁ have order 40, and S₀S₁ has order 3 (the full twist acts trivially) |
| F1: \|Z(G_O)\| | 1 |
| F1: \|C\| | 120, a group of order 120 |
| F1: α | α ∈ C, as expected, and α ∉ G_O; α has order 2 |
| F1: M | M ∉ G_O |
| F2: is the mirror inner? | **no**: none of the 120 elements of T = M·C lies in G_O |
| F3, F4 | not applicable (no implementers) |

**Answer by the rule in §7: no zJ-shaped √−1 torsor on the finite orbit, and no link to the
orientation bit (scope (a)).**

What the computation does show is that the mirror is an **outer** automorphism of G_O. It is
not inner even after correcting by any element of the deck group C, and C contains Bring's
reflection α. In the SL(2) picture of E3 the mirror becomes inner once √−1 is chosen. On the
finite orbit there is no such element to choose: G_O has trivial centre, so there is no
"−1" for a square root to land on. The full twist, which plays the role of −1 in SL(2),
acts trivially on triples.

So the √−1 torsor of E3 lives in the linear (SL(2), Hecke) picture. Bring's triangle-cover
data do not see it: not the walk classes (§2c), not homology (§5), not the finite orbit (§8).

## 6. What this does not exclude

- A different walk construction, for instance one that symmetrises over the turn
  orientation, or the homology of the monodromy loop itself rather than of an atlas walk,
  could be equivariant. The test above uses the walk as defined in
  `HurwitzDartWalkAndChevalleyWeilA5.lean`.
- The triple-level statement (Φ, and α(τ_B) ∈ B₃·τ_B) is untouched. The link via Hurwitz
  spaces (Fried–Völklein) runs through it.
