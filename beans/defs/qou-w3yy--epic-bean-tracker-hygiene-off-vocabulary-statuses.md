---
# qou-w3yy
$schema: bean/1.0.0
title: 'EPIC: bean tracker hygiene — off-vocabulary statuses, broken parents, and an 83% orphan rate'
status: completed
type: epic
priority: high
created_at: 2026-09-26T10:50:40Z
updated_at: 2026-12-31T15:35:00Z
parent: qou-5vkl
---


## Reorganisation 2026-10-04

Now the epic for P6.HYG under Platform, tooling and hygiene.

## 2026-11-22 — Re-measured (bean-hygiene wave 2)

Session https://claude.ai/code/session_01Qmmkt95ogQs6aFq9zdMmwF. Main `3c4c98fccf3`, beans branch as of this pass. This pass closed 35 beans as completed and 2 as scrapped, each with evidence in its own note.

- `scripts/check-beans.sh`: **16 problems.** 15 are bean files whose frontmatter id contains an underscore and so fails the `# <id>` regex (e.g. `atomic_nf_witness.md`, mostly in the `qou-uot9` tree), plus `skein_mass_from_linking.md`.
- `check-bean-parents.ts`: 2,006 open beans, **42 problems**: 15 orphans, 26 with a `task` parent, 1 feature under a feature. That is down from the 83 % orphan rate this bean was opened on.
- **17 beans carry `status: open`**, outside beans' vocabulary. All are children of `qou-cj0x` / `qou-lg0x`, under the held meta-epics, so they were not touched.
- **One dangling parent:** `qou-s5v5` (completed) names parent `qou-xhci`, which does not exist. Harmless because the child is closed; recorded rather than edited.

Nothing was bulk-edited: renaming ids or re-parenting is a sweep and waits on the owner. **Stays open.**

## 2026-11-22 — Owner-approved cleanup applied

Owner approved ("Both") renaming the malformed ids and fixing the parent links. Done on the beans branch:

- **16 ids renamed** (15 with underscores in the frontmatter id, plus one sibling in the same tree) to fresh `qou-xxxx` ids, e.g. `atomic_nf_witness` -> `qou-b1iz`, `operator_selection_lp` -> `qou-qlou`. Each renamed bean carries a note naming its old id. No bean named any of them as `parent:`.
- **43 parent problems fixed**: tasks/bugs used as parents re-pointed to the nearest legal ancestor (epic, milestone or feature); orphans given a topical epic. Each changed bean carries a dated note naming its old parent.
- Re-measured: `scripts/check-beans.sh` 0 problems; `check-bean-parents.ts` **0 problems**.

**Still open, so this epic stays `todo`:** the 17 `status: open` beans under `qou-cj0x` / `qou-lg0x` (held meta-epics, not touched), and the dangling `qou-s5v5 -> qou-xhci` record.


## 2026-12-03 — re-measured and repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Measured on the beans mount (6,467 files):

- `scripts/check-beans.sh`: **4 problems** across 6,453 bean files before this pass. Advisory: the 17 `status: open` beans (`qou-cj01..07`, `qou-cj90`, `qou-lg01..08`, `qou-lg99`) are unchanged and still under the held meta-epics.
- **Dangling parents:** 4 open beans (`csae`, `rpnl`, `zov7`, `fx2l`) named parent `tpzf`, which is not a bean id. Re-pointed to `qou-tpzf` (the only id ending `tpzf`, same Bring-graph subject). The six `parent: "0e63"` beans are not dangling: `0e63` exists and is quoted because YAML reads `0e63` as a float. `qou-s5v5 -> qou-xhci` is gone (no parent now).
- `check-bean-parents.ts`: **28 problems -> 7.** Fixed 21 by the owner-approved 2026-11-22 rule (nearest legal ancestor; orphans to a topical epic): 11 epics under the session epic `qou-hksc` -> its milestone `qou-5vkl`; 6 beans whose parent was a task -> nearest epic (`qou-dk7p`, `qou-mfx2`, `qou-wxhi`, `qou-a3n3`); 4 non-math orphans -> `qou-trd0` (`qou-ldcp`, `qou-e9hg`), `qou-nu9d` (`qou-spr1`), `qou-5vkl` (`qou-tocm`). `dgpc`/`dgpd` moved under `dgap`, as their own bodies say. Each changed bean carries a dated note naming its old parent.
- **Left, and why:** 6 orphans are mathematics beans created 2026-11-29..12-03 (`qou-35z9`, `qou-8t9i`, `qou-c8oh`, `qou-fvl2`, `qou-jbnv`, `qou-jtei`) with no epic named in their bodies; picking one is a topical judgement for their owning threads. `qou-mfx1` is a milestone under the milestone `qou-10v9`, a roadmap-structure decision for the owner.
- **Closed parents with open children:** about 130 open beans sit under completed parents, mostly `qou-6qbv` and `qou-n4nr`. Not a checker error; not touched.

Stays `todo`: the 17 `open`-status beans and the items above.

## 2026-12-19 — bean hygiene (qou-w3yy)

Claimed by session https://claude.ai/code/session_0151ZZJvwiZvJiZySWT1zSBP (thread "Shrink generated bean and doc pages", follow-on work). Measured on the beans branch at 1d15ec43420 (7,747 files): `scripts/check-beans.sh` 14 problems (8 beans with `id:` in place of the `# <id>` line, one duplicate id `qou-pcit`); 8 beans with `status: open` (`qou-cj01..07`, `qou-cj90`, under the held meta-epic `b9cj`); 0 dangling parents; 47 open non-milestone beans with no parent.

Done in this pass (beans branch ebaee5fa0c6): 10 malformed id lines fixed; duplicate `qou-pcit` merged (second file re-issued as `qou-pci2`, scrapped, body kept); 16 orphans re-parented, each with a dated note. `check-beans.sh` 14 -> 4, and all 4 are `beans/defs/README.md`, a generated folder README the checker reads as a bean (checker should skip it; a qou script change, not made here).

Left, and why: 31 open orphans are mathematics or research beans (e.g. `qou-jpyb`, `qou-t3of`, `qou-mrir`, `qou-kbr1`, `qou-jsjv`, `qou-tpcm`, `qou-pylz`, `qou-377n`, `qou-joo1`, `qou-i9et`, `qou-8t9i`, `qou-t3bo`, `qou-k4lp`, `qou-ijqk`, `qou-4dm5`, `qou-nm1o`, `qou-u7cl`, `qou-5m3c`, `qou-zjf8`, `qou-nqnx`) whose epic is a topical call for their owning threads. The 8 `status: open` beans (`qou-cj01..07`, `qou-cj90`) are still under the held meta-epic and untouched. Duplicate per-block children under `qou-pcit` go to qou-bstl.

## 2026-12-25 — epic goal re-checked, stays open (thread "Drain work items on epics")
Re-measured on beans 7845459e. No off-vocabulary statuses are left (the 17 'status: open' beans are now todo) and no parents are broken. Orphan open beans are 7 of 1,570 (0.4%), down from 83%. Still left: 7 orphans (bcdrlsnx, ub28, atpth8ap7, uqt3drnxcok, kbeq, shom, yrxx) and 27 open beans whose parent is a task. Close once those are re-parented.

## 2026-12-29 — Live Re-Measurement & Hygiene Sweep across 8,614 Bean Files (`8,628` entries in `beans/defs/`, Worker S2 `qou-sw29`)
Re-measured `origin/cat/cat-harness/beans` (`+2,147` `.md` bean files since the 2026-12-03 `6,467`-file audit) with `beans check`, `scripts/check-beans.sh`, and `cat-harness-tools/scripts/check-bean-parents.ts`:
- **Frontmatter & duplicate-ID repairs (`scripts/check-beans.sh`: `88 -> 5` lines; `0` duplicate IDs; `0` off-vocabulary `status:` advisories):**
  - Fixed **36** Shape-3 files missing opening `---` (`qou-cbrt`, `qou-isp1`, `qou-itr3`, `qou-elwx..qou-elyd`).
  - Fixed **46** files missing line-2 `# <id>` header (skipped **1** `< 2h` active-writer-locked bean: `qou-cr35`, created `2026-12-29T23:18:09Z`; remaining 4 lines in `check-beans.sh` are non-bean `beans/defs/README.md`).
  - Resolved **2** duplicate bean IDs via `git mv`: `qou-tcl4--time-clean-ups-... -> qou-tclu` (preserving 2026-11-27 `qou-tcl4--g4-flavour-rank-one-a-ge-2.md`) and `qou-2ilf--prove-cited-result-... -> qou-2ilg` (preserving `qou-2ilf.md` icosahedral lift cited in `owner-rulings.md`).
- **Parent-hierarchy & orphan repairs (`check-bean-parents.ts`: `118 -> 1` finding across `1,411` open beans):**
  - Fixed **26** `epic-under-epic` violations (re-pointed to nearest legal milestone ancestor with dated notes).
  - Fixed **1** `parent-not-higher` feature-under-feature violation (`qou-rat8`: `qou-3fdg -> qou-dk7p`).
  - Fixed **18** `parent-type` task-under-task violations (re-pointed to nearest legal epic/milestone ancestor with dated notes; skipped **1** active-sibling-locked bean `qou-en18` under `qou-en17`).
  - Assigned accurate topical parents to **93** open orphan non-milestone beans (`0` `no-parent` open beans remaining across all 8,614 `.md` files).
- **Held exclusions verified untouched:** `0` `status: open` beans exist under `qou-cj0x` / `qou-lg0x` (untouched); `< 2h` `qou-cr35` and active sibling beans (`qou-en18`, `qou-ho13`, `qou-sw29`, etc.) untouched. Keeping `qou-w3yy` `in-progress` only until `< 2h` lock expires on `qou-cr35` and `qou-en18` finishes.

- **2026-12-30 Wave-3 follow-up (S2):** Added `# qou-cr35` line-2 header (with author/Coordinator permission) and filed 3 clean `qou-5vkl` cold-screen defect beans (`qou-mc2c`, `qou-ub3r`, `qou-ub4p`); `scripts/check-beans.sh` is now down to `4` lines (non-bean `beans/defs/README.md` only — **`0` real bean warnings across `8,617` bean files**), and `check-bean-parents.ts` remains at `1` locked `qou-en18` warning (`0` orphans).

## 2026-12-31 — Verified Closed
Zero open children (`0/5`), `check-bean-parents` at `0` violations, PR `#21688` (`026146a185`, merged 2026-12-30) skipped `beans/defs/README.md` in `check-beans.sh`, and this sweep normalized the remaining 8 `status: open` beans (`qou-d0g1..d0g8`), bringing `scripts/check-beans.sh` to `0` errors and `0` advisories.
