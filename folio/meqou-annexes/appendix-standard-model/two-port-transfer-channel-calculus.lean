/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import QOU.StandardModel.TransferChannelAndQuantumPressureCalculus

set_option autoImplicit false

-- Sidecar check for `prop:two-port-transfer-channel-calculus`
#check @QOU.StandardModel.TransferChannelCalculus.sym_product_skew_and_commutator
#check @QOU.StandardModel.TransferChannelCalculus.sym_commute_iff
#check @QOU.StandardModel.TransferChannelCalculus.kron_elim_kirchhoff
#check @QOU.StandardModel.TransferChannelCalculus.star_mesh_K4
#check @QOU.StandardModel.TransferChannelCalculus.kron_elim_skew
#check @QOU.StandardModel.TransferChannelCalculus.two_port_transfer_channel_package
