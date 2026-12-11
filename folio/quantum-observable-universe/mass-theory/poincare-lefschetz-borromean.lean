import Mathlib.GroupTheory.PresentedGroup
import Mathlib.GroupTheory.FreeGroup.Reduce
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.Tactic

/-!
# `prop:poincare-lefschetz-borromean` — Poincaré–Lefschetz on the Borromean complement

Sibling for content block
[`prop:poincare-lefschetz-borromean`](poincare-lefschetz-borromean.md).

## What is computed here, on the actual link

`M = S³ ∖ 𝓑₃`, with `𝓑₃` the closure of the 3-braid `β = (σ₁σ₂⁻¹)³`.

* `artin` is Artin's action of `B₃` on the free group `F₃ = ⟨x₀, x₁, x₂⟩`, and
  `borromeanLinkGroup` is the presented group `⟨x₀, x₁, x₂ | β(xⱼ) = xⱼ⟩`. By Artin's
  theorem this is `π₁(M)` (cited, below).
* `borromeanH1 = π₁(M)ᵃᵇ`, which is `H₁(M; ℤ)` by Hurewicz (cited).
* **Proved:** `borromeanH1_equiv : H₁(M) ≃* ℤ³`, sending `xⱼ` to the `j`-th basis vector,
  i.e. the three meridians. The proof uses the real relators: each `β(xⱼ)xⱼ⁻¹` maps to `0`
  in `ℤ³` because the permutation of `β` is the identity (`borromeanPerm_eq_one`).

## What is cited

* Artin 1925 / Birman 1974 ch. 2: the closure of `β ∈ Bₙ` has link group
  `⟨x₁,…,xₙ | β(xᵢ) = xᵢ⟩`. Used only to *name* `borromeanLinkGroup` as `π₁(M)`.
* Hurewicz: `H₁ = π₁ᵃᵇ`. Used only to name `borromeanH1` as `H₁(M)`.
* **Poincaré–Lefschetz duality** for the compact orientable 3-manifold `M̄` (the link
  exterior, boundary three tori): `H²(M̄, ∂M̄; ℤ) ≅ H₁(M̄; ℤ)`. Mathlib has no singular
  cohomology of pairs nor duality, so this enters as the cited hypothesis
  `PoincareLefschetzH2` on a group `Hrel2` standing for `H²(M̄, ∂M̄; ℤ)`.

The consequence `poincareLefschetz_borromean : H²(M̄, ∂M̄; ℤ) ≅ ℤ³` composes the cited
duality with the computed `H₁`.

## What this block does not contain

The block's volume sentence ("the duality pairs the volume form with the fundamental class,
giving `Vol(𝓑₃) = 8G`") is not formalised and is not a separate claim: the pairing of the
volume class in `H³(M̄, ∂M̄; ℝ)` with `[M̄, ∂M̄]` is the integral of the volume form, i.e.
the volume, by definition; `Vol(𝓑₃) = 8G` is a cited value (Adams), formalised elsewhere as
`QOU.Archimedean.vol_B3`. Everything in this block is therefore a known theorem: the
duality is classical and `H₁ ≅ ℤ³` is the computation below. The block is a citation plus
one computation, not an open conjecture.

## References
- [lefschetz1926] Lefschetz, "Intersections and transformations of complexes and manifolds",
  Trans. AMS 28 (1926) — the duality.
- [hatcher2002] Hatcher, *Algebraic Topology*, Thm 3.43 (Lefschetz duality).
- [artin1925] Artin, "Theorie der Zöpfe", Abh. Math. Sem. Hamburg 4 (1925);
  [birman1974] Birman, *Braids, Links, and Mapping Class Groups*, ch. 2 — link group of a
  closed braid.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots

open FreeGroup

/-- A signed Artin generator of `B₃`: `(i, true) = σᵢ₊₁`, `(i, false) = σᵢ₊₁⁻¹`. -/
abbrev B3Letter := Fin 2 × Bool

/-- Artin's action of one signed generator on `F₃`.
`σᵢ : xᵢ ↦ xᵢ xᵢ₊₁ xᵢ⁻¹, xᵢ₊₁ ↦ xᵢ`; `σᵢ⁻¹ : xᵢ ↦ xᵢ₊₁, xᵢ₊₁ ↦ xᵢ₊₁⁻¹ xᵢ xᵢ₊₁`;
other generators fixed. -/
def artinGen (g : B3Letter) : FreeGroup (Fin 3) →* FreeGroup (Fin 3) :=
  FreeGroup.lift fun j =>
    let a := g.1.castSucc
    let b := g.1.succ
    if g.2 then
      (if j = a then of a * of b * (of a)⁻¹ else if j = b then of a else of j)
    else
      (if j = a then of b else if j = b then (of b)⁻¹ * of a * of b else of j)

/-- Artin's action of a braid word (composition of the letters). -/
def artin (w : List B3Letter) : FreeGroup (Fin 3) →* FreeGroup (Fin 3) :=
  w.foldr (fun g φ => (artinGen g).comp φ) (MonoidHom.id _)

/-- The Borromean braid `(σ₁σ₂⁻¹)³`. -/
def borromeanBraid : List B3Letter :=
  [(0, true), (1, false), (0, true), (1, false), (0, true), (1, false)]

/-- The permutation of one signed generator: the transposition of strands `i, i+1`. -/
def letterPerm (g : B3Letter) : Equiv.Perm (Fin 3) := Equiv.swap g.1.castSucc g.1.succ

/-- The permutation of a braid word. -/
def wordPerm (w : List B3Letter) : Equiv.Perm (Fin 3) :=
  w.foldr (fun g p => letterPerm g * p) 1

/-- `(σ₁σ₂⁻¹)³` is a pure braid: its closure has three components, one per strand. -/
theorem borromeanPerm_eq_one : wordPerm borromeanBraid = 1 := by decide

/-- The relators are not trivial: `β(x₀) ≠ x₀` in `F₃`, so the link group is a proper
quotient of `F₃` and the abelianisation computation below uses real relations. -/
theorem artin_borromean_ne : artin borromeanBraid (of 0) ≠ of 0 := by decide

/-- The Wirtinger/Artin relators `β(xⱼ) xⱼ⁻¹` of the closure of `(σ₁σ₂⁻¹)³`. -/
def borromeanRels : Set (FreeGroup (Fin 3)) :=
  Set.range fun j : Fin 3 => artin borromeanBraid (of j) * (of j)⁻¹

/-- The link group `⟨x₀, x₁, x₂ | β(xⱼ) = xⱼ⟩`, which is `π₁(S³ ∖ 𝓑₃)` by Artin's theorem
([artin1925], [birman1974] ch. 2). -/
abbrev borromeanLinkGroup := PresentedGroup borromeanRels

/-- `H₁(S³ ∖ 𝓑₃; ℤ)`, as the abelianised link group (Hurewicz). -/
abbrev borromeanH1 := Abelianization borromeanLinkGroup

/-- The meridian basis vector `eⱼ ∈ ℤ³`, written multiplicatively. -/
def meridian (j : Fin 3) : Multiplicative (Fin 3 → ℤ) :=
  Multiplicative.ofAdd (Pi.single j 1)

/-- In a commutative target, a signed Artin generator acts through its permutation. -/
theorem lift_comp_artinGen {A : Type*} [CommGroup A] (f : Fin 3 → A) (g : B3Letter) :
    (FreeGroup.lift f).comp (artinGen g) = FreeGroup.lift (f ∘ letterPerm g) := by
  apply FreeGroup.ext_hom
  intro j
  obtain ⟨i, s⟩ := g
  fin_cases i <;> cases s <;> fin_cases j <;>
    simp [artinGen, letterPerm, Equiv.swap_apply_def, mul_comm, mul_left_comm]

/-- In a commutative target, a braid word acts through its permutation. -/
theorem lift_comp_artin {A : Type*} [CommGroup A] (w : List B3Letter) (f : Fin 3 → A) :
    (FreeGroup.lift f).comp (artin w) = FreeGroup.lift (f ∘ wordPerm w) := by
  induction w generalizing f with
  | nil => apply FreeGroup.ext_hom; intro j; simp [artin, wordPerm]
  | cons g w ih =>
    have e : artin (g :: w) = (artinGen g).comp (artin w) := rfl
    have e' : wordPerm (g :: w) = letterPerm g * wordPerm w := rfl
    rw [e, ← MonoidHom.comp_assoc, lift_comp_artinGen, ih, e']
    rfl

/-- Each relator maps to `0` in `ℤ³` under `xⱼ ↦ eⱼ`. -/
theorem meridian_rels : ∀ r ∈ borromeanRels, FreeGroup.lift meridian r = 1 := by
  rintro _ ⟨j, rfl⟩
  have h := congrArg (fun φ => φ (of j)) (lift_comp_artin borromeanBraid meridian)
  simp only [MonoidHom.comp_apply, FreeGroup.lift_apply_of, Function.comp_apply,
    borromeanPerm_eq_one, Equiv.Perm.coe_one, id_eq] at h
  change FreeGroup.lift meridian (artin borromeanBraid (of j) * (of j)⁻¹) = 1
  rw [_root_.map_mul, _root_.map_inv, h, FreeGroup.lift_apply_of, mul_inv_cancel]

/-- `H₁(M) → ℤ³`, `xⱼ ↦ eⱼ`. -/
def toZ3 : borromeanH1 →* Multiplicative (Fin 3 → ℤ) :=
  Abelianization.lift (PresentedGroup.toGroup meridian_rels)

/-- The class of `xⱼ` in `H₁(M)`. -/
def h1Gen (j : Fin 3) : borromeanH1 := Abelianization.of (PresentedGroup.of j)

/-- `ℤ³ → H₁(M)`, `c ↦ ∏ⱼ [xⱼ]^{cⱼ}`. -/
def fromZ3 : Multiplicative (Fin 3 → ℤ) →* borromeanH1 where
  toFun c := ∏ j, h1Gen j ^ (Multiplicative.toAdd c j)
  map_one' := by simp
  map_mul' a b := by
    simp only [toAdd_mul, Pi.add_apply, zpow_add, Finset.prod_mul_distrib]

@[simp] theorem toZ3_h1Gen (j : Fin 3) : toZ3 (h1Gen j) = meridian j := by
  simp [toZ3, h1Gen, PresentedGroup.toGroup.of]

theorem toZ3_fromZ3 (c : Multiplicative (Fin 3 → ℤ)) : toZ3 (fromZ3 c) = c := by
  apply Multiplicative.toAdd.injective
  funext i
  simp only [fromZ3, MonoidHom.coe_mk, OneHom.coe_mk, map_prod, map_zpow, toZ3_h1Gen,
    meridian]
  rw [toAdd_prod, Finset.sum_apply]
  simp only [toAdd_zpow, toAdd_ofAdd, Pi.smul_apply, Pi.single_apply, smul_eq_mul,
    mul_ite, mul_one, mul_zero]
  simp

theorem fromZ3_toZ3 (x : borromeanH1) : fromZ3 (toZ3 x) = x := by
  have : fromZ3.comp toZ3 = MonoidHom.id _ := by
    apply Abelianization.hom_ext
    apply PresentedGroup.ext
    intro j
    simp only [MonoidHom.comp_apply, MonoidHom.id_apply]
    change fromZ3 (toZ3 (h1Gen j)) = h1Gen j
    rw [toZ3_h1Gen]
    simp only [fromZ3, meridian, MonoidHom.coe_mk, OneHom.coe_mk, toAdd_ofAdd]
    fin_cases j <;> simp [Pi.single_apply]
  exact congrArg (fun φ => φ x) this

/-- **`H₁(S³ ∖ 𝓑₃; ℤ) ≅ ℤ³`**, the three meridians. Computed from the closure of
`(σ₁σ₂⁻¹)³`, not assumed. -/
def borromeanH1_equiv : borromeanH1 ≃* Multiplicative (Fin 3 → ℤ) where
  toFun := toZ3
  invFun := fromZ3
  left_inv := fromZ3_toZ3
  right_inv := toZ3_fromZ3
  map_mul' := _root_.map_mul toZ3

/-- **Cited hypothesis — Poincaré–Lefschetz duality** in degree 2 for the Borromean exterior
`M̄` (compact, orientable, boundary three tori): `H²(M̄, ∂M̄; ℤ) ≅ H₁(M̄; ℤ)`.

`Hrel2` stands for `H²(M̄, ∂M̄; ℤ)`; Mathlib has no relative singular cohomology, so the
duality is recorded here with its reference rather than proved. It is a classical
theorem, not a conjecture of this framework. -/
-- Ref: [lefschetz1926] Lefschetz, Trans. AMS 28 (1926); [hatcher2002] Hatcher, Algebraic Topology, Thm 3.43
structure PoincareLefschetzH2 (Hrel2 : Type*) [AddCommGroup Hrel2] : Prop where
  /-- The duality isomorphism `H²(M̄, ∂M̄) ≅ H₁(M̄)`. -/
  duality : Nonempty (Hrel2 ≃+ Additive borromeanH1)

/-- **Poincaré–Lefschetz on the Borromean complement:** `H²(M̄, ∂M̄; ℤ) ≅ ℤ³`.

The cited duality, composed with the computed `H₁(M̄) ≅ ℤ³`. The `ℤ³` is the meridian
lattice of the three components; it is not an input. -/
theorem poincareLefschetz_borromean (Hrel2 : Type*) [AddCommGroup Hrel2]
    (h : PoincareLefschetzH2 Hrel2) : Nonempty (Hrel2 ≃+ (Fin 3 → ℤ)) := by
  obtain ⟨e⟩ := h.duality
  exact ⟨e.trans (MulEquiv.toAdditive borromeanH1_equiv)⟩

end QOU.BraidsAndKnots
