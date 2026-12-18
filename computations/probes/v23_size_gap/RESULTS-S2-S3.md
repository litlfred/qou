# V(2)³ size probe: S2 and S3 results

Preregistration: `preregistration.md` (eaa024d, committed before any run). Issue #14487.

## S2: the 0p contact radial factor (check 4)

F = ⟨(0p)² L=0 | δ(r₁−r₂) | (0p)² L=0⟩ / ⟨(0s)² L=0 | δ(r₁−r₂) | (0s)² L=0⟩ for oscillator orbitals.
The ratio does not depend on the length b.

**F = 5/4.** This is exact, and two independent constructions give it (`s2_contact_radial_factor.py`, `s2-contact-radial-factor.result.json`):

- **A. Spherical, CG sum.** The coupled (0p)² L=0 amplitude at r₁ = r₂ is −√3/(4π). Its angular integral is 3/(4π), against 1/(4π) for (0s)².
  - ∫R₀ₚ⁴r² / ∫R₀ₛ⁴r² = 5/12.
  - F = 3 · 5/12 = 5/4.
- **B. Talmi/Jacobi.** Write the Cartesian orbitals in centre-of-mass and relative coordinates. The contact sets the relative coordinate to r = 0; integrating over the centre of mass gives 5/4.

F lies inside the preregistered window [1/4, 4]. It multiplies the ¹⁴N gap by 5/4, so the contact pair does **not** close the shortfall.

## S3: the required unit (no-go form)

The gap is E_unit · F · Δw(q₀), with Δw(q₀) = 0.0044909001064932 from S1.

| unit | ¹⁴N gap | shortfall vs 2.313 MeV (comparison only) |
|---|---|---|
| E₀ = 4.22748 MeV | 0.023732 MeV | 97.5× |
| E₀-tower 2.656·E₀ = 11.228 MeV | 0.059700 MeV | 36.7× |
| E_req = 2.313 / (F·Δw(q₀)) | 2.313 MeV | ≈ 412.0 MeV |

No derived unit is selected here. Neither corpus unit reaches E_req.

The measured 2.313 MeV appears only in the comparison column. It enters no formula or proof.

## Reading

The V(2)³ spin reading gives the right sign, and its size starts at (16/9)h³. The spatial factor is of order one (5/4). At q₀ that leaves the gap about 97× short with E₀.

A V(2)³ bond with this unit cannot by itself produce the ¹⁴N gap. Closing it needs either a unit near 412 MeV that is derived and not chosen, or a term of lower order in h.

## S1 check 3: proved bound on (1, q₀]

`s1_bound.py` (`s1-bound.result.json`) proves, by exact Sturm root counts over ℚ[q] on (1, 111/100], which contains q₀ = 1.10998…:

- ρ = r₀/r₁ > 1 and ρ is increasing;
- (ρ−1)/ρ ≥ (16/9)h³ and ρ − 1 ≤ 4h³.

With (x−1)/x ≤ ln x ≤ x − 1 this gives **(16/9)h³ ≤ Δw(q) ≤ 4h³ on the whole interval**. So for any q in (1, 1.11] the ¹⁴N gap is at most E · (5/4) · 4 · (0.11)³ = 0.006655 · E. That is at most 0.0281 MeV with E₀, and it needs E ≥ 347.6 MeV to reach the comparison.

The no-go therefore does not depend on the exact value of q₀.
