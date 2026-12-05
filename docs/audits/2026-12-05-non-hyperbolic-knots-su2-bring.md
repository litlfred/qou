# Non-hyperbolic knots on SU(2) = S³ and on Bring's surface

**Status:** PREREGISTRATION (section 4 was written before the probe in section 5 was run). Scope of every negative below is (a), construction-limited, unless a cited invariant says (b).
**Date:** 2026-12-05 · **Thread:** "List non-hyperbolic knots for SU(2) and Bring" · **Asked by:** ofri.
**Nothing is wired. No empirical number enters a proof. No Lean is touched.**

## 1. Question

Which knots and links with zero hyperbolic volume arise (a) on SU(2) = S³, (b) on Bring's curve and its `{5,4}` map with S₅ symmetry, (c) already in the corpus? For each: what replaces the volume, is the corpus proxy `Vol/ħ_q²` zero, and could it be the knot operator that changes at a nuclear shell closure or that labels a generation?

## 2. Literature (read first)

- **Seifert (1933); Burde–Zieschang, *Knots*, ch. 12.** Every Seifert fibration of S³ is, up to isotopy, a (p,q) fibration of the Hopf type: regular fibres are torus knots T(p,q) on the nested tori around the Heegaard torus, with at most two exceptional fibres (cores of the two solid tori, multiplicities p and q). A link whose components are fibres is a *Seifert link*, and its complement is Seifert fibred, hence not hyperbolic. Torus knots and links, their cables of fibres, and the Hopf link are all of this kind.
- **Thurston; Hatcher notes ch. 1.** A complement of a knot in S³ is exactly one of: torus knot (Seifert fibred), satellite (contains an essential torus), or hyperbolic. So "non-hyperbolic" means torus knot or satellite, and satellites (cables, connected sums) have hyperbolic or Seifert pieces glued along tori.
- **Milnor (1968), *Singular points of complex hypersurfaces*; Brieskorn (1966).** The link of the plane-curve singularity `x^p + y^q = 0` is T(p,q); `A_n: x² + y^{n+1}` gives T(2,n+1); `E₆: x³ + y⁴` gives T(3,4) = 8₁₉; `E₈: x³ + y⁵` gives T(3,5) = 10₁₂₄. The Milnor fibre has genus `(p−1)(q−1)/2` and `μ = (p−1)(q−1)` (so μ = 2, 4, 6, 8 for the trefoil, cinquefoil, T(3,4), T(3,5)); the signature of the link is minus the rank of the root lattice for these ADE cases (E₈: −8). `E₇` is not a torus knot: its link has two components.
- **Brieskorn spheres.** The link of `x^a + y^b + z^c` is Σ(a,b,c) and Σ(2,p,q) is the double cover of S³ branched along T(p,q). So the Poincaré homology sphere Σ(2,3,5) = S³/2I (the binary icosahedral quotient of SU(2)) is the double branched cover along T(3,5), and Σ(2,3,7) along T(3,7). Kirby–Scharlemann (1979), *Eight faces of the Poincaré homology sphere*, lists its descriptions, among them ±1 surgery on the trefoil. Σ(2,3,5) and Σ(2,3,7) are both ±1 surgeries on a trefoil (opposite signs; orientation convention to be fixed before quoting) and Σ(2,3,7) is also a surgery on the hyperbolic figure-eight knot.
- **Invariants that replace volume for torus knots.** Alexander polynomial `Δ_{T(a,b)}(t) = (t^{ab}−1)(t−1)/((t^a−1)(t^b−1))`; Jones polynomial in closed form (Jones 1987); colored Jones asymptotics, Kashaev invariant and Chern–Simons data are *rational* (Murakami, math/0405126, already in `library/arxiv-math-0405126v1/`; Garoufalidis–Lê for the volume conjecture on torus knots, already cited in `appendix-surreals/b1-torus-knot-rows-theorem`). For Seifert homology spheres, Casson, Rokhlin and the Chern–Simons values of flat SU(2) connections are rationals (Fintushel–Stern 1990), and the WRT slope of Σ(2,3,5) is `|π²σ| = 30` (corpus: `poincare-sphere-ohtsuki-slope-prior-art`).
- **Bring's curve.** Genus 4 canonical curve in ℙ⁴, Aut = S₅, quotient orbifold S²(2,4,5) (regular map `{5,4}`); A₅ ⊂ S₅ gives S²(2,5,…)-type quotients and lifts to 2I ⊂ SU(2) (corpus: `klein-bring-icosahedral-bridge`, `bring-cone-2i-action`). A *curve* contains no knots. Knots arise only in a 3-manifold built from it: the unit tangent bundle (Seifert fibred over genus 4), the quotient by S₅ (Seifert fibred over S²(2,4,5), geometry `SL₂(ℝ)~`, Γ(2,4,5) a hyperbolic *triangle group* but the 3-manifold is not hyperbolic), or the link of the cone point (circle bundle over the curve). All three are Seifert fibred.

## 3. Findings from the literature and the corpus (table)

| Knot or link | Where it arises | Hyperbolic volume | Invariant that replaces it | In the corpus |
|---|---|---|---|---|
| Unknot | one strand; any closure of `σ^0` | 0 | none (trivial) | neutrino N8, quarks N9, V¹ |
| Hopf link T(2,2) | fibre pair of the Hopf fibration S³ → S²; A₁ link | 0 | linking number 1, Jones `−q^{1/2}−q^{5/2}`-type, torus complement `T²×I` | electron `σ₀σ₁σ₀` (N5, g=1), meson `σ²`, `pion-mass-hyperbolic-threshold` |
| Trefoil T(2,3) | regular fibre of the (2,3) fibration; A₂ link; genus 1; ±1 surgery gives Σ(2,3,5)/Σ(2,3,7) | 0 | Alexander `t²−t+1`, Jones, `μ=2` | backup electron `σ₀³`, Bring chiral channel (`bring-trefoil-cinquefoil-channel`), `trefoil-knot-group` |
| T(2,4) link | A₃ link; two components, linking 2 | 0 | linking number 2 | muon (N5, g=2) |
| Cinquefoil T(2,5) | A₄ link, genus 2, `μ=4`; Z₅ ⊂ S₅ carrier | 0 | Alexander `t⁴−t³+t²−t+1`, Gauss sum √5 | `bring-trefoil-cinquefoil-channel`; odd ladder (N39, superseded) |
| T(2,6) link | A₅ link | 0 | linking number 3 | tau (N5, g=3) |
| T(2,7) | A₆ link, genus 3 | 0 | as above | odd ladder (superseded), `torus-knot-generators-table-data` |
| T(3,4) = 8₁₉ | E₆ link, genus 3 | 0 | `μ=6`, signature −6 | table only |
| T(3,5) = 10₁₂₄ | E₈ link, genus 4, `μ=8`; Σ₂(T(3,5)) = Σ(2,3,5) = S³/2I | 0 | `μ=8`, signature −8, Alexander cyclotomic quotient | table only; genus equals Bring's genus 4 |
| Cables, connected sums, Seifert links with more fibres | satellites; complements split along tori | 0 for the Seifert pieces, positive for any hyperbolic piece | JSJ pieces | `2026-06-13-difference-knot-*` (binding difference links are split or Seifert, SnapPy volumes there were noise) |
| Poincaré sphere Σ(2,3,5), Σ(2,3,7) | S³/2I, and the SU(2) quotient by the 2I that lifts A₅ | not a knot complement | WRT slope 30; Chern–Simons values rational | `klein-bring-icosahedral-bridge`, `poincare-sphere-ohtsuki-slope-prior-art` |

The **hyperbolic** contrast in the corpus, for orientation only: `(σ₀σ₁⁻¹)ⁿ` is the unknot (n=1), figure-eight 4₁ (n=2, Vol 2.0299), Borromean L6a4 (n=3, Vol 7.328 = 8G) (`pion-mass-hyperbolic-threshold`).

### What can and cannot be said about shell closures and generations

- The corpus's volume proxy `Vol(K)/ħ_q²` is exactly **zero** for every row above, so none of them can *switch on* a volume term. The ladder `T(2,2g)` for generations already lives in the zero-volume family by ruling (N5), which is why the electron and pion are the two mass anchors (CAL-1 and CAL-3).
- The invariants that do separate these knots are Jones/Alexander/linking data and the Markov trace at `z_D`, not volume. Any claim that a torus knot "takes over" at a shell closure would therefore have to be a statement about the Markov trace or annular label of that word, not about volume.
- **Numerology guard.** The numbers 1, 2, 4, 8 (genus or `μ` of the trefoil, cinquefoil, T(3,4)-adjacent, T(3,5)) and 2, 8 from the magic sequence invite a match. Nothing in the corpus selects these knots for shell closures, and choosing them because the numbers line up would be selection against the target. Recorded as an observation, not a lead.

## 4. Preregistered probe (written before running)

**Purpose.** Verify the hyperbolic/non-hyperbolic split of the families in section 3 by independent means, because SnapPy volume alone gave noise on non-hyperbolic complements (`2026-06-13-difference-knot-nonhyperbolic-retraction`).

**Families.** A (expected Seifert, 8 links): braid closures of `σ₁^n` (n = 2,3,4,5,6,7 on 2 strands), `(σ₁σ₂)^4` = T(3,4), `(σ₁σ₂)^5` = T(3,5). B (expected hyperbolic for n ≥ 2, 5 words): closure of `(σ₁σ₂⁻¹)^n` on 3 strands, n = 2..6. C (corpus words, 2): closure of `σ₁σ₂σ₁` on 3 strands, `σ₁³` on 2 strands (as a cross-check that C reduces to A rows).

**Predictions, fixed now.**
- P1. For every A and C link, Regina recognises the exterior as a Seifert fibred space, and the exact Alexander polynomial (from the Burau matrix, exact integer arithmetic) of each knot in A equals the cyclotomic quotient above.
- P2. For every B word with n = 2..6, the exterior is not Seifert fibred, is irreducible, and the SnapPy volume over 25 random retriangulations has relative spread below 1e-6 and is positive. Volumes at n = 2 and 3 equal 2.029883… and 7.327724… to 6 digits (these are textbook values, used as a calibration check, not as inputs).
- P3. No quantity is compared to any measured number.

**Trial count.** 15 links; 25 retriangulations for each B link (125 volume evaluations). Exact arithmetic for the Alexander polynomials; SnapPy volumes are floating point and are reported as such (display values only, never used downstream).
**Scope of any negative.** (a): it concerns these closures only. A failed prediction is reported, not repaired.
