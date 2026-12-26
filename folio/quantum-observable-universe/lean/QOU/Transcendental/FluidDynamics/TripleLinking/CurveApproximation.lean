import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation.EventuallyLinkEq
import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation.ExistsIsLink
import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation.IsLinkSymm
import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation.IsLinkUnique
import QOU.Transcendental.FluidDynamics.TripleLinking.CurveApproximation.PerCurveExistsSmooth

/-!
# Smooth approximation of closed curves in the 3-sphere, and linking numbers

Every closed curve is the uniform limit of smooth closed curves (`PerCurve.exists_smooth`). Linking numbers do not change under small
changes of the curves (`eventually_link_eq`), they are integers (`exists_isLink`), and they are symmetric (`isLink_symm`).

-- Ref: [dgkmsv2009] §2; C. F. Gauss, linking integral.
-/
