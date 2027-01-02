---
# qou-9gk7
$schema: bean/1.0.0
title: 'Settle conj:droplet-isobaric-and-davies-nix-slope: Unscreened Davies--Nix Yukawa-folded Maxwell $1/r$ Coulomb, $(111)$ broken-bond $\Lambda_{\mathrm{FCC}}$ droplet neutron-skin stiffening, and Myers--\''Swi\k{a}tecki damped prolate heavy-$A$ binding slope'
status: completed
type: task
tags:
    - conjecture
    - filed-2026-12-22
created_at: 2026-12-22T11:24:35Z
updated_at: 2027-01-02T12:21:25Z
parent: qou-0uga
targets:
    - 'conj:droplet-isobaric-and-davies-nix-slope'
---

Tracking bean for the conjecture block conj:droplet-isobaric-and-davies-nix-slope in the nuclear-interactions chapter of the QOU paper (block status on main 2026-12-22: -). The owner's three-way rule (2026-12-07) asks every conjecture to carry a tracking bean; this one was filed 2026-12-22 when the owner chose "File all of them". Settle it: prove it (narrative proof plus non-vacuous Lean), refute it, or reduce it to named premises. Ask the owner on a card before any math PR.

## 2026-12-22 drain lane D3: re-measured on main 7411057e3ee

The conjecture block is live on main, still `conjecture`, with no `provedIn` or `refutedBy`, and no merged PR settles it. Its statement is a modelling identification, not a statement the algebra alone decides, so it stays open; no claim taken.

## 2027-01-02 settled (PR 22842, merged 12:21Z)
The conjecture is now def:droplet-isobaric-and-davies-nix-slope: the surface ratio 9/(4 q_0), the charge width, the shell damping and the deformation term are choices of the model (owner card tap 11:18:26Z). prop:droplet-skin-ratio-free (Lean QOU.Nuclear.DropletSkinRatioFree) shows that the surface ratio is free. Audit: docs/audits/2027-01-02-droplet-terms-and-eigenphase.md.
