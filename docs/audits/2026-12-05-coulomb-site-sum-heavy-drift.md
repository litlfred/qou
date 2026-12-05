# The heavy-pair Coulomb drift is the self-term: charge on the packed sites

**Date:** 2026-12-05 · **Beans:** `qou-922d` (Coulomb error attack), `qou-usft` (Coulomb radius), `qou-mbfv` (energy-to-length map)
**Preregistration:** [`PREREGISTRATION.md`](../../computations/probes/coulomb_lattice_strand_sum/PREREGISTRATION.md), pushed (`f0c9f147a`) before any code.
**Probe:** [`lattice_strand_sum_probe.py`](../../computations/probes/coulomb_lattice_strand_sum/lattice_strand_sum_probe.py) (mpmath 50 dps, proton pin), witness `lattice-strand-sum.witness.json`.
**Lean:** [`QOU/Nuclear/CoulombSiteSum.lean`](../../folio/quantum-observable-universe/lean/QOU/Nuclear/CoulombSiteSum.lean), sorry-free (lean-direct exit 0; axioms propext, Classical.choice, Quot.sound only).
**Nothing is wired.** AME2020 is the comparison boundary only.

## Question

Since PR #11344 production uses the cell `c = q₀²` (ball radius `q₀²·λ̄_π·A^{1/3}`). It fits ³H/³He (+0.8 %) and drifts to −21..−24 % on the heavy mirror pairs (A = 23–39). The 2026-12-04 one-radius audit (Part R and addenda) showed the coefficient each pair needs falls from 1.24 to 0.94, and that no single skin on a sharp radius fits both the light pairs and the heavy α touching radius. Where does the drift come from, and does it fix the spacing d?

## Literature

* Bethe–Weizsäcker counts Z(Z−1) pairs: a proton does not repel itself. Coulomb exchange and the Nolen–Schiffer anomaly (Nolen–Schiffer 1969; Auerbach, Phys. Rep. 98 (1983) 273): a uniform-ball direct term overestimates light displacements, most at small A.
* Folded charge densities (Friar–Negele 1975) and the Yukawa-folded Coulomb energy (Davies–Nix 1976) lower the energy by a term in (a/R)².
* Charge radii: r₀ falls from about 1.5–1.7 fm at A ≤ 4 to 1.2 fm (Angeli–Marinova 2013).

A uniform ball counts Z²/2 pairs including each proton's self-energy spread over the ball. On a finite set of sites there is no self term. That missing term is a fraction of order A^{−2/3}, and it is exactly the shape of the drift.

## Model

Nucleons on the site-centred FCC ball (the fixed sequence of `PREREGISTRATION-c-of-A.md`), spacing d. Each charge is a normalised Yukawa of range a, so two of them repel by `V(r) = (αħc/r)[1 − e^{−r/a}(1 + r/2a)]`. Isospin average over placements: a given site pair holds two protons with probability `Z(Z−1)/(A(A−1))` (Lean `pairProb_mul`, counting identity), so `ΔE_C = 2Z·S(A)/(A(A−1))` with `S` the pair sum over distinct sites (Lean `mirror_disp`).

Main arm (preregistered): `d = (3/2)λ̄_π` (the corpus `ℓ_bond` of `alpha-decay-gamow-tunneling`, the same length that gives `r₀^FCC = 1.172` fm for the α touching radius) and `a = λ̄_π/2` (the owner-ruled `CrossingStrandBondRangeHypothesis` at two strands, PR #11342).

## Result

ΔE_C error against the AME mirror split:

| pair | c = 1 | c = q₀² (production) | **site sum, d = 3/2 λ̄_π, a = λ̄_π/2** | same, point charges | d needed (a = λ̄_π/2) | d needed (point) |
|---|---|---|---|---|---|---|
| ³H/³He | +24.1 % | +0.8 % | **−22.2 %** | −11.1 % | 0.94 λ̄_π | 1.33 λ̄_π |
| ⁷Li/⁷Be | +27.8 % | +3.7 % | **−2.4 %** | +8.7 % | 1.45 | 1.63 |
| ¹¹B/¹¹C | +8.7 % | −11.8 % | **−10.5 %** | −2.0 % | 1.29 | 1.47 |
| ¹³C/¹³N | +13.5 % | −7.9 % | **−2.3 %** | +6.7 % | 1.45 | 1.60 |
| ¹⁵N/¹⁵O | +7.2 % | −13.0 % | **−6.4 %** | +1.7 % | 1.37 | 1.53 |
| ²³Na/²³Mg | −2.3 % | −20.7 % | **−4.1 %** | +2.5 % | 1.42 | 1.54 |
| ²⁷Al/²⁷Si | −5.3 % | −23.2 % | **−5.2 %** | +0.9 % | 1.41 | 1.51 |
| ³⁹K/³⁹Ca | −6.3 % | −23.9 % | **−3.3 %** | +1.8 % | 1.44 | 1.53 |
| median abs | 7.9 % | 12.4 % | **4.6 %** | 2.3 % | | |

Other arms (witness): d = λ̄_π gives +17..+33 %; d = q₀²λ̄_π gives +3..+14 %; one-strand smearing a = λ̄_π gives −20..−46 %.

Preregistered checks:

* **S1 fails (narrowly).** The needed d varies 13.2 % over A = 11..39 (limit 10 %). The spread is ¹¹B alone; over A = 13..39 it is 5.9 % (1.37–1.45 λ̄_π).
* **S2 holds.** The three heavy pairs are −3.3 to −5.2 %, against −21 to −24 % on production.
* **S3 holds.** ³H/³He is −22.2 % (hand value −22 %, disclosed in the preregistration).
* **S4 fails.** The two-strand smearing moves the heavy pairs by about 6 %, not under 5 %.
* **S5 holds.** The equivalent ball coefficient falls monotonically, 1.21 (A = 11) → 0.97 (A = 39), reproducing Part R's needed fall 1.09 → 0.94 without a c(A) law.

## Reading

1. **The heavy drift is the self-term, not a radius law.** Putting the charge on the packed sites removes it with one fixed spacing. From A = 7 to 39 the main arm sits between −2.3 % and −10.5 % with no trend in A. Part R's falling coefficient is what a uniform ball needs to imitate a sum with no self-pairs.
2. **One length now serves both sectors.** The α touching radius already uses `r₀^FCC` from `ℓ_bond = (3/2)λ̄_π` (within 0.4 dex on the heavy emitters). The site sum puts the heavy Coulomb pairs on the same length. The 2026-12-04 conflict ("Coulomb wants a thick skin, α a thin one") came from the sharp-ball Coulomb shape.
3. **³H/³He is the outlier.** Three sites at nearest-neighbour distance give −22 % (smeared) or −11 % (point). The q₀² cell fits ³H and fails heavy; the site sum is the reverse. A three-nucleon state is not well described by a rigid triangle of sites; a zero-point spread of the site positions would raise the A = 3 value (comparison: it needs d ≈ 0.94 λ̄_π with smearing).
4. **d is still not derived.** `ℓ_bond = (3/2)λ̄_π` is stated in the α block without a derivation. With the preregistered smearing, the heavy and p-shell pairs want d ≈ 1.37–1.45 λ̄_π; point charges want 1.51–1.63. Both bracket 3/2 but do not fix it, and choosing the smearing arm that lands closer would be selection. What a derivation must supply is the nearest-neighbour distance of two nucleons in the packed cluster, in units of λ̄_π.

Scope (a): the site sum is a better zero-fit description of A ≥ 7 mirror pairs than the production ball; it does not exclude the q₀² cell for A ≤ 4.

## Side fixes in this PR

* `scorecard_epistemic_status.py`: PR #11344 moved the mirror witness to c = q₀², so the gate's basis phrase "coefficient 1 on λ̄_π is a SELECTION" was gone and the gate failed on main. The production row `mirror_coulomb` is now the CellFibreSteps row, so it is re-classified **Conditional on CellFibreSteps** (class with no instance), with `conj:coulomb-cell-fibre-steps`. Gate: 61 rows, 0 failures.
* `coulomb_alpha_one_radius/c_of_A_probe.py`: its reference column assumed production c = 1; after #11344 a re-run double-counted q₀² (median 28.9 % instead of 12.4 %). Pinned to `cell="one"`; the committed witness reproduces unchanged.

## Next

1. Derive the nearest-neighbour distance d (bean `qou-mbfv`).
2. A = 3: zero-point spread of the site positions (preregister first).
3. If the owner wants it, wire the site sum as a Conditional row on `SitePackedCharge` (needs a conjecture block).
