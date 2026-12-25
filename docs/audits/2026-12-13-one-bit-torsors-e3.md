# E3: are three chiral ℤ/2 choices one torsor? (issue #14203)

Sub-gap E3 of the structural-gaps synthesis (#14199, PR #14200). Owner direction
2026-12-13 21:27Z: *"try to work on braided monoidal for many... it is
clearer/cleaner"*.

## 0. Preregistration (written and committed before any computation was run)

**The three bits.**

- **(a) Chiral root.** The two roots q, q⁻¹ of t² + d t + 1 (d = −[2]). A torsor
  under `IdemGroup` when d² − 4 is a unit (`QuadraticRootTorsor.lean`, PR #14184).
- **(b) Colour 3 vs 3̄.** The sign of i in Furey's colour action: the triplets for
  i and −i are inequivalent (`intertwine_conj_eq_zero`, PR #14194). As a set this
  is the root set {i, −i} of x² + 1.
- **(c) The A₅-breaking bit on Bring.** Two readings, both from the vacuum-loop
  audit §8 (PR #14117):
  - (c1) a non-zero class in H¹(X; ℤ/2), X = Bring's curve, which must break A₅
    because H¹(X; ℤ/2)^{A₅} = 0 (hand argument, not Lean-checked);
  - (c2) the pair of rulings of the quadric carrying the canonical model
    (`BringQuadric.lean`, Gram matrix I + J on Σxᵢ = 0, det 5): odd permutations
    swap the rulings, A₅ fixes each.

**Hypothesis H0 (one torsor).** There is a group Γ acting on the bits through
structure already in the corpus or the literature, with a Γ-equivariant bijection
between (at least two of) the bit sets. No comparison map may be defined to agree.

**Tests and predictions.**

- **T1 — common Galois group.** Each of (a), (b), (c2) is the set of geometric
  points of a quadratic étale algebra over the common base k = ℚ(d), d generic
  (transcendental; no value of q₀ is used). Γ = Gal(k̄/k). Quadratic torsors are
  classified by H¹(k; ℤ/2) = k×/k×² (Kummer), with classes: (a) [d² − 4],
  (b) [−1], (c2) [disc] = [5] (rank-4 form, disc = det). H0 holds for a pair iff
  the classes agree.
  *Prediction:* the three classes are distinct and independent in k×/k×²
  (Galois group (ℤ/2)³), so H0 fails at generic d. Merges can occur only at special
  values of d: [d² − 4] = [−1] (e.g. d = 0, q = i) or [d² − 4] = [5] (e.g. d = ±3,
  q + q⁻¹ = ±3).
- **T2 — braided-monoidal operations.** Mirror M: C ↦ C^rev (braiding c ↦ c⁻¹₂₁);
  duality D: W ↦ W*. *Prediction:* M inverts the eigenvalues of c_{W,W} (moves
  (a)) and keeps W ≅ W as an object (fixes (b)); D keeps the Hecke quadratic of
  c_{W,W} (fixes (a)) and swaps W, W* (moves (b)). Stabilisers differ, so no
  equivariant bijection between (a) and (b) under ⟨M, D⟩. Checked exactly on the
  U_q(sl₃) fundamental R-matrix and its dual (sympy, generic q).
- **T3 — reading (c1).** Orbits of Bring's extended symmetry group (S₅ and an
  anticonformal reflection of the {5,4} map) on the 255 non-zero classes of
  H₁(X; F₂). *Prediction:* no orbit of size ≤ 2. (An orbit of size 2 would have
  stabiliser of index 2, which contains A₅, contradicting H¹^{A₅} = 0.) If such an
  orbit exists, the hand argument of §8 is wrong.

**Pass/fail.** H0 survives a test iff that test finds a merge at generic d.
Every outcome is reported. Lean targets: the Kummer independence of T1 as a
polynomial non-square statement over ℚ[d], and the mirror half of T2 in a general
linear braided category.

## 1. Literature (first)

Not all of this is held in `library/`; arXiv was unreachable from this container,
so items are cited from standard references, flagged where an id was not checked.

- **Kummer / quadratic étale algebras.** Quadratic étale k-algebras (equivalently
  ℤ/2-torsors over Spec k) are classified by H¹(k; ℤ/2) = k×/k×² in characteristic
  ≠ 2; the class is the discriminant. Serre, *Galois Cohomology* I §5; Knus,
  Merkurjev, Rost, Tignol, *The Book of Involutions* §18 (and §29 for étale
  algebras). Our `torsorClassEquiv` (PR #14184) is the Čech form of the same
  classification.
- **Rulings and the discriminant.** For a non-degenerate quadratic form of even
  rank 2m, the two families of maximal isotropic subspaces are defined over
  k(√disc), disc = (−1)^m det; they are exchanged by any isometry of determinant
  −1. Lam, *Introduction to Quadratic Forms over Fields*, Ch. V (discriminant,
  Clifford centre); Harris, *Algebraic Geometry*, Lecture 22; Book of Involutions
  §8 (the centre of the even Clifford algebra is k[t]/(t² − disc)).
- **Mirror = Galois twist q ↦ q⁻¹.** For U_q(g), the reverse braiding R₂₁⁻¹
  corresponds to q ↦ q⁻¹: Rep U_q(g)^rev ≅ Rep U_{q⁻¹}(g) (Kassel, *Quantum
  Groups*, Ch. XVII; Chari–Pressley §6.4). The Galois action on (modular) braided
  categories is studied by Davidovich–Hagge–Wang, *On arithmetic modular
  categories* (arXiv id not checked here) and Etingof–Nikshych–Ostrik, *On fusion
  categories* (math/0203060, held in `arxiv-gs-lit`), Galois action on the
  S-matrix. Their setting is the root-of-unity, modular case; T1 uses only the
  generic quadratic fields, so it does not depend on modularity (cf. Alqady
  2603.28970: generic TL is not modular).
- **Duality preserves twist and braiding spectrum.** In a ribbon category
  θ_{X*} = (θ_X)*, and c_{X*,Y*} is the dual of c_{Y,X} (Turaev, *Quantum
  Invariants*, I.1; Bakalov–Kirillov §2.2). So duality cannot move (a).
- **Colour.** Furey 2016 (arXiv:1611.09182 §6): the colour triplet is fixed up to
  the choice of i in ℂ⊗𝕆.
- **Bring.** Dolgachev, *Classical Algebraic Geometry* §5.5 (theta characteristics
  and quadrics); Weber, *Kepler's small stellated dodecahedron as a Riemann
  surface* (Pacific J. Math. 2005) for Bring's {5,4} map.

## 2. Results

All three preregistered predictions held. **H0 fails: at generic q the three bits
are independent.** Probe: `computations/probes/one_bit_torsors_e3/one_bit_torsors_probe.py`
(exact; output `one_bit_torsors_probe.out.json`, runs in under a second).

| | (a) chiral root | (b) colour 3 / 3̄ | (c2) Bring rulings |
|---|---|---|---|
| set | roots of t² + d t + 1 | roots of x² + 1 | two rulings of the quadric I + J |
| Kummer class over ℚ(d) | [d² − 4] | [−1] | [5] |
| moved by mirror M (c ↦ c⁻¹) | yes | no | no (complex conjugation fixes them) |
| moved by duality D (W ↦ W*) | no | yes | — |
| moved by odd permutations of S₅ | — | — | yes (A₅ fixes each) |

### T1 — Kummer classes (held; Lean)

No non-empty product of d² − 4, −1, 5 is a square in ℚ(d), so the Galois group
of ℚ(d)(√(d² − 4), i, √5) over ℚ(d) is (ℤ/2)³ and no two of the three torsors are
isomorphic. Lean: `MathlibExt/QuadraticClassIndependence.lean`,
`quadraticClasses_independent` (sorry-free; axioms propext, Classical.choice,
Quot.sound). The core lemma `sq_ne_C_mul_quadratic_mul_sq` works over any integral domain:
the root multiplicity at a simple root of the discriminant is even on one side and
odd on the other.

**Where they would merge (reported, never used in a proof).** Two classes coincide
only after specialising d. Among integers: d = 0 (q = i, a primitive 4th root of
unity) merges (a) with (b), since d² − 4 = −4; d = ±3 (q + q⁻¹ = ∓3, q = φ² or
its negatives, φ the golden ratio) merges (a) with (c2), since d² − 4 = 5. Both
are far from generic q, and the second ties the root bit to √5, the field of A₅'s
characters. Neither is a value the model uses.

### T2 — braided-monoidal form (held)

On the U_q(sl₃) fundamental R-matrix (9 × 9, generic q, exact): the braiding on
W ⊗ W and the braiding on W* ⊗ W* satisfy the same Hecke quadratic
(Ř − q)(Ř + q⁻¹) = 0, and the dual braiding satisfies the braid relation; the
mirror braiding Ř⁻¹ satisfies (Ř − q⁻¹)(Ř + q) = 0. So:

- **M moves (a) and fixes (b):** it inverts the braiding spectrum and leaves the
  object W (weights εᵢ) alone. (Lean, already in the corpus:
  `BringChiralityBits.hecke_mirror`.)
- **D fixes (a) and moves (b):** W* has weights −εᵢ, inequivalent to W at generic
  q, and its braiding spectrum is unchanged (also true in any ribbon category:
  θ_{X*} = θ_X*, c_{X*,Y*} = (c_{Y,X})*).

Since some group element fixes one bit pointwise and moves the other, neither bit
is an equivariant image of the other (`no_equivariant_surjective_of_fixes`,
`MathlibExt/MirrorLiftSqrtNegOne.lean`). This holds at every q with q² ≠ 1 and
W ≇ W*, including d = 0, where the Kummer classes over ℚ do merge. So the
braided-monoidal separation is stronger than the field-theoretic one: **M and D
are different operations on any ribbon category, and the corpus already has a
name for each (mirror = crossing sign, duality = antiparticle / 3̄).**

### T3 — reading (c1): a single class in H¹(Bring; ℤ/2) (held)

Orbit sizes on the 255 non-zero classes of H₁(X; F₂) (Poincaré duality makes these
the orbits on H¹(X; ℤ/2)):

| group | orbit sizes |
|---|---|
| A₅ | 5, 5, 5, 10, 10, 10, 20, 20, 20, 30, 30, 30, 60 |
| S₅ | the same as A₅ |
| S₅ × ⟨reflection⟩ | 5, 10, 10, 20, 20, 30, 40, 60, 60 |

- No orbit has size 1 under A₅: **H¹(X; ℤ/2)^{A₅} = 0 is now confirmed by
  exact computation**, not only by the hand argument of the vacuum-loop audit §8.
- No orbit has size 2 under any of the three groups. So **a single A₅-breaking
  class is never a two-element orbit of a symmetry**, and reading (c1) is not a
  ℤ/2-torsor at all. Choosing such a class is a choice among at least five.
- The S₅- and A₅-orbits coincide, so odd permutations never exchange two orbits.
  The S₅/A₅ sign acts on H¹ only inside orbits; the A₅-breaking ℤ/2 lives in the
  rulings (c2), not in H¹.
- **New bit found (c3), not preregistered.** The anticonformal reflection (complex
  conjugation; it is the unique anticonformal automorphism commuting with S₅)
  exchanges two of the three size-5 orbits and fixes the third. The pair
  {O₊, O₋} is a genuine ℤ/2-torsor, moved by orientation reversal. Each class in
  O± is fixed by a point stabiliser S₄. Its class under Gal(ℂ/ℝ) is the
  non-trivial one, [−1] ∈ ℝ×/ℝ×², the same as the colour bit's class over ℝ. That
  coincidence is forced (ℝ has only one non-trivial class) and does not give a
  canonical identification: when two ℤ/2-torsors have equal class, the
  isomorphisms between them form a trivial torsor with two rational points, so a
  further rule is still needed to pick one.

### A link that does exist: lifts of the mirror are the √−1 torsor

`mirror_lifts_iff` (Lean, `MathlibExt/MirrorLiftSqrtNegOne.lean`, any ring A,
no matrices): if J is an involution with J S J = S⁻¹ and J T J = T⁻¹ (for the image
of B₃ in SL(2, ℤ) this is `BringChiralityBits.mirror_is_J`), the elements g with
g S = S⁻¹ g and g T = T⁻¹ g are exactly J z with z in the centraliser of S and T.
For A = End(R²) that centraliser is the scalars (standard, not formalised here),
and det(J z) = −z², so the lifts of the mirror to SL(2, R) are z·J with z² = −1:
the set of square roots of −1, the colour bit's torsor (class [−1]). This sharpens
`BringChiralityBits.mirror_is_J` and its mod-5 remark (the mirror becomes inner
exactly when √−1 is chosen). It does **not** merge (a) and (b): the mirror's
action on the Hecke root has class [d² − 4], its lifts have class [−1]. The mirror
carries two different torsors.

## 3. What this changes, and what it does not

- **Named choices.** The three bits stay three choices at generic q. No named
  choice merges. The synthesis's E3 hope ("two or three named choices merge into
  one") is a scope-(b) negative for (a) versus (b) versus (c2), with a proved
  invariant (distinct Kummer classes, and distinct stabilisers under ⟨M, D⟩), and a
  scope-(a) negative for (c1), which is not a ℤ/2-torsor under Bring's symmetries.
- **Bring map.** The Bring map is not defined up to a single bit by this route.
  The only orientation-type bit on Bring's H¹ is the orbit pair (c3). Whether the
  braid mirror induces the Bring reflection through the Hurwitz dart walk, which
  would tie (c3) to the mirror, is **not** established here.
- **Braided-monoidal axis.** The clean statement is T2: in any ribbon category the
  mirror (C ↦ C^rev) and duality (X ↦ X*) are different ℤ/2 operations; one moves
  the braiding spectrum, the other moves the object. Galois action at generic q
  realises the mirror as q ↦ q⁻¹ (Gal(k(q)/k(d))), and the colour sign as i ↦ −i.
- **No measured value** enters any statement. The merge values d = 0, ±3 are
  reported as specialisations only.

## 4. Open follow-ups (beans)

- Does the braid mirror act on the Hurwitz dart walk as the Bring reflection? If
  so, (c3) is the mirror's image on Bring and the orbit pair carries the root bit
  (or the √−1 lift torsor) geometrically.
- Inv(C) for the generic Hecke / TL category: its group of invertible objects, so
  that the Beliakova–Blanchet–Contreras H¹(M; Inv(C)) labelling can be stated at
  generic q (synthesis §8b, row E).
