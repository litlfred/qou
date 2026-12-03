# Bound-neutron Q_β: preregistered expectations (2026-12-03, before any probe run)

Written after reading ACCURACY.md Table 3.4a, `QOU/Nuclear/NineStrandConditionalDischarge.lean`
§FifteenStrandTritiumMirrorBridge, and the witnesses `charge-coulomb-tn3he-derived`,
`mirror-nuclei-coulomb-systematics`, `a3-mirror-residual-reconciliation`. No new number was computed yet.

## The frame (exact, no physics input)
For atomic masses, with electron binding neglected (eV scale):
  Q_β(A,Z) = Q_β(n) − ΔB,   ΔB = B(A,Z) − B(A,Z+1).
So every nuclear Q_β error is  δQ = δQ_n − δΔB, and the weak vertex enters ONLY through Q_n.
Amplification: a relative error ε_n on Q_n becomes ε_n · Q_n/Q_nuc on the nucleus.

## Expectations
E1. ³H amplification Q_n/Q(³H) ≈ 42. To hit 1 % on ³H, Q_n must be right to ~240 ppm and ΔB to ~0.024 % (~190 eV).
E2. The scored −4.23 % ³H row uses the AME mirror split (0.76375 MeV) as its Coulomb input. That number is the
    measured B(³H) − B(³He), so the row is NOT a derived ³H result: its whole error is the Q_n error ×42.
    Predicted: −988 ppm × 42 ≈ −4.2 %. If this holds, the row is a re-expression of the free-neutron row.
E3. On any derived ΔB, the binding side dominates. Watson–FCC (+27.6 %) and FCC-Poisson arms: >85 % of the error
    from ΔB. The only fully derived (no selection) Coulomb on record, tanh(ln q₀)·B_pp, covers 5.9 % of the split,
    so it gives Q(³H) ≈ +0.74 MeV, i.e. roughly +3900 %.
E4. The absolute light-binding failures (deuteron −94 % to −99.7 %, Borromean ³H term ~300× small) do NOT enter
    the mirror route directly: they cancel by the K₃ identity. But that cancellation is ASSUMED (`hcs : χpp = χnn`
    is a hypothesis), not derived. If the model's strong sector is exactly charge-symmetric, its Coulomb functional
    must carry the whole 0.764 MeV split, including the part literature attributes to non-Coulomb charge-symmetry
    breaking (comparison context only, not a proof input).
E5. g_A, V_ud, the Fermi function and radiative corrections do not enter Q at all (Q is a mass difference).
    They enter only rates / ft values. So the g_A gap and the missing radiative factor do not limit nuclear Q_β.
E6. The EM charge-unit gap (15–25× short) IS the ΔB gap for mirror pairs; it limits ³H directly.
E7. ¹⁴C → ¹⁴N is not a mirror pair: ¹⁴C is T=1, ¹⁴N ground state T=0. ΔB = (Coulomb displacement to the T=1 analog)
    − (T=1/T=0 splitting, ~2.31 MeV, strong). Both ~2–3 MeV against Q ≈ 0.156 MeV. The strong part does not cancel,
    so ¹⁴C needs a derived isospin (symmetry/pairing) term to ~1 % for a 15 % Q. Expect: no derived route exists;
    the −8.11 % TM row uses a chosen scale c (`LogFormUniqueness` leaves c free) and is not a derivation.
E8. Weak side for ³H with the three Q_n rows on main: T³ split (−58 %) makes ³H stable (Q < 0); 9-strand KMS
    (−0.12 %) gives about −5 %; Weyl-sinh (−0.099 %) gives about −4.2 %. All three Q_n rows are conditional.

## What would count as a derived nuclear Q_β
Q_n from a derived weak vertex (C9-F, C9-H, C9-Λ discharged) AND ΔB from a derived strong + Coulomb sector with
no selected radius, no AME input, and charge symmetry either derived or its breaking computed. None exists today.

## Addendum 2026-12-03 14:05Z: charge symmetry in the live γγ chain (written before the mirror differences were formed)

Seen already: the per-row B_diff / B_log values of `light-nuclei-a2-a3.witness.json` (issue #9039), and that the
bond factor depends on which nucleon the bond enters (μ_p − 1 = 1.06e-3, μ_n − 1 = 6.1e-4).
Expectations:
A1. B_log depends only on the multiset of entered nucleons (chain law), so the mirror orders nnp↔ppn and npn↔pnp
    give ΔB_strong = 0 exactly under B_log, and pnn↔npp does not.
A2. B_diff also carries tr_free, which differs between ³H and ³He, so B_diff never cancels.
A3. The size is keV, i.e. below 1 % of the 764 keV split, but above the 186 eV that a 1 % ³H Q_β needs.
    So the unruled order and form choice alone would move Q(³H) by more than the 1 % target.
