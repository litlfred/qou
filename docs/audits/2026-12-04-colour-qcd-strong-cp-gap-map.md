# Colour SU(3), QCD and strong CP — gap map (2026-12-04)

Stability epic `qou-5vkl`, sibling S3 (fronts `8f-colour`, `8f-qcd`). Beans
re-read from `cat/cat-harness/beans` on 2026-12-04; Lean names checked against
`main` at `673c10b84`.

Tiers follow `qou-8lxd`: **standard** = true of any SU(3) / any ribbon category,
not evidence for the framework; **framework** = uses a QOU-specific object.

## 1. What moved today

**Strong CP, CP-even step (`tqcp` piece 1, `qou-tcpx` §1).** New file
`QOU/StandardModel/ColourSingletFramingPhase.lean` (0 `sorry`, no axioms).

* Hecke side, exact: the full twist `(σ₁σ₂)³` acts on the Specht modules of
  `H₃(q)` (corpus quadratic `σ² = (q − q⁻¹)σ + 1`) by `q⁶`, `1` and `q⁻⁶` on
  `(3)`, `(2,1)`, `(1³)`; the `(2,1)` case is an explicit seminormal `2 × 2`
  check (`fullTwist_21`).
* Ribbon side: `θ_{X⊗Y} = c² (θ_X ⊗ θ_Y)`, naturality of `θ`, `θ_𝟙 = id` and
  `Λ³W ≅ 𝟙` give one equation on the `(1³)` summand. It fixes the three-strand
  normalisation `ν = q⁶` (`normalisation_eq`), and then the framing phases are
  decuplet `q¹²`, octet `q⁶`, singlet `1` (`framing_phases`). These are
  `q^{C₂(λ)}` for SU(3), as they must be.
* Consequence: the singlet phase is the constant `1`, so it is CP-even at every
  `q` and `θ = 0`, never `π` (`singlet_theta_zero`). `ColorSectorCPEven` gets a
  constructed witness whose phase is the computed singlet twist
  (`colorSectorCPEvenOfSinglet`), not a mirror pair assumed to have zero writhe
  (the older `colorSectorCPEvenOfMirrorPair`). At a real `q > 0, q ≠ 1` the
  octet and decuplet channels are **not** CP-even (`octet_not_cpEven`,
  `decuplet_not_cpEven`).

Tier: **standard**. What it buys: the strong-CP CP-even step now rests on the
colour object `W` with `Λ³W ≅ 𝟙` (bean `qou-ni4b`), not on a separate
writhe-cancellation hypothesis. It complements `ColourSingletSelectionRule`
(colour singlet ⇒ symmetric spin ⊗ flavour), which takes the same singlet as input.

**Not addressed:** the smallness residual `|θ| < 10⁻¹⁰` (the framing phase is
exactly `1`, so any residual has to come from elsewhere); confinement
(`qou-1jqd`).

**Multi-baryon singlets (`qou-c3kt`).** A summand isomorphic to `𝟙` has twist
`1` by naturality, so `(A, A, A)` needs nothing new for `θ`. What the
two-baryon singlet `(2,2,2)` adds is a constraint: with the baryon equation
it forces `κ¹⁸ = q⁻⁶` and `t⁹ = q²⁴`, the `SU(3)` normalisation `κ = q^{−1/3}`,
`t = q^{8/3}` up to roots of unity, not the `U(3)` one
(`singlet_pair_forces_su3_normalisation`; `su3_normalisation_solves` shows the
hypotheses are consistent). The `n = 6` Jucys–Murphy eigenvalue
`q^{2c(2,2,2)} = q⁻⁶` is the named hypothesis `hJM6` (standard, cited; the
Specht module is five-dimensional and not built here).

## 2. Gap map

| Item | Bean | Status | Carrier / evidence |
|---|---|---|---|
| `H₃(q)` has no 3-dim irrep; commutant derived algebra `sl₂` | `qou-ni4b` | **proved (negative)** | `ThreeStrandColourTowerCP` content (PR #8139) |
| Colour on `(ℂ³)^{⊗n}` via `U_q(gl₃)` commutant | `qou-ni4b` | **standard**, needs a 3-dim `W` | full-tower probe, PR #9059 (T1) |
| Framework-native colour action on the 3-strand Hecke space | `qou-ni4b` | **open** | K0–K4 family: K4 excluded in class (Gröbner); K0 passes (a)–(e), fails (f) |
| Abstract colour action on octonions | `qou-1gix` (scrapped) | **proved, tautological** | `OctonionColourActionBaseModule` |
| Flavour vs colour triples separable by object data | — | **proved negative** | `FlavourColourDiscriminator.no_object_gate_separates` |
| Colour singlet ⇒ symmetric spin ⊗ flavour | — | **conditional** (Fermi + singlet inputs) | `ColourSingletSelectionRule` |
| `θ ∈ {0, π}` from CP-even pure phase | `tqcp` | **proved** | `ThetaQcdFramingCp.framingPhase_eq_pm_one` |
| CP-even colour framing phase | `tqcp`, `qou-tcpx` | **conditional on `Λ³W ≅ 𝟙`** (today) | `ColourSingletFramingPhase` |
| `θ = 0`, not `π` | `tqcp` | **conditional on `Λ³W ≅ 𝟙`** (today) | `singlet_theta_zero` |
| `θ` smallness residual | `tqcp` | **open**, no route proposed | — |
| `arg det(M_u M_d) = 0` with `J_CP ≠ 0` (Hermitian Yukawas) | `qou-tcpx` §2 | **standard**, proved | `Transcendental/StandardModel/StrongCPWritheCancellationAndStringTension.lean` |
| SU(3) Casimirs `4/3`, `3`, ratio `9/4` | `qou-tcpx` §3 | **standard**, proved | same file |
| String tension / area law from the crossing gap | `qou-tcpx` §3, `qou-1jqd` | **open** (`0/7` candidates in band; no selection) | same file, probe `sm8w_strong_cp_string_tension` |
| Level-3 channel `z₃ = q⁵/(q⁴+q²+1)` forced by `[3]_q` | `qou-lxh5` | **proved forcing**; test **failed to find a colour observable** | `level3_su3_channel_probe` (2026-10-10) |
| `α_s` | `qou-5iaz` | **open**, blocked on `qou-ni4b` | two unfixed expressions, neither wired |
| Meson flux-tube braid (J/ψ) | `qou-qpj9`, `qou-886m`, `qou-k4l2` | **open** | — |
| Colour-cubic discriminants | `qou-ozyt` | **proved — close** | see §3 |
| Colour-cubic saddle closed form | `qou-z03j` | **proved on main** (palindromic → trinomial chain) | `BraidKnotOctonion/ColourCubicDiscriminant.lean` |
| Lattice-QCD / O–S positivity from QOU | `qou-jsx5`, `qou-1puy`, `qou-3ffh` | **open** | — |
| SU(3) gauge theory vs 3-label index | `qou-pa2f` | **assessed: a 3-label index**; no Yang–Mills functional | bean body |

## 3. Beans closed or updated with evidence

* **`qou-ozyt` → completed.** All three assertions are Lean theorems on main:
  palindromic (`w_cubic_of_palindromic`), reciprocal (`disc_inv_mul`,
  `colourDiscriminant_reciprocal`), and the discriminants, with the value
  `−80000 = −2⁷·5⁴` correctly attributed to the reduced cubic
  (`QOU.Brings.reducedCubic_discr`), the sextic's `−2¹⁹·5¹⁰`
  (`colourSextic_discr_factored`) and the trinomial's `−8/25`
  (`saddleTrinomial_discr`), in `BraidKnotOctonion/ColourCubicDiscriminantValues.lean`.
  The mis-attributing docstring the bean flagged has been corrected on main.
* **`tqcp`, `qou-tcpx`:** progress note pointing to §1; both stay open
  (smallness, string tension).
* **`qou-z03j`:** left open for review (its own note asks for a read before
  closing); the chain it asks for is proved in `ColourCubicDiscriminant.lean`
  (`colourSextic_eq_trinomial_chain`). Recommend closing.

## 4. Next cheapest steps

1. Discharge `hJM6`: either build the five-dimensional seminormal `(2,2,2)`
   representation of `H₆(q)`, or prove the general Jucys–Murphy eigenvalue
   `q^{2c(λ)}` of the full twist (Mathas Ch. 3).
2. `qou-ni4b`: owner ruling 2026-12-04 15:21Z keeps `W` with `Λ³W ≅ 𝟙` a named
   hypothesis (no colour axiom datum, no reuse of flavour `W`, K0 not counted).
   The bean stays a derivation target.
3. `qou-lxh5`: the level-3 channel still has no colour observable with a corpus
   map from a Markov trace; the CP-even singlet phase above is a candidate
   structural check (it is 1 exactly on `(1³)`), not a measurement.

## Literature

Reshetikhin–Turaev, *Ribbon graphs and their invariants derived from quantum
groups*, CMP 127 (1990); Turaev, *Quantum invariants of knots and 3-manifolds*,
Ch. XI; Kassel, *Quantum Groups*, Ch. XIV (twist `q^{⟨λ,λ+2ρ⟩}`);
Dipper–James, *Representations of Hecke algebras of general linear groups*
(1986/87) and Mathas, *Iwahori–Hecke algebras and Schur algebras of the
symmetric group* (1999), Ch. 3 (Jucys–Murphy elements; full twist on `S^λ`
is `q^{2c(λ)}`). Strong CP background: 't Hooft (1976); Peccei–Quinn (1977);
Ellis–Gaillard (1979) for the CKM-induced radiative `θ̄`.
