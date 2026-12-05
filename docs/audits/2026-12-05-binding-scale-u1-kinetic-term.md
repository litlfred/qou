# Binding scale under U-1, and why a kinetic term cannot close the heavy deficit (qou-h1e0, qou-brng)

Records the findings of an outside session ("Binding scale under U-1: what the definitions say", M4, 2026-12-05) whose
working note never reached the repository, plus an independent re-derivation of every self-contained number in it.
AME2020 values are comparison only. Nothing is fitted, wired, or chosen by its miss. No result here enters a formal
proof as an empirical input.

Probe: `computations/probes/binding_scale_u1_kinetic/binding_scale_u1_kinetic_probe.py` (mpmath, 50 dps, PASS, under a
second). Rows marked **re-derived** were recomputed here; rows marked **reported** come from the outside session's note
and were not re-run here (they need the production table run).

## 1. Two tables, two units

| | unit | status |
|---|---|---|
| α-simplex isotope table (`canonical_isotope_witness.py`, PR 11751) | S in `qbeta_e0.canonical` (U-1 by the 2026-12-04 E₀ ruling); P (Fermi asymmetry) and C in pion/proton units | reported: U-1 multiplies S by 1/u(q₀) = 1.0751 once; since S ≈ P + C, B moves by about +10 % |
| production table (`tetrahedral_3d_simplicial_binding.py`) | pair weight m_e·(1+q)/ℏ_q³·b₁ = U-1 × q⁵(q+1)²/((q−1)²(q⁴+1)) | **re-derived**: the factor is 246.300 at the proton q₀; it has a double pole at q = 1 that U-1 does not have; it rests on `conj:linear-spectral-measure` and is not derived |

## 2. The production deficit is not a unit, and not the pair cap (reported)

* A unit rescales every A equally. The miss is A-dependent: AME wants S × 0.94 (A 2–4), 1.04 (5–16), 1.25 (17–56),
  1.30 (57–150), 1.31 (151+).
* The edge budget per nucleon is 1.5 at ⁴He and 1.47–1.49 from ¹⁶O to ²⁰⁸Pb: saturated identically.
* Under cap = min(1, 3/deg) every nucleon with deg ≥ 3, surface sites included, hands out total pair share 3. So the
  pair part of S carries **no surface term**; the He→Pb growth comes only from faces, tetrahedra and hinges.
* SEMF-shaped reading (comparison only): model a_v ≈ 9.3, a_s ≈ 3.9 MeV; AME with Coulomb removed a_v ≈ 12.6,
  a_s ≈ 8.5 MeV.
* A shared port budget for faces and tetrahedra would lower bulk S, not raise it: in the bulk the edges alone use all
  6 ports of the CKM (3,3) web.

**Tension to record, not resolve.** The outside note argues "cap 3/deg matches the CKM count, no factor 2 to recover".
The merged W6 Conditional row (PR 11260, `conj:bond-uses-one-fundamental-port`, no instance) reads the same web with a
bond on *one* fundamental port, cap min(1, 6/deg), and gives mean 8.1 % (light +49 %, heavy +5.3 %). These are the two
readings of "how many ports a bond uses", which qou-h1e0 already lists as open. W6 is also coordination-blind for
deg ≥ 6, so neither reading restores a pair surface term.

## 3. The reading-3 ceiling bounds the growth (re-derived)

PR 11711 (`ReadingThreeTraceFloor.lean`, sorry-free) bounds the readout by A·log₂(τ₃(V³)[2]³) − log₂[3A+1]_q bits.
Per nucleon: 1.9925 (⁴He), 2.4193 (¹⁶O), 2.5096 (⁴⁰Ca), 2.5583 (²⁰⁸Pb), so growth He→Pb is **at most ×1.284**. The
strand-routing thread reports no coordination dependence in the algebra (any pairing is reachable by conjugation).
Reported: production S/A already grows ×1.26 (6.8 → 8.6 MeV); AME with the corpus Coulomb removed needs ×1.53.

**Consequence, conditional on "binding ∝ readout at a fixed energy per bit":** no extra bonds and no longer strand
cycles can supply the heavy binding. Either binding is not proportional to the readout, or S carries a term outside
the reading-3 trace.

## 4. The kinetic-term route (owner's outside-session pick: "Add a derived kinetic term")

The corpus has no term that costs light nuclei more: the α-simplex P vanishes identically at N = Z (asymmetry only),
and the production table has no kinetic term.

| term | formula | value | verdict |
|---|---|---|---|
| ε_F (corpus, (2/9)(9π⁴/2)^{1/3} m_π²/m_p) | — | 35.047 MeV; k_F = 1.2996 fm⁻¹; r₀ = 1.1721 fm; k_F r₀ = (9π/8)^{1/3} = 1.5232 | re-derived |
| Weyl hard-wall surface | E_s = ε_F (k_F r₀)²/2 · A^{2/3} | a_s,kin = **+40.66 MeV** | re-derived; ≈ 5× the whole empirical a_s, unbinds ⁴He; needs a sharp edge the corpus does not have |
| ETF Thomas–Fermi part, Fermi profile a = 0.5257 fm (corpus 2.31 fm 10–90 % surface) | ∫[Cρ^{5/3} − (3/5)ε_F ρ] dz | −1.2439 MeV/fm² | re-derived; ≤ 0 for every profile with 0 ≤ ρ ≤ ρ₀, because x^{5/3} ≤ x on [0, 1] |
| ETF gradient part | ∫ (ħ²/8m)(ρ′)²/ρ dz | +0.7316 MeV/fm² | re-derived |
| total, ξ = 1/9 (Kirzhnits) | — | a_s,kin = **−20.07 MeV** | re-derived |
| total, ξ = 1 (Weizsäcker) | — | a_s,kin = **−8.84 MeV** | re-derived |
| sign change | — | positive only for t < 0.59 fm (ξ = 1/9) or t < 1.77 fm (ξ = 1) | re-derived; the corpus surface is 2.31 fm |

**Result: negative, scope (a).** At the corpus's own surface the derived kinetic surface term *adds* binding to light
nuclei relative to heavy ones, the opposite of what the deficit needs. The hard-wall sign needs an edge thinner than
any derived corpus surface. A kinetic cost would also need a matching rise in the strong scale, since light nuclei are
already about right (²H +2.4 %, ⁴He +3.7 %, reported).

Scope note: this is the *kinetic* part of a local-density functional at the corpus ε_F and surface. It does not exclude
a non-local or finite-A term; §5 says what the literature allows there.

## 5. Literature on what remains

1. **The smooth finite-size kinetic terms are exactly the Weyl / ETF terms.** The surface and curvature corrections to
   the Fermi-gas level density are the Weyl expansion (Hill–Wheeler, Phys. Rev. 89 (1953) 1102; Balian–Bloch,
   Ann. Phys. 60 (1970) 401). For a diffuse surface the semiclassical form is the extended Thomas–Fermi functional
   with gradient coefficient ξ = 1/9 (Kirzhnits, Sov. Phys. JETP 5 (1957) 64; review: Brack, Guet, Håkansson,
   Phys. Rep. 123 (1985) 275; Brack–Bhaduri, *Semiclassical Physics*, 1997). So §4 already covers the smooth kinetic
   route; the curvature term is O(A^{1/3}) and smaller.
2. **Shell / finite-A quantisation cannot carry a smooth trend.** The Strutinsky shell correction is by construction
   the difference between the discrete and smoothed level sums and averages to zero across A [strutinsky1967];
   macroscopic–microscopic models put it on top of a shell-free smooth part (FRDM: Möller, Nix, Myers, Swiatecki,
   At. Data Nucl. Data Tables 59 (1995) 185). A systematic He→Pb growth of ×1.53/×1.28 ≈ ×1.2 in S/A is a smooth
   trend, so a shell term cannot supply it. The same literature answers the shell thread's question (PR 11756):
   the shell energy belongs on a shell-free macroscopic part, which is why D12a double counts on the F1 placement.
3. **In real nuclei the surface energy is a missing-interaction effect, not a kinetic one.** The liquid-drop surface
   term is the binding lost by surface nucleons with fewer neighbours [weizsacker1935]; Bethe–Bacher, Rev. Mod.
   Phys. 8 (1936) 82; Myers–Swiatecki, Nucl. Phys. 81 (1966) 1. In ETF/Skyrme language the positive surface tension
   comes from the density-dependent interaction, and the kinetic part is small or negative (Brack et al. 1985), in
   line with §4. The model's port cap removes exactly this term from the pair part (§2).

Reading of the literature (agent's judgement, not a finding): the remaining route is "binding is not proportional to
the q₀ readout": a pair part whose per-nucleon total depends on the number of actual contacts, so surface nucleons
lose binding, with any shell term placed on that shell-free macroscopic part. Deriving that coordination dependence is
the open datum; the corpus fixes only the saturated (bulk) port budget.

## 6. Beans

qou-h1e0 (strong deficit, owned by the outside thread "Derive the missing strong binding", PR 11745), qou-brng
(readout ceiling), qou-jn4w (shell placement, PR 11756). Nothing is closed here.

## 7. Route A (owner card 2026-12-05 09:41Z): contact-dependent budget, first measurement

Ruling recorded in `docs/coordination/owner-rulings.md`. Readings and predictions were committed before scoring
(`computations/probes/contact_dependent_budget/PREREGISTRATION.md`, commit before the probe). Probe
`contact_dependent_budget_probe.py`, 2548 nuclides, witness `contact-dependent-budget.witness.json`. AME is the
comparison boundary; nothing is wired, no scale is adopted.

* **R-a**: every simplex carries a constant share s (s = 3/12 strand-pair bulk value, or 6/12 W6).
* **R-b**: edges carry the constant s; faces, tetrahedra and hinges keep production's geometric-mean caps.

| reading | T1 a_v | T1 a_s | **a_s/a_v** | mean \|ΔB\|/B | median | 2–16 | 17–56 | 57–150 | 151+ |
|---|---|---|---|---|---|---|---|---|---|
| AME + corpus C (comparison) | 13.96 | 14.90 | **1.067** | — | — | — | — | — | — |
| production | 9.98 | 7.73 | 0.775 | 30.8 % | 31.8 % | +17.3 | −21.5 | −29.6 | −34.4 |
| R-a s=1/4 | 9.83 | 15.93 | 1.621 | 53.7 % | 53.6 % | −59.2 | −54.9 | −52.5 | −54.1 |
| R-b s=1/4 | 9.96 | 11.52 | 1.157 | 40.5 % | 41.1 % | −24.7 | −36.5 | −39.4 | −43.0 |
| R-a s=1/2 | 19.65 | 31.87 | 1.621 | 27.3 % | 29.0 % | −6.8 | +6.0 | +24.0 | +35.9 |
| R-b s=1/2 | 13.07 | 15.50 | 1.186 | 13.1 % | 12.4 % | +1.9 | −12.9 | −12.6 | −12.1 |

Readings of the table:
* **T1 (scale-free).** Route A does what the literature says the missing piece should do: the surface-to-volume
  ratio rises from production's 0.775 toward AME's 1.067. R-b (edges on contacts, cells capped) lands at
  1.16–1.19, about 10 % high; R-a (everything on contacts) overshoots to 1.62.
* **Predictions.** As preregistered, s = 1/4 lowers S everywhere and is worse than production; s = 1/2 raises the
  bulk. R-b at s = 1/2 leaves a near-flat −12 to −13 % shortfall above A = 16 and +1.9 % below, i.e. the
  remaining miss above A = 16 is scale-shaped. That scale is `conj:linear-spectral-measure` (not derived); the
  diagnostic factor to AME's a_v is 1.068 and is **not adopted**.
* **Not a fit.** Only the two preregistered shares were scored; s was not tuned. R-b s=1/2 uses W6's port count,
  so it is Conditional on both `BondUsesOneFundamentalPort` and the new class below.
* **Coulomb note.** The outside note's comparison a_v ≈ 12.6, a_s ≈ 8.5 came from a different Coulomb and fit
  set; with the corpus `coulomb_energy_mev` on all A ≥ 16 the AME fit is 13.96 / 14.90. The ratio test uses the
  latter consistently.

Lean: `QOU/Nuclear/ContactDependentBudgetConjecture.lean`, class `BondShareIsContactCount` (no instance) with
`totalShare_bulk`, `totalShare_lt_budget` and
`totalShare_strictMono` (under the class, surface nucleons hand out less).

Open datum for route A: derive why a surface bond keeps the bulk share (the class), and which port count (3 vs
6) the bond uses; the overall pair-weight scale stays the separate open datum.

**Radial (shell-free) placement, requested by the shell thread (qou-jn4w).** Same rule R-b s=1/2 on the radial FCC
ordering (`build_fcc_shell_ordering(layers=False)`): mean 12.4 %, median 11.9 %, signed bands +1.9 / −12.9 / −12.0 /
−11.2 %. The radial and layered (F1) occupied sets coincide for A ≤ 68 and differ above, so only A ≥ 69 moves.
Per-nucleus array: witness key `per_nucleus_Rb_half_radial` (columns Z, N, B under R-b s=1/2, B under the production
rule, both minus the corpus Coulomb).
