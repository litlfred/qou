---
# qou-ku91
$schema: bean/1.0.0
title: 'Tension: current q0 (hand-placed electron weight) vs derived mass-chart weight w_e'
status: todo
type: task
priority: high
created_at: 2026-11-27T22:16:00Z
updated_at: 2026-12-26T12:20:00Z
parent: qou-wxhi
targets:
    - 'def:mass-identity'
---

OWNER CARD 2026-11-27 22:15Z (thread "Derive the electron's categorical weight"): "Keep q0, open a tension bean". q0 is unchanged.

DERIVED (PR #9733, Lean QOU/Transcendental/MassTheory/ElectronMassChartWeight.lean): the mass formula's own rule is the energy reading q d/dq log Z (the carrier's hbar_q^-2 pole forces one derivative). On the electron it gives
  w_e = 3 + 4q^2(q^2-1)/((q^4+1)(q^2+1)), w_e(1) = 3 (writhe), 3.2035 at q0,
replacing the hand-placed weight 1 of the unit m_e/hbar_q^2. The n-p cell on this chart is -2/w_e m_e (neutron BELOW proton; sign from #9767).

TENSION (shadow run, PR #9772, audit docs/audits/2026-11-27-electron-categorical-weight.md s8): the proton pin re-solved with w_e gives q0'' = 1.063363. At q0'':
- alpha_EM^-1 = 107.19 (-21.8 %; -0.37 ppb now). Pure function of q, so no unit fixes it.
- m_mu (m_e/w_e unit) -11.4 % (+211 ppb now); m_tau/m_e -17.6 %; v_weak -16.2 %.
- Q-CLT binding median improves 68.9 % -> 57.1 %.
Switch: QOU_Q0_SHADOW=derived_we (shadow only).

So the current q0 and the derived electron weight cannot both hold without alpha_EM and m_mu moving.

OPEN: find the derived reason (if any) that the carrier coefficient is Vol and not Vol/w_e(1) = Vol/3, or a second derived factor in the mass chart that cancels w_e. No fitting: do not divide by the writhe or pick a factor to restore alpha_EM or m_mu.
Related: qou-6gf9, #9718 (log chart, merged), #9725 (wiring, merged), #9692 (Vol/3 finding).


## 2026-12-03 — parent repaired (stability hygiene, session_0151ZZJy1AVkFZ7kVUxgipSw)

Parent `qou-91w7` -> `qou-wxhi`. The old parent `qou-91w7` is a task; its parent `qou-wxhi` is the nearest epic. Same rule as the owner-approved 2026-11-22 cleanup in `qou-w3yy` (nearest legal ancestor; orphans to a topical epic). No content change.

## 2026-12-05 — claimed by thread "Drive the mass tower formula milestone" (PR #11765)
Status todo → in-progress. First pass (analysis, docs/coordination/2026-12-05-mass-tower-milestone-inventory.md §G1): def:mass-identity compares by value |φ(m)| (MassReadingForced.lean, audit 2026-11-27 §18), so in m_μ/m_e = C the electron weight cancels; the §8 shadow divided a value-chart formula by an energy-chart weight. Not settled: Vol/ħ_q² is not a def:mass-identity value (μ ring mass = e ring mass, §18); the open question moves to whether the proton facade's 6·m_e term is a value reading. No number changed.

## 2026-12-05 10:00Z — second pass (PR #11765): narrowed, stays open
Live q₀ (Arm P) carries the electron as 12·m_e, a count of values (weight 1), as def:mass-identity's value reading prescribes; w_e never enters the pin, so the 11-27 shadow mixed readings. SU(2) frame tested: ring mass frame-independent (negative, scope a). Open: a value-reading origin of the slope Vol(4₁)/ħ_q² (energy-type object G, PR #9692), same item as the held muon arm (T(2,4) carrier).

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22 what is missing (thread "Clear stalled milestone items, part 2")
Stays open. Missing: a value-reading origin of the slope Vol(4₁)/ħ_q² in the proton pin. The owner's card keeps q₀ until then.

## 2026-12-26 muon-side result (thread "Explain the muon–proton 211 ppb gap", PRs #19809, #19821)
Stays open: the residue reading does not settle the slope in the proton pin.
- Muon arm: 1/ħ_q² follows from an additive mass on the two-letter vacuum ring, if the muon is freely dressed (#19809). Vol(4₁) with coefficient 1 follows if the undressed mass is the residue at q = 1 (#19821). Both are conditional; the premises are listed in docs/audits/2026-12-26-muon-volume-as-residue.md.
- Not a value reading: this mass is a second, additive kind. def:mass-identity gives the muon word a ratio of at most 1 for q ≥ 1, so it cannot supply the volume.
- Proton pin: the same slope would carry over only if the proton contains two copies of that dressed connector state. Nothing derives that, nor the factor F_Bor or the offset 12.
Missing: a reason for the slope inside the proton law itself.
- Follow-up on the proton side: PR #19856, docs/audits/2026-12-26-proton-slope-from-gluing.md. It reports that the pole carries over to the proton word, but the factor 2·F_Bor does not.
