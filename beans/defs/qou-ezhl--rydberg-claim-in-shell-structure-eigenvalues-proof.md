---
# qou-ezhl
title: Rydberg claim in shell-structure-eigenvalues-proof does not hold at q0
status: todo
type: bug
priority: normal
created_at: 2026-11-28T22:04:32Z
updated_at: 2026-11-28T22:16:23Z
---

Found in thread 'Model JWST little red dots as aeon relics' (2026-11-28). predicted-spectra/shell-structure-eigenvalues-proof.md says binding ∝ λ₊^{-n} = q^{-n} 'approximates 1/n² over n = 1..7' and 'reproduces the Rydberg formula to the precision of low-n hydrogen spectroscopy'. At the proton pin q0 = 1.10997858…, the ratios E_bind(n)/E_bind(1) = q^{-(n-1)} are 0.901, 0.812, 0.731, 0.659, 0.594, 0.535 for n = 2..7, against Rydberg 0.25, 0.111, 0.0625, 0.04, 0.0278, 0.0204 (mpmath). An exponential cannot match a power law over that range. No QA sidecar entry flags it. Content change needs owner approval (2026-09-07 ask-first rule). Blocks any 'what does hydrogen at another q look like' comparison.

Survey 2026-11-28: three routes disagree. R1 (T^n, q^{-n}) claim false; R2 (Seifert area) heuristic; R3 (2k+1) gives odd n only, so no Balmer. Report /mnt/project-files/lrd-aeon-2026-11-28/rydberg-audit.md. Awaiting owner choice of fix.

2026-11-28: R1 text corrected and R2/R3 labelled (commit 1403f346c, PR #10182). geometric_ne_rydberg proved. Research thread for a derived 1/n² ladder requested from the coordinator.
