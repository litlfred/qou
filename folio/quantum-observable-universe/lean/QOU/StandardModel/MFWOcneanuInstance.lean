import QOU.StandardModel.MFWBraidedTraceDegree
import HeckeTemperleyLieb.HeckeColimitFamilyTrace

/-!
# The Ocneanu trace is a model of the MFW trace axioms

`MFWBraidedTraceDegree` states the Morton–Franks–Williams degree bound against two
abstract structures: a `HeckeTower` (generators `σ i` with the quadratic, far and braid
relations) and a `MarkovTrace` on it (level functionals `G m` with the two closing rules).
`MFWScalarModel` showed the axioms are consistent with a one-dimensional model.

This file shows the axioms are satisfied by the **genuine** Ocneanu trace on the Hecke
tower, which the corpus already constructs at every Markov parameter `z`
(`SeminormalRep.ocneanuMarkovTraceColimit`, over a field with `q` and `q²` not roots of
unity).  Nothing about the trace is re-proved here; the file is an adapter.

| declaration | content |
|---|---|
| `heckeTowerOf` | the generators of any braided `OcneanuTrace.MarkovTrace`, as an MFW `HeckeTower` |
| `lvl_mem` | an MFW level-`m` element lies in the `m`-th algebra of the tower |
| `markovTraceOf` | the trace as an MFW `MarkovTrace`, with `a = z` and `δ = 1` |
| `familyHeckeTower` / `familyMFWTrace` | the instance at the colimit trace of any Markov trace family, Hecke parameter `q - qi` |

`δ = 1` because the Ocneanu trace is a single functional on the colimit, normalised by
`tr 1 = 1`: closing a strand that carries nothing does not rescale it.  `a = z` is the
Markov parameter of the positive crossing.  The middle-insertion rule `close_sigma` is
derived from the end-insertion axiom `markov` and the trace property.

## Base ring (§7c)

Generic `[CommRing R]` throughout.  The instance is stated for any Markov trace family
`U : HeckeCoset.MarkovTraceFamily K q qi z` over a commutative ring with `q * qi = 1`.  Such a
family exists at every `z` over a field with `q`, `q²` not roots of unity
(`SeminormalRep.ocneanuMarkovTraceEveryZ`); feeding it in gives the MFW trace at the genuine
Ocneanu trace.  No field appears here.

-- Ref: [jones1987] https://doi.org/10.2307/1971403
-- Ref: [leitner2026] bean qou-7lyl (N26, option A, stages 2-4)
-/

namespace QOU.StandardModel.MFWBraidedTraceDegree

open QOU.MathlibExt.OcneanuTrace

section Adapter

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
variable (T : QOU.MathlibExt.OcneanuTrace.MarkovTrace R A) (h : R)
  (hquad : ∀ m, T.g m * T.g m = h • T.g m + 1)
  (hfar : ∀ m k : ℕ, k + 1 < m → T.g m * T.g k = T.g k * T.g m)
  (hbraid : ∀ m : ℕ, T.g (m + 1) * T.g m * T.g (m + 1) = T.g m * T.g (m + 1) * T.g m)

/-- The generators of a braided tower trace, as an MFW `HeckeTower` with parameter `h`. -/
def heckeTowerOf : HeckeTower R A where
  z := h
  σ := T.g
  quad := hquad
  far i j hij := (hfar j i (by omega)).symm
  braid i := (hbraid i).symm

/-- An MFW level-`m` element lies in the `m`-th subalgebra of the tower. -/
theorem lvl_mem {m : ℕ} {x : A} (hx : Lvl (heckeTowerOf T h hquad hfar hbraid) m x) :
    x ∈ T.H m := by
  induction hx with
  | one => exact Subalgebra.one_mem _
  | sig i hi => exact T.H_mono (Nat.succ_le_of_lt hi) (T.g_mem i)
  | mul _ _ a b => exact Subalgebra.mul_mem _ a b
  | add _ _ a b => exact Subalgebra.add_mem _ a b
  | smul r _ a => exact Subalgebra.smul_mem _ a r

/-- **The tower trace satisfies the MFW trace axioms**, with `a = z` and `δ = 1`. -/
def markovTraceOf : MarkovTrace (heckeTowerOf T h hquad hfar hbraid) where
  G _ x := T.tr x
  a := T.z
  δ := 1
  map_add _ x y := T.tr.map_add x y
  map_smul _ r x := T.tr.map_smul r x
  map_one := T.tr_one
  close_id _ x _ := (one_mul _).symm
  close_sigma m x y hx hy := by
    have hyx : y * x ∈ T.H m :=
      Subalgebra.mul_mem _ (lvl_mem T h hquad hfar hbraid hy) (lvl_mem T h hquad hfar hbraid hx)
    change T.tr (x * T.g m * y) = T.z * T.tr (x * y)
    rw [T.tr_mul_comm, ← mul_assoc, T.markov m _ hyx, T.tr_mul_comm]

@[simp] theorem markovTraceOf_a : (markovTraceOf T h hquad hfar hbraid).a = T.z := rfl
@[simp] theorem markovTraceOf_δ : (markovTraceOf T h hquad hfar hbraid).δ = 1 := rfl

end Adapter


section Family

open QOU.SchurWeyl QOU.SchurWeyl.HeckeColimit QOU.SchurWeyl.HeckeColimitFamilyTrace

variable {K : Type*} [CommRing K] {q qi z : K}
  (U : HeckeCoset.MarkovTraceFamily K q qi z) (hqi : q * qi = 1)

/-- The quadratic relation of the colimit generators, with the scalar `q - qi`. -/
theorem family_quad (m : ℕ) :
    (ocneanuMarkovTraceAt U hqi).g m * (ocneanuMarkovTraceAt U hqi).g m =
      (q - qi) • (ocneanuMarkovTraceAt U hqi).g m + 1 := by
  have h := gLim_quadratic K q qi m
  rw [hqi, one_smul] at h
  exact h

/-- **The Hecke colimit as an MFW `HeckeTower`**, Hecke parameter `q - qi`. -/
noncomputable def familyHeckeTower : HeckeTower K (HeckeLim K q qi) :=
  heckeTowerOf (ocneanuMarkovTraceAt U hqi) (q - qi) (family_quad U hqi)
    (fun m k hk => gLim_far K q qi m k hk) (fun m => gLim_braid K q qi m)

/-- **The colimit trace of any Markov trace family as an MFW `MarkovTrace`**: `a = z`,
`δ = 1`.  At `U = SeminormalRep.ocneanuMarkovTraceEveryZ q … z` this is the Ocneanu trace. -/
noncomputable def familyMFWTrace : MarkovTrace (familyHeckeTower U hqi) :=
  markovTraceOf (ocneanuMarkovTraceAt U hqi) (q - qi) (family_quad U hqi)
    (fun m k hk => gLim_far K q qi m k hk) (fun m => gLim_braid K q qi m)

@[simp] theorem familyHeckeTower_z : (familyHeckeTower U hqi).z = q - qi := rfl
@[simp] theorem familyMFWTrace_a : (familyMFWTrace U hqi).a = z := rfl
@[simp] theorem familyMFWTrace_δ : (familyMFWTrace U hqi).δ = 1 := rfl
@[simp] theorem familyMFWTrace_G_ofLim (m n : ℕ) (x : Hecke K q qi n) :
    (familyMFWTrace U hqi).G m (ofLimₐ K q qi n x) = U.tr n x :=
  ocneanuMarkovTraceAt_tr_ofLim U hqi n x

end Family

end QOU.StandardModel.MFWBraidedTraceDegree
