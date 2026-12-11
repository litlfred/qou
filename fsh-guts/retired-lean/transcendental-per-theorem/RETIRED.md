# Retired to the Recycle Bin: retired-lean/transcendental-per-theorem

Rows are appended by scripts/retire-to-fsh-guts.sh. Each file below is byte-identical to the source commit named in its row. Nothing here is rendered or validated; it is kept so it stays addressable.

| Date | Original path | Source commit | Reason | Owner words | Status |
|---|---|---|---|---|---|
| 2026-12-11 | `folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/SpectatorEnergyMap.lean` | 08df7223c55 | S1-nuclear strangler batch 7: snapshot before retiring seven real-parameter readings of SpectatorEnergyMap (log_spectatorInvariant, cell_eq_eigen_gap, grouplike_weight, common_factor_log_cell: covered on cuts by QOU.Core.LogCutMulPos.logCut_mulPos; routeT_cell, routeD_cell, routeD_converted_eq_routeT: one-line corollaries of log_cell and dictionary_unit). Hub ruling 2026-12-05 08:44Z. | none recorded | kept |
| 2026-12-11 | `folio/quantum-observable-universe/lean/QOU/Transcendental/MassTheory/HadronicMassData.lean` | 71be7f218e | muon_electron_ratio_from_topology compares against the measured mu/e ratio and CODATA m_e with fitted q=1.1097 (measured values in a formal statement); file snapshot, theorem carved out | Retire it to fsh-guts (Carl, card cmsg_01CLiYvjTLE97k3bqmy2GDQM7qtsaypdXsmWtcqtFrE3vc, 2026-12-11) | kept |
| 2026-12-11 | `folio/quantum-observable-universe/lean/QOU/Transcendental/Nuclear/QHankelOrthogonalityAndInversionReal.lean` | a03acc5dcdf | S1 batch 13: retire hahnExtonSeries_satisfies_jacobi_form (no consumers); its algebra is Core hahnExtonSeries_jacobi_form applied to hahnExtonSeries_qdifference. Snapshot before carving. | Carl tapped 'Cut forms, chain by chain' (2026-12-11) | kept |
