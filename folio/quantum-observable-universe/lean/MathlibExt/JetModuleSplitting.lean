/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.RingTheory.Kaehler.Basic

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# The base object is a direct summand of the jet module (`lem:descent`, Step 1)

Step 1 of the proof of `lem:descent` needs `A` to be a direct summand of `J¹(A)`,
with section `ℓ` (ascent) and retraction `r` (descent), `r ∘ ℓ = id`.

1. **With the corpus's `J¹(A) := A ⊗ Ω¹(A)` it fails in one case, and has no
   canonical section in general.** For `A = R`, `Ω¹(R) = ker (m : R ⊗ R → R) = 0`,
   so `J¹(R) = 0` and no injective linear map `R → J¹(R)` exists when `R` is
   nontrivial (`not_injective_into_naiveJet_self`). This case lies outside
   `lem:descent`, whose `A` satisfies Observability. For larger `A`, such as
   `𝒪(SU(2))`, `A` can still embed in `A ⊗ Ω¹(A)` as a non-canonical summand, so
   this file does not show that the old object fails for the `A` of `lem:descent`.
   What it shows is that the old object has no section natural in `A`.
2. **With the standard first jet module `J¹(S) := (S ⊗ S) ⧸ I²`**, `I = ker m`, it
   holds for every commutative `R`-algebra `S`: `ℓ(a) = [a ⊗ 1]` and `r` induced by
   `m` satisfy `r ∘ ℓ = id` (`jetRetract_comp_jetSection`), and the complement
   `ker r` is the image of `I`, i.e. `I/I² = Ω[S⁄R]`.

No `sorry`, no axiom beyond Lean's three.

## References
- [leitner2026] §3 Lifting and Descent
- Grothendieck, EGA IV 16.7 (first-order jets as `(S ⊗ S)/I²`)
-/

namespace JetModuleSplitting

open TensorProduct

section Naive

variable (R : Type*) [CommRing R]

/-- `Ω¹(R) = 0`: multiplication `R ⊗ R → R` is injective. -/
theorem kerMul_self_eq_bot : LinearMap.ker (LinearMap.mul' R R) = ⊥ := by
  have : LinearMap.mul' R R = (TensorProduct.lid R R).toLinearMap := by
    ext; simp
  rw [this, LinearEquiv.ker]

/-- **Step 1 fails for `J¹(A) := A ⊗ Ω¹(A)`**: at `A = R` (nontrivial), no linear map
`R → R ⊗ Ω¹(R)` is injective, because `Ω¹(R) = 0`. -/
theorem not_injective_into_naiveJet_self [Nontrivial R]
    (f : R →ₗ[R] R ⊗[R] LinearMap.ker (LinearMap.mul' R R)) : ¬ Function.Injective f := by
  intro hf
  have hsub : Subsingleton (LinearMap.ker (LinearMap.mul' R R)) := by
    rw [kerMul_self_eq_bot]; infer_instance
  have : Subsingleton (R ⊗[R] LinearMap.ker (LinearMap.mul' R R)) := inferInstance
  exact zero_ne_one (hf (Subsingleton.elim (f 0) (f 1)))

end Naive

section Standard

variable (R S : Type*) [CommRing R] [CommRing S] [Algebra R S]

/-- The standard first jet module `J¹(S) = (S ⊗ S) ⧸ I²`, `I = ker m`. -/
abbrev jetModule : Type _ := (S ⊗[R] S) ⧸ (KaehlerDifferential.ideal R S ^ 2)

/-- Retraction `r : J¹(S) → S`, induced by multiplication (it kills `I² ⊆ I`). -/
noncomputable def jetRetract : jetModule R S →ₐ[R] S :=
  Ideal.Quotient.liftₐ _ (Algebra.TensorProduct.lmul' R) fun x hx => by
    have : x ∈ KaehlerDifferential.ideal R S := Ideal.pow_le_self two_ne_zero hx
    exact (RingHom.mem_ker).mp this

/-- Section `ℓ : S → J¹(S)`, `a ↦ [a ⊗ 1]`. -/
noncomputable def jetSection : S →ₐ[R] jetModule R S :=
  (Ideal.Quotient.mkₐ R _).comp Algebra.TensorProduct.includeLeft

/-- **`S` is a direct summand of `J¹(S)`**: `r ∘ ℓ = id`. -/
theorem jetRetract_comp_jetSection :
    (jetRetract R S).comp (jetSection R S) = AlgHom.id R S := by
  ext a
  simp [jetRetract, jetSection]

/-- The complement `ker r` contains the image of `I = ker m`, whose quotient by `I²`
is `Ω[S⁄R]`; every jet splits as `ℓ(r j) + (j − ℓ(r j))` with the second term in
`ker r`. -/
theorem jet_split (j : jetModule R S) :
    jetRetract R S (j - jetSection R S (jetRetract R S j)) = 0 := by
  have := congrArg (fun f : S →ₐ[R] S => f (jetRetract R S j)) (jetRetract_comp_jetSection R S)
  simp only [AlgHom.comp_apply, AlgHom.id_apply] at this
  rw [map_sub, this, sub_self]

/-- **The complement is `I/I²`**: `ker r` is the image of `I = ker m` in `J¹(S)`. -/
theorem ker_jetRetract :
    RingHom.ker (jetRetract R S) =
      (KaehlerDifferential.ideal R S).map
        (Ideal.Quotient.mk (KaehlerDifferential.ideal R S ^ 2)) := by
  ext x
  obtain ⟨y, rfl⟩ := Ideal.Quotient.mk_surjective x
  rw [RingHom.mem_ker]
  constructor
  · intro h
    exact Ideal.mem_map_of_mem _ ((RingHom.mem_ker).mpr (by simpa [jetRetract] using h))
  · intro h
    rw [Ideal.mem_map_iff_of_surjective _ Ideal.Quotient.mk_surjective] at h
    obtain ⟨z, hz, hzy⟩ := h
    rw [Ideal.Quotient.eq] at hzy
    have hd : z - y ∈ KaehlerDifferential.ideal R S := Ideal.pow_le_self two_ne_zero hzy
    have hz' : z ∈ KaehlerDifferential.ideal R S := hz
    have hy : y ∈ KaehlerDifferential.ideal R S := by
      have := Ideal.sub_mem _ hz' hd
      simpa using this
    simpa [jetRetract] using (RingHom.mem_ker).mp hy

/-- The image of `I` in `J¹(S)` is `I/I²` as a submodule: `Ideal.map` along the
surjective quotient map agrees with `Submodule.map`, which is Mathlib's
`cotangentIdeal`. -/
theorem ker_jetRetract_eq_cotangentIdeal :
    RingHom.ker (jetRetract R S) = (KaehlerDifferential.ideal R S).cotangentIdeal := by
  rw [ker_jetRetract, Ideal.cotangentIdeal]
  ext x
  rw [Ideal.mem_map_iff_of_surjective _ Ideal.Quotient.mk_surjective, Submodule.mem_map]
  rfl

/-- **`ker r ≅ Ω[S⁄R]`.** Mathlib defines `Ω[S⁄R]` as the cotangent module `I/I²`
of `I = ker m`, and `Ideal.cotangentEquivIdeal` identifies it with the image of `I`
in `(S ⊗ S)/I²`, which is `ker r` by `ker_jetRetract_eq_cotangentIdeal`. -/
noncomputable def kaehlerEquivKerJetRetract :
    Ω[S⁄R] ≃ₗ[S ⊗[R] S] (KaehlerDifferential.ideal R S).cotangentIdeal :=
  (KaehlerDifferential.ideal R S).cotangentEquivIdeal

end Standard

/-- **`prop:jet-prolongation-categorical-jet`, every item.** `ℓ(a) = [a ⊗ 1]` and `r[x] = m(x)` are
`R`-algebra maps with `r ∘ ℓ = id`; the kernel of `r` is the image `I/I²` of `I = ker m`, which is the
module of differentials `Ω[S⁄R]`; and `J¹(S)` is the direct sum of `ℓ(S)` and `ker r`, so that every
jet is `ℓ(a) + ω` for exactly one `a ∈ S` and `ω ∈ ker r`. -/
theorem jet_every_item (R S : Type*) [CommRing R] [CommRing S] [Algebra R S] :
    ((∀ a : S, jetSection R S a = Ideal.Quotient.mk _ (a ⊗ₜ[R] 1)) ∧
      ∀ x : S ⊗[R] S, jetRetract R S (Ideal.Quotient.mk _ x) = Algebra.TensorProduct.lmul' R x) ∧
    (jetRetract R S).comp (jetSection R S) = AlgHom.id R S ∧
    RingHom.ker (jetRetract R S) = (KaehlerDifferential.ideal R S).cotangentIdeal ∧
    Nonempty (Ω[S⁄R] ≃ₗ[S ⊗[R] S] (KaehlerDifferential.ideal R S).cotangentIdeal) ∧
    IsCompl (LinearMap.range (jetSection R S).toLinearMap) (LinearMap.ker (jetRetract R S).toLinearMap) ∧
    (∀ j : jetModule R S, ∃! p : S × jetModule R S,
      jetRetract R S p.2 = 0 ∧ j = jetSection R S p.1 + p.2) ∧
    ∃ e : jetModule R S ≃ₗ[R] S × LinearMap.ker (jetRetract R S).toLinearMap,
      ∀ a, e (jetSection R S a) = (a, 0) := by
  have hr : ∀ a, jetRetract R S (jetSection R S a) = a := fun a =>
    congrArg (fun f : S →ₐ[R] S => f a) (jetRetract_comp_jetSection R S)
  refine ⟨⟨fun a => rfl, fun x => rfl⟩, jetRetract_comp_jetSection R S,
    ker_jetRetract_eq_cotangentIdeal R S, ⟨kaehlerEquivKerJetRetract R S⟩, ?_, fun j => ?_, ?_⟩
  · refine IsCompl.of_eq ?_ ?_
    · refine (Submodule.eq_bot_iff _).2 fun x hx => ?_
      obtain ⟨⟨a, rfl⟩, h⟩ := hx
      have : a = 0 := (hr a).symm.trans h
      rw [this, map_zero]
    · refine (Submodule.eq_top_iff').2 fun j => ?_
      have := Submodule.add_mem_sup (LinearMap.mem_range_self (jetSection R S).toLinearMap (jetRetract R S j))
        (show j - jetSection R S (jetRetract R S j) ∈ LinearMap.ker (jetRetract R S).toLinearMap from
          jet_split R S j)
      exact (add_sub_cancel _ _ : jetSection R S (jetRetract R S j) + _ = j) ▸ this
  · refine ⟨(jetRetract R S j, j - jetSection R S (jetRetract R S j)),
      ⟨jet_split R S j, (add_sub_cancel _ _).symm⟩, ?_⟩
    rintro ⟨a, ω⟩ ⟨h1, h2⟩
    have ha : a = jetRetract R S j := by rw [h2, map_add, hr]; exact (by rw [h1, add_zero])
    subst ha
    exact Prod.ext rfl (eq_sub_of_add_eq' h2.symm)
  · refine ⟨LinearEquiv.ofLinear
      ((jetRetract R S).toLinearMap.prod
        ((LinearMap.id - (jetSection R S).toLinearMap ∘ₗ (jetRetract R S).toLinearMap).codRestrict _
          fun j => jet_split R S j))
      ((jetSection R S).toLinearMap.coprod (Submodule.subtype _)) ?_ ?_, fun a => ?_⟩
    · refine LinearMap.ext fun ⟨a, ω⟩ => ?_
      have hω : jetRetract R S ω.1 = 0 := ω.2
      refine Prod.ext ?_ (Subtype.ext ?_)
      · show jetRetract R S (jetSection R S a + ω.1) = a
        rw [map_add, hr, hω, add_zero]
      · show jetSection R S a + ω.1 - jetSection R S (jetRetract R S (jetSection R S a + ω.1)) = ω.1
        rw [map_add, hr, hω, add_zero, add_sub_cancel_left]
    · refine LinearMap.ext fun j => ?_
      show jetSection R S (jetRetract R S j) + (j - jetSection R S (jetRetract R S j)) = j
      exact add_sub_cancel _ _
    · refine Prod.ext (hr a) (Subtype.ext ?_)
      show jetSection R S a - jetSection R S (jetRetract R S (jetSection R S a)) = 0
      rw [hr, sub_self]

end JetModuleSplitting
