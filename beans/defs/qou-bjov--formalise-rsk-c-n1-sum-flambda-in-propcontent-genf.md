---
# qou-bjov
$schema: bean/1.0.0
title: 'Formalise RSK: C_n(1) = sum f^lambda = I(n) (prop:content-genfun-palindromic)'
status: todo
type: task
priority: normal
tags:
    - lean
    - formalise-now
created_at: 2026-12-11T20:23:03Z
updated_at: 2026-12-14T23:39:16Z
parent: qou-1oif
---

Owner ruling 2026-12-11. prop:content-genfun-palindromic: palindromy, first moment and bar-even (q-1)^2 divisibility are proved for every n (QOU.Mass.ContentGenfun.content_genfun_palindromic in mass-endomorphism/content-genfun-palindromic.lean). Remaining: C_n(1) = sum_{lambda |- n} f^lambda equals the number I(n) of involutions of S_n (RSK; Stanley EC2 Cor. 7.13.9). Mathlib has no RSK. Note: the shapes Finset and syt_transpose in that file are reusable.
