---
# qou-cfe3
$schema: bean/1.0.0
title: Prove in Lean that constant field extensions keep the genus, and how places split
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T22:21:00Z
updated_at: 2026-12-30T00:01:49Z
parent: qou-pcit
---

Work package 3 of `/mnt/project-files/weil-riemann-roch/PLAN.md`, on top of the Riemann–Roch files R1–R16 there.
Bombieri's bound over F_{q^r} and F. K. Schmidt's theorem both need it.

## Done when

- For k'/k separable algebraic and F a function field over k, F' = k' ⊗ F is a function field over k' (a field when k is algebraically closed in F), k' is algebraically closed in F', and genus k' F' = genus k F.
- For k = F_q and [k' : k] = r, a place of degree d has gcd(d, r) places above it, each of degree d / gcd(d, r).
- The files compile with qou's pinned Lean and Mathlib, with no sorry and only the standard axioms.

Entry into qou waits for PR #17603 and for the owner's answer on a card.

## 2026-12-22T22:21Z — claimed (session_01Qmmkt9Hvw5479z7icGKYB6, thread "Prove constant field extensions keep the genus")
Files go to the project folder weil-riemann-roch/ as C*.lean. Results are stated as generally as they hold (owner, 2026-12-22: "Do everything as general as possible").
Route: the integral closure commutes with separable algebraic base change (coordinates are traces), so both charts and H¹(0) base-change; places over v are the maximal ideals of k' ⊗ κ(v).

## 2026-12-22 — proved (session_01Qmmkt9Hvw5479z7icGKYB6)
C1.lean–C8.lean and C-README.md (theorem table, compile order) are in the project folder weil-riemann-roch/. No sorry; axioms propext, Classical.choice, Quot.sound; compiled lean-direct on the pinned toolchain.
- K/k any separable algebraic extension: `ConstExt.exists_functionField`, `tensor_functionField`, `genus_eq` (needs no hypothesis on the constant field), `constants_closed`.
- k finite, [K:k] = r: `ncard_places₁/₂` = gcd(d, r), `primeDeg_place₁/₂` = d / gcd(d, r); the general form is for a maximal ideal of any commutative k-algebra (`ncard_primesOver`, `finrank_of_mem_primesOver`).
Left open: entry into qou, after PR #17603 merges and the owner says yes on a card.

## 2026-12-29 tracker hygiene (qou-w3yy)
Re-pointed `parent` from task `qou-8e6n` to nearest legal ancestor `qou-pcit` (`task` cannot have a `task` parent).
