import MathlibExt.Electrical.Kirchhoff

/-!
# The converse of the voltage law

`kvl_closed_walk` says that the voltage drops of a potential sum to zero around every closed walk.
This file proves the converse on a connected network: an antisymmetric voltage whose sum around
every closed walk along edges is zero is the coboundary of a potential on every edge
(`exists_potential_of_kvl`). Together with `kcl` this identifies Kirchhoff's two laws with the
statements `I ∈ ker d*` (modulo sources) and `v ∈ im d`, i.e. exactness of the cochain complex
`K^V →d K^E` at degree one, in the sense of Weyl (1923).

## References

* H. Weyl, *Repartición de corriente en una red conductora*, Rev. Mat. Hisp.-Amer. 5 (1923)
  153–164.
* N. Biggs, *Algebraic Graph Theory*, 2nd ed., Cambridge Univ. Press, 1993, Ch. 4–5 (cycle and
  cut spaces).
-/

set_option linter.unusedSectionVars false

namespace MathlibExt.Electrical

variable {V : Type*} [Fintype V] [DecidableEq V]
variable {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]

namespace Network

variable (N : Network V K) (v : V → V → K)

/-- `WalkSum x y s`: there is a walk from `x` to `y` along edges of positive conductance whose
voltage drops `v` sum to `s`. -/
inductive WalkSum : V → V → K → Prop
  | nil (x : V) : WalkSum x x 0
  | cons {x y z : V} {s : K} : N.Adj x y → WalkSum y z s → WalkSum x z (v x y + s)

variable {N v}

theorem WalkSum.append {x y z : V} {s t : K} (h₁ : N.WalkSum v x y s) (h₂ : N.WalkSum v y z t) :
    N.WalkSum v x z (s + t) := by
  induction h₁ with
  | nil => simpa using h₂
  | cons hxy _ ih => rw [add_assoc]; exact WalkSum.cons hxy (ih h₂)

theorem adj_symm {x y : V} (h : N.Adj x y) : N.Adj y x := by
  unfold Adj at *; rwa [N.symm]

theorem WalkSum.reverse (ha : Antisymm v) {x y : V} {s : K} (h : N.WalkSum v x y s) :
    N.WalkSum v y x (-s) := by
  induction h with
  | nil x => simpa using WalkSum.nil (N := N) (v := v) x
  | @cons x y z s hxy _ ih =>
    have e : N.WalkSum v y x (v y x + 0) := WalkSum.cons (adj_symm hxy) (WalkSum.nil x)
    have := ih.append e
    rw [ha x y] at this
    convert this using 1; ring

/-- **The converse of the voltage law.** On a connected network, an antisymmetric voltage with
zero sum around every closed walk is `φ x − φ y` on every edge. -/
theorem exists_potential_of_kvl (hN : N.Connected) [Nonempty V] (ha : Antisymm v)
    (hcl : ∀ x s, N.WalkSum v x x s → s = 0) :
    ∃ φ : V → K, ∀ x y, N.Adj x y → v x y = φ x - φ y := by
  obtain ⟨r⟩ := ‹Nonempty V›
  have hreach : ∀ x, ∃ s, N.WalkSum v x r s := by
    intro x
    induction hN x r using Relation.ReflTransGen.head_induction_on with
    | refl => exact ⟨0, WalkSum.nil r⟩
    | head hab _ ih =>
      obtain ⟨s, hs⟩ := ih
      exact ⟨_, WalkSum.cons hab hs⟩
  choose φ hφ using hreach
  refine ⟨φ, fun x y hxy => ?_⟩
  have hloop := ((WalkSum.cons hxy (hφ y)).append ((hφ x).reverse ha))
  have := hcl x _ hloop
  linear_combination this

end Network

end MathlibExt.Electrical
