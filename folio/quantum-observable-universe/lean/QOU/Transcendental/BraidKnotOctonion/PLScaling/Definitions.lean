import QOU.Transcendental.BraidKnotOctonion.PLAlexander
import QOU.Transcendental.BraidKnotOctonion.PLLipschitzPiecewise
import QOU.Core.PLScalingPieces
import Mathlib.Data.Fintype.Pigeonhole

/-!
# `PLScaling`, step 1 of 9: definitions

Split from `QOU.Transcendental.BraidKnotOctonion.PLScaling`: definitions the later steps use, with no archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

The definitions themselves (`piece`, `rcone`, `scalFun`) are algebraic and live in
`QOU.Core.PLScalingPieces` (names and namespace `QOU.MathlibExt.PL` unchanged), with their
lemmas; this step imports them.
-/

set_option autoImplicit false

/-!
# The scaling isotopy: a PL homeomorphism is PL isotopic to its cone at infinity
(issue #8902, Moise build part A)
-/
