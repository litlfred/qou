---
# qou-tcs1
$schema: bean/1.0.0
title: 'Prove the trace monoid facts behind the causal site of a quantum universe'
status: completed
type: task
priority: high
created_at: 2026-12-23T13:00:00Z
updated_at: 2026-12-23T19:30:00Z
parent: qou-pcit
---
Owner direction, 2026-12-22 21:59Z, verbatim: "No exceptions. Do everything as general as possible".

Issue #18316. prop:trace-prefix-causal-site cited its parts 1 and 2, and rem:trace-monoid-braid-words cited the comparison equivalence and the uniqueness of the normal form. Proved in Lean for any alphabet: QOU/PreTranscription/T1TraceMonoid, T1TraceCausalSite, T1PositiveBraidPrefixes; general part in MathlibExt/CategoryTheory/Sites/{TrivialDenseSubsite, FiniteJoinTopology}. New prop:three-strand-prefixes-not-stable. Pull request after PR 18308 merges and an owner card. Claimed by thread "Prove all temporarily approved results".

## 2026-12-23 14:11Z: overlap with PR 18038

PR 18038 (bean qou-t7mn, merged 13:58Z) proved the causal site itself (parts 1 to 5). This bean now
covers only what that work leaves cited or checked by hand:

- the Cartier-Foata normal form, `aba = bab` forces `a = b`, and that positive braids on three or
  more strands embed in no trace monoid (`prop:trace-normal-form`, Lean `trace_normal_form`);
- the prefixes of the half twist on three strands (`prop:three-strand-prefixes-not-stable`, Lean
  `three_strand_prefixes`).

Both are proved on top of the merged `QOU.PreTranscription.TraceMonoid` files. Not pushed yet: PR
18308 comes first.

2026-12-23: Done, merged in PR 18425.
