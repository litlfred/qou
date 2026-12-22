# The n–p difference with K in the density: bound electron, linking number and the vacuum ring (2026-12-18)

Thread "Close the n–p splitting conditional". Owner messages 2026-12-18: "keep K as density, but re-understand
the p–n diff" (15:48Z); "we have 5 strands", "electron is BOUND to proton… track γγ", "try all" (15:52–15:54Z);
card taps "Derive the count, test both" (15:52Z) and "Find a ln 2-free unit" (16:07Z); "try other 2-free units in
table on vacuum ring" and "lean prove, write up and add to corpus" (16:21Z).
Preregistrations (written and timestamped before each run): project folder
`np-conditional-2026-12-18/five-strand/PREREGISTRATION.md` (+2 addenda) and `PREREG-unit.md`.
Probes there: `probe5.py`, `grid.py`, `family.py`, `units.py`, `units_vr.py`, `l2sym.py`, `vacring.py`,
plus `k-charge-energy/{k,pin,moment,parity,norm}.py`. No measured value enters any formula; CODATA appears only as a comparison
column. No reading is adopted and nothing is wired.

## 1. Where the "mixed" reading really sits
- K as observable everywhere (proton read per state on W_p too): re-pin q₀ 1.1099786 → 1.1159351, ħ +4.85 %,
  muon anchor −9.0 %. Using the same reading for the Borromean term of m_n gives m_n − m_p ≈ −186 MeV.
- Θ = Δ·F·ρ commutes with every B₃ and B₅ generator and inverts K. So a K-density state conditioned on a charge
  sector is blind to p vs n for every braid word. The linear response (covariance of H with V³) is 0 on the doublet
  and O((q−1)⁵) on all of V³.
- Main's cell already has K in the density: Ω(P_μ V³) = q^μ t/[2]³. Dividing by the classical count d_μ/[2]³ gives
  (q⁻¹ − q)t/3 (main). Dividing by the quantum weight Ω(P_μ) gives 0. No divisor gives main × 3q³/[2]³ (the old
  Markov backup). The open choice is the divisor, not K's place.

## 2. Bound electron (5 strands)
β⁻ skein: n·T(3,5) → p ⊔ e⁻ ⊔ unknot. Couplings of an electron strand to V³: γγ clasp σ², loops, both signs. Results:
- Markov reading: the ratio is the same for the Hopf electron σ² and the 3-strand electron σ₀σ₁σ₀ (stabilisation),
  for the clasp and the loop. This resolves the electron-form tension in this reading.
- Conditioned per-sector readings depend on both the electron form and the sector.
- Leading order: E ≈ L·u·m_e/ln 2 in the log unit (L = linking number). Clasps are additive through u³.

## 3. Vacuum-ring split (Lean `QOU.Nuclear.NPBoundElectronVacuumRing`)
r_clasp = q·(δ²−2)/δ; r_loop = q³·(δ²−2)/δ·A'(δ)/B'(δ); τ_e = q³·(δ²−2)/δ²; δ = [2].
The coupling vacuum parts are 1 at δ = 2. The electron's is ½, the source of ln 2. Jets: r ≡ 1 + L(q−1) mod (q−1)².
Lean: `clasp_split`, `loopA_vacuum`, `loopB_vacuum`, `tau_split`, `vacuum_parts_at_two`, `clasp_jet`, `loop_jet`,
`tau_jet` (CommRing, explicit inverse, no Field, no sorry).

## 4. ln 2-free units (E/m_e series in u; loop row; m_n − m_p at q₀ = m_e + E, comparison only)
| unit | loop E/m_e | m_n − m_p (MeV) |
|---|---|---|
| U1 U(r)/U(τ_e), U = −q∂_q log | 1 + 7u/3 − 14u²/9 | 1.1371 |
| V2 ln r / ln(2τ_e) | 1 + 7u/6 − 7u²/18 | 1.0817 |
| V1 framing only L/3 | 1 | 1.0220 |
| U2 U(r)/U(clasp) | 3 + O(u³) | 2.0450 |
| U3 (r−1)/(c−1) | 3 + 3u + 7u² | 2.2490 |
Electron-normalised units give m_n − m_p → 2m_e at q = 1 with the Hopf loop, the classical value of main's cell
(2 + 4u + 7u²). Comparison only: main 1.2761, CODATA 1.29333.

## Open
Which coupling "Hopf link ⊕ e⁻" (nucleon-from-photons) denotes. Which unit and which divisor are derived.

## 5. Markov ratios in Lean (Carl 16:27Z "prove in lean")
`QOU.Nuclear.NPBoundElectronMarkovRatios`: V^{⊗4} splits into weight spaces W_m (dims 1,4,6,4,1) preserved by every σ_k;
scaled generators q·σ_k, q·σ_k⁻¹ are matrices over ℤ[q] (checked against the 16×16 action by `check16.py`). Step lemmas
for every prefix product, weight-space traces, and `clasp_ratio`, `loop_ratio` (pure `ring`, CommRing, no native_decide).
## 6. Six strands (Carl 17:08Z "do the 6 strand")
`QOU.Nuclear.NPElectronStabilisation`: for any `MarkovTraceFamily` (the corpus Markov axioms) and any X ∈ H_m,
`tr_{m+1}(ι(X·g)·σ_last·ι(g)) = z·tr_m(X·g²)`: the 3-strand electron σ₀σ₁σ₀ in the last slots is z times the Hopf electron,
for every coupling, so all coupling ratios agree (`ratio_independent`). Probe `stab.py`: K-trace on V^{⊗6} vs V^{⊗5} has
ratio q² for F0, clasp, loop, inverse clasp and random words, i.e. z_D = q³/(q²+1) after ÷[2].
