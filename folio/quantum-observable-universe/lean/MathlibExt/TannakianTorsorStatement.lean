import MathlibExt.AffineGroupPoints
import MathlibExt.SolutionTorsor

/-!
# Tannakian layer: torsors of solutions, statement level (layer L6)

Layer L6 of the group-scheme plan (`docs/audits/2026-12-05-group-scheme-infrastructure-inventory-and-plan.md`).
It is deliberately **statement-level**: it records what "a set-valued functor of solutions is a
torsor under the points of an affine group scheme" means, without asserting it for any particular
functor.

* `PtsTorsorHyp H X`: for every `R`-algebra `S`, the set `X S` is a torsor under `Pts R H S`
  (`SolutionTorsor.IsSolutionTorsor`). A **hypothesis class, not an instance**. Examples of the
  intended reading (none proved here): `X S` = tensor isomorphisms between two fibre functors
  with `H` the Hopf algebra of `Aut^⊗` of one of them; `X S` = associators with `H` the `GRT₁`
  Hopf algebra; `X S` = solutions of a Fuchsian system.
* `PtsTorsorHyp.orbitEquiv`: a section `x₀ : ∀ S, X S` trivialises the torsor,
  `Pts R H S ≃ X S`, with no naturality claimed.

Sorry-free, generic, no empirical input.
-/

namespace MathlibExt.TannakianTorsorStatement

open MathlibExt.AffineGroupPoints MathlibExt.SolutionTorsor

universe u

variable (R : Type u) [CommRing R] (H : Type u) [CommRing H] [HopfAlgebra R H]

/-- The solution functor `X` is a torsor under the points of `Spec H`, algebra by algebra. -/
class PtsTorsorHyp (X : (S : Type u) → [CommRing S] → [Algebra R S] → Type u)
    [∀ (S : Type u) [CommRing S] [Algebra R S], MulAction (Pts R H S) (X S)] : Prop where
  torsor : ∀ (S : Type u) [CommRing S] [Algebra R S], IsSolutionTorsor (Pts R H S) (X S)

variable {R H}
variable {X : (S : Type u) → [CommRing S] → [Algebra R S] → Type u}
  [∀ (S : Type u) [CommRing S] [Algebra R S], MulAction (Pts R H S) (X S)]

/-- A point of the solution set trivialises the torsor over that algebra. -/
noncomputable def PtsTorsorHyp.orbitEquiv [PtsTorsorHyp R H X] (S : Type u) [CommRing S]
    [Algebra R S] (x₀ : X S) : Pts R H S ≃ X S :=
  haveI := PtsTorsorHyp.torsor (R := R) (H := H) (X := X) S
  IsSolutionTorsor.orbitEquiv x₀

/-- Two points of a torsor differ by a unique group element. -/
theorem PtsTorsorHyp.existsUnique [PtsTorsorHyp R H X] (S : Type u) [CommRing S] [Algebra R S]
    (x y : X S) : ∃! g : Pts R H S, g • x = y :=
  haveI := PtsTorsorHyp.torsor (R := R) (H := H) (X := X) S
  IsSolutionTorsor.existsUnique_smul_eq x y

/-- **A proper instance: the trivial torsor.** The functor of points of `Spec H` is a torsor under
itself, algebra by algebra (left multiplication). -/
instance ptsTorsorHyp_self :
    PtsTorsorHyp R H (fun (S : Type u) [CommRing S] [Algebra R S] => Pts R H S) where
  torsor S := inferInstance

end MathlibExt.TannakianTorsorStatement
