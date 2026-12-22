import QOU.Transcendental.BraidKnotOctonion.CechNerveValues
import QOU.Transcendental.BraidKnotOctonion.CechNerveValues.NvalPull
import QOU.Core.Cech.SplitFamily
import QOU.Core.Cech.SplitCore

/-!
# Splitting one set of a cover leaves Čech `H²` unchanged

Step P2 of the C2 comparison (route R3, surface case). Let `U : ι → Opens X` be a
family with preconnected pairwise and triple intersections, and cut one member
`U v` into two open pieces `A, B` with `A ∪ B = U v`. The new family
`splitFam U v A B`, indexed by `Option ι` (`none ↦ A`, `some v ↦ B`,
`some i ↦ U i`), refines `U` along `splitR v`. If the new family also has
preconnected pairwise and triple intersections, pulling back is a bijection
`H²(U, G) → H²(splitFam U v A B, G)` for every discrete commutative group `G`.

In nerve terms this is an edge contraction. The link condition it needs
(`A` and `B` both meet `σ` ⇒ `A ∩ B` meets `σ`) is not a hypothesis: it follows
from preconnectedness of the triple intersections of `U` (`split_link`).

## Results, all sorry-free

* `split_link`: a preconnected set inside `A ∪ B` that meets both meets `A ∩ B`.
* `split_inj_core`, `split_surj_core`: the statement on nerve values, with
  values in any additive commutative group.
* `split_pull_bijective`: the statement on `H²`.

## What this does NOT do

It does not produce the fine covers of the sphere; that is steps P3 and P4
(`CechSphereFine`, `CechSphereGood`), which prove `HemiComputesCech`.

## Moved to Core

`ConnFamily`, `split_link`, `split_inj_core`, `split_surj_core` live in
`QOU/Core/Cech/SplitCore.lean` under the same names. `N3`, `N4`, `splitFam`, `splitR` and their membership lemmas (including `mem_A_or_B`) live in
`QOU/Core/Cech/SplitFamily.lean` under the same names (per-theorem strangler, bean qou-tnz4).


-- Ref: [manuscript] lifting-and-descent, route R3, surface step C2
-/
open CategoryTheory Opposite TopologicalSpace
namespace CentralExtension.Cech
open CechGerbe

variable {X : Type} [TopologicalSpace X]

variable {ι : Type} [DecidableEq ι]

variable {U : ι → Opens X} {v : ι} {A B : Opens X}

/-! ### The statement on `H²` -/

variable {G : Type} [TopologicalSpace G] [CommGroup G] [IsTopologicalGroup G]
  [DiscreteTopology G]

/-- **Splitting one set keeps `H²`.** If `A ∪ B = U v` and both `U` and the
split family have preconnected pairwise and triple intersections, pulling
back along the split is a bijection on `H²` with discrete commutative
coefficients. -/
theorem split_pull_bijective (hA : A ≤ U v) (hB : B ≤ U v) (hcov : U v ≤ A ⊔ B)
    (hU : ConnFamily U) (hU' : ConnFamily (splitFam U v A B)) :
    Function.Bijective (H2.pull (𝒜 := contPresheaf X G) (U := U) (splitR v)
      (fun x => homOfLE (splitFam_le hA hB x))) := by
  have hcomm := contPresheaf_comm (X := X) (G := G)
  constructor
  · intro x y hxy
    induction x using Quot.ind with | mk c₁ => ?_
    induction y using Quot.ind with | mk c₂ => ?_
    change (c₁.pull _ _).class = (c₂.pull _ _).class at hxy
    rw [TwoCocycle.class_eq_iff hcomm] at hxy
    obtain ⟨z', hz'⟩ := (rel_iff_nval hU' _ _).1 hxy
    change c₁.class = c₂.class
    rw [TwoCocycle.class_eq_iff hcomm, rel_iff_nval hU]
    obtain ⟨z, hz⟩ := split_inj_core (M := Additive G) hA hB hcov hU
      (fun i j k => Additive.ofMul (nval c₂.toTwoCochain i j k) -
        Additive.ofMul (nval c₁.toTwoCochain i j k))
      (fun i j k l h => by
        have e1 := congrArg Additive.ofMul (nval_cocycle hU c₁ i j k l h)
        have e2 := congrArg Additive.ofMul (nval_cocycle hU c₂ i j k l h)
        simp only [ofMul_mul] at e1 e2
        beta_reduce
        rw [sub_add_sub_comm, sub_add_sub_comm, e1, e2])
      (fun x y => Additive.ofMul (z' x y))
      (fun x y z hT => by
        have e := hz' x y z hT
        rw [nval_pull hU _ _ _ x y z hT, nval_pull hU _ _ _ x y z hT] at e
        have e' := congrArg Additive.ofMul e
        simp only [ofMul_mul, ofMul_inv] at e'
        beta_reduce
        rw [e']; abel)
    refine ⟨fun i j => Additive.toMul (z i j), fun i j k h => ?_⟩
    apply Additive.ofMul.injective
    have := hz i j k h
    simp only [ofMul_mul, ofMul_inv, ofMul_toMul]
    linear_combination (norm := abel) this
  · intro x'
    induction x' using Quot.ind with | mk c' => ?_
    obtain ⟨V, u, hV, hVu⟩ := split_surj_core (M := Additive G) hA hB hcov hU
      (fun x y z => Additive.ofMul (nval c'.toTwoCochain x y z))
      (fun x y z w h => by
        have e := congrArg Additive.ofMul (nval_cocycle hU' c' x y z w h)
        simpa only [ofMul_mul] using e)
    let c : TwoCocycle U (contPresheaf X G) := ofNval (fun i j k => Additive.toMul (V i j k))
      (fun i j k l h => by
        apply Additive.ofMul.injective
        simp only [ofMul_mul, ofMul_toMul]
        exact hV i j k l h)
    refine ⟨c.class, ?_⟩
    change (c.pull _ _).class = c'.class
    rw [TwoCocycle.class_eq_iff hcomm, rel_iff_nval hU']
    refine ⟨fun x y => Additive.toMul (-u x y), fun x y z hT => ?_⟩
    have hT' : N3 U (splitR v x) (splitR v y) (splitR v z) := by
      obtain ⟨t, h1, h2, h3⟩ := (n3_iff _ _ _ _).1 hT
      exact (n3_iff U _ _ _).2
        ⟨t, splitFam_le hA hB x h1, splitFam_le hA hB y h2, splitFam_le hA hB z h3⟩
    rw [nval_pull hU _ _ _ x y z hT, nval_ofNval _ _ _ _ _ hT']
    apply Additive.ofMul.injective
    have := hVu x y z hT
    simp only [ofMul_mul, ofMul_inv, ofMul_toMul]
    linear_combination (norm := abel) -this

end CentralExtension.Cech
