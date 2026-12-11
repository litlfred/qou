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

## Recommendation

Count the six relabels again (17), and turn N8 into a true derivation from N26's one-strand case (neutrino = unknot, framing 0), moving neutrino chirality to the weights. N5 and N44 have leads (genus shift; chart cut); N13, N15 and N43 stay choices.
