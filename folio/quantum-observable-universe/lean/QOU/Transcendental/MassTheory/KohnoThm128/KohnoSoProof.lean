import QOU.Transcendental.MassTheory.KohnoThm128.KohnoBCD
import QOU.Transcendental.BraidKnotOctonion.KohnoSoKzConj

/-!
# Kohno, Theorem 1.2.8 for `so(N)`: the proof

`kohnoSo`: the theorem for `so(N)`, every `N`, and every number `n + 2` of strands. The statement is
`KohnoSo`; nothing is assumed or cited.

**Proof.** The monodromy representation satisfies the relations of the BMW algebra, and so does the
representation by `Ř`; both have the same kernel for `κ` near `0`, and an analytic intertwiner
conjugates them (`so_kz_conj`). The Casimir of a basis and its trace dual is `½ (P - ε K)`
(`casimir_eq`), and the transport equation has only one solution (`IsKZTransport.flip_mul_eq`). The
commutation with `U_q` is `so_commute_multiCop`.

Archimedean step: T3 `kohnoSo`
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open QOU.KohnoBCD QOU.KohnoBCD.BMWTensor

/-- **Kohno, Thm 1.2.8 for `so(N)`**, every `N`, every number of strands. -/
theorem kohnoSo (N n : ℕ) : KohnoSo N n :=
  KohnoBCD.of_conj (so_isVectorFamily ℂ N) (so_kz_conj N n)
    fun s _ _ hab j => so_commute_multiCop s hab j

end QOU.Mass.KohnoThm128
