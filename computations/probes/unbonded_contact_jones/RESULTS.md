# Unbonded-contact Jones weight: results (2026-12-19)

Preregistration: [`PREREGISTRATION.md`](PREREGISTRATION.md), committed (52f70ffac) before any check ran.
It is left unedited. One wording slip in it: the J2 line reads "P e₂ P = δ⁻¹·P·(δ⁻²·δ²)…";
the claim it meant, and the one scored, is the ratio ⟨E_bc⟩/⟨E_ab⟩ = 1/[2]².

## J1, Lean (holds)
`QOU/Nuclear/UnbondedContactJonesWeight.lean`, generic `[CommRing R] [Ring A] [Algebra R A]`:
with e₁² = d·e₁, e₃² = d·e₃, e₁e₃ = e₃e₁ and e₃e₂e₃ = e₃, the pair P = e₁e₃ satisfies
P e₂ P = d·P (unbonded contact) and P e₁ P = d³·P (bonded), so d²·(P e₂ P) = P e₁ P.
lean-direct `-DautoImplicit=false -s 65536` exit 0; `#print axioms` shows only propext / Quot.sound, no sorryAx.

## J2, J3, R-matrix on V^{⊗4} (`rmatrix_check.py`, sympy exact, holds with one missed sub-prediction)
Hecke-normalised Ř, E = q − Ř. Bonded compression λ = (q²+1)³/q³; every unbonded contact
λ = (q²+1)/q: planar (2,3), and (2,4), (1,3), (1,4) in every over/under choice. Ratio q²/(q²+1)² = 1/[2]²
= 0.24729788674803459840622064838 at q₀.
J3 predicted the crossed contacts differ from the planar one by a unit factor. They do not: they are equal.
So the weight is the same for every contact geometry, which is what an FCC bulk needs.

## Scoring (`score_probe.py`, 2548 AME rows, proton anchor)
| Arm | T1 a_v | T1 a_s | a_s/a_v | mean abs err | median | A 2–16 | 17–56 | 57–150 | 151+ |
|---|---|---|---|---|---|---|---|---|---|
| AME + Coulomb | 12.8223 | 11.9121 | 0.92901 | | | | | | |
| P production | 10.1003 | 8.07038 | 0.79902 | 23.94 % | 24.45 % | +19.48 | −18.5 | −23.46 | −25.27 |
| R-b (½ every contact) | 13.1982 | 15.8586 | 1.2016 | 6.252 % | 5.098 % | +4.083 | −9.877 | −6.49 | −2.892 |
| J (cap + unbonded 1/[2]²) | 12.4028 | 11.96 | 0.9643 | 6.375 % | 5.414 % | +28.84 | −4.702 | −6.022 | −4.471 |

J4: ⁴He, J − P = 0 (holds; every ⁴He contact is bonded). J5: bulk degree-12 share 0.435473 (7/16 at q = 1, holds).

## Predictions scored
- Bar (mean ≤ R-b and heavy within ±2 %): **fails** (6.375 > 6.252; heavy −4.47 %). Scope (a): this weight, with the production cells and cap, alone does not close the level.
- "Mean above R-b": held. "Heavy more negative than −2.9 %": held.
- "J between P and R-b in every bulk band": missed; at 17–56 J (−4.7 %) beats R-b (−9.9 %).

## What is new
The surface-to-volume ratio a_s/a_v is 0.964 against AME 0.929 (production 0.80, R-b 1.20),
with a_s within 0.4 % of AME and a_v 3.3 % short, and no fitted number. The light band overbinds
(+28.8 %), on top of the production +19.5 % asymmetry defect. Not wired; nothing changes in compute.
