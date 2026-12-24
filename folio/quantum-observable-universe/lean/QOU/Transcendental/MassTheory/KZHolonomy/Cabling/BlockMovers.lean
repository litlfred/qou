import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.Mover
import QOU.Core.KZHolonomyBraidRep
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.GenPathInjective
import MathlibExt.KZHolonomy.BlockStrands
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathOne
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.GenPathZero
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.HasDerivAtGenPath
import QOU.Transcendental.MathlibExt.KZHolonomy.BraidGeometry.ContinuousGenPathPrime

/-!
# Two motions of blocks of strands

`(m+1)(k+1)` strands in `m+1` blocks of `k+1`, numbered block by block (`finProdFinEquiv`); block
`bk x`, position `ps x`.

* `outerMover j`: the blocks `j` and `j+1` exchange places by a half-turn, each block moving rigidly.
* `innerMover a i`: the strands `i` and `i+1` of block `a` exchange places by a half-turn, the
  other blocks standing still.

Definitions only.
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open Set Filter Topology General

variable {m k : ℕ}

/-- The offset of a strand in its cluster: its position. -/
def off (x : Fin ((m + 1) * (k + 1))) : ℝ := (ps x : ℕ)

/-- Two blocks exchange places. -/
noncomputable def outerMover (j : Fin m) : Mover (bk (m := m) (k := k)) off where
  perm := outerPerm (adjSwap j)
  z := genPath j
  z' := genPath' j
  w := fun _ x => (off x : ℂ)
  w' := fun _ _ => 0
  hz := hasDerivAt_genPath j
  hw := fun t => hasDerivAt_const t _
  cz' := continuous_genPath' j
  cw' := continuous_const
  z_zero := fun x => by rw [genPath_zero]; rfl
  w_zero := fun x => rfl
  z_one := fun x => by rw [genPath_one, bk_outerPerm]; rfl
  w_one := fun x => by simp only [off, ps_outerPerm]
  z_sep := fun t ht x y h => (genPath_injective j ht).ne h
  w_sep := fun t _ x y hb h => by
    simp only [off, Complex.ofReal_natCast, ne_eq, Nat.cast_inj]
    exact fun e => h (ext_bk_ps hb (Fin.ext e))

/-- Two neighbouring strands of block `a` exchange places. -/
noncomputable def innerMover (a : Fin (m + 1)) (i : Fin k) : Mover (bk (m := m) (k := k)) off where
  perm := innerPermAt a (adjSwap i)
  z := fun _ p => ((p : ℕ) : ℂ)
  z' := fun _ _ => 0
  w := fun t x => if bk x = a then genPath i t (ps x) else (off x : ℂ)
  w' := fun t x => if bk x = a then genPath' i t (ps x) else 0
  hz := fun t => hasDerivAt_const t _
  hw := fun t => hasDerivAt_pi.2 fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true]; exact hasDerivAt_pi.1 (hasDerivAt_genPath i t) (ps x)
    · simp only [h, if_false]; exact hasDerivAt_const t _
  cz' := continuous_const
  cw' := continuous_pi fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true]; exact continuous_pi_iff.1 (continuous_genPath' i) (ps x)
    · simp only [h, if_false]; exact continuous_const
  z_zero := fun x => rfl
  w_zero := fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true, genPath_zero, off, Complex.ofReal_natCast]; rfl
    · simp only [h, if_false]
  z_one := fun x => by rw [bk_innerPermAt]
  w_one := fun x => by
    by_cases h : bk x = a
    · simp only [h, if_true, genPath_one, off, ps_innerPermAt, Complex.ofReal_natCast]; rfl
    · simp only [h, if_false, off, ps_innerPermAt]
  z_sep := fun t _ x y h e => h (Fin.ext (by exact_mod_cast e))
  w_sep := fun t ht x y hb h => by
    have hp : ps x ≠ ps y := fun e => h (ext_bk_ps hb e)
    by_cases ha : bk y = a
    · simp only [hb, ha, if_true]; exact (genPath_injective i ht).ne hp
    · simp only [hb, ha, if_false, off, Complex.ofReal_natCast, ne_eq, Nat.cast_inj]
      exact fun e => hp (Fin.ext e)

end KZHolonomy.Cabling
