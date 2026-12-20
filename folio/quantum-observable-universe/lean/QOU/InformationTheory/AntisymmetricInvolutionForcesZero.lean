import Mathlib.Tactic
import Mathlib.Algebra.Module.LinearMap.End

/-!
# QOU.Information.AntisymmetricInvolutionForcesZero — a unitary involution has no antisymmetric pairing

Bean `qou-54tg`. `q-game-of-life.lean`'s `qGameOfLife_reversible` takes
`hT : Function.Involutive T`, justified in its docstring as *"Each q-Toffoli gate
is its own inverse (an involution in `H₃(q)`)"*, while the same content object's
proof states the opposite — *"The generators are **not** involutions at generic
`q`: `σᵢ⁻¹ = σᵢ` holds precisely when `q = q⁻¹`, i.e. in the classical limit
`q → 1`"*. This file settles which is right **at the gate**, not merely at the
generator, and the answer agrees with the proof.

## The argument, and why it needs nothing about the gate's word

`prop:toffoli-transfer-matrix` supplies two facts about the q-Toffoli, both
stated in the block:

* **Unitarity** — `Toff_q† Toff_q = I` (`q-game-of-life.md`, property 4). The
  amplitudes are real functions of `q` for `q > 0`, so this is orthogonality
  with respect to a symmetric bilinear pairing `B`.
* **Antisymmetry** — `P₆₇(q) = −P₇₆(q)` (`prop:toffoli-transfer-matrix`, item 4).

`involutive_orthogonal_transpose_eq` below: an orthogonal involution equals its
own adjoint `Mdag`. Self-adjointness wrt a symmetric pairing gives
`B u (M v) = B v (M u)`; antisymmetry gives `B u (M v) = −B v (M u)`. Both at
once force `B u (M v) = 0`.

So **`Toff_q² = id` requires `P₇₆(q) = 0`**, i.e. `Φ(q) = 0`.

`Φ` carries the factor `(q − 1)` (`prop:toffoli-transfer-matrix`, items 1 and 5
— *"all target-flip amplitudes vanish as `q → 1`"*), which gives the classical
limit. **It is not the only zero, and saying otherwise would be an over-claim**:
`Φ` also vanishes at `q = u² ≈ 0.4655`, `u` the real root of `u³ + u − 1`, from
its second factor. Both zeros lie **at or below `q = 1`**, and the block's own
stability condition is `q > 1` (*"the physical regime"*, `q-game-of-life.md`).

**So on the regime the block itself declares, `Φ ≠ 0` and the gate is never an
involution** — which is what its proof says about the generators, now
established for the gate.

**Scope.** This says the q-Toffoli is not an *involution*. It emphatically does
**not** say the q-GoL tick is irreversible — a unitary gate is invertible, which
is the property the automaton actually needs. The defect is that `_reversible`
asks for the wrong one.
-/

namespace QOU.Information.AntisymmetricInvolutionForcesZero

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- **An orthogonal involution equals its adjoint.** Both `Mdag` and `M` are left
inverses of `M`, so they agree. -/
theorem involutive_orthogonal_transpose_eq (M Mdag : Module.End R V)
    (hinv : M * M = 1) (horth : Mdag * M = 1) : Mdag = M := by
  calc Mdag = Mdag * 1 := (mul_one _).symm
    _ = Mdag * (M * M) := by rw [hinv]
    _ = (Mdag * M) * M := (mul_assoc _ _ _).symm
    _ = 1 * M := by rw [horth]
    _ = M := one_mul _

/-- **A unitary involution has no antisymmetric amplitude.** If `M` is an
involution whose adjoint `Mdag` wrt a symmetric pairing `B` satisfies
`Mdag * M = 1`, and `B u (M v) = −B v (M u)`, then `B u (M v) = 0`. -/
theorem entry_eq_zero_of_antisymm_of_involutive_orthogonal
    [NoZeroDivisors R] (h2 : (2 : R) ≠ 0)
    (M Mdag : Module.End R V) (B : V → V → R)
    (hB : ∀ x y, B x y = B y x) (hadj : ∀ x y, B (Mdag x) y = B x (M y))
    (hinv : M * M = 1) (horth : Mdag * M = 1)
    {u v : V} (hanti : B u (M v) = -(B v (M u))) : B u (M v) = 0 := by
  have hMd : Mdag = M := involutive_orthogonal_transpose_eq M Mdag hinv horth
  have hsymm : B v (M u) = B u (M v) := by
    rw [← hadj, hMd, hB]
  rw [hsymm] at hanti
  have h2m : (2 : R) * B u (M v) = 0 := by linear_combination hanti
  exact (mul_eq_zero.mp h2m).resolve_left h2

/-- **Contrapositive, the form the q-GoL claim needs.** A unitary operator with a
*nonzero* antisymmetric amplitude is not an involution. -/
theorem not_involutive_of_antisymm_entry_ne_zero
    [NoZeroDivisors R] (h2 : (2 : R) ≠ 0)
    (M Mdag : Module.End R V) (B : V → V → R)
    (hB : ∀ x y, B x y = B y x) (hadj : ∀ x y, B (Mdag x) y = B x (M y))
    (horth : Mdag * M = 1) {u v : V}
    (hanti : B u (M v) = -(B v (M u))) (hne : B u (M v) ≠ 0) : M * M ≠ 1 := fun hinv =>
  hne (entry_eq_zero_of_antisymm_of_involutive_orthogonal h2 M Mdag B hB hadj hinv horth hanti)

end QOU.Information.AntisymmetricInvolutionForcesZero
