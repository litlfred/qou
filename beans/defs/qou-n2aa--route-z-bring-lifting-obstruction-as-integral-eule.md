---
# qou-n2aa
$schema: bean/1.0.0
title: 'Route Z: Bring lifting obstruction as integral Euler class; derive kappa_0 = e'
status: in-progress
type: task
priority: high
created_at: 2026-10-12T19:30:20Z
updated_at: 2026-12-19T14:40:00Z
parent: qou-vo9t
targets:
    - 'thm:qu-to-qou'
---

Route 2 of qou-lx8f (owner, 2026-10-12: pursue in parallel; band deferred).

**Reading.** The obstruction is integral, kappa_0 = e(xi) = -6 in H^2(Sigma_4, Z) = Z. That is nonzero, so persistence is at least consistent.

**Problem.** An integral Euler class obstructs a nowhere-zero section (trivialising an SO(2)-bundle). It is NOT the obstruction to lifting through a central extension by a finite or discrete-abelian kernel. The natural central extension with Z kernel is Z -> R -> U(1) (or the universal cover). Making this a Yekutieli lifting problem needs that extension identified explicitly, and kappa_0 = e derived. Today kappa_0 = e is asserted (thm:qu-to-qou item 2, "via the Gysin sequence") and is a structure field in every Lean file (trace_map, kappa_zero_euler, hattori_stallings).

**Next honest step.** Identify the Z-kernel central extension the tower uses, then derive kappa_0 = e from it. Lean needs Euler classes, which Mathlib lacks; the group-level shadow is T1 with A = Z.

## Progress (2026-11-16, PR `litlfred/qou#8150` — `status: in-progress`)
- **Lean 4 formalization (`0` `sorry`, `0` custom axioms):** Added `folio/quantum-observable-universe/lean/QOU/Brings/BringLiftingObstructionRoutes.lean` (wired into `QOU.lean`, verified with Lean v4.24.0 `-DautoImplicit=false`), proving:
  - `integral_euler_zero_iff_torus`: `χ(Σ_g) = 2 - 2g = 0 ↔ g = 1` (the torus `𝕋²`).
  - `bring_integral_euler_nonzero` and `bring_z_persists_while_z2_vanishes`: at `g = 4`, the integral Euler / Chern class under `0 → ℤ → ℝ → U(1) → 1` is `κ₀(Σ₄) = -6 ≠ 0` (`|κ₀(Σ₄)| = 6`, matching `H₁(UT(Σ₄))_tors ≅ ℤ/6ℤ` and chiral Seifert linking residue `∓1/6 ∈ ℚ/ℤ`), while its mod-2 Stiefel–Whitney reduction `ρ₂(-6) = 0` vanishes identically.
  - `bring_admissible_kummer_levels` and `bring_kummer_fibre_torsion_orders`: under the Kummer sequence `1 → ℤ/nℤ → U(1) → U(1) → 1`, the admissible `n`-th root levels in `{1..6}` are `{1, 2, 3, 6}` (with `n = 4, 5` obstructed) and the fibre torsion orders are `|-6/n| ∈ {6, 3, 2, 1}`.
- **50-dps / Exact Probe + Witness:** `computations/probes/bring_lifting_obstruction_routes_z2_vs_z_probe.py` and `.witness.json` (12/12 assertions passed).

## 2026-11-21 (bean-drain sibling bring-gerbe-ns, session_01Qmmkt6JCxoNkQcgaG1tFNF, issue #8808)

Superseded-premise check (owner, 2026-11-21: photon L±, virtual photons, old γγ letters, T(2,n_s), convention C, single-term trace, trefoil electron, c_2 = −1, χ₍₂,₁₎ = 2 − h⁴, fitted α/CODATA in proofs, project memory): none found in this bean; its subject is surface topology / gerbes / NS and touches none of them.
Same PR #8150 as qou-2a2o, same verification and the same caveat: bring_integral_euler_nonzero is surfaceEulerChar 4 = −6 by rfl; kappa_0 = e is still not derived from a Z-kernel central extension. The cochain-level derivation that exists is CechChernClass (expExtension Z → R → U(1), chernClass, kummer_obstruction obs_n = c_1 mod n), merged earlier; what is missing is (i) local real lifts (IsRealLift is a hypothesis) and (ii) deg c_1(TΣ₄) = χ. Bean stays open.

## 2026-11-22 applicability review (wave-2 sibling bring-riemann-gerbes, session_01Qmmkt7Jw9nSDCzSdsd8hLX)

APPLIES. Premises checked against owner-rulings.md on origin/main (all rows to 2026-11-22: photon with fixed constant 1, γγ linking neutrality, derived quark charges, potential-energy sign, m_p = m_n at q = 1, gluon open, electron σ₀σ₁σ₀ with T(2,n) as backup, S₅ two-test rule, T(A) tangent algebra) and git log on the Lean/content paths since the last update. Unchanged since 2026-11-21: κ₀ = e is not derived from a ℤ-kernel central extension; bring_integral_euler_nonzero in #8150 is −6 by rfl. Critical note: 'chiral Seifert linking residue' in the 2026-11-16 note uses Seifert linking language that predates the 2026-11-22 linking-neutrality ruling for γγ words; it is a separate object (surface linking), so no conflict, but do not read it as a charge statement.

## 2026-11-27 — χ = −6 chain thread (session_01VQDpPbyS5NspZ1YQT2xsE6, PR #9726)

Reviewed for the χ = −6 chain thread. Still missing: (i) local real lifts and (ii) deg c₁(TΣ₄) = χ (Poincaré–Hopf, a Mathlib gap). Not attempted. Stays open.



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-19 — status check (session_0151ZZJwdUk9m2ohQg7sXVGm)
Both pieces this bean named as missing are now on main, sorry-free:
- (i) local real lifts: `QOU/Transcendental/MathlibExt/CechChernGoodCoverLift.lean` (`exists_isRealLift_of_goodOverlapCover`; exactness `principalCircleChernCechH2Hom_eq_zero_iff`: a U(1) class lifts to ℝ iff its Chern class in H²(U, ℤ) vanishes). This is the ℤ → ℝ → U(1) lifting problem with κ₀ = c₁ as its obstruction.
- (ii) deg c₁(T) = χ: `QOU/Transcendental/BraidKnotOctonion/CechGenus4PoincareHopf.lean` (`deg_chern_tangentCocycle_genus4 = −6`, discrete Gauss–Bonnet on a 19-vertex, 75-edge, 50-face genus-4 triangulation; combinatorics in `QOU/Core/Cech/Genus4GaussBonnet.lean`), plus `genus4_tangent_nthRoot_exists_iff` (n-th root iff n ∣ 6).
What is still not in Lean: (a) the surface `Genus4.Surf` is a genus-4 triangulation, not Bring's curve, and homeomorphism invariance of the Čech degree is not formalised; (b) the paper's `kappa_zero_euler` in `lifting-and-descent/quantum-characteristic-classes.lean` is still a structure field, not wired to these theorems. Asked the owner whether this counts as derived.

## 2026-12-19 — stub wired (session_0151ZZJwdUk9m2ohQg7sXVGm)
Coordinator: keep open; wire the stub, then handle the Bring gap. Done on branch
`claude/n2aa-kappa0-euler-2026-12-19`: `Genus4KappaZeroIsEuler.lean` defines `kappaZeroModel`
and proves it is V − E + F = 2 − 2·4; the paper stub `quantum-characteristic-classes.lean` no
longer has the `kappa_zero_euler` field and cites the theorems. The Bring step is the premise
class `BringKappaZeroAgreesWithModel`, fix bean `qou-mlo7`. Stays open on that premise.
