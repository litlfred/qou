# Pre-registration: strange-to-light breaking strength a/c = m_s/m̂ (2026-12-05)

Bean `qou-mk34` (open item after #11799 §4). Written **before** any number below was
computed in this thread. Flavour triple per owner ruling B (#11796): u, d are the two
weights of `V`; s is the generation-2 down strand (`strange-quark.md`, `kaon.md`).

## Literature (read first)

- Gell-Mann–Oakes–Renner 1968 (`gellmannoakesrenner1968`): `m_K²/m_π² = (m_s + m̂)/(2m̂)`
  at leading order, isospin limit.
- Weinberg 1977: `m_s/m_d ≈ 20.1`, `m_u/m_d ≈ 0.56` (Dashen-corrected LO ratios).
- Leutwyler 1996 (hep-ph/9602366): `m_s/m̂ = 24.4 ± 1.5` (chiral perturbation theory, NLO).
- FLAG 2024 (`flag2024`): `m_s/m_ud ≈ 27`, lattice; **context only, never a proof input**.
- Georgi–Jarlskog 1979 (Phys. Lett. B 86, 297): in SU(5) with a 45 Higgs, the
  second-generation Clebsch is −3, giving `m_s/m_d = (1/9)·m_μ/m_e` (a ratio of ratios,
  approximately scale-independent because QCD running is flavour-blind).
  Antusch–Spinrath 2009 (arXiv:0902.4644) show GJ misses current data and propose other
  Clebsches.

The corpus has one structural fact that points at GJ: the 2026-05-29 update of
`docs/audits/2026-05-28-meson-mass-ratio-derived-vs-fitted.md` records that the quark
generation ratio is ~10× smaller than the lepton one (`m_μ/m_e = Vol(4₁)/ℏ_q² ≈ 207`).
GJ says the factor is `N_c² = 9`. In the corpus a quark strand is `W ⊠ V` and a lepton
strand is `V`, with `W` the rank-3 colour object (ruling B).

## Candidates (formulas fixed now)

| id | candidate | what it needs that the corpus does not derive |
|---|---|---|
| P1 | `r = (Vol(4₁)/ℏ_q²) / (rank W)² = (Vol(4₁)/ℏ_q²)/9` | a rule that the generation step on a `W ⊠ V` strand is divided by `(dim W)²`; GJ gets it from a 45 Higgs, not from braids |
| P2 | `r = (Vol(4₁)/ℏ_q²) / [3]_q²` (q-dimension of W) | same rule, quantum-dimension version |
| P3 | `r = 2[3]_q[4]_q − 1` (GMOR restatement of the Selected row) | not independent of the row; baseline only |

All at the proton-pinned `q₀`, `mp.dps = 70`, no floats.

## Predictions (written before computing)

1. P1 and P2 land in 20–25. P3 is near 24.
2. P1 and P3 **disagree** by a few percent, so the Selected m_K/m_π row and a GJ reading
   cannot both hold at GMOR leading order. That cross-check is the main result.
3. No candidate is derived: P1/P2 each need one named rule (the colour Clebsch), P3 is the
   row itself. Expected verdict: **not derived; scope (a)**. Nothing is wired; the row stays
   Selected.

## Pass/fail

A candidate counts as derived only if every factor is forced by a corpus definition or a
sorry-free Lean theorem. Agreement with Leutwyler or FLAG is diagnostic only and promotes
nothing.
