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

## 5. Results (probe run after section 4 was committed, commit 0f0ab6a53)

Probes: [`non_hyperbolic_knot_inventory_probe.py`](../../computations/probes/non_hyperbolic_knot_inventory_probe.py), [`non_hyperbolic_knot_solution_type_probe.py`](../../computations/probes/non_hyperbolic_knot_solution_type_probe.py); data `non-hyperbolic-knot-inventory.json`, `non-hyperbolic-knot-solution-type.json` beside them. Exact integer arithmetic for the Alexander polynomials; SnapPy 3.3.2 and Regina 7.4.1 for the rest.

| Prediction | Outcome |
|---|---|
| P1, Alexander half: Δ of each torus **knot** equals the cyclotomic quotient | **Holds** for T(2,3), T(2,5), T(2,7), T(3,4), T(3,5) (5 of 5 knots; the links T(2,2), T(2,4), T(2,6) have no single Δ in this method and were not tested) |
| P1, Seifert half: Regina recognises the exterior as Seifert fibred | **Not verified.** `StandardTriangulation.recognise` returned nothing for all 8 cusped A links and both C words, so this method certifies neither way. Scope (a): the method, not the claim. The Seifert fibring of torus-knot exteriors is classical (Seifert 1933) and is taken from the literature, not from this probe |
| P2, B words n = 2..6 hyperbolic, volume stable | **Holds.** Volumes 2.0298832128, 7.3277247534, 12.3509062092, 17.0857094830, 21.6315986792; relative spread over 25 retriangulations ≤ 1.2e-15; every one of the 125 triangulations had all tetrahedra positively oriented. Calibration values 2.029883… (4₁) and 7.327724… (Borromean) reproduced. Regina named only n = 2 (figure-eight complement); for n ≥ 3 it returned null, which here means unrecognised, not non-hyperbolic. Irreducibility was not separately certified |
| Extra: SnapPy `solution_type` separates the families | A (8 links × 25 retriangulations): **0 of 200** triangulations had a positive geometric solution (all flat or degenerate). B (5 words × 25): **125 of 125** positively oriented. This is the weak direction (a failed solution is not a proof of non-hyperbolicity); it is reported because it separates the two families without ambiguity and agrees with the classification |
| P3 | Holds, nothing compared to a measured number |

Reading: the split stated in section 3 is consistent with the independent computations that can be run here. The torus rows of the table are classical results, not discoveries of this probe.

## 6. Answers to the questions asked

1. **On SU(2) = S³.** The non-hyperbolic knots are the Hopf-fibration family: T(p,q) as regular fibres of the (p,q) Seifert fibrations, the fibre pair T(2,2), and Seifert links built from fibres. The ones with a reason to be near the corpus are the singularity links T(2,3), T(2,5), T(3,5) because their double branched covers are the lens spaces and, for T(3,5), the Poincaré sphere S³/2I, i.e. the SU(2) quotient that Klein's A₅ lifts to.
2. **On Bring's surface.** A curve holds no knots. In the three 3-manifolds built from it (unit tangent bundle, S₅ quotient over S²(2,4,5), cone-point link) every fibre is a Seifert fibre, so every knot carried by the fibration has zero hyperbolic volume. The corpus's carriers are the trefoil (chiral channel, `bring-trefoil-cinquefoil-channel`) and the cinquefoil (ζ₅ carrier). T(3,5) has genus 4 equal to Bring's genus, and its double cover is S³/2I; the corpus has not used it.
3. **Volume proxy.** `Vol/ħ_q²` is exactly zero for all of them. The invariants that distinguish them are Alexander/Jones/linking data and the Markov trace at `z_D`.
4. **Could one be the knot operator that changes at a shell closure, or a generation label?** Generation labels: the corpus already has this, the even ladder T(2,2g) (N5), with the odd windings T(2,3), T(2,5), T(2,7) superseded (N39). Shell closures: no. A volume term cannot switch because it is zero for every candidate, and the corpus has no definition of a shell-closure knot operator for any of them to fill. Matching 1, 2, 4, 8 against magic numbers would be numerology and is not pursued.

## 7. Open, framed for the owner

- **Is the double-cover link T(3,5) ↔ Σ(2,3,5) worth a Lean statement?** It would say that the SU(2) quotient behind the icosahedral bridge is the branched cover of a specific torus knot of genus 4. What it buys: a precise bridge between the Bring genus and the Klein bridge. What it costs: a topological statement that needs Mathlib material the repo lacks (branched covers). Default if nothing is done: the table stays as literature, nothing changes. Recommendation (judgement): do not formalise until a corpus consumer needs it.
- Nothing here changes any scored number, any named choice, or any proof.

---

# Part II. The hyperbolic knots (owner clarification 2026-12-05 20:22Z: "I meant to say the hyperbolic knots")

**Status of this part:** sections 8 and 9 are PREREGISTRATION, written before the Dehn-filling probe in section 10 was run. Scope (a). Nothing wired.

## 8. Literature and corpus

- **A knot complement in S³ is hyperbolic iff it is neither a torus knot nor a satellite (Thurston).** Hyperbolic knots carry a complete SL(2,ℂ) structure and Mostow rigidity makes the volume a topological invariant. The corpus uses hyperbolic knots only through `Vol(K)/ħ_q²`: figure-eight 4₁ (`2·Cl₂(π/3) = 2.02988`, the muon anchor), the Borromean rings L6a4 (`8G = 7.32772`, the nucleon), and, hand-assigned from a census, 8₁₁ (`8.28632`, ³H), 5₂ (2.82812), 6₂ (4.40083), 6₃ (5.69301) (`bring-embeddable-knots-table-data`, `binding_link_volumes.py`).
- **The corpus's "on Bring's surface" rule is Seifert genus ≤ 4** (`bring-embeddable-knots`: `Knots_Bring := {K : g(K) ≤ 4}`). That is a condition on a Seifert surface, not an embedding into the curve, and it admits infinitely many hyperbolic knots (all twist knots have genus 1). So "which hyperbolic knots come into the picture" is not answered by the corpus rule alone; it needs a finite structural link to SU(2) or to Bring, which is what the rest of this part looks for.
- **SU(2) side: exceptional Dehn surgery.** A hyperbolic knot complement can be filled to give a closed manifold that is a quotient of S³ or a Seifert space, i.e. one of the SU(2)-related spaces.
  - *Figure-eight 4₁* has exactly 10 exceptional slopes: ∞, 0, ±1, ±2, ±3, ±4 (Thurston, lecture notes ch. 4; Martelli–Petronio). In the standard accounts, ±1 gives Σ(2,3,7), ±2 gives a Seifert space over S²(2,4,5), ±3 over S²(3,3,4), 0 a torus bundle, ±4 a graph manifold. **The ±2 filling is Seifert fibred over the same orbifold S²(2,4,5) as the S₅ quotient of Bring's surface.**
  - *Borromean rings.* Surgery on the Borromean rings with framings (−1,−1,−1) gives the Poincaré homology sphere Σ(2,3,5) = S³/2I (Kirby–Scharlemann 1979, one of the eight faces); (+1,+1,+1) gives its mirror because the link is amphichiral. The Borromean rings are the corpus nucleon word `(σ₀σ₁⁻¹)³`.
  - *Figure-eight knot character variety.* The SU(2) representations of π₁(4₁) form a 1-parameter real family; the hyperbolic holonomy lives in SL(2,ℂ) (Riley; Culler–Shalen). The corpus's Poincaré-sphere / 2I material is `klein-bring-icosahedral-bridge`.
- **Bring side.** Bring's surface is itself hyperbolic as a surface (genus 4, Fuchsian group, orbifold S²(2,4,5) after the S₅ quotient). Hyperbolic 3-manifolds attached to it are mapping tori of pseudo-Anosov classes, and hyperbolic knots whose fibre surface has genus 4 are the fibred genus-4 knots. No corpus object uses these.

## 9. Preregistered probe

**Purpose.** Check by exact recognition, not by memory, which closed manifolds the two corpus-relevant hyperbolic links produce under the small fillings, and whether the S²(2,4,5) coincidence is real.

**Computation.** SnapPy to build the filled triangulations, Regina 7.4.1 `StandardTriangulation.recognise` for closed-manifold recognition.
- F1 (figure-eight): fillings with slope (p,1), p = 0, ±1, ±2, ±3, ±4, ±5. 11 manifolds.
- F2 (Borromean L6a4): all 8 sign choices (±1,±1,±1) on the three cusps. 8 manifolds.

**Predictions fixed now.**
- P4. F1: p = ±1 recognised as Seifert with base S²(2,3,7); p = ±2 with base S²(2,4,5); p = ±3 with base S²(3,3,4); p = ±5 hyperbolic (not Seifert).
- P5. F2: (−1,−1,−1) is Seifert with exceptional fibres (2,3,5) (Poincaré sphere), (+1,+1,+1) the same space up to orientation; the mixed-sign choices are not S³/2I (first homology or fundamental-group order differs).
- P6. A recognition that returns nothing is reported as unrecognised, not as a negative.

**Trial count.** 11 + 8 = 19 closed manifolds, exact recognition (no floating-point volume used). **Scope of any negative:** (a).
**Not claimed even if all predictions hold:** that the S²(2,4,5) match explains or derives anything about Bring's S₅ symmetry. It is a coincidence of one Seifert base, recorded as an observation.

## 10. Results of the Dehn-filling probe (run after commit eee1c75ca)

Probe [`hyperbolic_knot_dehn_filling_probe.py`](../../computations/probes/hyperbolic_knot_dehn_filling_probe.py), data `hyperbolic-knot-dehn-filling.json`. SnapPy 3.3.2 builds the filling, Regina 7.4.1 recognises the closed manifold. Regina names are for the **unoriented** manifold, so mirror images carry the same name. A second pass with `simplifyExhaustive` (not in the committed script) was used for the rows marked †.

| Filling | Regina result | H₁ | Prediction |
|---|---|---|---|
| 4₁ slope −1 | Seifert over S²(2,3,7) | 0 | P4 holds |
| 4₁ slope +1 | unrecognised (also after exhaustive search) | 0 | not verified by Regina; follows from amphichirality of 4₁ (the +1 and −1 fillings are mirror images), an argument and not a measurement |
| 4₁ slope +2 † | **Seifert over S²(2,4,5)** | ℤ₂ | P4 holds. This is the same base orbifold as the S₅ quotient of Bring's surface |
| 4₁ slope −2 | unrecognised | ℤ₂ | not verified; mirror of +2 by amphichirality |
| 4₁ slope ±3 | unrecognised | ℤ₃ | **P4 not verified** (S²(3,3,4) is the literature claim, not reproduced here) |
| 4₁ slope 0 | torus bundle (`T×I` glued) | ℤ | as expected |
| 4₁ slope ±4 | graph manifold (two Seifert pieces glued) | ℤ₄ | as expected |
| 4₁ slope ±5 | unrecognised, SnapPy volume 0.9814 (positive) | ℤ₅ | P4 consistent with hyperbolic, not independently certified |
| Borromean (+1,+1,+1) | **S³/P₁₂₀ (Poincaré sphere)** | 0 | P5 holds |
| Borromean (−1,−1,−1) | **S³/P₁₂₀ (Poincaré sphere)** | 0 | P5 holds |
| Borromean, five of six mixed sign choices | Seifert over S²(2,3,7), i.e. Σ(2,3,7) | 0 | P5 holds (not S³/2I). The sixth, (1,1,−1), was unrecognised and equals (1,−1,1) by permuting the three components, a symmetry argument and not a measurement |

SnapPy volumes of the closed fillings are meaningless for the non-hyperbolic ones (zero or ±1e-6) and are not used.

**Reading.** Two hyperbolic knot complements that the corpus already uses for masses are the two basic ways to reach the SU(2)-quotient world by small surgery:
- the **Borromean rings** (nucleon word) give the Poincaré sphere S³/2I at (±1,±1,±1) and Σ(2,3,7) at mixed signs;
- the **figure-eight knot** (muon anchor) gives Σ(2,3,7) at ±1 and a Seifert space over S²(2,4,5) at ±2.

**What this does not show.** It does not derive a mass, a symmetry or a generation label. The S²(2,4,5) match to Bring's S₅ quotient is a coincidence of one Seifert base, and S²(2,4,5) is also the base of other manifolds. The Poincaré-sphere match for the Borromean rings is a classical fact (Kirby–Scharlemann), reproduced here by exact recognition. Whether either has any bearing on A₅ or S₅ acting on the aether is not tested and is not claimed.

## 11. Answers (hyperbolic)

1. **Hyperbolic knots already in the corpus pictures.** 4₁ (Vol 2.0299, muon), Borromean L6a4 (Vol 7.3277 = 8G, nucleon), and four hand-assigned census knots, 8₁₁ (8.2863, ³H), 5₂ (2.8281), 6₂ (4.4008), 6₃ (5.6930). The census assignments are selection by volume against measured binding, which the no-fitting directive counts as a fit, so they are not candidates for a derived shell-closure operator.
2. **On SU(2).** Via Dehn surgery the two corpus knots reach S³/2I (Borromean, ±(1,1,1)) and Σ(2,3,7) (both). No other hyperbolic knot is selected by anything in the corpus.
3. **On Bring.** The corpus rule is Seifert genus ≤ 4, which admits infinitely many hyperbolic knots, so it selects none in particular. The only structural contact found is the S²(2,4,5) base at figure-eight surgery ±2.
4. **Shell closures.** A different hyperbolic knot would change the volume term, but nothing in the corpus says which knot, and choosing one because its volume fits a shell-closure binding jump is selection against the target. The probe supplies no such selection rule.
5. **Default.** Nothing here is wired; no named choice changes.

---

# Part III. Can the hand-assigned knots be derived? (owner question 2026-12-05 20:25Z)

**Status:** sections 12 and 13 are PREREGISTRATION, written before the probe in section 14 was run. Scope (a). Nothing wired.

## 12. What the "hand-assigned" knots are, from the corpus

- **Which.** `binding_link_volumes.py` registers the per-atom binding links ²H → Hopf (Vol 0) or 6₂ (Vol 4.40083), ³H → 8₁₁ (Vol 8.28632), ³He → L6a4 = Borromean (Vol 7.32772). `conj:canonical-knot-id-sdp` says a joint confinement SDP "uniquely selects" 6₂, 8₁₁ and L6a4 with residuals within 0.5 % of AME, and also says *"historical volume matching originally proposed these assignments"*.
- **Why they are not derived.** A selection whose figure of merit is the residual against measured binding is selection against the target (the no-fitting directive). The owner ruling of 2026-09-08 (`qou-ales`) says every canonical braid word is to be selected by γγ pair production plus the confinement SDP at q₀, never by census, and the 2026-11-15 ruling (decision A) extends the γγ rule to the nuclear bond letters. `2026-06-13-difference-knot-nonhyperbolic-retraction` adds that the *difference link* `W_atom·W_free⁻¹` is split or Seifert, so a volume read off it was SnapPy noise.
- **What is already derived.** The nucleon word `V³ = (σ₀σ₁⁻¹)³` (Borromean rings, Vol 8G) is γγ-derived, and L6a4 *is* the Borromean link, so the ³He assignment is the nucleon itself, not an independent assignment. The γγ deuteron probe (`computations/probes/gg_deuteron_bond/results.md`) finds that the only bond admitted by reading 3 is `V³`, that the γγ proton and neutron are the same word, and that the bond gives a deuteron binding of 0.0063 MeV (−99.7 % against AME). So the derived route supplies **a word per nucleus, not a knot chosen to fit**, and it presently fails the deuteron number.
- **Therefore** 6₂ (²H) and 8₁₁ (³H) have no derivation anywhere in the corpus; the L6a4 for ³He is the nucleon word, derived. The question "can 6₂ and 8₁₁ be derived" reduces to "do the γγ-selected closures for A = 2, 3 contain them".

## 13. Preregistered probe

**Question.** What link is the closure of the γγ-selected nuclear word for ²H and for ³H/³He, and is 6₂, 8₁₁ or any non-Borromean prime piece of it hyperbolic with volume 4.40083 or 8.28632?

**Words (fixed now, all from the committed γγ probes).** Nucleon `V³ = (σᵢσᵢ₊₁⁻¹)³` on three strands, p and n identical. ²H, six strands: free word `V³(strands 1–3) · V³(4–6)`, atom word = free · bond with bond `V(1)³` (σ₂σ₃⁻¹)³ or `V(2)³` (σ₃σ₄⁻¹)³ (probe indices shifted by one for SnapPy's 1-based strands). ³H and ³He, nine strands: three nucleons, bonds `V(1)³` between nucleons 1,2 and the same bond type between nucleons 2,3 (σ₅σ₆⁻¹)³; both nuclei carry the same word because p and n coincide.

**Computation.** SnapPy and spherogram: number of components, split decomposition and prime decomposition of the closure, identification and volume (25 retriangulations) of each hyperbolic prime piece; 4 words in all (free ²H, atom ²H with each bond, atom ³H/³He).

**Predictions fixed now.**
- P7. Every γγ closure has at least 6 components for ²H and 9 for ³H (each V³ is a pure braid and the bond V³ is pure, so no components merge). A 1-component knot such as 6₂ or 8₁₁ therefore cannot be the closure itself.
- P8. No prime piece of any of these closures has volume within 1e-6 of 4.40083 (6₂) or 8.28632 (8₁₁). Pieces that are hyperbolic are reported with name and volume.
- P9. The ²H and ³H/³He words are the same for ³H and ³He (p and n coincide), so the derived route cannot reproduce the old ³H ≠ ³He assignment.

**Trial count.** 4 braid words; 25 retriangulations per hyperbolic piece. **Scope of any negative:** (a), these words only; no other γγ word is claimed excluded.
**Not allowed:** adjusting the words, adding bonds or choosing letters to land on 6₂ or 8₁₁.

## 14. Results of the γγ closure probe (run after commit 2cc81463e)

Probe [`gg_closure_identification_probe.py`](../../computations/probes/gg_closure_identification_probe.py), data `gg-closure-identification.json`. SnapPy 3.3.2, spherogram 2.4.1. Words exactly as preregistered in section 13.

| Word | Strands | Components | Result |
|---|---|---|---|
| ²H free, `V³ ⊔ V³` | 6 | 6 | splits into **two Borromean rings**, L6a4 each, Vol 7.327725, all 25 retriangulations geometric |
| ²H atom, bond `V(1)³` | 6 | 6 | one 16-crossing piece, **no** geometric triangulation in 25 trials (volume not defined) |
| ²H atom, bond `V(2)³` | 6 | 6 | same: 16 crossings, 0 of 25 geometric |
| ³H and ³He atom, bonds `V³` | 9 | 9 | one 26-crossing piece, 0 of 25 geometric |

| Prediction | Outcome |
|---|---|
| P7: ≥ 6 components for ²H, ≥ 9 for ³H, so no 1-component knot | **Holds** (6 and 9). 6₂ and 8₁₁ cannot be these closures |
| P8: no prime piece has Vol 4.40083 or 8.28632 | **Holds, but weakly.** The only geometric pieces are the two Borromean rings (7.327725). The atom closures returned no geometric structure at all, so no volume exists to compare. That is a failure of SnapPy to give a hyperbolic structure on spherogram's prime pieces, not a proof that the closures are non-hyperbolic; spherogram's connected-sum splitting may also be incomplete. Scope (a) |
| P9: ³H and ³He are the same word | **Holds by construction**, since p and n coincide in the γγ rule |

**Reading.** The γγ rule derives the nucleon (Borromean, which is the old ³He link) and, for A = 2, 3, a **multi-component link with no volume**, not 6₂ or 8₁₁. So the hand-assigned 6₂ and 8₁₁ are not derivable from the current γγ words; they are a different kind of object (one component, positive volume) and nothing in the derived words contains them. The ³H versus ³He distinction that the old assignment carried (8₁₁ against L6a4) disappears in the derived route.

**What would be needed for a derivation** (stated, not done): a ruled γγ nuclear word (`qou-ales`, still open, the replacement of `nuc11_interleaved` and of the superseded interface letters) whose closure or whose Markov-trace data separates ²H, ³H, ³He. Until then the assigned knots remain labelled assignments by census and must not be quoted as derived.

---

# Part IV. Candidate hyperbolic knots not yet seen in the corpus (owner request 2026-12-05 20:26Z)

Request, verbatim: *"I need candidates for these hyperbolic [knots] which Bring surface embeddings that we can use for the Dynamics or mass or beta decay or somehow involved and appear in the braid relations and we have not seen them yet?"* Sections 15 and 16 are PREREGISTRATION, written before the probe in section 17 was run. Scope (a). Nothing wired.

## 15. Reading of the request and the filters

I read it as: list hyperbolic knots that (i) are Bring-embeddable in the corpus sense (Seifert genus ≤ 4), (ii) arise as closures of words in the braid generators σ₁, σ₂ of B₃ (the Hecke algebra H₃ the mass channel lives in), (iii) are admissible under a structural, non-fitted filter the corpus already uses, and (iv) are not yet named anywhere in `folio/quantum-observable-universe` (`.md` or `.ts`).

**Literature note.** Closures of 3-braids are classified by Murasugi's normal form (Murasugi 1974, *On closed 3-braids*); alternating knots with non-torus, prime diagrams are hyperbolic (Menasco 1984); the genus is read off knot Floer homology (Ozsváth–Szabó 2004: HFK detects the Seifert genus). The three facts make the enumeration below exact rather than heuristic.

**Structural filters, fixed now, none looks at a measured value.**
- F-a. One component (a knot).
- F-b. Hyperbolic: all 25 SnapPy retriangulations geometric and the exterior identified.
- F-c. Seifert genus ≤ 4, from `knot_floer_homology` (exact).
- F-d. γγ linking neutrality in its knot case: exponent sum (writhe of the braid word) 0.
- F-e. Reading 3 on three strands: the trace of the word in the two-dimensional H₃(q) representation at q₀ (proton pin, q₀ = 1.1099785827513808, only used to fix the sign) is ≥ 0. The representation is σ₁ = diag(q, −q⁻¹), σ₂ = [[−1/(q(q²+1)), 1], [(q²−q+1)(q²+q+1)/(q²+1)², q³/(q²+1)]], found symbolically (satisfies the braid relation and the Hecke relation; its lower-right entry is the convention-D Markov parameter q³/(q²+1)). The one-dimensional block has weight 1 for words of writhe 0.
- F-f. Not seen: the knot's name does not occur in the corpus.

**Calibration (must pass or the F-e result is void).** The 2026-11-25 γγ probe finds that of `V^m`, `V = σ₁σ₂⁻¹`, m = 1…6, only m = 3 and m = 6 pass reading 3. The same trace test here must give exactly {3, 6}.

## 16. Words and counts

All words `σ₁^{a₁} σ₂^{−b₁} … σ₁^{a_k} σ₂^{−b_k}` with `a_i, b_i ∈ {1,2,3}`, `k = 1, 2, 3` (9 + 81 + 729 = 819 words), the Murasugi-type alternating 3-braids; this is a closed, pre-declared family, not a search against any number. Each word is reduced to a knot type by SnapPy; duplicate knot types are merged. Non-alternating 3-braid classes (including 5₂ and the Δ²-twisted ones) are **not** covered, which is stated as a limitation, not a finding.
**Trial count.** 819 words; 25 retriangulations per distinct hyperbolic knot; exact genus per knot; exact (symbolic then rational-at-q₀) matrix products.
**Scope of any negative:** (a). A knot absent from the list is absent from this family only.
**No empirical input:** q₀ enters only the sign of one trace; no mass, binding energy or CODATA number is compared.

## 17. Results (probe `computations/probes/hyperbolic_candidate_knots_probe.py`, output `hyperbolic-candidate-knots.json`)

Calibration passed: the reading-3 trace test on `V^m` passes exactly for m = 3 and m = 6 (traces 1.994 and 1.977), matching the 2026-11-25 γγ probe.

819 words gave 37 distinct hyperbolic knots. Applying F-a to F-c and F-f leaves 14 hyperbolic knots of Seifert genus ≤ 4 that are not named in the corpus: 8_5, 8_9, 8_10, 8_16, 8_17, 10_64, 10_79, 10_100, 10_94, 10_91, 10_106, 10_104, 10_99, 10_109. Seven of these have a word of writhe 0 (F-d): 8_9, 8_17, 10_79, 10_91, 10_104, 10_99, 10_109.

**No knot in the family passes F-d and F-e together.** Every writhe-0 word has a negative reading-3 trace (a failing block). So the structural filters give a candidate list, and the strict γγ-neutral plus reading-3 filter gives the empty set in this family.

## 18. Answer, limits

- **Candidates "not seen yet":** the 14 knots above are the candidates that are hyperbolic, Bring-embeddable (genus ≤ 4) and arise as alternating 3-braid closures. The seven with writhe-0 words are the ones that could meet a linking-neutral rule if a different word or representation is used.
- **Scope (a) only.** The family is alternating 3-braids with exponents 1 to 3 and at most three blocks. It excludes non-alternating 3-braids (5₂ type), Δ²-twisted words, and braids on more than 3 strands (the nuclear words have 3A strands). The empty strict result says nothing outside the family.
- **Not derived, not wired.** No mass, binding or decay number is attached. Whether any candidate is a dynamics, mass or β-decay operator needs a ruled γγ nuclear word (`qou-ales`). Selecting among the 14 by any measured value would be selection against the target.
- **Next step offered:** extend to 4-strand words with the H₄ reading-3 test, which is where the nuclear words live.

---

# Part V. Four strands, non-alternating and Δ²-twisted 3-braids (coordinator go-ahead 2026-12-05 20:30Z)

Sections 19 and 20 are PREREGISTRATION, written before the probe in section 21 was run. Scope (a). Nothing wired.

## 19. Families, filters, calibration

**Family A (3 strands, widened).** Words `σ₁^{e₁} σ₂^{f₁} … σ₁^{e_k} σ₂^{f_k}` with each exponent in {±1, ±2, ±3} (signs free, so non-alternating words enter), k = 1, 2, times `Δ^{2m}`, `Δ² = (σ₁σ₂)³`, m ∈ {−2,…,2}. Filters as in §15 (F-a, F-b, F-c, F-d writhe 0, F-e, F-f).

**Family B (4 strands).** All freely reduced words of length 8 in σ₁, σ₂, σ₃ and inverses that use all three generators, with a closure that is one component and writhe 0. Length 8 gives at most 8 crossings before simplification, so a knot found here with more than 8 crossings is not expected. Stated limit: longer words are not covered.

**Reading 3 on four strands.** Convention D sets the Ocneanu weight of every shape with three or more rows to zero (`ocneanuWeight_conventionD_eq_zero_of_three_rows`), so on H₄ the live blocks are (4), (3,1), (2,2). The test is χ_λ(w) ≥ 0 on each of them (assuming y_λ > 0 on those shapes). The blocks are built in Young's seminormal form with eigenvalues q and −q⁻¹: diagonal entry a(ρ) = (q − q⁻¹)/(1 − q^{−2ρ}) for axial distance ρ, off-diagonal entries (1, a(ρ)a(−ρ)+1). The (4) block sends σ_i to q, so its character is q^writhe = 1 at writhe 0. q₀ is the proton pin and only fixes signs. Survivors are re-evaluated at 60 digits with mpmath.

**Calibration (must pass or section 21 is void).** (i) Braid and Hecke relations hold for the seminormal matrices. (ii) Restriction: for words in σ₁, σ₂ only, χ_(3,1) = χ_(3) + χ_(2,1) and χ_(2,2) = χ_(2,1) (the H₃ character of the 2-dimensional block). (iii) The 3-strand H₃ test reproduces {3, 6} on V^m.

**Trial count.** Family A: at most 2·36² = ... enumerated exactly and printed. Family B: all words of length 8, printed. Exact genus by knot Floer homology, 25 retriangulations per distinct hyperbolic knot.

**Scope of any negative:** (a). **No empirical input:** q₀ enters only sign tests.

## 20. Amendment made after the first run (stated, not hidden)

The first run of Family B at length 8 with writhe 0 returned zero words. The reason is a parity fact I should have seen before preregistering: a 4-cycle permutation is odd, so a 4-strand closure that is a knot needs an odd number of crossings, and writhe has the parity of the crossing count. **Writhe 0 (F-d) is impossible for a 4-strand knot.** I changed Family B to writhe ±1 and length 9 (the smallest odd length that can reach genus-4 candidates with room), words with all three generators, one component. This is a post-hoc change to the family and is labelled as such. The reading-3 filter and calibration were not changed.

## 21. Results (probe `hyperbolic_candidates_h4_probe.py`, helper `h4_seminormal.py`, output `hyperbolic-candidates-h4.json`)

Calibration passed: Braid and Hecke relations hold for the (3,1), (2,2), (2,1) seminormal matrices; the restriction identities hold to 9e-16 on 200 random words; the H₃ test reproduces {3, 6}.

- **Family A** (3 strands, signs free, Δ^{2m}, m = −2…2): 6660 words, 180 of them writhe-0 knots, **0 pass reading 3**. The best trace of the 2-dimensional block is −0.269 and the worst −1.762.
- **Family B** (4 strands, length 9, writhe ±1, three generators, knot): 466,916 words, **0 pass reading 3**. The (3,1) trace has maximum −0.482 and minimum −1.941; it is negative on every word. The (2,2) block alone is non-negative on about half the words (2614 of the first 5000).
- No survivor means no hyperbolic knot candidate from either family passes; the output file lists none.

## 22. Answer and limits

- **Why it fails everywhere (structural reading, not a proof).** At q = 1 the Hecke character reduces to the permutation character, and for a knot closure the permutation is a single n-cycle; the character of the (n−1,1) block on an n-cycle is −1. The proton-pin q₀ = 1.1099… is close enough to 1 that the deformation does not turn −1 positive in any of the 467,096 words tested (the maxima above stay between −0.27 and −0.48). This matches the earlier result that the H₃ passes only for V³ and V⁶, whose permutations are trivial (three-component links, the Borromean case), not knots.
- **Consequence for the question.** Reading 3 as implemented on the (n−1,1) block cannot select a *knot* in these families. Passing needs a link whose permutation has no long cycle. So hyperbolic *knots* from the braid relations are not selected by reading 3; the list of 14 in section 17 is selected only by structural filters, and any knot role in the dynamics has to come from some other rule (for instance the γγ pair construction, `qou-ales`).
- **Scope (a).** Length 9 on 4 strands and signed exponents up to 3 on 3 strands only. Longer words, 5 or more strands and the (2,2)-only reading are not excluded. Nothing is wired, and no measured value was used.
