---
name: strand-tracking-survey
description: 2026-12-04 lit survey: strand tracking, (C,τ) braided status, Yang-Baxter not derived from physics; top targets Joyal-Street functor, Milnor mu(123)
metadata:
  type: project
  modified: 2026-12-04T07:55:24.666Z
---
Thread "Find literature on strand-tracking under braids" (2026-12-04). Doc: /mnt/project-files/strand-tracking-survey/survey.md.
- Yang-Baxter: Derived from hexagons (QuasiYangBaxterFromHexagon, Mathlib yang_baxter); in HeckeCat input via gen_braid. Physics reading only (two-particle-sufficiency.md). Not derived from physical premises.
- (C,A,τ): braided is an AXIOM field of QuantumUniverse (CategoricalFoundations.lean); τ monoidal, not braided (can't be unless C symmetric). Proved braided: HeckeCat (strict assoc), Drinfeld D_ℏ (KZ assoc), 3 model witnesses.
- Already heavy in corpus: JM/seminormal/GT/branching, crystals, Bratteli, Jimbo, coloured Burau (LeptonColouredBurau), XXZ.
- Recommended targets: Joyal-Street free-braided functor into HeckeCat; Milnor μ̄(123) of β_Bor; CKM ladder webs; τ-not-braided lemma; Hecke conservation (centre/JM); twist-statistics; spectral YBE Baxterisation.
- Doplicher-Roberts tension: 3+1 sectors symmetric, so braiding ≠ spacetime exchange statistics (intro already notes).
- Ingest list pending owner OK: Lawrence 1990, Krammer 2002, Habegger-Lin 1990, Shum 1994, Müger 2003, Pasquier-Saleur 1990, Faddeev 1996, DDM 2000, GdlHJ 1989, Yang 1967, Baxter 1972, ZZ 1979, Francis-Graham 2006.
See [[discrete-analogs-survey]].
- 2026-12-04 owner chose doc+refs+Lean: issue #11236, PR #11237 (branch claude/project-thread-ixudjm). 13 refs ingested. Lean: HeckeTemperleyLieb/BraidedStrandAction.lean (braidPerm, borromean_isPure, braidAut3 in any braided C) and BorromeanMilnorTriple.lean (lk=0, μ̄(123)=1). Merged 2026-12-04 08:11Z.
