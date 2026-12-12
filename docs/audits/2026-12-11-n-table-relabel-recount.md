# N-table: re-check of the Dec 7–10 retirements (2026-12-11)

Owner, 2026-12-11 14:46Z: *"see if we can connect any more or derive them from new results since a week ago"*. Input: the drain check of #13288/#13315 by the thread "Close colour k≥2 in the mass tower" (/mnt/project-files/colour-k-ntable-2026-12-11/note.md). Rule: a retirement is a derivation only if the Lean proves the choice's content from earlier rows or axioms; it is a relabel if the content comes back as a hypothesis, structure field, ansatz or new selection rule.

## Honest count

Register on main says 11 active (plus conventions N37, N45). Six retirements are relabels: N5, N8, N13, N15, N43, N44. N48 adds a new premise. Counted honestly the register holds 17 (18 with N48's premise).

## Row by row: can a newer result make the relabel a derivation?

| Row | Content still assumed | New result that helps | Status |
|---|---|---|---|
| N8 neutrino | "neutrino = minimal chiral single-component closure", read as the framed unknot $\sigma_0^{\pm1}$ on two strands | N26 (pure-braid rule, Dec 7) | **Derivable in part, and in tension.** N26 with one constituent gives one strand; the only pure 1-braid is the empty word, closure the unknot with framing 0. That derives "neutrino = unknot". But the current row reads the neutrino as the non-pure word $\sigma_0^{\pm1}$ on two strands with framing $\pm1$, which N26 does not allow. Neutrino chirality must then come from the weights (N37), not from framing. |
| N5 lepton ladder | the generation window $g \le 3$; connector conjugacies as structure fields | N12's proved genus triple $\{1,2,3\}$ below $g(\Sigma_4)=4$ | **Not yet.** Seifert genus of $T(2,2g)$ is $g-1$, so leptons have genera $0,1,2$, while the N12 triple is for $T(2,4),T(2,6),T(2,8)$ (genera $1,2,3$). A shift $g_{\text{lepton}} = g_{\text{boson}} - 1$ would connect them, but no block proves it. Lead only. |
| N13 mass layer | the loop-contraction identity `hloop` as a hypothesis | Ocneanu–Jones ribbon trace (cited) | **Relabel stands.** Closure = quantum trace is a published theorem (Jones 1987, Turaev), so citing it is honest; the *choice* is that the mass channel is read on the closed layer, which no citation supplies. Count it. |
| N15 EW scale | "dressing = Haar RMS" | none | **Relabel stands.** Lean proves only $4D^2q^2=(1+q^2)^2 \iff 2D=\pm[2]$. |
| N43 spin-orbit lift | hypotheses ha, hd, hmu, hCompton, hTD | none | **Relabel stands**, and it carries physical quantities ($m_N$, $m_\pi$, $\hbar c$) as variables. |
| N44 slot ansatz | $s_k = z_D\alpha^k$ and $(q+q^{-1})s_4=1$ as hypotheses | colour-k chart cut (branch claude/colour-k-cable-chart-2026-12-11): per-interface factor $[n+1]/[2]^n$ | **Lead.** The chart cut gives a multiplicative per-interface factor, which is the shape of the ansatz; whether it forces $\alpha$ is not checked. |

## Recommendation (revised 2026-12-11, after the register PR)

The recount is done in PR #13464 (owner card in the colour-k thread): N5, N8, N15, N43, N44 counted again, N13 a cited premise.

**Correction on N8.** The framing-0 derivation above reverses an owner ruling: on 2026-12-07 (owner-rulings row "The neutrino is the unknot with framing ±1", tap 08:41:34Z, thread "Pin down the neutron offset") the owner chose *"A: unknot, framing ±1 (σ1^±1)"* and did **not** choose framing 0. So N8 cannot be retired from N26 alone. It is dropped.

**New lead: N8 is the $g = 0$ rung of N5.** Every lepton word in the corpus is a pure word of N26 with one Markov stabilisation $\beta \mapsto \beta\,\sigma_1^{\pm1}$:

| lepton | pure word (N26) | linking $g$ | word | stabilisation |
|---|---|---|---|---|
| $
u$ | empty word in $B_1$ (one strand) | 0 | $\sigma_0 \in B_2$ | $+$ |
| $e^-$ | $\sigma_0^2$ (meson) | 1 | $\sigma_0\sigma_1\sigma_0 \sim \sigma_0^2\sigma_1$ | $+$ |
| $\mu^-$ | $\sigma_0^4$ ($W$) | 2 | $\sigma_0^4\sigma_1^{-1}$ | $-$ |
| $	au^-$ | $\sigma_0^6$ ($Z$) | 3 | $\sigma_0^6\sigma_1^{-1} \sim_{	ext{Markov}} \sigma_0^5\sigma_1\sigma_0$ | $\mp$ |

Sources: `def:electron-knot` and N5 (conjugacy to $\sigma_0^2\sigma_1$), `muon.md`, `tau-lepton.md`, `knot-particle-dictionary.md`, ruling 2026-12-07 for $
u$. The closure of $\sigma_1^{\pm1}$ on top of the one-strand empty word is exactly the unknot with framing $\pm1$, i.e. the owner's N8 reading. For the charged leptons the stabilisation sign is mass-blind (Markov class); for $g = 0$ it is the only datum, and the antineutrino is the mirror, which is N32's CP image (ruling 2026-12-07, 16:31:46Z). So one rule, "a lepton is an N26 pure word of linking $g \in \{0,1,2,3\}$ stabilised once", states both N5 and N8. That merges two counted rows into one (16 + N50–N54 = 20 → 19). It is a merge, not a derivation: the range $g \le 3$ and the reading as leptons stay chosen. Needs the owner's tap (register restatement).

Open in this reading: the stabilisation sign is not uniform across the charged rungs ($+,-,-$); since it changes no mass this is cosmetic, but a uniform sign would make the rule cleaner. N44 (chart cut) and the N5 genus shift remain leads.
