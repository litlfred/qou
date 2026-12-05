# g_A as the n–p folding constant: what is derived, what is not (2026-12-05)

Thread "Test g_A as n–p folding constant". Pre-registration `computations/probes/axial_qwe/PREREGISTRATION.md`;
producer `axial_qwe_probe.py`, output `result.txt`; Lean `QOU/StandardModel/AxialVectorCoincidence.lean`
(lean-direct exit 0, `-DautoImplicit=false`, axioms propext/choice/Quot.sound only).

## Literature first
The q-Wigner–Eckart theorem for `U_q(sl_2)` rank-one tensor operators (Rosso; Biedenharn–Lohe;
Kirillov–Reshetikhin q-CG) gives `⟨j m|T^1_0|j m⟩ = CG_q · R`, with a q-CG factor that depends on `m`.
Corpus searched: `docs/audits/` shared-coupling and magnetic-moment audits, probe `magnetic_moment_definition`
(tests A, F, G), PRs 10904/10937. The classical quark-model `g_A = 5/3` and lattice definitions
(isovector axial charge at q² = 0) were not re-derived.

## Results
1. **Axial = vector is definitional (Derived, trivial).** `Σσ_zτ_3 = 2·Σ(τ_3/2)σ_z` as one matrix
   (`axial_eq_two_isovector`). Equal on every state, so it is no evidence that the physical axial and
   vector currents agree and cannot separate the 5.22 % gap. Where it "fails": nowhere; it is empty.
2. **Spin-up element is not an invariant (Derived numerically, 50 digits, not Lean).** For the rank-projected
   S′ and G′ on the q-CG proton, `up/down = −q⁻²` to 2e-50, in both isospin conventions. The m-independent
   quantity is the reduced element (`q·up`): S 0.994581, G 1.472566 (primary) or 1.783357 (secondary).
   `G(q) = 3 − 4/[3]` is the undeformed operator's spin-up element (checked 1.685813), not a reduced element.
3. **Rank-one operator does not return G(q) (Negative, scope a; already test A).** Projected g_A is 0.9986
   (primary) or 1.2093 (secondary), not 1.2689.
4. **`[5]/[3]` is not G(q) (Derived, Lean).** `[5] − 3[3] + 4 = h²(q²+q⁻²)` (`qint5_sub_G`).
5. **Depletion as a q-weight (Derived, Lean).** `[2]² = [3] + 1`, so `d = [3]/([3]+1)` is the q-weight of the
   triplet channel in `V⊗V` and `1 − d = 1/[2]²`. This is a reading of the existing d, not a derivation of
   why g_A carries it.

## Not done
The folding word `V0³V3²V4` was not evaluated: the word's operator on the nine-strand space and the
n↔p matrix element are not defined by an existing producer, and defining one is new mathematics. So
"g_A is that word's coupling" is **open (Conditional at best)**. The missing inputs are (a) a rank-(1,1)
q-tensor operator whose reduced element equals G, (b) the reason the weak vertex picks the triplet weight d.
Nothing here selects a form by its score against the measured g_A.
