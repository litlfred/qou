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

*(to be filled after the tests run)*
