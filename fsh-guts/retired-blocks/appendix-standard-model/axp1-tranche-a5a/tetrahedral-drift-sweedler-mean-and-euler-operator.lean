/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TransferChannelAndQuantumPressureCalculus

set_option autoImplicit false

-- Sidecar check for `prop:tetrahedral-drift-sweedler-mean-and-euler-operator`
#check @QOU.StandardModel.TransferChannelCalculus.tetrahedral_drift_cancels_and_isotropic
#check @QOU.StandardModel.TransferChannelCalculus.unimodular_uniaxial_cometric
#check @QOU.StandardModel.TransferChannelCalculus.sweedler_geometric_mean_unique
#check @QOU.StandardModel.TransferChannelCalculus.euler_leibniz
#check @QOU.StandardModel.TransferChannelCalculus.euler_C_mul
#check @QOU.StandardModel.TransferChannelCalculus.euler_quantum_pressure_identities
#check @QOU.StandardModel.TransferChannelCalculus.tetrahedral_sweedler_euler_package
