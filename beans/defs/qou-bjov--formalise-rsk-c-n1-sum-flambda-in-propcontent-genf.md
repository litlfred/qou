---
# qou-bjov
$schema: bean/1.0.0
title: 'Formalise RSK: C_n(1) = sum f^lambda = I(n) (prop:content-genfun-palindromic)'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:23:03Z
updated_at: 2026-12-22T13:01:45Z
parent: qou-1oif
---

Owner ruling 2026-12-11. prop:content-genfun-palindromic: palindromy, first moment and bar-even (q-1)^2 divisibility are proved for every n (QOU.Mass.ContentGenfun.content_genfun_palindromic in mass-endomorphism/content-genfun-palindromic.lean). Remaining: C_n(1) = sum_{lambda |- n} f^lambda equals the number I(n) of involutions of S_n (RSK; Stanley EC2 Cor. 7.13.9). Mathlib has no RSK. Note: the shapes Finset and syt_transpose in that file are reusable.


## 2026-12-22, backlog lane 2 (evening)

Claimed by backlog lane 2 (evening). Route without RSK: the up and down operators on the Young lattice satisfy DU - UD = 1 and D P = (U + 1) P for P the sum of all shapes, which gives a(n+1) = a(n) + n a(n-1), the recurrence of the involution numbers.


## 2026-12-22, backlog lane 2 (evening)

Already proved on main (2026-12-14), found while starting it. mass-endomorphism/content-genfun-palindromic.lean: `theorem C_one (n : ℕ) : C (R := R) n 1 = (numInvolutions n : R)`, no sorry, for every n and every commutative ring R, without RSK (branching rule and up-down relation on Young diagrams). The block's lean.ref content_genfun_palindromic includes it, and its note says no citation is left.
