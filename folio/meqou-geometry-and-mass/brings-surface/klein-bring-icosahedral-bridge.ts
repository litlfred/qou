import { proposition } from "../../schema/builders";

export default proposition({
  label: "prop:klein-bring-icosahedral-bridge",
  renamedFrom: ["conj:klein-bring-icosahedral-bridge"],
  proofs: ["prf:klein-bring-icosahedral-bridge"],
  lean: { ref: "qou:QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge.klein_bring_S5_parity_and_A5_closure" },
  title:
    "The icosahedral action on $\\mathbb{P}(V)$, its quotient $S^2(2,3,5)$, and the parity of Bring's coordinate symmetries",
  uses: [
    "thm:klein-icosahedral-quotient",
    "meqou-foundations:def:brings-surface",
    "rem:brings-curve",
    "rem:braid-group-action",
    "rem:fivefold-symmetry",
    "def:hyperelliptic-quintic",
    "prop:bring-trefoil-cinquefoil-channel",
  ],
  cites: ["bring1786", "klein1888", "bolza1887"],
  tags: [
    "bring-curve",
    "icosahedral",
    "klein-quintic",
    "bring-radical",
    "triangle-2-3-5",
    "s5-so3-keystone",
    "poincare-sphere",
  ],
  authorNotes: [
    { kind: "status", date: "2027-01-01", body: "Split by owner card (relayed by swarm manager #2), verbatim option \"A Yes, one rule (Recommended)\": a cited proposition plus the identification remark rem:klein-bring-icosahedral-reading. Was conj:klein-bring-icosahedral-bridge. The action, quotient and stabilisers are thm:klein-icosahedral-quotient (Klein); the parities are Lean (klein_bring_S5_parity_and_A5_closure); that the pentad and trefoil generate A5 was checked by computing the group (order 60), not in Lean, so it is stated in the reading remark, not in the proposition. The sibling's class KleinBringIcosahedralBridge and its instance with KB = Unit, which asserted nothing about ℙ(V), were removed (copy in the Recycle Bin). The sentence 'the exchange z ↦ 1/z of ℙ(V) is not one of the sixty icosahedral maps' was replaced by the cited fact that S5 has no faithful Möbius action on ℙ¹. x0, x1 are called pair coordinates (ruling 2026-12-28). Bean qou-kle6 keeps the open identification w ↔ η, now in the remark." },
    {
      kind: "status",
      date: "2026-12-31",
      body: "Algebraic and group-theoretic core proved unconditionally in Lean v4.35.0 (`QOU.MassTheory.Vol1ClusterBWave2AlgebraicBridge.klein_bring_S5_parity_and_A5_closure` and `klein_icosahedral_syzygy_and_pentad_invariance`, standard Lean axioms only, syzygy theorem `[propext, Quot.sound]`, `fake_retirements = 0`): proves `S_5` parity obstruction (`∀ g ∈ A_5, g ≠ emTransposition`), exact `|A_5| = 60` / `|S_5| = 120` class census, degree-60 Klein syzygy `T_30^2 + H_20^3 = 1728 f_12^5` over ANY `[CommRing R]`, exact `ζ_5` pentad invariance `f_12(ζ x, y)^5 = f_12^5`, `H_20(ζ x, y) = H_20`, `T_30(ζ x, y) = T_30`, and 5-fold branch point `(0, 1)`. Spectral identification `w ↔ η` remains open.",
    },
    { kind: "status", date: "2026-12-22", body: "The part that is Klein's theorem is now thm:klein-icosahedral-quotient, proved in Lean. The former sentence \"The EM involution $z\\mapsto 1/z$ is parity-odd, falling in the coset $S_5\\setminus A_5$\", read as a statement about the action on the projective line, was false: that map is not in the icosahedral group, and no Möbius action of S₅ extends it. It holds for permutations of the five coordinates of Bring's curve, and the text now says so. Open: the spectral identification of $w$ with $\\eta$." },
    { kind: "status", date: "2026-11-28", body: "Conjecture audit 2026-11-28 (chunk P0, docs/audits/2026-11-28-conjecture-audit-P0.md). Verdict: KNOWN-THEOREM core + FALSE sub-claim + VACUOUS-LEAN. Icosahedral A₅ ⊂ PGL₂(ℂ) with ℙ¹/A₅ = S²(2,3,5) is Klein (1884). Sub-claim \"EM involution z ↦ 1/z lies in the coset S₅∖A₅\" acting on ℙ(V)=ℙ¹ is false: S₅ is not a finite subgroup of PGL₂(ℂ) (only cyclic, dihedral, A₄, S₄, A₅). Lean class has G, P, act, KB, proj all free: satisfied by A₅ acting on itself with KB = Unit.", see: "docs/audits/2026-11-28-conjecture-audit-P0.md" },
    {
      kind: "status",
      date: "2026-06-28",
      body: "**primary conjecture — group-theoretic core now DISCHARGED; sole residual = keystone-base quotient.** (1) Naive assembly REFUTED: canonical $\\alpha=\\exp(\\tfrac{2\\pi}{3}e_3)$, $\\beta=\\exp(\\pi e_1)$ obey $\\beta\\alpha\\beta^{-1}=\\alpha^{-1}\\Rightarrow(\\beta\\alpha)^2=1$ — the $(2,3,2)$ trefoil, not $(2,3,5)$ (Lean `dihedral_two_cycle_sq`, sorry-free). (2) Surviving core CONSTRUCTED: Klein's $S=\\zeta_5$ pentad (order 5) + $T$ icosahedral 2-fold give $c_2=T$, $c_3=TS$ with $c_2c_3=S$ order exactly 5, $\\langle S,T\\rangle\\cong A_5$ — icosahedral-angle generators with product = the corpus $\\zeta_5$ pentad (witness `scripts/keystone_klein_icosahedral_construction.py`; abstract realizability Lean-proved sorry-free `icosahedral_235_realizable`). (3) Orbifold target ESTABLISHED (sorry-free): cone orders $60/\\{12,20,30\\}=\\{5,3,2\\}$, $\\chi_{\\mathrm{orb}}=1/30=2/60$ ⇒ $\\mathbb{P}(V)/A_5=S^2(2,3,5)$ = Seifert base of $S^3/2I$ [klein1888]. (4) GROUP CANONICITY established: $\\langle\\zeta_5\\,\\mathrm{pentad},\\,\\mathrm{trefoil}\\rangle=A_5$ (both even — `pentad_even`/`trefoil_even`); EM involution is parity-ODD (`em_involution_odd`), the chirality coset — explains the dihedral failure; no generator imposed. (5) MÖBIUS REALIZATION explicit: Klein forms $f_{12},H_{20},T_{30}$ with syzygy $T^2+H^3=1728f^5$ (`klein_syzygy`), pentad-anchored; the icosahedral equation $I=H^3/1728f^5$ is the quotient map $\\mathbb{P}(V)\\to S^2(2,3,5)$, branch $(\\infty,0,1)$ cone orders $(5,3,2)$. (6) SOLE residual sliver: the spectral identification $\\eta\\leftrightarrow w$ (corpus trefoil acts on spectral $\\eta$, pentad on base $z$; Klein's resolvent must identify them) — Lean fields `proj_orbit_constant`/`proj_separates_orbits`, no instance. Scope: V_λ/geometry side — does NOT produce the Hecke-dual $W_\\lambda$. **`lean`-direct VERIFIED sorry-free** (Lean 4.24.0, exit 0; the degree-60 `klein_syzygy` `ring` proof compiles in ~4 s); also cross-checked in Python.",
    },
  ],
});
