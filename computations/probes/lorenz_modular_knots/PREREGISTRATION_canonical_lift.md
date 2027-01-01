# Preregistration 2: canonical-lift volumes, Vol(T¹S_mod ∖ K) = Vol(S³ ∖ (K ∪ trefoil))

Bean: `qou-lz8b`. Written and committed before any code for this part exists.
Same branch and probe directory as preregistration 1.

## Question

Ghys: the unit tangent bundle of the modular orbifold is S³ minus a trefoil T,
and the modular template is the Lorenz template sitting in S³ ∖ T. So a modular
knot K (Lorenz word w) has two complements:

- S³ ∖ K, which preregistration 1 measured (hyperbolic only for 4 of 410 words);
- T¹S_mod ∖ K = S³ ∖ (K ∪ T), the canonical-lift complement, which is hyperbolic
  for every closed geodesic (every closed geodesic on the modular orbifold fills it;
  Foulon–Hasselblatt, as cited in Brandts–Pinsky–Silberman and Hui–Rodríguez-Migueles).

This part measures the second one for every Lorenz word with 2 ≤ n ≤ 11 letters.

## Construction (from the literature, not guessed)

The trefoil's position is Figure 1 of Brandts–Pinsky–Silberman, arXiv 1705.04760
(after Ghys 2007): T passes once upward through each ear hole of the Lorenz
template; above the template one arc leaves each hole; the two arcs meet beside
the right ear, make three half-twists, and return below the template to the
other hole. Each strand of K crosses T over and then under at the left ear.

The probe builds the template, the orbit and T as 3D polygons, projects them,
and reads a PD code for SnapPy. The handedness of the three half-twists is not
legible in the figure, so it is fixed by V0 below, not by matching any volume.

## Validation gates (if any fails, stop and report; no volumes are reported)

- **V0 chirality.** For exactly one handedness of the twist, T alone is the
  trefoil of the same chirality as the Lorenz trefoil built by the same code
  (word xxyxy). Reason: both are positive braids in the same oriented S³ (T is
  the link of z³ = w²; Lorenz knots are positive braids). That handedness is used
  everywhere after.
- **V1 literature anchor.** For w = xy (the LR geodesic) the complement is the
  Whitehead link complement (Eldar–Fahima, arXiv 2407.05343, §5, citing their
  ref. [16]); SnapPy must identify it or give volume 3.66386237670888 to 10 digits.
- **V2 Ghys linking.** lk(K_w, T) = ±(#x − #y) with one global sign for all words
  (Ghys: the linking number is the Rademacher symbol; for words in the positive
  generators it is the difference of the exponent sums).
- **V3 boundary orbits.** The boundary orbits x and y of the template are
  meridians of T: K_x ∪ T and K_y ∪ T are the trefoil plus a meridian (not hyperbolic).

## Predictions

- **Q1.** Every word other than the powers of x or y gives a hyperbolic
  complement (filling, as above).
- **Q2.** Dehn filling (Thurston): for each of the 4 hyperbolic Lorenz knots,
  Vol(S³ ∖ K) < Vol(S³ ∖ (K ∪ T)).
- **Q3.** Hui–Rodríguez-Migueles (arXiv 2308.12847, Thm 4.11): Vol ≤ 12 v_tet (p² + 3p + 2),
  with p the word period (number of xy blocks). A theorem, so a check on the
  construction; prediction: no violation.
- **Q4.** Brandts–Pinsky–Silberman Example 5.1: the family xᵃyᵇ has bounded volume.
  Prediction: over xᵃyᵇ with a + b ≤ 11 the volume stays below 2 × Vol(Whitehead) = 7.33.
- **Q5.** Across all words, Spearman(geodesic length, volume) > 0.5.
- **Q6 (exploratory, no prediction).** Which volumes coincide with corpus volumes
  (Vol(4₁) = 2.02988, Borromean 7.32772, 8₁₈ 12.0461): report matches to 8 digits only.

## Precision

SnapPy volumes in high precision (ManifoldHP), reported to 12 significant digits;
identification to census manifolds via `identify()`. Volumes are measured values:
none of them enters any Lean statement or content-block proof.
