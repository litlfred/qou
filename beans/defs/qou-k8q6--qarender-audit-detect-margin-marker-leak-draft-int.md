---
# qou-k8q6
$schema: bean/1.0.0
title: 'QA/render audit: detect margin-marker leak (∀ draft ∇ # +) into rendered titles + title duplication artifacts'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-07-07T21:43:46Z
updated_at: 2026-12-15T12:40:00Z
parent: qou-mub3
---

## Summary of Changes

Checked the published paper on gh-pages (en/quantum-observable-universe/export/...-public-comment-latest.pdf): 445 PDF bookmarks, none contains ∀, ∇, draft, stub or a stray # / +, and none is a duplicated title. The site headings (index.html, index.hydrated.html) show no marker leak either; every + hit is mathematics. One different defect seen: the bookmark "Named surreal endpoints and (1 + )-relaxed equalities" drops the ε (math in a title without a PDF-string fallback). (thread "Draw the nine paper figures".)
