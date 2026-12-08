---
# qou-ddo8
$schema: bean/1.0.0
title: 'INGEST: technical file metadata (size, sha256, timestamps, mimetype) for every asset'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
    - close-candidate
created_at: 2026-09-15T21:51:46Z
updated_at: 2026-11-29T10:14:57Z
parent: qou-5vkl
---


## 2026-11-29 — closed by the Stability drain (landed)
Evidence (checked on main 84c93f9fc): Every library/*/structure.json (882/882, measured) carries source.{sha256,bytes,mtime,mimetype_sniffed,mimetype_source}, e.g. library/0110001v3/structure.json source = {sha256 f30f60..., bytes 148334, mtime, mimetype_sniffed application/pdf, mimetype_source magic-bytes}. Bean body is empty and tagged close-candidate.
Session: https://claude.ai/code/session_01Qmmkt8PtLJPsYmWHkqQQp4
