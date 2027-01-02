# Row 27: the charm–bottom window (F19) is free over S0–S2, and it was picked by the miss

Date: 2027-01-02. Branch `claude/charm-bottom-window-2027-01-02`. Research and Lean only. No
content block, ACCURACY row, label, number or KG node changes. One new Lean file, and one import
line in `QOU.lean`.

- New Lean: `folio/quantum-observable-universe/lean/QOU/StandardModel/CharmBottomWindowOverSMModel.lean`
- Import added: `folio/quantum-observable-universe/lean/QOU.lean`, after `QuarkLocksAndWeakAmplitudeOverSMModel`

The row comes from `/mnt/project-files/selected-to-derived-2027-01-01/choices.md`, row 27: "charm–bottom
window | independent of the axioms, a fit; stays Selected (PR 22600)". The owner ruling of
2027-01-01 20:16Z ("Note only, keep it Selected") stands. Nothing here changes it.

## 1. What the window is on main

| Item | On main (feefbc3bb6) |
|---|---|
| Blocks | `def:heavy-quark-yukawa-boundary-locks` (`folio/meqou-empirics/observations/heavy-quark-yukawa-boundary-locks.md`): "the Clebsch and charm locks across the quark–lepton window $M_Z(q^2-1)^{-k}$, $k \in [6, 8]$". `rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison` (`folio/meqou-annexes/appendix-standard-model/heavy-quark-pendleton-ross-georgi-jarlskog-comparison.md`), premise P5 and item 2. |
| Integers | Rungs $k = 6, 7, 8$ of the Sweedler ladder $M_Z(q_0)(q_0^2-1)^{-k}$: $5.832\times10^5$, $2.513\times10^6$, $1.083\times10^7$ GeV. The value column is $k = 7$, the geometric mean $\sqrt{M_Z M_R}$ with $k_R = 14$ (F2). |
| Also used as | $k_U = 7$ in the coupled three-stage rows (ACCURACY note on the $\sin^2\theta_W$ row: "$k_U = 7$, $k_R = 14$ rest on named choices F19 and F2"). The F19 row in `sm-beyond-table.md` is the fourth colour $\mathrm{SU}(4)_C$ at $M_{4C}^2 = M_Z M_R$, "Selected, with that conflict open". |
| Rows | `scripts/selected_choices.py` RULES: "Charm & bottom" (F19 QLOCK F2), "Electroweak mixing … on-shell", "Strong coupling", "Coupled 3-stage". ACCURACY.md line 510, note [18] at line 595. |
| Producer | `computations/standard_model/heavy_quark_unification_rg_probe.py` L883–885 and L1470–1480. Witness `heavy-quark-unification-rg.witness.json`, keys `M4C_PatiSalam_Sweedler_k{6_3hop,7_sqrt_MZ_MR,8_4hop}`. The producer labels the three arms "legacy display window k in [6, 8] (named choice F19, Fit); b-tau below M_R, excluded by restated P2" (L1395–1397). |
| What chose it | The comparison says so: "the window itself was chosen against $m_b$, $m_c$ and $m_s$, so it is not a test". Its lower end $k = 6$ is where two-loop SM running of the *measured* Yukawas gives $y_b = y_\tau$, $\mu_3 = 5.20^{+0.90}_{-0.76}\times10^5$ GeV (Hall–Manzari–Murgui 2026). The measured quantities are PDG $\overline{m}_b(\overline{m}_b)$, $\overline{m}_c(\overline{m}_c)$, $\overline{m}_s(2\,\mathrm{GeV})$, and the measured $y_b$–$y_\tau$ crossing. |

## 2. Is there a structural rule? No

Each candidate was checked against main.

| Candidate | What main has | Verdict |
|---|---|---|
| S0–S2 | `Axioms` (`StandardModelComplete.lean`) takes strands, a line, charges and generations. It has no Yukawa coupling and no rung. | Cannot select a rung. Proved free below. |
| Bar involution / parity | `QouQk25KR14F19ReconciliationBridge.qou_qk25_bar_involution_fixes_at_most_parity`: it fixes at most $k \bmod 2$. | The window holds both parities. A set closed under $k \mapsto k+2$ that holds 7 holds 9, so no parity rule gives $\{6,7,8\}$ (`parity_closed_ne_window`). |
| Geometric mean $2k = k_R$ | `geomMean_of_two_mul`: on the ladder, $2k = k_R$ gives $M(k)^2 = M_Z M(k_R)$. | This fixes the centre $k = 7$ only once $k_R = 14$ (F2, Fit) is fixed, and the centre moves with $k_R$ (`centre_moves_with_kR`). It is also the Pati–Salam geometric mean, which gauge $\mathrm{SU}(4)_C \supset \mathrm{U}(1)_{B-L}$ excludes: `qou_qk25_gauge_patisalam_geometric_mean_contradiction`, owner card 2026-12-26 21:12Z. It gives no width, so it never gives the window's ends. |
| Conductor 7 ($k_U = 7$?) | `prop:primitive-braid-rep-conductor-seven`, `prop:odd-braid-rep-conductor-seven`, `conductor-seven-twist-spectrum`: $\rho(\sigma_1)^n$ is scalar iff $7 \mid n$, for an irreducible, primitive, non-self-dual 3-dimensional $B_3$ representation with finite projective image. `FlavourBringNoSeven.perm_five_orderOf_ne_seven`: no element of Bring's $S_5$ has order 7. | No. The conductor is the projective order of a crossing in a flavour representation. The rung is an exponent of the Sweedler step on a mass ladder. No definition or theorem on main maps one to the other. Bring's symmetry cannot carry the 7 either. Even if $k = 7$ were read off, that fixes one point, not the window $[6, 8]$. The matching "7 = 7" would be numerology, the kind `FlavourBringNoSeven`'s docstring warns about ("A count equal to 7 or 14 is not a group element of order 7"). |
| E871 bound on the lower end | `NTableWave4F16F6F2F19N63Closures.f19_e871_k6_amplification_gt_256`: read as a gauge leptoquark scale, $k = 6$ enhances $K_L \to \mu e$ by more than $256\times$ over $k = 7$. | This is a bound from a measured limit. It is not a rule from S0–S2. It also argues against the window's own lower end when that end is read as a gauge stage. |
| Counted choices, Bring/A4 | The producer comments call $k = 6$ "$2N_c$" and $k = 8$ "$\dim_{\mathbb R}\mathbb O$". | These are two different post-hoc reasons for two ends. Neither is on a page or in Lean, and neither comes from S0–S2. Not a rule. |
| P2 of the comparison | P2 puts $y_b = y_\tau$ at $M_U = \Lambda_{\mathrm{EWB}}$, not in the window. A gauge $\mathrm{SU}(4)_C$ stage in the window would contradict the Left–Right running. | P2 is the page's own rule for the boundary, and it puts the boundary **outside** the window. Item 3 of the comparison implements it, with every arm shown. So the window is not needed by the premises. It survives only as a display that P2 excludes. |

## 3. Proved free over one model of S0–S2

`CharmBottomWindowOverSMModel.lean` reuses `SMModel` and `sm_model` from `EWChoicesOverSMModel`.

- `ratioAt c r j = c · rʲ` is one transport of $y_b/y_\tau$ by a unit $r$ per rung. The window that
  starts at rung $a$ reads `windowRead r a i = r⁻⁽ᵃ⁺ⁱ⁾` for $i = 0, 1, 2$. Each point meets its
  lock (`windowRead_lock`).
- `window_free`: take any proposition $P$ with a proof, a transport $r$ that is not a root of unity,
  and two starts $a \ne b$. Both windows meet all their locks, and their readouts differ at every
  point (`inv_pow_injective`).
- `window_free_over_model`: the same, with $P$ the model `SMModel s k` built by `sm_model`.
- `window_free_at_two`: $\mathbb Q$, $s = 2$, $k = 1$. The transport is the model's own Sweedler
  step $w = q^2 - 1 = 4095$ at the weak $q = s^6$. The windows are $[6, 8]$ and $[7, 9]$, so
  nothing is assumed beyond the model. Flatness over $\mathbb Q$ is `fun _ => inferInstance`
  (free over a field).
- `parity_closed_ne_window`, `geomMean_of_two_mul`, `centre_moves_with_kR`: see §2.

The proofs are over `[CommRing R]` and `[IsDomain R]`, plus the model over $\mathbb Q$. They contain
no `sorry`, new axiom, `Matrix`, `LinearMap`, fraction, measured value or `classical`.
`#print axioms`: `window_free` uses only `propext` and `Quot.sound`. The statements over the model
also use `Classical.choice`, which comes in through Mathlib and `sm_model`, not through this file.

Compiled with `lean` directly on v4.35.0. Mathlib oleans, `.ir` and `.ir.sig` come from
`cat/folio-assistant-sci/lake-cache/mathlib-v4-35-0`, for the import closure only. MathlibContrib
`b6cc001` (36 modules) and the 154 local modules of the closure were compiled with `lean`. Exit 0,
no warnings.

**Smallest missing premise.** The premises need a rule that assigns the quark–lepton boundary a rung
from the model's data. The smallest is one equation on the rung. The only one on main is $2k = k_R$:
it needs F2, it gives one point and no window, and gauge $\mathrm{SU}(4)_C$ excludes it. P2 as
stated already fixes the boundary at $M_U$ and needs no rung at all. So under the page's own
premises, the window is the thing P2 leaves out, not a gap in them.

## 4. Is "fit" honest? Yes, but say which kind

No continuous parameter was tuned. The window is a **selection against the target among finitely
many computed rungs**. The witness computes five boundary arms: $k = 6, 7, 8$, $M_R(k_R = 14)$ and
$M_U = \Lambda_{\mathrm{EWB}}$. With 4 Clebsches and 3 schemes that makes 60 charm arms, with pulls from
−147σ to +15σ (audit `2026-12-17-accuracy-conditional-rows-audit.md`, row 412). The three kept are
the ones whose $m_b$, $m_c$ and $m_s$ lie near PDG: the two left out give $\overline m_b = 4.943$ and
$5.548$ GeV. The lower end was then matched to the measured crossing. Under
`calibration-and-fitting` §"Selection against the target", this is a fit. So the label is honest.
It would be more exact as "picked by the miss among the five computed rungs; lower end at the
measured $y_b = y_\tau$ crossing". The value column $k = 7$ is a further point inside the
selection, tied to F2.

## Exact page text that would change (only if the owner picks it)

`def:heavy-quark-yukawa-boundary-locks`, last paragraph. Now:

> The window $k \in [6, 8]$ is a fit: it contains the measured crossing $y_b = y_\tau$.

Proposed:

> The window $k \in [6, 8]$ is a fit by selection: of the five computed boundary rungs ($k = 6, 7, 8$, $M_R$ and $M_U$), it keeps the three whose readouts lie near the measured $m_b$, $m_c$ and $m_s$, and its lower end is the measured crossing $y_b = y_\tau$. It is free over a model of S0–S2, no parity rule gives it, and its centre $k = 7$ is $k_R/2$, the Pati–Salam geometric mean that gauge $\mathrm{SU}(4)_C$ excludes, as is proved in Lean.

`rem:heavy-quark-pendleton-ross-georgi-jarlskog-comparison`, item 2. Now: "The window is therefore
a fit, and the rows that use it stay Selected." Proposed: "The window is therefore a fit by
selection among the computed rungs, proved free over a model of S0–S2
(`CharmBottomWindowOverSMModel.window_free_over_model`), and the rows that use it stay Selected."

No number, label or row moves.

## Literature checked

- Held library: `library/arxiv-hep-ph-0601023v3` (Nath–Fileviez Pérez, *Proton stability in grand
  unified theories*), §5.1 textures. Here $b$–$\tau$ equality holds at the grand-unification scale,
  and that scale is set by gauge unification, not by the Yukawa crossing. This is what P2 does; it
  gives no rung window. No other held item treats an intermediate $b$–$\tau$ scale.
- Cited on the page, in `references.bib`: Hall–Manzari–Murgui 2026 (arXiv 2610.33152, low scale
  for quark–lepton unification). They *infer* the scale from where the measured $y_b$, $y_\tau$
  cross, so following them is a fit by construction. Volkas 1996 (low-scale mass unification, a
  Pati–Salam stage). Georgi–Jarlskog 1979 (the Clebsch; no scale). Chanowitz–Ellis–Gaillard 1977
  and Buras–Ellis–Gaillard–Nanopoulos 1978 ($b$–$\tau$ at the GUT scale). Froggatt–Nielsen, and
  Novichkov–Penedo–Petcov 2021 (integer powers of a small parameter; the exponents are model
  inputs there too).
- Nothing on point gives a structural rule for an integer window of a $b$–$\tau$ boundary. In the
  literature the scale either comes from gauge unification (P2) or is read from data (the window).

## Addendum: owner decision, 2027-01-02 19:00:57Z

Decision `cmsg_01CLiYvjTLE97k3bqmy2GDQM3oSJGZTPeu8Vf5kjgySpuQ`, option "Show the P2 arms, list every rung":
"Rows show the readout your P2 premise gives (boundary at M_U) and list all five rungs; values move. Lean cited."
Ruling: a less accurate derived route outranks a fitted one.

Done on this branch, so the "no number moves" line above no longer holds:

- The value point of the charm and bottom row is the `MU_Lambda_EWB_cubic` rung of the producer (b–τ, Clebsch and
  charm locks at $M_U$). All five rungs are listed. No measured value takes part in the choice: P2 names $M_U$.
- The strong-coupling row reads its $m_c$, $m_b$ thresholds from that rung. The κ̂ row reads its $m_b$ from it.
- The coupled three-stage row no longer uses $k_U = 7$. Its value column, $\sin^2\theta_W$, does not depend on the
  boundary. Its quark masses are read at $M_U$ with the Left–Right stage (`lr_three_stage_bidoublet_family`), and the
  four boundary rungs that the coupled chain can carry ($k = 6, 7, 8$, $M_R$) are listed.
- `scripts/selected_choices.py`: F19 is on no row. The rows stay Selected, because QLOCK and F2 remain.
- Old page text is in fsh-guts under `retired-blocks/charm-bottom-window-2027-01-02/`.
