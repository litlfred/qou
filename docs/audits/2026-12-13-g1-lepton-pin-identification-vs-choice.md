# G1 lepton pin: identification fields versus choice fields (2026-12-13)

Thread "Close mass-tower and nuclear named choices". Group G1 of
`docs/audits/2026-12-13-derived-vs-conditional-audit.md` §6: rows `m_mu`, `m_mu_type_b`,
`delta_m_np_strong_type_b`, `m_n_borromean_quadrupole`, `delta_m_np_borromean_quadrupole`,
`q_beta_borromean_quadrupole`. Corpus read first; no new probe was run (§3 says why).

## Literature and corpus read

Thurston, *Geometry and Topology of 3-Manifolds*, §§3.4, 7 (Borromean complement = two regular
ideal octahedra, volume `8G`). Corpus audits on the 12 (all scope-(a) negative):
2026-11-21 proton-minus-twelve-origin, 2026-11-21 proton-two-twelve-count-survey,
2026-12-06 proton-twelve-term-derivation-search, -subgroup-or-average, -tetrahedron-twelve-reading,
-decay-tetrahedron-fold-twelve (§4: the decay system is 9 strands; 12 is the fold count of
`betaFinalFold`), -rgb-colour-sector-twelve; 2026-11-29 closing-the-muon-carrier-gap.
On `Λ_Bor`: 2026-12-03 c9-lambda-8g-derivation-findings (five rounds).

## 1. Field split of `typeBHiggsPoleSplitClass_of_equipartition`
(`QOU/StandardModel/TypeBMuonEquipartitionDischarge.lean`)

| Hypothesis | Kind | Status |
|---|---|---|
| `hz : z(q²+1) = q³` | ruling (convention D) | ruled; not a blocker |
| `hZ3_1`, `hZ3_2` (ℤ/3 equipartition `dk_R = dk_G = dk_B`) | choice | open; the per-quark counterterms `dk_c` have no definition anywhere in the Lean (grep: `dk_R` occurs in this file only), so no symmetry argument can reach them yet |
| `hCancel` (sum of `dk_c` cancels `h z·tr(V³−1)·Λ_Bor`) | identification (defines the counterterm sum by `Λ_Bor`) | definition |
| `Λ_Bor = 8G·m_e` | `8G` derived (Borromean volume, cited); `Λ = m_e × volume` is a choice (KMS scale identification), five rounds negative | choice |
| `hpin : 2 m_μ F_Bor − (12 − dk_R) = r_pe` | the 12 is a fit (owner 2026-11-18) | choice |
| `hstrong`, `htwo` | identifications (define the strong and two-channel splits) | definitions |

For the bare `m_mu` row the blocker is the 12 alone (D7) on top of the CAL-2 carrier (D6).

## 2. The 12

The integer has many equal readings (2·|S₃|, 2·F_Bor(1), 4·F_e(1), 12 folds of
`betaFinalFold`, 3 × 4 tetrahedra) and none is derived; seven preregistered searches found no
derived q-dependent replacement. At the proton pin `X(q_p) = 12` by construction; at the muon pin
`X = 11.99955223542`, and the shortfall is the μ–p tension, which no integer reading can carry.
Under the owner's 2026-12-13 distinction, "the proton identity subtracts one electron mass per
fold" would be an identification rather than a fit; that relabel is a claim change and an owner
call, not made here.

## 3. Why no new probe

Every route for the 12 and for `Λ_Bor` listed in the corpus has a recorded negative, and repeating
them would be re-derivation. The one route not yet tried is a derivation of the ℤ/3 equipartition,
which first needs a definition of the per-strand counterterm `dk_c` (for example a per-component
functional of the Borromean closure, which the Markov trace alone does not separate). That is
recorded as the next lead, not attempted.

## 4. Verdict

G1 stays Conditional. Named choices: the 12 (fit), `Λ_Bor = 8G·m_e` (scale identification),
ℤ/3 equipartition (choice, blocked on a definition). No row, register or Lean change.
