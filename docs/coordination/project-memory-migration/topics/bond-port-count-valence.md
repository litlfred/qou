---
name: bond-port-count-valence
description: 2026-12-05 W6 bond port count: valence rule excludes one port per two-body bond; PR 11863, issue 11855
---
- Route 3 of strong-volume deficit (#11836). PR 11863 (stacked on 11840), issue 11855, beans qou-brng/qou-h1e0.
- Lean BondPortNeutrality.lean: single strand between two nodes not neutral (out-in=0 mod 3); K4 has no single-strand neutral orientation; K3/K5/K7 do. Class BondUsesOneFundamentalPort still no instance.
- Probe Q2 failed (Spearman -0.287); Q3 uninformative (most nodes "bad", degrees 5-12). Light-nucleus W6 overbinding not explained by port count.
- Open: weight of oriented-cycle (face) cells, only place single strands are neutral.
- Env: needs pip mpmath numpy scipy sympy python-flint; Lean via lean-direct (/tmp/leancheck.sh). BondFundamentalPortConjecture.lean needed import Mathlib.Tactic.FieldSimp.
