---
# qou-t1dx
$schema: bean/1.0.0
title: 'T3/D3: genuine stacks/gerbes, minimal faithful design + first milestone'
status: in-progress
type: task
priority: high
created_at: 2026-10-12T20:38:55Z
updated_at: 2026-11-29T10:26:11Z
parent: qou-533l
---

Owner: try all T3 designs. Front D3: genuine stacks/gerbes. Mathlib has none at f897ebc.

Scope a minimal faithful design: a prestack as a pseudofunctor C^op -> Grpd with descent data on covers; a gerbe as locally nonempty, locally connected, with band A.

Attempt a first sorry-free milestone, e.g. the torsor prestack Tors(G) of a presheaf of groups, and that it is a prestack. Report feasibility and a cost estimate.

## 2026-10-12 — first milestone landed (branch `t3-d3-stacks`)

- Model: target is (a) pseudofunctor `LocallyDiscrete Cᵒᵖ ⥤ Cat` with groupoid fibres (Yekutieli §2 verbatim). Strict `Cᵒᵖ ⥤ Grpd` rejected as unfaithful for `Tors(G)`.
- Proved, sorry-free (exit 0, axioms propext/choice/Quot.sound): `QOU.MathlibExt.StackGerbe.isSheaf_equivariantHom`. The presheaf of `A`-equivariant morphisms `P|_{C/X} ⟶ Q|_{C/X}` is a sheaf when `Q` is. This is the descent-of-morphisms (prestack) axiom for `A`-sheaves, hence for `Tors(G)`.
- NOT proved: Hom = Iso on torsors; effective descent of objects; any gerbe statement.
- Cost estimate for full Thm 4.17 under D3: ~10–20 sessions. Critical risks: pseudofunctor Hom-presheaf coherence (S1), and nonabelian/Čech `H²` (S5). Details in `docs/audits/2026-10-12-t3-d3-stacks.md`.
- Bean stays in-progress: the stack/gerbe definitions remain open.

## 2026-11-15 — Milestones 2 & 3 landed (PR #7985, commit `c9b5c7d59272bea9b0afd42852a09253e27ad54c`)

Per owner ruling `Q-VO9T-1 = 3` (session `session_012EE90758AE4945AC814D43`), extended `QOU/MathlibExt/StackGerbe.lean` with Milestones 2 and 3 (sorry-free, 0 warnings, standard axioms `[propext, Classical.choice, Quot.sound]`):
- **Milestone 2 (`Hom = Iso` on `A`-torsors, fibre groupoid, band isomorphism):**
  - `PresheafAction.IsPseudoTorsor`, `localNonemptySieve`, `LocallyNonempty`, `SheafTorsor J A P`
  - `equivariantHom_injective`, `equivariantHom_surjective_of_nonempty`, `equivariantHom_surjective` (gluing unique local preimages along `localNonemptySieve P Y.left ∈ J Y.left` via `IsSheafFor.amalgamate` and `IsSeparatedFor.ext`)
  - `isIso_of_equivariantHom_torsor`, `id_mem_equivariantHom`, `comp_mem_equivariantHom`, `inv_mem_equivariantHom`
  - `IsPresheafOfGroups`, `PresheafAction.IsMulAction`, `regularAction`, `isMulAction_regularAction`, `isPseudoTorsor_regularAction`, `locallyNonempty_of_nonempty`, `trivialSheafTorsor`
  - `trivialTorsorEndEquiv : (equivariantHom (regularAction A hA) (regularAction A hA)).obj (op X) ≃ A.obj (op X)` (band isomorphism)
  - `MulSheafTorsor`, `TorsorFibre J A X`, `torsorFibreCategory`, `torsorFibreGroupoid`, `torsorPullback`, `torsorPullback_id`, `torsorPullback_comp`
- **Milestone 3 (genuine `SiteGerbeData` over `(C, J)` and `Tors(A)` instantiation):**
  - `equivariantHom_of_sections`, `localIsoSieve`, `torsor_locallyConnected`
  - `SiteGerbeData J A` and `torsorSiteGerbe J A hA hAsheaf`
- **Remaining open (bean stays `in-progress`):** effective descent of objects (gluing torsors from 1-cocycles on a `J`-sieve) and nonabelian/gerbe lifting obstruction comparison (S5).

## 2026-11-21 (bean-drain sibling bring-gerbe-ns, session_01Qmmkt6JCxoNkQcgaG1tFNF, issue #8808)

Superseded-premise check (owner, 2026-11-21: photon L±, virtual photons, old γγ letters, T(2,n_s), convention C, single-term trace, trefoil electron, c_2 = −1, χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean; its subject is surface topology / gerbes / NS and touches none of them.
State on main unchanged since 2026-11-15: StackGerbe.lean Milestones 1–3 (PR #7985). Open: effective descent of objects (gluing torsors from 1-cocycles on a J-sieve) and the comparison with the Čech obstruction. Not attempted in this pass; estimate from the 2026-10-12 audit still applies (multi-session).

## 2026-11-22 applicability review (wave-2 sibling bring-riemann-gerbes, session_01Qmmkt7Jw9nSDCzSdsd8hLX)

APPLIES. Premises checked against owner-rulings.md on origin/main (all rows to 2026-11-22: photon with fixed constant 1, γγ linking neutrality, derived quark charges, potential-energy sign, m_p = m_n at q = 1, gluon open, electron σ₀σ₁σ₀ with T(2,n) as backup, S₅ two-test rule, T(A) tangent algebra) and git log on the Lean/content paths since the last update. StackGerbe M1–M3 unchanged; effective descent of objects still open.

## 2026-11-27 (thread "Build the brane-tower gerbes", PR #9740)

Effective descent of objects, gluing half: MathlibExt/CocycleTorsor.lean. On a small site with U covering the final object and A a sheaf of groups, a 1-cocycle g gives cocycleTorsor g : MulSheafTorsor J A (isSheaf_twistedPresheaf, isPseudoTorsor_twistedAction, locallyNonempty_twistedPresheaf), whose canonical sections have transition cocycle g (cocycleSection_transition). Sorry-free, standard axioms.
Still open: the converse (a torsor trivial on each U i is isomorphic to the torsor of its cocycle) and comparison with Mathlib's GrpCat-valued H¹.

## 2026-11-27 (later, PR #9748)

Converse half of descent: MathlibExt/TorsorDescent.lean, descentIso : P ≅ twistedPresheaf (transition P s) for a torsor with sections on each U i. With #9740 (merged 06ec5d2e02), effective descent for torsors trivialised on a cover is done, sorry-free. Remaining toward Yekutieli Thm 4.17 at stack level: gerbe ≃ 2-cocycle comparison (qou-0xk8) and central extensions of gerbes (Def 3.21) in the D3 setting.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-26 11:3xZ claim (thread "Prove TL normal forms are a basis", coordinator relay)
Claimed after qou-skn4 (branch claude/banded-gerbe-giraud-2026-12-26 adds Giraud neutrality over FibredGerbe). Measuring main first: remaining are effective descent of objects as a genuine stack and the Čech obstruction comparison.

## 2026-12-26 progress (thread "Prove TL normal forms are a basis")
- Branch `claude/torsor-gerbe-fibred-2026-12-26`, head c2f44a3736, file
  `MathlibExt/FibredGerbe/Torsor.lean`, sorry-free (propext, Classical.choice, Quot.sound).
- Torsors as sheaves on C/T with regular action; maps bijective on fibres; `torsors J 𝒩 : FibredGroupoid C`.
- Proved: `torsors_locallyNonempty` (𝒩 a sheaf, fibres in universe w), `torsors_locallyConnected`,
  `torsors_isPrestack` (morphisms glue).
- OPEN: object descent (IsStack second half), then IsGerbe. Needs fibres in universe ≥ max u v w'.
- Owner math-PR card: cmsg_011bkBLBMGfXd4kzKFRJBWKu6VZz1w3MQ37EsRCrmhWdiY (no PR yet).

## 2026-12-26 — object descent done (PR #19790, head 3a28937f52)

`MathlibExt/FibredGerbe/TorsorDescent.lean` proves `torsors_isStack` (for 𝒩 a sheaf of groups,
the 𝒩-torsors form a stack: the glued torsor of descent sections, its maps to each piece,
and their compatibility with the gluing data) and `torsors_isGerbe` (stack, locally nonempty
via the trivial torsor lifted by `Torsor.uliftT`, locally connected). Sorry-free; axioms
propext, Classical.choice, Quot.sound. KG check PASS. Remaining: strangler rerun result,
then merge on the owner's tap via the merge steward. Bean stays in-progress until merge.

- 2026-12-27: PR #19790 merged (FibredGerbe: torsors form a fibred groupoid and a prestack; descent started). Descent and the full stack remain open; bean stays open.
