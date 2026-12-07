# Gluon / meson word selection: pre-registration

Owner: *"how deriv gluon word/meson?"* (relayed by the lead), and on criterion (f) *"i think so... explain
more"*. Parameter-free; no measured mass is an input; nothing is selected by fit.

**Disclosure.** One scoping run of `gluon_meson_selection_probe.py` happened before this file was
committed, to check that the H₄ block computation is feasible. The candidate list and the criteria below
come from the lead's brief and from the light-hadron sibling's corpus digest, both received before that
run. They were not changed after it.

## Candidates (the corpus digest)

- Gluon:
  - G1 σ₀² (Hopf, in B₂; in B₃ written σ₀² or σ₀²σ₁);
  - G2 L₊ = σ₀σ₁ and L₋ = σ₁σ₀;
  - G3 V = σ₀σ₁⁻¹;
  - G4 σ₁ (with σ₀σ₀ = G1);
  - G5 T(2,9) (speculative; not a word);
  - G6 the clasp (not a mass word);
  - G7 no gluon.
- Meson:
  - M1 (σ₀σ₁)²σ₁σ₀ (def:categorical-meson, T(2,5));
  - M2 π± = σ₀^{±2} (Hopf);
  - M5 typed crossings (in the same class as M2);
  - M3, M4 and M7 are labels and channels, not words.

## Criteria (forced only), and what each must show

- (a) The number of closure components equals the number of constituents. A meson is q + q̄, so 2 nonsplit
  components. For the gluon both readings are reported: double line (colour + anticolour), 2 components;
  or a single particle, 1 component. The choice of reading is a named choice.
- (b) Colour content (singlet vs adjoint) from the word. Prediction: not word-level. Every braid word is a
  unit of H_n, so it is nonzero in every Wedderburn block, and block support cannot tell singlet from
  adjoint. Lean.
- (c) Markov / link class (stabilisation principle). Words with the same closure are the same observable.
- (d) The SL₂(ℤ) trace class of the word (F18f). Expected not to be Markov-invariant (F18e).
- (e) The minimal crossing number within the class.
- (f) The gluon as the colour-octet analogue of the photon's affine plane. H₄(q) has two 3×3 blocks,
  λ = (3,1) and (2,1,1). Prediction: the automorphism ψ: T_s ↦ h − T_s (= −T_s⁻¹) swaps them, so no
  ψ-invariant corpus datum can force one. Exact check at q = 2. The Hecke-quadratic and braid
  invariance of ψ goes in Lean.

## Decision rule

A word passing (a), (c) and (e) uniquely, with (b) and (d) non-contradicting, is reported as a candidate
selection theorem. Otherwise the remaining choice is named exactly.
