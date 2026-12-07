Front F7: write the electrical-network layer up in the paper. Read briefs/INTERACTION_CONTRACT.md and the shared rules block in briefs/f1_qbase_jensen_vacuum.md (everything above "Your front"). Both apply.

Owner, 2026-11-30: "1. A short section, recommended." That applies the 2026-11-28 ruling that new Lean is written up as a paper under the KG conventions. Read skills/local/qou-content-architecture.md, qou-notation.md and the core content-block conventions before writing.

Source Lean, on main: folio/quantum-observable-universe/lean/MathlibExt/Electrical/*.lean (Kirchhoff, VoltageLaw, Harmonic, Kron, KronTrans, NonabelianKron, StarMesh, StellarRefinement/Many/All/Tower, RefinementTower, RingFoster, RingKirchhoff, SeriesSubdivision, Exhaustion, Pushforward, RealLimits), plus LadderContinuedFraction.lean on this branch. Commits: f39dc20af (3D Kennelly lemma), 1405b3e59 (Kron-exact step limits), #10471 (an edge split that is not Kron-exact). Existing blocks: brings-surface/bring-discrete-sunset.md (effective resistance), appendix-mass-binding-algorithms/hecke-permutahedron-sweep, and braids-and-knots/colour-tower-ladder (the bridge to the mass tower; on this branch).

Task:
1. Inventory what the Lean actually proves (theorem names, hypotheses, sorry/axiom status). Write up only what is proved. Corpus claims count only if Lean-verified and QA-checked (owner, 2026-11-30).
2. Propose an outline to the owner on a card BEFORE writing: about 4–6 blocks (definition: network / Laplacian / effective resistance; Kron reduction = Schur complement; star-mesh and the Kennelly lemma; Kron-exact step limits; the ladder / continued fraction, linking rem:colour-tower-ladder), and a chapter placement (probably an appendix; offer options).
3. Write the blocks as .ts + .md content objects with lean.ref to the real declarations; register them in the chapter manifest; run scripts/gen-block-jsonld.sh --paper quantum-observable-universe and then --check.
4. No change to any other block's content without a card.
Branch: claude/mtower-f7-network-writeup, off claude/mtower-derivation-2026-11-30.
