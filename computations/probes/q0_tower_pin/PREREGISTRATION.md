# Preregistration: can the ruled mass tower itself fix q₀? (2026-12-07)

Written before `tower_pin.py` was run. Seen before writing (not predictions): the witness
`computations/mtower-colour-fidelity.witness.json` at the proton pin q₀ = 1.10998 gives, in the production
centre chart with common-strand bond reference and `K = 20`, the dimensionless bond terms
`b_n = 0.522642` (so `B(²H) = 2.3754 MeV` in the unit `U = m_e/f_U · 1/(1 − ħ_q²)`, +6.78 % against AME) and
`b_p = 0.368171` (from `B(³He) − B(²H)`).

**Gap (structural audit 2026-12-07, item 2).** q₀ is pinned by the proton identity
`m_p/m_e = 2 Vol(4₁) F_Bor/ħ_q² − 12`, which is not a value of the ruled tower
(`QOU.MassTheory.MTower.ProtonTowerPoleOrder.identity_ne_tower_mass`); its 12 is a Selected row.

**Owner gate (2026-08-02, clarified 2026-11-29).** q₀ is never computed from structure alone. Allowed: pin q₀
by one measured observable through a relation, and test the others at that q₀. So "fix q₀ by the tower" can
only mean: a measured observable `O` and a tower value `T(q)` with `O = T(q)` having exactly one root in the
range of interest. Measured values enter the pin, never a proof.

## H0 (no-go, a corollary of the proved bound; Lean)

`ProtonTowerBound.mass_ratio_le`: a tower rest mass obeys `m q²(q² − 1) ≤ m_e([2]² − 1)(q⁴ + 1)`. Corollary to
prove: if a ratio `r = m/m_e` is a tower rest mass at `q > 1`, then `q²(q² − 1) r ≤ ([2]² − 1)(q⁴ + 1)`, so
for `r ≥ 1836` the pin lies in `1 < q < q*(r)` with `q* − 1 ≈ 3/r`. No hadron or muon ratio can be the
tower's pin at a q that the lepton relation would accept. Pass: Lean compiles sorry-free, no measured value.

## T1 (compute): the tower's own binding rows as pins

The tower values of light-nucleus binding, cell P (production), centre chart, common-strand reference,
vacuum form S, `K = 12` (tail bound `(A − 1) f(1) T_lean(K)` reported):

- `g_A(q) = B_dim(A; q) · (q⁴ + 1)/(q²(q² − 1)) / (1 − ħ_q²)` in units of m_e,
  `B_dim(²H) = b_n`, `B_dim(³H) = 2b_n`, `B_dim(³He) = b_p + b_n`, `B_dim(⁴He) = b_p + 2b_n`.
- Words at a general q: the witness's fixed presentations, each Hecke letter `s + d` with `d ∈ {0, −h, −h/2}`
  rescaled as `d(q) = (d₀/h₀)·h(q)` (the averaged letter is `σ − (h/2)·1`, `mass_at_3A_proper`).
  Validation first: at q₀ the script must reproduce the witness `M_K` of p, n, bond.p, bond.n and the
  common-strand spect.p, spect.n to 10⁻²⁰ at the same K (run with K = 20 for the validation).

Scan `q ∈ [1.02, 1.40]` (step 0.02, refined by bisection to 10⁻⁸) and solve `g_A(q) = B_AME(A)/m_e` for each
A ∈ {²H, ³H, ³He, ⁴He}.

**Report**, for each A: every root `q_A`, whether `g_A` is monotone on the scan (so the root is unique there),
and at `q_A`: `ħ_q`, the muon relation `Vol(4₁)/ħ_q²` against 206.768, and the proton identity against 1836.15.

**Pass (the tower fixes q₀):** a unique root `q_A` for ²H (the cleanest row, A − 1 = 1 bond).
**Consistency (separate, reported, not a pass):** the four `q_A` agree to 1 %. Prediction: they do not, since
`B(³H)/B(²H) = 2` by construction (piece-locality) against 3.81 in AME; the spread measures that.
**Comparison:** `|q_²H − q₀(proton)|`. Prediction: about +0.5 %–1 % in `q − 1`, in the direction that
lowers U, since the tower is +6.8 % at q₀ and U ≈ m_e/(q − 1).

**Readout.** If T1 passes, the deuteron binding is an identity the tower satisfies by construction that
fixes a q₀; the report states what every other row then becomes (in particular the proton identity and
the lepton relation as predictions at q_²H). Nothing is wired, no block changes, no number in the paper moves;
adopting it would be the owner's ruling on the anchor (`precision-goals`, two-layer convention).

## T2 (compute): the n–p difference

`Δ(q) = M_S(n) − M_S(p)` (3-strand production pieces). Report its sign on the scan. Prediction: negative
everywhere (−0.0896 at q₀), so `U·Δ = m_n − m_p` has no root and the tower cannot pin on the n–p splitting.
