# 13a sweep of completed beans that say something is still open (bean qou-7sin)

Date: 2026-12-27. Rule: AGENTS.md 13a, owner 2026-09-06: *"Don't close beans with open conjectures!!!"*

## Population

A scan of the 2026-09-07 bean snapshot found completed beans whose text says something is still open. Slice 1 reopened 18 of them earlier. Six were excluded by name (qou-2yrn, qou-b5yi, qou-1ucq, j7j2, qou-looi, qou-qb8f). This ledger covers the remaining 77, all still `completed` when judged.

## Test

For each bean: is the subject named in its own title still open, and if some nearby question is still open, does a live (todo or in-progress) bean track it? The bean's last note on its own status counts over its earlier text.

- Subject still open: reopen to `todo`.
- Subject settled, residue tracked or none: annotate, stay `completed`.
- Subject settled, residue untracked: stay `completed`, open a new `todo` tracker.

## Result

| verdict | count |
|---|---|
| annotated, stays completed | 74 (including `qou-zm8z`, `qou-w5fw`, `qou-yaig` after the correction below) |
| scrapped as superseded by a live bean | 1 (`qou-g3e1`, carried by `qou-0qmr`) |
| stays completed, new tracker opened | 1 (`qou-uf8n` from `qou-lwyo`; `qou-l3y3` from `qou-6006` was later scrapped, see below) |

Every one of the 77 beans carries a dated note "13a sweep (qou-7sin)" with its verdict. The beans live on the beans branch mount, not in this PR.

## Per bean

| bean | action | reason |
|---|---|---|
| `qcz10` | annotated | route exhausted; the open core is the q-Collatz analogue, adjacent to this bean |
| `qou-02dh` | annotated | general cauchyMul_order later proved sorry-free in CauchyMulOrder.lean |
| `qou-06h7` | annotated | Matsumoto proved |
| `qou-0fay` | annotated | bibliographic task; the conjecture it touches is tracked elsewhere |
| `qou-0y6h` | annotated | delegated to qou-kwoa (completed) |
| `qou-18b6` | annotated | chi_v21_matrix_trace_identity proved sorry-free 2026-09-04 |
| `qou-1oxx` | annotated | delegated to qou-awwk (completed) |
| `qou-1u90` | annotated | mechanical task done; open residue is adjacent |
| `qou-3gog` | annotated | mechanical task done; open residue is adjacent |
| `qou-3ipl` | annotated | mechanical task done; open residue is adjacent |
| `qou-3j5m` | annotated | mechanical task done; open residue is adjacent |
| `qou-3kos` | annotated | its trackers qou-rp5f (scrapped) and qou-cons (completed) are closed; the A_omega=3 question lives on under the theta_K gap qou-qnnq (todo) |
| `qou-4els` | annotated | mechanical task done; open residue is adjacent |
| `qou-4lbh` | annotated | Roth's theorem proved (qou-br3w closed) |
| `qou-4x7c` | annotated | mechanical task done; open residue is adjacent |
| `qou-52ch` | annotated | proved |
| `qou-59j5` | annotated | 2026-09-05 correction: E_0 derived; follow-up in qou-qkbp |
| `qou-5iat` | annotated | subject settled |
| `qou-5t4b` | annotated | subject settled |
| `qou-5vhf` | annotated | subject settled |
| `qou-6006` | tracker `qou-l3y3` | the L half of B-L on the left-handed sector is an open derivation with no tracker (the owner question in this bean was resolved 2026-08-09) |
| `qou-8chw` | annotated | subject settled |
| `qou-8p1a` | annotated | subject settled |
| `qou-8plu` | annotated | subject settled |
| `qou-a6sl` | annotated | subject settled |
| `qou-ahu3` | annotated | positive question (b) is re-posed in qou-dwf4 (todo) |
| `qou-auq3` | annotated | completed unconditionally |
| `qou-avt6` | annotated | subject settled |
| `qou-awp7` | annotated | subject settled |
| `qou-b21r` | annotated | subject settled |
| `qou-b3nk` | annotated | subject settled |
| `qou-bm4i` | annotated | subject settled |
| `qou-btvl` | annotated | the 6_1 resurgence DT count is tracked by its parent qou-rtec (todo) |
| `qou-cauj` | annotated | subject settled |
| `qou-cp1w` | annotated | subject settled |
| `qou-dr8m` | annotated | 6_1 = 4 settled; MFW is a classical theorem; qou-9ttb completed |
| `qou-dz0p` | annotated | subject settled |
| `qou-g3e1` | scrapped (superseded by `qou-0qmr`) | its own title says the per-lambda magnitude against mu_4 is STILL OPEN, with no tracker |
| `qou-g8i1` | annotated | theorem done in tower vocabulary (2026-09-13); the bridges belong to other beans |
| `qou-gjg6` | annotated | subject settled |
| `qou-h3qk` | annotated | cache defect fixed 2026-09-04; the v1cp cause is adjacent |
| `qou-idd2` | annotated | validate errors fixed; many-body magnitude tracked by qou-brng |
| `qou-j7ln` | annotated | closed 2026-08-24: Markov condition at every integer level |
| `qou-jv64` | annotated | route refuted; the non-uniform Delta_lambda route is tracked by qou-brng |
| `qou-kzjl` | annotated | retracted; Markov-trace nondegeneracy later closed by the SchurWeyl tranche (qou-smtg) |
| `qou-l81w` | annotated | audit prescription corrected; the hardcoded CODATA literal is held by the reference-literal ratchet |
| `qou-lnog` | annotated | resolved; the D port is only needed on demand |
| `qou-lwyo` | tracker `qou-uf8n` | RED fixed; the Habiro-head divisibility question had no tracker |
| `qou-m549` | annotated | recurring event tracked by qou-sknx |
| `qou-matm` | annotated | retracted; the open choice is tracked by qou-oppb |
| `qou-n4zp` | annotated | its open item belongs to qou-59j5 / qou-qkbp |
| `qou-nehk` | annotated | cited sorry gone; the conditional Gram result is tracked elsewhere |
| `qou-q407` | annotated | 8 projections fixed; the Wenzl character statement is documented as open in its block |
| `qou-qia8` | annotated | epic resolved; the open datum is carried by child qou-wqto |
| `qou-rdmr` | annotated | scope-(a) refutation; later superseded by ConnectorObstructions.lean (PR #10319) |
| `qou-rfq9` | annotated | done; follow-up 2 moot while CI is dispatch-only |
| `qou-s0ip` | annotated | RED fixed by demotion to conjecture; the instance question is carried by qou-d8c7 (todo) |
| `qou-smtg` | annotated | closed 2026-09-03; general-z Markov later closed (qou-uer7) |
| `qou-t7mt` | annotated | resolved; option 1 applied |
| `qou-twwf` | annotated | closed over a field; the general-ring T_w basis belongs to qou-ltwg (todo) |
| `qou-uer7` | annotated | arbitrary z closed (PR #8689); faithfulness settled (PR #8709) |
| `qou-w1g8` | annotated | done on main |
| `qou-w5fw` | annotated (tracker `qou-fq5p` scrapped) | question answered (N=2 is locked in, not derived); why the mass channel is N=2 had no tracker |
| `qou-w7sc` | annotated | migration done; residual loophole is in-principle only |
| `qou-we9a` | annotated | answered: transport is equivalent to sphericality, so it cannot be proved unconditionally |
| `qou-wqst` | annotated | landed in PR #5848 |
| `qou-xpgq` | annotated | retracted duplicate; qou-qnnq (todo) stays the tracker |
| `qou-xu5t` | annotated | presentation defect fixed; the conjecture is named in eightfold-open-problems |
| `qou-y2o7` | annotated | selector exists (PR #6960); open items listed in its own follow-ups |
| `qou-y313` | annotated | closed 2026-08-30, verified by measurement |
| `qou-yaig` | annotated (tracker `qou-cznf` scrapped) | c3 at A=4 and the trace-multiplicativity Lean statement had no tracker |
| `qou-yvly` | annotated | superseded by qou-t8qh (completed) |
| `qou-zm8z` | annotated (re-closed after correction) | its own 'Still NOT closed' section: spanning has one concrete instance (H2 in H3) only |
| `rvnc` | annotated | concavity proved; geometric identification is priced in thmb (todo) |
| `s5bb` | annotated | q-closure tracked by qou-2v7k, uer8 and rt2f (all open) |
| `sv8b` | annotated | closed; last labelling sorry discharged |
| `yq59` | annotated | nu_SDP derivation obstructed; magnitude tracked by qou-brng |

## Correction, same day

The first pass read only the passages that say "remains open" and missed later sections in five beans. Re-read to each bean's last word:

- `qou-zm8z` was reopened in error: the spanning decomposition is proved for every braided tower (`towerSpan_of_braided`, #7153; `towerSpan_heckeColimit`). Re-closed.
- `qou-g3e1` was reopened; its open magnitude leg is carried by `qou-0qmr` (todo). Scrapped as superseded instead.
- `qou-yaig`: tracker `qou-cznf` scrapped. `c3(4He) = 1329/256` is in the bean itself, and the disjoint-block trace law is proved (`DisjointBlockMultiplicative`, `disjointBlock_heckeColimit`, `tr_towerRep_csum`).
- `qou-w5fw`: tracker `qou-fq5p` scrapped. Its last section shows N is the fibre's quantum dimension, fixed at 2 by Descartes' dim V = 2.
- `qou-lwyo`: tracker `qou-uf8n` kept but rescoped. `habiro_frobenius_all_primes_probe.py` (2026-10-05) already decides Frob_p != 0 at every prime exactly; only the Lean statement is missing.
- `qou-6006`: tracker `qou-l3y3` scrapped. The L half of B-L is already derived on main: `AnomalyInvertibleClassLeptonNumber.lean` (PR #12860) gives B - L = (X + 4Y)/5 on Lambda^even(V + W*), and `LeptonNumberBraidLevel.lean` shows L lives on the slot, not the word (qou-kl39, closed by the owner 2026-12-07; epic qou-8are).

Lesson for the next sweep: judge each bean by its last section, and grep the live trackers and the Lean tree before opening a new one.

## What this does not settle

The judgement reads each bean's own text and the live status of the beans it points to. It does not re-check the mathematics. A tracker named here as live was live on 2026-12-27; if it closes later without settling the residue, the residue is untracked again.
