# Production Coulomb moves to the FCC site sum (A ≥ 5); four routes to its open parts, all negative

**Date:** 2026-12-07 · **Issue:** #12889 · **Owner card:** 13:37:17Z, *"Coulomb only, show binding cost"* · **Lean:** `QOU.Nuclear.CoulombSiteSum.SitePackedCharge` (class, no instance) · **Follows:** [`2026-12-07-coulomb-site-sum-all-mirror-pairs.md`](2026-12-07-coulomb-site-sum-all-mirror-pairs.md), [`2026-12-07-one-density-three-radii.md`](2026-12-07-one-density-three-radii.md)

AME2020 is the comparison boundary only. No measured value is in any proof. Scope (a).

## 1. The change

`coulomb_energy.coulomb_energy_mev(Z, A)` with no `shape`/`cell` argument now returns, for A ≥ 5, the FCC site sum

E_C = Z(Z−1)·S(A)/(A(A−1)), S(A) = Σ_{i<j} (αħc/r_ij)[1 − e^{−r_ij/a}(1 + r_ij/2a)],

over the first A sites of the site-centred FCC ball, spacing d = (3/2)λ̄_π, Yukawa range a = λ̄_π/2, α_EM derived. It equals `one_density_probe.coulomb_site_sum` to every printed digit. A ≤ 4 keeps the derived 0s q-Hankel ball at c = q₀² (that derivation's scope is the filled 0s shell; the site sum gives ³H/³He −22 %, the ball +0.76 %). Explicit `shape=`/`cell=` callers get the old ball.

| | ball (pre-2026-12-07) | site sum (production) |
|---|---|---|
| 8 mirror pairs, A = 3..39: AME/pred mean ± rms | 1.150 ± 0.126 | 1.045 ± 0.035 |
| trend of that ratio in A (Pearson r, t on 6 dof) | +0.924, t = 5.9 | +0.126, t = 0.31 |
| 36 pairs, median abs error (A ≥ 7) | 23.2 % | 1.8 % |
| E_C(⁵⁶Fe), E_C(²⁰⁸Pb) | 84.3, 556.0 MeV | 111.0, 781.0 MeV |

**Cost (stated on the owner's card).** The production strong part does not carry the extra Coulomb, so the binding mean rises from about 6 % to about 16 % (one-density audit, V5). The earlier 6 % rested partly on an undersized Coulomb.

## 2. Literature

Nolen–Schiffer (1969) and Auerbach (Phys. Rep. 98, 1983): direct-term Coulomb with a realistic valence orbit falls 5–10 % short of mirror displacement energies (the Nolen–Schiffer anomaly). Jänecke (1969): odd–even staggering of Coulomb displacement energies. FCC nuclear models (Cook arXiv:1310.3338; Lezuo 1974; Dallacasa 1981) take the spacing from the measured density; none derives it. Kaiser–Fritsch–Weise (nucl-th/0105057): saturation is not fixed by m_π alone. Kenyon 2002 (critical isoradial conductances, 2-D); Baxter (Potts Q > 4 first order; Z-invariance); Lam–Pylyavskyy; Curtis–Ingerman–Morrow; Cserti 2000; Watson 1939.

## 3. Routes tried on the open parts (preregistered; scripts, outputs and witnesses in the project files `coulomb-shape-2026-12-07/`)

1. **Spacing d (bean `qou-mbfv`).** Not derived. Pinning the A = 3 folded-ball cell to q₀² gives d* = 1.4746 λ̄_π (36-pair median 1.62 % vs 1.78 % at 3/2), but the same condition on the discrete site sum gives 1.17, so d* depends on the A = 3 density model: Conditional, not adopted. d = ⟨r⟩_ρ₂ = 3a stays a Reading. q₀⁴ ≈ 1.518 is numerology.
2. **Electrical network / edge conductance.** In 3-D the network fixes only E_u/g (an energy): d/λ̄_π = 8√2π/f with f = (E_u/g)/(α m_π). A dimensionless q-weight cannot fix d; Kenyon's critical weights fix only ratios of edge classes, and FCC has one class. The Hecke generator gives 1 + δa = −q^{∓2} < 0, not Ohmic. Coulomb computed directly on the network with the exact FCC lattice Green function needs one constant, f ≈ 22.7 (≈ d = 1.568 λ̄_π); the smeared site sum wants 1.491, so the kernel choice must be settled before any g can be tested at percent level. Several near-hits (γ/δ, h², (2γ)², γ²/α) are at chance rate in a 1375-formula search: numerology.
3. **Light pairs A = 9 (+10 %), 11 (−10 %).** Negative. Errors split by parity of the added proton: pair-completing (A = 7, 11, 15) −6.4 %, orbit-opening (9, 13, 17) +3.9 %; heavy pairs show the same, smaller. A uniform charge cannot produce this (Jänecke staggering). q-Hankel per-site density, last-proton placement, orbital pairing + exchange and every cluster filling all fail the gate.
4. **Residual heavy trend (ρ = +0.57).** Negative. Putting the odd proton on the outer shell removes the trend (ρ → 0.07) but lowers every pair by about 11 %, the size and sign of the Nolen–Schiffer anomaly. Between uniform and surface lies a valence-orbit radius the model does not yet supply; choosing a mix against AME would be a fit.

## 4. What would move this

A derived saturation density (equivalently d, or the network's energy per unit conductance), a valence-orbit radius from the folded-Yukawa shell term (preregistered, no free parameter), and a derived charge-symmetry-breaking pairing term. And, for binding, the strong-part shortfall the larger Coulomb exposes.

## 5. The network constant f (owner, 14:02Z: "Work on deriving a constant")

f = (E_u/g)/(α m_π) = 8√2π λ̄_π/d = 8π λ̄_π/u (u = d/√2, the D3 unit): deriving f is deriving the spacing (Derived). The corpus 8π is u = λ̄_π, a selection. One holonomy step per contact edge, f = 8π/q₀ = 22.643, passes the bare network (36-pair median 1.50 %) but fails the smeared site sum (4.81 %) and ³He–³H (−13.3 %); it was found post hoc and sits at chance level in a 1026-formula look-elsewhere count (2√2π²/q₀² lands closer). Reading, not adopted. The γγ-capacitor reading 8π/q₀² fails by −10 %.

## 6. Braid-relation audit (owner, 14:02Z: "go back to the braid relations")

* **Isospin average.** The S_A pair probability Z(Z−1)/(A(A−1)) equals the plain trace of n_i n_j over the weight-Z space for every q (Derived), so it is the q-independent trace over all isospin sectors. As the *state* of a nucleus it is a Reading: every Hecke idempotent makes P_q(i, j) site-dependent. Lean `pairProb_mul` and `SitePackedCharge.mirror_eq` carry an implicit S_A (q = 1) premise that should be stated.
* **Hecke placement test (preregistered, negative).** The corpus convention (symmetric `jStep`, q-symmetriser diagonal q^{2 inv}, Σ = q^{Z(A−Z)}[A, Z]_q) with the proton as highest weight pushes protons outward: trend ρ 0.57 → 0.14, but median 1.78 % → 9.08 % (heavy pairs 5–11 % low, Nolen–Schiffer-sized). The opposite sign keeps the trend and overshoots. Parity staggering is untouched in every arm. The T = ½ projector (A ≤ 11) moves ΔE_C by only 0.2–0.6 points.
* **Order of operations.** σ₀σ₁⁻¹ ≠ σ₁⁻¹σ₀ (matrix entries differ); only length- and trace-based weights are safe under reordering. The unsigned length is invariant under the braid relations and equals the index character on positive words but fails the Hecke relation for σ⁻¹, so the γγ vertex is q² as a word length and 1 under the H_n character.
* **Strong-part edge sum.** Summing bond weights over FCC edges is justified by far commutation only for edges with no shared nucleon; edges sharing a nucleon fall under the braid relation (Reading, not derived). Not touched by this PR.
* **Production finding (q-independent).** In a partly filled shell the choice of equal-radius sites is arbitrary (production breaks ties by coordinates); other choices move ΔE_C by up to −12 % (A = 5), −8 % (A = 7), −3.6 % (A = 9), −2 % (A = 31). A symmetric (orbit-averaged) placement rule is needed.

Scripts, outputs and witnesses for §5–§6: project files `coulomb-shape-2026-12-07/route-constant/` and `braid-audit/`.

## 7. Open-shell average replaces the tie-break (owner, 15:30Z: "keep going")

Preregistered (project files `coulomb-shape-2026-12-07/shell-average/PREREGISTRATION.md`, adopted whatever it scored): production now fills closed radial shells and averages the open shell over every choice of its filled sites (inner–open pair weight m/n, open–open m(m−1)/(n(n−1)), exact Fractions), the same exchangeable average already used for isospin. All four predictions held: closed-shell A (13, 19, 43, 55) unchanged; heavy pairs move < 2 %; A = 5 / 7 fall 8.4 / 5.5 %; staggering not removed (−10.3 → −11.3 pt). 36-pair median 1.78 → 2.09 %, ρ 0.566 → 0.54; 8-pair trend r = 0.0005. Binding mean 15.97 → 15.92 %.

## 8. Valence orbit from the shell term (preregistered, negative)

ΔE_C as the Coulomb energy of the shell term's valence orbit with the core site charge: 12.8–15.7 % low, ρ +0.50 to +0.63, because the shell-term well puts the Fermi-surface orbit at +1 to −5 MeV (several unbound, rms 3.5–8.7 fm). Derived identity: production ΔE_C = S(A)/A, i.e. the odd proton at the mean site potential. Orbits bound by ≥ 2 MeV fall −6.7 % short (post hoc, Nolen–Schiffer sized). Next lead: tie the orbit's decay to the model's own proton separation energy (new preregistration). Report: project files `coulomb-shape-2026-12-07/valence-orbit/`.
