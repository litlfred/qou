# Chapters 1–4 Milnor Voice, Branch-Jargon & Commentary Remediation (`qou-9iqh`, `qou-vbjg` Part-I/II Tranche)

**Date:** 2026-11-28  
**Beans:** `Closes: qou-9iqh`, `Refs: qou-vbjg`  
**Scope:** Chapters 1–4 (`folio/quantum-observable-universe/quantum-universes/`, `quantum-observable-universes/`, `brings-surface/`, `information-theory/`).

---

## 1. Before / After Audit Counts Across Chapters 1–4 (`827` `.md` blocks scanned)

| Audit / Detector | Before | After | Notes |
|---|---:|---:|---|
| `paper-commentary-audit.ts` failing blocks (Ch 1–2 `qou-9iqh`) | `0` | `0` | 100% clean across `quantum-universes/` and `quantum-observable-universes/` (2 brief open-status advisories on conjecture contexts). |
| `paper-commentary-audit.ts` failing blocks (Ch 1–4) | `0` | `0` | 5 brief open-status advisories only; `sw-period-residue-sum.md` branch narration (`recorded here as`, `open problem is upstream of E`) rewritten in direct mathematical prose. |
| `voice-leak-audit.ts` `L1` (`lean-word` in prose, Ch 1–4) | `4` | **`0`** | Fixed garbled `Both rows follow from formally in the Lean formalisation` (`quantum-observable-universe-remark.md`) and `checked in Lean` (`bring-harmonic-types-proof.md`, `bring-discrete-sunset-proof.md`, `bring-orbifold-signatures-proof.md`). |
| `voice-leak-audit.ts` `L2` (`decl-name` / `block-id` / `typeclass`, Ch 1–4) | `4` (+1 `Quaternion R`) | **`0`** | Removed backticked `hopf_trace_h1`, `Quaternion R`, `prop:bring-harmonic-types`, `prop:hypercharge-sign-is-bring-orientation`, `prop:complex-volume-sign-placement`, and backticked table filenames in `c-from-color-flavor-swap.md`. |
| `voice-leak-audit.ts` `L3` (`we` / person leaks, Ch 1–4) | `1` | **`0`** | Fixed `we have` $\to$ `it follows that` in `photon-filtration-depth-bounds.md`. |
| `voice-leak-audit.ts` `L4` (Ch 1 `quantum-universes`) | `2` | **`0`** | Replaced cross-chapter/same-section forward links in `quantum-universe-axiom-motivation.md` and `categorical-connection-remark.md`. |
| `voice-leak-audit.ts` `L5` (`Convention C` / `z_C`, Ch 1–4) | `0` | **`0`** | Clean. |
| Raw `prop:`/`def:`/`rem:`/`thm:` labels in `.md` prose (Ch 1–4) | `18` | **`0`** | Replaced across 13 `.md` files with descriptive mathematical titles. |
| Raw-label / rhetorical `.ts` `title` fields (Ch 1–4) | `28` | **`0`** | Replaced `"What each axiom buys"` (`quantum-universe-axiom-motivation.ts`) and 27 `"Table k from prop:..."` / `"Data table from rem:..."` titles with self-contained mathematical titles; regenerated all 28 `.jsonld` nodes. |
| Templated LLM strategy preambles (`trap-meta-commentary`, Ch 2) | `7` | **`0`** | Removed mismatched `"The proof strategy is..."` preambles across 7 `categorical-*-proof.md` blocks in `quantum-observable-universes/` while preserving all `:refterm[...]` definitions. |
| Unlinked `"substrate"` prose occurrences (Ch 1–4) | `0` | **`0`** | Verified `aether` terminology throughout prose (only math label `\label{eq:substrate-family-diagram}` retained). |
| Corpus-wide `link-defined-terms.py --count` | `132` | **`131`** | Strictly below baseline. |
