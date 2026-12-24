import QOU.Transcendental.MassTheory.KohnoThm128.KohnoBCD
import QOU.Transcendental.BraidKnotOctonion.KohnoSpKzConj

/-!
# Kohno, Theorem 1.2.8 for `sp(N)`: the proof

`kohnoSp`: the theorem for `sp(N)`, `N` even, and every number `n + 2` of strands. The statement is
`KohnoSp`; nothing is assumed or cited.

**Proof.** The monodromy representation satisfies the relations of the BMW algebra, and so does the
representation by `Ř`; both have the same kernel for `κ` near `0`, and an analytic intertwiner
conjugates them (`sp_kz_conj`). The Casimir of a basis and its trace dual is `½ (P - ε K)`
(`casimir_eq`), and the transport equation has only one solution (`IsKZTransport.flip_mul_eq`). The
commutation with `U_q` is `sp_commute_multiCop`.

Archimedean step: T3 `kohnoSp`
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

open QOU.KohnoBCD QOU.KohnoBCD.BMWTensor

/-- **Kohno, Thm 1.2.8 for `sp(N)`**, every even `N`, every number of strands. -/
theorem kohnoSp {N : ℕ} (hN : Even N) (n : ℕ) : KohnoSp N n :=
  KohnoBCD.of_conj (sp_isVectorFamily ℂ hN) (sp_kz_conj hN n)
    fun s _ _ hab j => sp_commute_multiCop s hN hab j

end QOU.Mass.KohnoThm128
