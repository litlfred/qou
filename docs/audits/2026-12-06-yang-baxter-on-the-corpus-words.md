# Where Yang–Baxter shows up on each corpus knot/particle word (2026-12-06)

Follow-up to `2026-12-05-s5-five-fold-action-braids-suq2.md` (Parts E, F, H, N). Asked by the owner: "How do we see the Yang-Baxter on each of the knot/particle operators?" Scope (a); diagnostic; nothing wired.
Probe `computations/probes/s5_averaging/yb_word_table_probe.py`, output `yb_word_table_out.txt` (mpmath 50 digits, no float()).

## Literature and corpus first
Corpus: Hecke–skein convention AGENTS.md §7a (σᵢ−σᵢ⁻¹ = q−q⁻¹, eigenvalues q and −q⁻¹); parts E/F/H of the S5 audit (2-dim block, ratios 1, −q², −q⁻²). Morrison's thesis (arXiv 0704.1503) was read only by keyword search of its extracted text (uploaded by the owner, not in the library). The searched text shows the quantum-group relation [Xᵢ⁺,Xⱼ⁻] = δᵢⱼ(Kᵢ−Kᵢ⁻¹)/(q−q⁻¹) in the standard U_q(sl_n) form; the thesis's skein relation and crossing normalisation were **not read**, so the claim that its skein convention matches the corpus σ convention is **UNVERIFIED** (an earlier chat message said it matched; that overstated what was read). Quark and lepton words other than those below were not located in a single list and are not tabulated.

## What Yang–Baxter is on a word
In a braid word, YB is the braid relation σ₀σ₁σ₀ = σ₁σ₀σ₁ (B₃). It only has content where a word contains a consecutive σᵢσᵢ₊₁σᵢ-type factor or can be rewritten into one. In the 2-dimensional block of H₃(q) (σ₀ = diag(q, −q⁻¹), σ₁ = Fσ₀F, F² = 1) the relation holds exactly for every q (residual about 1e-51 at all five points tested), and it fixes the eigenvalue ratio of σ to {1, −q², −q⁻²}.

| word | YB content | 2-dim block trace at proton q₀ | at q² = ζ₅ (Fibonacci-type) |
|---|---|---|---|
| electron σ₀σ₁σ₀ | **literally** the left side of the braid relation; it is the half-twist Δ ∈ B₃ (Δ² = (σ₀σ₁)³ is central) | exactly 0 | 0 |
| photon term σ₀σ₁⁻¹ | no triple; mixed-sign pair. YB enters through the pair (σ₀,σ₁), not through the word | −1.0437 | 0.3820 = φ⁻² |
| Borromean core V³ = (σ₀σ₁⁻¹)³ | no σᵢσᵢ₊₁σᵢ factor; YB used only when reducing to normal form (σ₀σ₁⁻¹ is not a Garside half-twist) | 1.9942 | −1.0902 (and 10.0902 at the conjugate) |
| trefoil σ₀³ | none: one generator, B₂; YB is vacuous | 0.6363 | −1.9021 i |
| Hopf σ₀² | none (same) | 2.0437 | 0.6180 |

Observations (each exact or measured here):
- The electron's trace vanishing restates the earlier electron (2,1)-block character 0 result (same fact, now explained: Δ is a half-twist). It is not a numerical accident: Δ² is scalar, so Δ has eigenvalues ±√(scalar) and trace 0 in any irreducible 2-dim block. It is the one corpus word that is a *pure* YB word.
- At the real q₀ the ratio −q² = −1.2321 is real negative, so σ has two real eigenvalues of opposite sign and the YB data is a Hecke (non-unitary-braid) one. At q² = ζ₅ᵏ the ratio is −ζ₅ᵏ, a primitive 10th root of unity: the YB data is a unitary braid representation (Fibonacci/Yang–Lee and mirrors), with the golden pentagon point a² + a = 1 at k = ±1 (a = 1/[2]).
- Words in B₂ (trefoil, Hopf) never test YB; any YB statement about them must come from the 3-strand embedding or from the Hecke relation, not from the braid relation.
**Not done:** 4-strand and higher YB (Zamolodchikov tetrahedron needs a 2-category, not in the corpus); the corpus nucleon and quark words beyond Borromean; full-category (not 2-block) YB.
