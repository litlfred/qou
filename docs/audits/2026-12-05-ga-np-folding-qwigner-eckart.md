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

## Addendum: the n↔p relabel element (probe `np_charged_current_probe.py`, `np_result.txt`)
The corpus folding-word record (`beta-final-fold.json`, PR 11081) says n and p share the core word `V0³` and
n→p is the strand relabel d→u, with no fold. So the nucleon-side "folding" element is the relabel element of
the undeformed axial operator, `⟨p↑|Σσ_zτ₊|n↑⟩`, with `n` the normalised q-coproduct isospin lowering of the
q-CG proton.
- Sanity at q = 1: 5/3 (exact).
- At q₀: **1.655342**, against G(q₀) = 1.685813 and [5]/[3] = 1.715159. It is a third value, not either.
  Scan (q = 1.1025, 1.21, 1.44, 2.25): it falls with q while G rises, so it is not G(q) up to a constant.
- Negative (scope a): the relabel element of the undeformed operator does not equal G(q); no closed form
  was identified, and none was searched for by matching the measured g_A. It depends on the coproduct
  convention chosen for the isospin lowering, which the corpus does not fix.
So "g_A is the n↔p relabel element" is, on this operator, a third inequivalent q-version of 5/3.

## Addendum 2: mirror convention, q-Wigner–Eckart on the n↔p pair, and where the operators sit (`mirror_we_probe.py`)
- **Convention is fixed by the mirror postulate.** With the corpus coproduct, `n = Δ(F)_iso p` is fixed by the
  mirror action `T_i = Ř_i^spin ⊗ (Ř_i^iso)⁻¹` (defect 1e-51). The opposite coproduct gives defects 0.72 and 0.68.
  So the relabel element 1.655342 of the previous addendum stands under the postulate. (The postulate is the
  corpus's, from `ga_qcg_state_derivation/RESULT.md`; it is not proved here and not stated in Lean yet.)
- **Do the three q-versions of 5/3 collapse? No (Negative, scope a).** 1.655342 (relabel), 1.685813 (`G`),
  1.715159 (`[5]/[3]`) stay distinct under the fixed convention.
- **q-Wigner–Eckart for the n↔p pair, on the iso-projected rank-one operators.** T₃(n)/T₃(p) = −q² to 12 digits.
  The charged/neutral ratio `⟨p|T₊|n⟩/⟨p|T₃|p⟩` is 1.118024 for the iso-only projected operator and 1.118030
  for the full projected axial operator (difference 6e-6, from p not being a product state). So the projected
  operator has one q-CG function in the n↔p channel: an invariant reduced element exists for it. The undeformed
  operator's ratio is 0.981925, a different number, because it is not rank one.
- **Operator-algebra location (commutator norms with the mirror action, q₀):** undeformed `Σσ_zτ₃`: 1.672;
  projected rank-one `G′`: 0.92 and 1.13; isospin lowering `Δ(F)`: 1e-51. Only the lowering lies in the
  commutant of the braid action. Neither axial operator does.

## Addendum 3: the folding word `V0³V3²V4` read for g_A (negative, scope a)
- **Nucleon core `V0³ = (σ₀σ₁⁻¹)³` is the identity on mirror-fixed states.** In the spin-flavour representation the
  braid generators act as the mirror operators `T_i`, which fix `p` and `n = Δ(F)p` (Addendum 2). So any word in
  `T_i^{±1}`, in particular `V0³`, fixes both. `core_word_fixes` (Lean, `MirrorInvariantNeutron.lean`, lean-direct
  exit 0, no sorry) proves this for generic units with the fixedness as hypotheses. Hence `⟨p|V0³ A₊|n⟩ = ⟨p|A₊|n⟩`:
  the core word contributes weight 1 and **cannot supply g_A or a q-factor on it**.
- **The factor must come from `V3²V4`**, which acts on the lepton strands 3–8 only, and whose placement is the
  conditional C-FW1 (`FoldSlotShift`, no gluing rule in the corpus). It does not act on the nucleon spin-flavour space,
  so it cannot multiply the nucleon element without a coupling rule the corpus does not give.
- **Triplet-channel reading of d.** `d = [3]/([3]+1)` is the weight of the triplet channel in `V⊗V` (PR 11921). Reading it as
  what multiplies the element requires the weak vertex to project a strand pair onto the triplet; no corpus statement says
  the vertex does. Open.
Verdict: the folding word does not determine g_A on the nucleon side; the missing pieces are C-FW1 and a vertex rule.
Nothing here was selected against the measured value.

## Addendum 4: what the weak vertex does to the singlet pair (`pair_channel_probe.py`, negative, scope a)
Question: does `1 − d = 1/[2]²` (the singlet share) follow from a vertex rule, so that `d = [3]/([3]+1)` is fixed without data?
Assertion stated first (`PREREGISTRATION_singlet.md`): the vertex acts on a strand pair through `A₂ = Σσ_zτ₃`, annihilates the singlet, and so couples only to the triplet share `d`.
- **q = 1:** `⟨A₂⟩` is 0 in every channel with a spin singlet or spin-t0 and ±2 only in the charged (t±,t±) channels. The assertion holds exactly.
- **q₀ (corpus coproduct):** charged channels stay ±2, but the singlet–singlet diagonal is 0.0216169 (and −0.0216169 for singlet–t0, +0.0216169 for t0–t0). The q-deformed singlet is **not** annihilated by the undeformed `A₂`. Pre-registered prediction P1 fails at q₀.
- **Reading:** channel weights alone do not fix the element. `d` is a q-trace weight of the triplet channel; nothing here shows it multiplies a proton-state matrix element. A vertex rule (which operator, which state, which trace) is still needed, together with C-FW1 for the lepton strands. Combined with Addendum 3 (V0³ is the identity on mirror-fixed p, n), the corpus does not derive `d` as a weak-vertex factor.
- **Literature (from memory, not freshly searched):** V−A gives `g_A = 5/3` in the non-relativistic quark model; the observed depletion is relativistic lower-component dynamics, not a group-theoretic channel weight. So the triplet reading of `d` is a coincidence-level reading until a vertex rule is derived.
Nothing was selected against the measured value.
