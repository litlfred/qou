# Three selected choices attacked (thread "Derive the missing strong binding"), Jan 1 2027

Lean files `QOU/Nuclear/StarHomogenisationPairChoice.lean` and `QOU/Nuclear/OctahedronTriangulationHinges.lean` compile on Lean 4.35 with Mathlib only, no `sorry`, standard axioms. No measured value enters any proof, nothing is fitted, no number or page changes. Lean-only PR opened on the owner's card tap 20:28:37Z 2027-01-01 ("Open the Lean PR").

## 1. Nuclear length 3/2 (N47): the layer-spacing law does not supply it

The law (`conj:layer-spacing-law`, restated layer-averaged in #20370) is the family `12 a(A) = c0 + (L(A)+2) w` with `c0, w` free. Its radius instance (`w = 0`, `c0 = 4 ε_F(d)`) holds at every spacing `d`, and its fixed-spacing instance (`c0 = 0`) names no length at all. So the law adds no premise that fixes `d`, matching #22573 (models at every spacing).

A length appears only if one adds two things: the scored unit `w = E0 [3]_q` (itself a choice, not derived) and the premise that the two instances meet at `n = 2` (`4w = c0`). Then `ε_F(d) = w`. Evaluating this for comparison only gives `d ≈ 2.49 λ̄_π`, not 3/2, so those two choices conflict with N47 rather than supply it. Verdict: no route through the layer law. N47 stays a named choice.

## 2. Star-homogenised binding: one part is forced, one smaller choice is left

`StarHomogenisationPairChoice.lean`.
- **Forced:** a radial star is an orbit of the point group. In any invariant state the occupation is the same on every star site, `s · n = k` (`orbit_occupation_const`, `occupation_of_invariant`). The uniform fractional occupancy is a theorem.
- **Choice left:** the code (`computations/probes/radial_star_qalpha_and_prolate_wkb_probe.py`, `precompute_portcap_star_polynomials`) weights every edge, face, tetrahedron and hinge by **products of independent site occupations**. The average over placements of exactly `k` nucleons gives `k(k-1)/(s(s-1))` for a pair instead (`placement_average_pair`: `C(s+2,k+2)(k+2)(k+1) = C(s,k)(s+2)(s+1)`). The two agree only on an empty or full star: `k²(s-1) - k(k-1)s = k(s-k)` (`product_ne_placement_average`). Both are invariant under every permutation of the star, so symmetry alone cannot choose.
- **Consequence:** the product weights do not describe `k` nucleons. The second moment of the count is `k² + k(s-k)/s`, not `k²` (`second_moment_product`, `second_moment_placement`). They are a mixture of nucleon numbers.
- **Verdict:** the choice shrinks from "star-homogenised binding" to "the many-site occupation of the partly filled star". Taking the placement average is the number-conserving option; it is unique if the star's full permutation symmetry is assumed, which the point group does not give. Rescoring the rows with the placement average would change numbers, so it needs Carl's tap and a preregistration.

## 3. Colour-tube weight, four hinges: the 4 depends on the triangulation

`OctahedronTriangulationHinges.lean`. The weight is `w_tube = 4 w_hinge`: the octahedron is cut along one polar chord into 4 tetrahedra with 4 inner faces (the hinges). The cone cut (a centre vertex joined to the 8 faces) is a triangulation with the same 8 boundary faces (`polarCut_boundary`, `coneCut_boundary`) and 12 inner faces (`polarCut_inner_card`, `coneCut_inner_card`). So `(inner faces) · w` is `4w` on one and `12w` on the other (`hinge_weight_depends_on_cut`). The Turaev–Viro state sum does not depend on the triangulation (Turaev–Viro 1992), so the factor 4 is not a Turaev–Viro quantity. The Turaev–Viro value of a bonded octahedron is already known (PR #15447): `[2]^12`, zero cell energy.

Verdict: the "four hinges" reading is not derivable from the Turaev–Viro picture it cites. What is left is a choice of triangulation (one diagonal out of three, no inner vertex). The Turaev–Viro-consistent cell energy is zero.
