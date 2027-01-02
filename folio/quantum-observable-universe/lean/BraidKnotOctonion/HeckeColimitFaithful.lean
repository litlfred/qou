/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import HeckeTemperleyLieb.HeckeColimit
import HeckeTemperleyLieb.HeckeRegularRep

/-!
# The Hecke colimit is faithful, and its filtration grows strictly (over any commutative ring)

`HeckeColimit`'s own docstrings say, three times, that `H n` is "the image, not an isomorphic copy
of `Hecke K q qi n` — those coincide exactly when `ofLim n` is injective, which is the open question
of bean `qou-ejde` and is not assumed anywhere here."

That question is settled here over any commutative ring `K` and any parameters `q, qi : K`.
Using the ring-level standard basis `HeckeCoset.stdBasisAny` (`HeckeRegularRep`), the coset basis
maps injectively under `heckeIncl` (`cosetFam m p ↦ cosetFam (m + 1) (p, 0)`), so every one-step
inclusion `heckeIncl` is injective (`heckeIncl_injective_any`). Then:

1. `heckeInclLE_injective` — every transition map of the tower is injective;
2. `ofLim_injective` / `ofLimₐ_injective` — `DirectLimit.mk_injective` applied to (1);
3. `finrank_H` / `H_lt_succ` — over any `[Nontrivial K]`, each level sits in the colimit with full
   rank `(n + 1)!`, so `H n < H (n + 1)` strictly at every level.

-- Ref: [leitner2026] beans qou-ejde, qou-p8yg, qou-0fmb.
-/

namespace QOU.SchurWeyl.HeckeColimit

open QOU.SchurWeyl QOU.SchurWeyl.HeckeInclusion QOU.SchurWeyl.HeckeDirectedSystem

variable {K : Type*} [CommRing K] {q qi : K}

/-- **The one-step tower inclusion is injective over any commutative ring.**
In the coset basis `cosetFam`, `heckeIncl` sends `cosetFam m p` to `cosetFam (m + 1) (p, 0)`,
an injective embedding of basis indices. -/
theorem heckeIncl_injective_any (q qi : K) (m : ℕ) :
    Function.Injective (heckeIncl K q qi m) := by
  let b : Module.Basis (HeckeCoset.cosetIndex m) K (Hecke K q qi m) :=
    (HeckeCoset.stdBasisAny q qi m).reindex (HeckeCoset.permOfEquiv m).symm
  let b' : Module.Basis (HeckeCoset.cosetIndex (m + 1)) K (Hecke K q qi (m + 1)) :=
    (HeckeCoset.stdBasisAny q qi (m + 1)).reindex (HeckeCoset.permOfEquiv (m + 1)).symm
  have hb : ∀ p, b p = HeckeCoset.cosetFam (K := K) (q := q) (qi := qi) m p := fun p => by
    simp [b, HeckeCoset.stdBasisAny_apply, HeckeCoset.stdElt]
  have hb' : ∀ p, b' p = HeckeCoset.cosetFam (K := K) (q := q) (qi := qi) (m + 1) p := fun p => by
    simp [b', HeckeCoset.stdBasisAny_apply, HeckeCoset.stdElt]
  let idx : HeckeCoset.cosetIndex m → HeckeCoset.cosetIndex (m + 1) :=
    fun p => (p, (0 : Fin (m + 2)))
  have hmap : ∀ p : HeckeCoset.cosetIndex m, heckeIncl K q qi m (b p) = b' (idx p) := fun p => by
    rw [hb p, hb' (idx p), HeckeCoset.cosetFam_succ]
    change heckeIncl K q qi m (HeckeCoset.cosetFam m p)
      = heckeIncl K q qi m (HeckeCoset.cosetFam m p) * HeckeCoset.descProd m 0
    rw [HeckeCoset.descProd_zero, mul_one]
  have hli : LinearIndependent K ((heckeIncl K q qi m).toLinearMap ∘ b) := by
    have hfun : ((heckeIncl K q qi m).toLinearMap ∘ b) = (fun q => b' q) ∘ idx := by
      funext p; exact hmap p
    rw [hfun]
    exact b'.linearIndependent.comp idx (fun _ _ h => (Prod.mk.inj h).1)
  have hker : LinearMap.ker (heckeIncl K q qi m).toLinearMap = ⊥ := by
    rw [LinearMap.ker_eq_bot']
    intro x hx
    have hrepr : Finsupp.linearCombination K ((heckeIncl K q qi m).toLinearMap ∘ b)
        (b.repr x) = 0 := by
      rw [← LinearMap.map_finsupp_linearCombination, Module.Basis.linearCombination_repr]
      exact hx
    have hr0 : b.repr x = 0 := (linearIndependent_iff.mp hli) (b.repr x) hrepr
    exact b.repr.injective (by rwa [map_zero])
  exact LinearMap.ker_eq_bot.mp hker

/-- **Every transition map of the tower is injective**, not just the one-step inclusion. Induction
on the upper index; the successor step is a composition of two injections. -/
theorem heckeInclLE_injective (q qi : K) (i j : ℕ) (hij : i ≤ j) :
    Function.Injective (heckeInclLE K q qi i j hij) := by
  induction j, hij using Nat.le_induction with
  | base =>
      rw [heckeInclLE_self]
      exact fun _ _ h => h
  | succ n hn ih =>
      rw [heckeInclLE_succ K q qi i n hn]
      exact (heckeIncl_injective_any q qi n).comp ih

/-- **Faithfulness.** The canonical map from level `n` into the colimit is injective, so `H n` is an
isomorphic copy of `Hecke K q qi n` rather than merely its image. -/
theorem ofLim_injective (q qi : K) (n : ℕ) :
    Function.Injective (ofLim K q qi n) :=
  DirectLimit.mk_injective (heckeF K q qi)
    (fun i j hij => heckeInclLE_injective q qi i j hij) n

/-- The algebra map into the colimit is injective. -/
theorem ofLimₐ_injective (q qi : K) (n : ℕ) :
    Function.Injective (ofLimₐ K q qi n) :=
  ofLim_injective q qi n

/-- The filtration step, as a submodule, is the range of the linear map into the colimit. -/
theorem toSubmodule_H (q qi : K) (n : ℕ) :
    (H K q qi n).toSubmodule = LinearMap.range (ofLimₗ K q qi n) := rfl

/-- **Each level sits in the colimit with its full dimension** `(n+1)!`, over any nontrivial
commutative ring. -/
theorem finrank_H [Nontrivial K] (q qi : K) (n : ℕ) :
    Module.finrank K (H K q qi n).toSubmodule = (n + 1).factorial := by
  rw [toSubmodule_H]
  have he := (LinearEquiv.ofInjective (ofLimₗ K q qi n) (ofLim_injective q qi n)).symm
  rw [he.finrank_eq, HeckeCoset.finrank_hecke_eq_factorial_any q qi n]

/-- **Strict growth of the colimit filtration.** `H n < H (n+1)` for every `n`, over any
nontrivial commutative ring. -/
theorem H_lt_succ [Nontrivial K] (q qi : K) (n : ℕ) :
    H K q qi n < H K q qi (n + 1) := by
  refine lt_of_le_of_ne (H_mono K q qi (Nat.le_succ n)) fun heq => ?_
  have hf : Module.finrank K (H K q qi n).toSubmodule
      = Module.finrank K (H K q qi (n + 1)).toSubmodule := by rw [heq]
  rw [finrank_H q qi n, finrank_H q qi (n + 1)] at hf
  have hlt : (n + 1).factorial < (n + 1 + 1).factorial := by
    have hs := Nat.factorial_succ (n + 1)
    have hp := Nat.factorial_pos (n + 1)
    nlinarith [hs, hp]
  omega

end QOU.SchurWeyl.HeckeColimit
