import Mathlib.Algebra.Lie.UniversalEnveloping

/-!
# Algebra maps out of a universal enveloping algebra

Facts about `U(L)` for a Lie algebra `L` over a commutative ring `k`, split out of the Casimir data
of the Drinfeld–Kohno files (bean `qou-dkt3`): the counit (`counit`), a subalgebra containing `L` is
everything (`mem_of_ι`), so two algebra maps that agree on `L` agree (`envelope_ext`), and an element
commuting with the image of `L` commutes with the image of `U(L)` (`commute_of_ι`).

Base ring (§7c): a commutative ring.
-/

namespace QOU.BraidsAndKnots.HAdicDrinfeld

attribute [local instance 100] LieRing.ofAssociativeRing

section Lie

variable (k L : Type*) [CommRing k] [LieRing L] [LieAlgebra k L]

local notation "U" => UniversalEnvelopingAlgebra k L

/-- The counit of `U(L)`. -/
def counit : U →ₐ[k] k := UniversalEnvelopingAlgebra.lift k 0

variable {k L}

@[simp] theorem counit_ι (x : L) : counit k L (UniversalEnvelopingAlgebra.ι k x) = 0 :=
  UniversalEnvelopingAlgebra.lift_ι_apply k _ x

/-- A subalgebra of `U(L)` that contains `L` is everything. -/
theorem mem_of_ι (S : Subalgebra k U) (h : ∀ x : L, UniversalEnvelopingAlgebra.ι k x ∈ S) (a : U) :
    a ∈ S := by
  let f : L →ₗ⁅k⁆ S :=
    { toFun := fun x => ⟨UniversalEnvelopingAlgebra.ι k x, h x⟩
      map_add' := fun x y => Subtype.ext (map_add (UniversalEnvelopingAlgebra.ι k) x y)
      map_smul' := fun r x => Subtype.ext (map_smul (UniversalEnvelopingAlgebra.ι k) r x)
      map_lie' := fun {x y} => Subtype.ext (LieHom.map_lie (UniversalEnvelopingAlgebra.ι k) x y) }
  have e : S.val.comp (UniversalEnvelopingAlgebra.lift k f) = AlgHom.id k U :=
    UniversalEnvelopingAlgebra.hom_ext k (LieHom.ext fun x =>
      congrArg Subtype.val (UniversalEnvelopingAlgebra.lift_ι_apply k f x))
  have := (UniversalEnvelopingAlgebra.lift k f a).2
  rwa [show ((UniversalEnvelopingAlgebra.lift k f a : S) : U) = a from DFunLike.congr_fun e a]
    at this

/-- Two algebra maps out of `U(L)` that agree on `L` are equal. -/
theorem envelope_ext {B : Type*} [Semiring B] [Algebra k B] {f g : U →ₐ[k] B}
    (h : ∀ x : L, f (UniversalEnvelopingAlgebra.ι k x) = g (UniversalEnvelopingAlgebra.ι k x))
    (a : U) : f a = g a :=
  mem_of_ι (AlgHom.equalizer f g) h a

/-- An element that commutes with the image of `L` commutes with the image of `U(L)`. -/
theorem commute_of_ι {B : Type*} [Ring B] [Algebra k B] (f : U →ₐ[k] B) {t : B}
    (h : ∀ x : L, Commute t (f (UniversalEnvelopingAlgebra.ι k x))) (a : U) : Commute t (f a) := by
  have := mem_of_ι ((Subalgebra.centralizer k ({t} : Set B)).comap f) (fun x => by
    simpa [-UniversalEnvelopingAlgebra.ι_apply, Subalgebra.mem_centralizer_iff] using (h x).eq) a
  simp only [Subalgebra.mem_comap, Subalgebra.mem_centralizer_iff, Set.mem_singleton_iff,
    forall_eq] at this
  exact this

end Lie

end QOU.BraidsAndKnots.HAdicDrinfeld
