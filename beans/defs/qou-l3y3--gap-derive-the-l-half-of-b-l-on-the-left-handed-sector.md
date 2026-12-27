---
# qou-l3y3
$schema: bean/1.0.0
title: 'GAP: derive the L half of B-L on the left-handed sector (math, not an owner call)'
status: scrapped
type: task
priority: normal
tags:
    - 13a-sweep
created_at: 2026-12-27T18:05:00Z
updated_at: 2026-12-27T20:40:00Z
parent: qou-8lxd
---

qou-6006 tested the deg-2 invariant against the falsified-writhe Y slot and left the lepton (L) half of B-L as an owner decision. Nothing tracked it after qou-6006 was completed. Done when: the owner rules on the L half, or a derivation fixes it.

Opened by the 13a sweep (qou-7sin) because qou-6006 is completed while this residue had no live tracker.

## 2026-12-27T18:30Z — correction: not an owner decision

My opening text said the L half "needs an owner decision". That misread qou-6006. Its "REMAINS OPEN - needs OWNER decision" block was about a contradiction over the twist datum T(t), and qou-6006 itself resolved that on 2026-08-09 ("No owner decision needed after all"). What stays open is mathematical: mu-bar_123 = B gives the B half only, and the L half of B-L on the left-handed sector is underived. The untested normalisations qou-6006 lists (kappa = <lambda,lambda+2rho>, colour-tube-weighted content, framed braid words per chiral fermion) are the next honest tries. Related open beans on the framing: qou-a6ma, qou-m4fp. Done when: the L half is derived or a tested normalisation is recorded as a scope-(a) negative for each listed route.

## 2026-12-27T20:40Z — scrapped: already derived on main

Corpus grep before starting the derivation found it is done. `QOU/StandardModel/AnomalyInvertibleClassLeptonNumber.lean` (PR #12860, 2026-12-07) gives the state -> L map: on Lambda^even(V + W*), quark blindness forces B - L = (X + 4Y)/5, with L = 0, 0, 0, 1, -1, -1 on Q, u^c, d^c, L, e^c, nu^c. qou-kl39 was closed on that by the owner (2026-12-07). `LeptonNumberBraidLevel.lean` §4 proves no word-level L can exist: the neutrino is the empty word, so L must live on the slot, not the word. The word -> slot bridge was qou-h0zz (completed: braid words per chiral fermion); open lepton-number work lives in epic qou-8are. This tracker duplicated that arc; the 13a sweep worked from the 2026-09 snapshot and missed it.
