---
# qou-qz4w
$schema: bean/1.0.0
title: Align conj:phi-q-tower-jsj-bridge with the Li_2^q tower
status: todo
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:49Z
updated_at: 2026-12-28T02:38:12Z
parent: qou-uisz
---

prop:phi-q-tower-algebraic-stratification now uses the symmetric Li_2^q with the signs of prop:mass-endomorphism-tower, as prf:mass-endomorphism-tower requires. The downstream conjecture rem/conj phi-q-tower-jsj-bridge (and e-hartree-categorical-derivation, geom-yekutieli-alignment) still write z^{|S|} Phi_q(||V_S||_F). Rewrite them in Li_2^q, or record why the Faddeev form is meant there. Also: step 4 of the stratification proof places each summand in Z[q^{+-1/2}], which a Li_2^q value (denominators n[n]_q) is not; recheck.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-27 23:31Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD).

2026-12-28: geom-yekutieli-alignment is retired and e-hartree-categorical-derivation no longer uses the tower; the denominators are already corrected in rem:phi-q-tower-algebraic-stratification. The bridge conjecture is false: closures of at most two letters have simplicial volume 0, while -Li_2^q(-x) > 0. Replacement `prop:short-smoothings-volume-zero` (Lean `tower_terms_not_volumes`) is ready, reviewed, and waits for the owner's card. Patches: project files bloch-group-drafts/tower-terms/. Follow-on, not started: other blocks still write Phi_q(|V|) for tower terms (per-braid-mass-tower, pentagon-uv-commutation-significance, six-term-mass-formula-complete, mass-tower-syt-cells, tower-pair-equality-fixed-level and its proof and comparison, gb-spectral-sequence-table-data, topological-mass-formula-algebraic-proof); check the sign of the z^2 term in knot-mass-formula-unified; the Tower bullet of three-calibration-discipline-remark says all terms are in Q(q), which is false.

2026-12-28 follow-on prepared (project files bloch-group-drafts/tower-q-dilogarithm/commit.patch, on top of PR 21104), waits for the owner's card: tower terms written -Li_2^q(-|V|) in all the texts listed above; new `prop:symmetric-dilogarithm-log-product` (Lean `li2q_log_product`: Li_2^q(z) = (q - 1/q) log Phi_{q^2}(qz)); the false formula Li_2^q = (log Phi_q + log Phi_{1/q})/2 is removed (computations/li2q_phiq_bar_symmetry_witness.py had already falsified it). Left for the owner, not changed: conj:per-braid-mass-tower sums over jet levels but its Lean has one level; conj:terms-2-6-higher-operations reads Term 2 as Phi_q; rem:tower-binding-energy and brane-tower-z-habiro use Phi_q sums; mass-tower-open-problems-classes item 3 (the Phi_q pole) does not occur for -Li_2^q(-|V|).

2026-12-28 01:51Z: PR 21104 merged (issue #21103, owner tap 01:05Z). The bridge conjecture is replaced by `prop:short-smoothings-volume-zero`. Open: the Li_2^q follow-on, waiting for the owner's card.



## 2026-12-28 01:54Z
litlfred/qou#21104 merged at 01:51Z: the false bridge conjecture is replaced by a proved proposition. The follow-on, the other texts that write the tower with Φ_q instead of Li₂^q, is ready and waits for the owner's card. Keep the bean open until then.

2026-12-28 02:35Z: follow-on merged, PR 21133 (issue #21132, owner tap 01:57Z). The rewrites named in this bean are done. Left are the older points for the owner listed above.



## 2026-12-28 02:38Z
The follow-on merged as litlfred/qou#21133 at 02:35Z, so the rewrites are done. The bean stays open for the four older points above that need the owner. Claim released.


## 2027-01-01 18:2xZ claimed (thread "Mine new main merges and restart siblings")
Sorting conj:terms-2-6-higher-operations under the owner's 2027-01-01 rule (choice or programme -> definition; reading -> remark; proved fact plus reading -> proposition plus remark; real open question stays). Content change goes to the owner on a card before any PR.
