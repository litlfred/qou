import BraidKnotOctonion.OctonionDerivations
import QOU.BringsSurface.BringResolventWeyl
import Mathlib.GroupTheory.Perm.Sign
import Mathlib.GroupTheory.Perm.Closure
import MathlibExt.PermInvApply

/-!
# `QOU.BringsSurface.BringG2WeylOctonion` — `W(G₂)` inside the octonion `G₂`, and what the Bring
cover can and cannot supply (bean `qou-mdod`)

Audit: `docs/audits/2026-12-04-bring-s3-cover-wg2-octonion.md`, issue #11184.

The octonion product is `octMul` (Baez convention, `BraidKnotOctonion.OctonionDerivations`), and the
colour unit is `e₁` (`QOU.Core.OctonionComplexStructure.stdIm`). Left multiplication by `e₁` pairs the
six remaining imaginary units into three complex lines

  `(e₂, e₄)`, `(e₃, e₇)`, `(e₅, e₆)`,   with `e₁·e₂ = e₄`, `e₁·e₃ = e₇`, `e₁·e₅ = e₆`,

so `e₁^⊥ ≅ ℂ³` with real form `span(e₂, e₃, e₅)` (the imaginary part of the quaternion subalgebra
`span(1, e₂, e₃, e₅)`).

## Proved here (sorry-free)

A. **`W(G₂)` lifts to `Aut(𝕆)` (split).**
   * `liftS3 σ` permutes the three lines by `σ` with the sign `sgn σ`; it is a monoid hom
     `S₃ → (𝕆 → 𝕆)` (`liftS3_mul`), every `liftS3 σ` is an algebra automorphism of `𝕆`
     (`isOctAut_liftS3`), and it fixes `e₁` (so it lies in `SU(3) = Stab(e₁)`).
   * `kappa` is `+1` on `span(1, e₂, e₃, e₅)` and `−1` on its complement; it is an automorphism
     (`isOctAut_kappa`), an involution, sends `e₁ ↦ −e₁`, and commutes with every `liftS3 σ`.
   * `weylLift : S₃ × ℤ/2 →* Function.End 𝕆` combines them.
   * **Cartan action.** For `θ : Fin 3 → ℚ`, `cartan θ` rotates line `a` by `θ a`; it is a
     derivation of `𝕆` when `θ 0 + θ 1 + θ 2 = 0` (`cartan_isDer`), i.e. it spans the Cartan
     subalgebra `𝔱` of `𝔰𝔲(3) ⊂ 𝔤₂`. Conjugation acts by `θ ↦ θ ∘ σ⁻¹` (`liftS3_conj_cartan`) and
     `θ ↦ −θ` (`kappa_conj_cartan`). The resulting action of `S₃ × ℤ/2` on `𝔱` is faithful
     (`weyl_action_faithful`), so the image is the whole Weyl group `W(G₂) = N(T)/T` of order 12,
     realised by an explicit split subgroup. (Literature: the normaliser sequence of `G₂` splits,
     Gerasimov–Lebedev–Oblezin arXiv:1811.12867 Thm 2.1, citing Curtis–Wiederhold–Williams and
     Adams–He; here the splitting is exhibited, not cited.)

B. **No orbifold monodromy onto `W(G₂)` (scope-(b) negative).** `W(G₂) ≅ D₁₂` has no element of
   order 5 (`d12_pow_five`). Hence a triple `a, b, c` with `a² = b⁴ = c⁵ = 1`, `abc = 1` (the
   orbifold group `Δ(2,4,5)` of `Bring/S₅`) generates at most `⟨a⟩`, of order ≤ 2, and for
   `Δ(2,3,5)` (`icosahedral sphere/A₅`) and `Δ(2,5,5)` (`Bring/A₅`) the image is trivial
   (`triangle_245_not_onto`, `triangle_235_trivial`, `triangle_255_trivial`). So the `S₃` of the
   degree-3 cover is not the monodromy of a local system on any of these symmetry quotients; it
   lives on the 12-punctured sphere only, and the `ℤ/2` can enter only as a symmetry, not a loop.

C. **Wreath centraliser.** For the parity swap of two copies of a group `G`, the fixed points of
   `MulEquiv.prodComm` are exactly the diagonal (`prodComm_fixed_iff`); so in `G ≀ ℤ/2` the
   centraliser of the swap is `diag(G) × ℤ/2`. With `G = S₃` this is `W(G₂)`.

## Conditional (not proved here)

D. `BringTrigonalPair` records the cover-side hypotheses as a content-bearing class: the monodromy
   of a degree-3 cover onto `S₃` (Riemann existence, not in Mathlib) and a second cover whose
   monodromy is its conjugate (Bring's canonical quadric is smooth, so there are two trigonal maps,
   swapped by odd elements of `S₅`: Braden–Disney-Hogg arXiv:2208.13692 §2.3; not formalised).
   `realisation_of_trigonalPair` derives from it that the `G₂`-local system `liftS3 ∘ mono₁` has
   monodromy all of `liftS3(S₃)`, and that adjoining `kappa` gives a group acting on `𝔱` as
   `W(G₂)`. **The identification of the parity with `kappa` is a choice, not derived**: `kappa`
   commutes with the monodromy whatever the cover is. That identification is a Reading.

No `sorry`, no axiom, no `native_decide`.
-/

set_option autoImplicit false
set_option maxHeartbeats 1000000

namespace QOU.BringsSurface.BringG2WeylOctonion

open Equiv QOU.MathlibExt.OctonionDerivations

/-- The octonion vector space, `Fin 8 → ℚ`. -/
abbrev Oct := Fin 8 → ℚ

/-- `f` preserves the octonion product. -/
def IsOctAut (f : Oct → Oct) : Prop := ∀ u v, f (octMul u v) = octMul (f u) (f v)

theorem IsOctAut.comp {f g : Oct → Oct} (hf : IsOctAut f) (hg : IsOctAut g) : IsOctAut (f ∘ g) := by
  intro u v; show f (g (octMul u v)) = _; rw [hg u v, hf]; rfl

/-! ## A. The lift of `W(G₂)` -/

/-- Line `a`, part `p` (`0` = real part, `1` = `e₁`-rotated part). -/
def idx : Fin 3 → Fin 2 → Fin 8 := ![![2, 4], ![3, 7], ![5, 6]]

/-- Inverse table of `idx` (junk value on `0, 1`). -/
def inv : Fin 8 → Fin 3 × Fin 2 := ![(0, 0), (0, 0), (0, 0), (1, 0), (0, 1), (2, 0), (2, 1), (1, 1)]

theorem inv_idx : ∀ a p, inv (idx a p) = (a, p) := by decide
theorem idx_inv : ∀ k : Fin 8, 2 ≤ k.val → idx (inv k).1 (inv k).2 = k := by decide
theorem two_le_idx : ∀ a p, 2 ≤ (idx a p).val := by decide

/-- `sgn σ` as a rational number. -/
def sgnQ (σ : Perm (Fin 3)) : ℚ := ((Perm.sign σ : ℤ) : ℚ)

theorem sgnQ_mul (σ π : Perm (Fin 3)) : sgnQ (σ * π) = sgnQ σ * sgnQ π := by
  simp [sgnQ, Perm.sign_mul]

/-- The `SU(3)` lift of `σ ∈ S₃`: permute the three complex lines by `σ`, times `sgn σ`. -/
def liftS3 (σ : Perm (Fin 3)) (x : Oct) : Oct := fun k =>
  if k.val < 2 then x k else sgnQ σ * x (idx (σ⁻¹ (inv k).1) (inv k).2)

theorem liftS3_mul (σ π : Perm (Fin 3)) : liftS3 (σ * π) = liftS3 σ ∘ liftS3 π := by
  funext x k
  simp only [liftS3, Function.comp]
  by_cases hk : k.val < 2
  · simp [hk]
  · have h2 := two_le_idx (σ⁻¹ (inv k).1) (inv k).2
    simp only [hk, if_false, show ¬ (idx (σ⁻¹ (inv k).1) (inv k).2).val < 2 by omega, inv_idx,
      sgnQ_mul, mul_inv_rev, Perm.mul_apply]
    ring

theorem liftS3_one : liftS3 1 = id := by
  funext x k
  by_cases hk : k.val < 2
  · simp [liftS3, hk]
  · simp [liftS3, hk, sgnQ, idx_inv k (by omega)]

/-- The lift fixes `1` and `e₁`. -/
theorem liftS3_apply_lt_two (σ : Perm (Fin 3)) (x : Oct) (k : Fin 8) (hk : k.val < 2) :
    liftS3 σ x k = x k := by simp [liftS3, hk]

/-- The colour-conjugation involution: `+1` on `span(1, e₂, e₃, e₅)`, `−1` on `e₁, e₄, e₆, e₇`. -/
def kappa (x : Oct) : Oct := fun k =>
  if k = 1 then -x k else if k.val < 2 then x k else if (inv k).2 = 1 then -x k else x k

theorem kappa_eq (x : Oct) : kappa x = ![x 0, -x 1, x 2, x 3, -x 4, x 5, -x 6, -x 7] := by
  funext k; fin_cases k <;> simp [kappa, inv]

theorem kappa_kappa : kappa ∘ kappa = id := by
  funext x k; fin_cases k <;> simp [kappa_eq]

theorem kappa_stdIm : kappa ![0, 1, 0, 0, 0, 0, 0, 0] = ![0, -1, 0, 0, 0, 0, 0, 0] := by
  funext k; fin_cases k <;> simp [kappa_eq]

theorem kappa_comm_liftS3 (σ : Perm (Fin 3)) : kappa ∘ liftS3 σ = liftS3 σ ∘ kappa := by
  funext x k
  simp only [Function.comp, kappa, liftS3]
  by_cases h1 : k = 1
  · subst h1; simp
  · by_cases hk : k.val < 2
    · simp [h1, hk]
    · have h2 := two_le_idx (σ⁻¹ (inv k).1) (inv k).2
      have hne : idx (σ⁻¹ (inv k).1) (inv k).2 ≠ 1 := fun h => by rw [h] at h2; simp at h2
      simp only [h1, hk, if_false, inv_idx, hne,
        show ¬ (idx (σ⁻¹ (inv k).1) (inv k).2).val < 2 by omega]
      split_ifs <;> ring

theorem isOctAut_kappa : IsOctAut kappa := by
  intro u v; simp only [kappa_eq]; funext k; fin_cases k <;> simp [octMul] <;> ring

/-- The lift of the transposition `(0 1)`, in coordinates. -/
theorem liftS3_swap01 (x : Oct) :
    liftS3 (swap 0 1) x = ![x 0, x 1, -x 3, -x 2, -x 7, -x 5, -x 6, -x 4] := by
  funext k; fin_cases k <;> simp [liftS3, inv, idx, sgnQ, swap_apply_def]

/-- The lift of the transposition `(0 2)`. -/
theorem liftS3_swap02 (x : Oct) :
    liftS3 (swap 0 2) x = ![x 0, x 1, -x 5, -x 3, -x 6, -x 2, -x 4, -x 7] := by
  funext k; fin_cases k <;> simp [liftS3, inv, idx, sgnQ, swap_apply_def]

/-- The lift of the transposition `(1 2)`. -/
theorem liftS3_swap12 (x : Oct) :
    liftS3 (swap 1 2) x = ![x 0, x 1, -x 2, -x 5, -x 4, -x 3, -x 7, -x 6] := by
  funext k; fin_cases k <;> simp [liftS3, inv, idx, sgnQ, swap_apply_def]

theorem isSwap_fin3 (σ : Perm (Fin 3)) (h : σ.IsSwap) :
    σ = swap 0 1 ∨ σ = swap 0 2 ∨ σ = swap 1 2 := by
  unfold Perm.IsSwap at h; revert σ; decide

theorem isOctAut_liftS3_swap (σ : Perm (Fin 3)) (h : σ.IsSwap) : IsOctAut (liftS3 σ) := by
  rcases isSwap_fin3 σ h with rfl | rfl | rfl <;> intro u v <;>
    simp only [liftS3_swap01, liftS3_swap02, liftS3_swap12] <;>
    funext k <;> fin_cases k <;> simp [octMul] <;> ring

/-- **Every `liftS3 σ` is an automorphism of `𝕆`.** -/
theorem isOctAut_liftS3 (σ : Perm (Fin 3)) : IsOctAut (liftS3 σ) := by
  have htop : σ ∈ Subgroup.closure {τ : Perm (Fin 3) | τ.IsSwap} := by
    rw [Perm.closure_isSwap]; trivial
  induction htop using Subgroup.closure_induction with
  | mem τ hτ => exact isOctAut_liftS3_swap τ hτ
  | one => rw [liftS3_one]; intro u v; rfl
  | mul a b _ _ ha hb => rw [liftS3_mul]; exact ha.comp hb
  | inv a _ ha =>
      intro u v
      have hl : ∀ y, liftS3 a (liftS3 a⁻¹ y) = y := fun y => by
        rw [← Function.comp_apply (f := liftS3 a), ← liftS3_mul, mul_inv_cancel, liftS3_one]; rfl
      have hinj : Function.Injective (liftS3 a) := by
        intro y z h
        have := congrArg (liftS3 a⁻¹) h
        rwa [← Function.comp_apply (f := liftS3 a⁻¹), ← Function.comp_apply (f := liftS3 a⁻¹),
          ← liftS3_mul, inv_mul_cancel, liftS3_one] at this
      apply hinj
      rw [hl, ha, hl, hl]

/-- **The split lift of `W(G₂) ≅ S₃ × ℤ/2` into the maps of `𝕆`.** -/
def kappaPow (ε : Multiplicative (ZMod 2)) : Oct → Oct :=
  if Multiplicative.toAdd ε = 0 then id else kappa

theorem kappaPow_mul (ε δ : Multiplicative (ZMod 2)) : kappaPow (ε * δ) = kappaPow ε ∘ kappaPow δ := by
  have hz : ∀ x : ZMod 2, x = 0 ∨ x = 1 := by decide
  have h11 : (1 : ZMod 2) + 1 = 0 := by decide
  rcases hz (Multiplicative.toAdd ε) with h1 | h1 <;> rcases hz (Multiplicative.toAdd δ) with h2 | h2 <;>
    simp [kappaPow, toAdd_mul, h1, h2, h11, kappa_kappa]

theorem kappaPow_comm (ε : Multiplicative (ZMod 2)) (σ : Perm (Fin 3)) :
    kappaPow ε ∘ liftS3 σ = liftS3 σ ∘ kappaPow ε := by
  unfold kappaPow; split_ifs
  · rfl
  · exact kappa_comm_liftS3 σ

/-- `weylLift (σ, ε) = liftS3 σ ∘ kappa^ε`, a monoid hom into `Function.End 𝕆`. -/
def weylLift : Perm (Fin 3) × Multiplicative (ZMod 2) →* Function.End Oct where
  toFun g := liftS3 g.1 ∘ kappaPow g.2
  map_one' := by
    show liftS3 1 ∘ kappaPow 1 = id
    rw [liftS3_one]; simp [kappaPow]
  map_mul' g h := by
    show liftS3 (g.1 * h.1) ∘ kappaPow (g.2 * h.2) =
      (liftS3 g.1 ∘ kappaPow g.2) ∘ (liftS3 h.1 ∘ kappaPow h.2)
    rw [liftS3_mul, kappaPow_mul]
    calc liftS3 g.1 ∘ liftS3 h.1 ∘ (kappaPow g.2 ∘ kappaPow h.2)
        = liftS3 g.1 ∘ (liftS3 h.1 ∘ kappaPow g.2) ∘ kappaPow h.2 := rfl
      _ = liftS3 g.1 ∘ (kappaPow g.2 ∘ liftS3 h.1) ∘ kappaPow h.2 := by rw [kappaPow_comm]
      _ = _ := rfl

theorem isOctAut_weylLift (g : Perm (Fin 3) × Multiplicative (ZMod 2)) : IsOctAut (weylLift g) := by
  show IsOctAut (liftS3 g.1 ∘ kappaPow g.2)
  refine (isOctAut_liftS3 _).comp ?_
  unfold kappaPow; split_ifs
  · intro u v; rfl
  · exact isOctAut_kappa

/-! ### The Cartan subalgebra and the Weyl action on it -/

/-- `cartan θ` rotates line `a` by `θ a`: `e_u ↦ θ a · e_{Ju}`, `e_{Ju} ↦ −θ a · e_u`. -/
def cartan (θ : Fin 3 → ℚ) (x : Oct) : Oct := fun k =>
  if k.val < 2 then 0 else
    if (inv k).2 = 0 then -θ (inv k).1 * x (idx (inv k).1 1) else θ (inv k).1 * x (idx (inv k).1 0)

theorem cartan_eq (θ : Fin 3 → ℚ) (x : Oct) : cartan θ x =
    ![0, 0, -θ 0 * x 4, -θ 1 * x 7, θ 0 * x 2, -θ 2 * x 6, θ 2 * x 5, θ 1 * x 3] := by
  funext k; fin_cases k <;> simp [cartan, inv, idx]

/-- **`cartan θ` is a derivation of `𝕆` when `Σ θ = 0`** (the Cartan of `𝔰𝔲(3) ⊂ 𝔤₂`). -/
theorem cartan_isDer (θ : Fin 3 → ℚ) (hθ : θ 0 + θ 1 + θ 2 = 0) (u v : Oct) :
    cartan θ (octMul u v) = octMul (cartan θ u) v + octMul u (cartan θ v) := by
  have h2 : θ 2 = -θ 0 - θ 1 := by linarith
  simp only [cartan_eq, h2]; funext k; fin_cases k <;> simp [octMul] <;> ring

theorem liftS3_conj_cartan (σ : Perm (Fin 3)) (θ : Fin 3 → ℚ) :
    liftS3 σ ∘ cartan θ ∘ liftS3 σ⁻¹ = cartan (θ ∘ ⇑σ⁻¹) := by
  funext x k
  simp only [Function.comp, liftS3, cartan]
  by_cases hk : k.val < 2
  · simp [hk]
  · have h2 := two_le_idx (σ⁻¹ (inv k).1) (inv k).2
    have h3 : ∀ a p, ¬ (idx a p).val < 2 := fun a p => by have := two_le_idx a p; omega
    simp only [hk, if_false, inv_idx, h3, inv_inv, Perm.apply_inv_self]
    have hs : sgnQ σ * sgnQ σ⁻¹ = 1 := by rw [← sgnQ_mul, mul_inv_cancel]; simp [sgnQ]
    split_ifs
    · linear_combination (-θ (σ⁻¹ (inv k).1) * x (idx (inv k).1 1)) * hs
    · linear_combination (θ (σ⁻¹ (inv k).1) * x (idx (inv k).1 0)) * hs

theorem kappa_conj_cartan (θ : Fin 3 → ℚ) : kappa ∘ cartan θ ∘ kappa = cartan (-θ) := by
  funext x k; simp only [Function.comp, kappa_eq, cartan_eq]; fin_cases k <;> simp

/-- The induced action on `𝔱`: `(σ, ε) · θ = ±(θ ∘ σ⁻¹)`; on two integral test vectors spanning
`𝔱` it is faithful. So the image of `weylLift` in `N(T)/T` has order 12, i.e. it is `W(G₂)`. -/
theorem weyl_action_faithful : ∀ (σ : Perm (Fin 3)) (ε : ℤ), ε = 1 ∨ ε = -1 →
    (∀ a, ε * (![1, -1, 0] : Fin 3 → ℤ) (σ⁻¹ a) = ![1, -1, 0] a) →
    (∀ a, ε * (![0, 1, -1] : Fin 3 → ℤ) (σ⁻¹ a) = ![0, 1, -1] a) → σ = 1 ∧ ε = 1 := by
  intro σ ε hε
  rcases hε with rfl | rfl <;> revert σ <;> decide

/-! ## B. No orbifold monodromy onto `W(G₂) ≅ D₁₂` -/

open DihedralGroup

theorem d12_pow_five : ∀ x : DihedralGroup 6, x ^ 5 = 1 → x = 1 := by decide

theorem d12_card : Nat.card (DihedralGroup 6) = 12 := DihedralGroup.nat_card

/-- `Δ(2,4,5)`, the orbifold group of `Bring/S₅`: any image in `W(G₂)` is generated by `a`. -/
theorem triangle_245 (a b c : DihedralGroup 6) (hc : c ^ 5 = 1) (habc : a * b * c = 1) :
    c = 1 ∧ b = a⁻¹ := by
  have h1 := d12_pow_five c hc
  subst h1
  exact ⟨rfl, eq_inv_of_mul_eq_one_right (by simpa using habc)⟩

theorem triangle_245_not_onto (a b c : DihedralGroup 6) (ha : a ^ 2 = 1) (hc : c ^ 5 = 1)
    (habc : a * b * c = 1) : Subgroup.closure {a, b, c} ≠ ⊤ := by
  obtain ⟨rfl, rfl⟩ := triangle_245 a b c hc habc
  intro htop
  have hle : Subgroup.closure ({a, a⁻¹, 1} : Set (DihedralGroup 6)) ≤ Subgroup.zpowers a := by
    rw [Subgroup.closure_le]
    rintro x (rfl | rfl | rfl)
    · exact Subgroup.mem_zpowers _
    · exact Subgroup.inv_mem _ (Subgroup.mem_zpowers _)
    · exact Subgroup.one_mem _
  rw [htop] at hle
  have hcard : Nat.card (Subgroup.zpowers a) ≤ 2 := by
    rw [Nat.card_zpowers]; exact orderOf_le_of_pow_eq_one (by norm_num) ha
  have := Subgroup.card_le_of_le hle
  rw [Subgroup.card_top, d12_card] at this
  omega

/-- `Δ(2,3,5)`, the orbifold group of the icosahedral sphere mod `A₅`: trivial image. -/
theorem triangle_235_trivial (a b c : DihedralGroup 6) (ha : a ^ 2 = 1) (hb : b ^ 3 = 1)
    (hc : c ^ 5 = 1) (habc : a * b * c = 1) : a = 1 ∧ b = 1 ∧ c = 1 := by
  obtain ⟨rfl, rfl⟩ := triangle_245 a b c hc habc
  have h3 : a ^ 3 = 1 := by rw [inv_pow] at hb; exact inv_eq_one.mp hb
  have : a = 1 := by
    calc a = a ^ 3 * (a ^ 2)⁻¹ := by group
      _ = 1 := by rw [h3, ha]; simp
  subst this; simp

/-- `Δ(2,5,5)`, the orbifold group of `Bring/A₅`: trivial image. -/
theorem triangle_255_trivial (a b c : DihedralGroup 6) (_ha : a ^ 2 = 1) (hb : b ^ 5 = 1)
    (hc : c ^ 5 = 1) (habc : a * b * c = 1) : a = 1 ∧ b = 1 ∧ c = 1 := by
  obtain ⟨rfl, rfl⟩ := triangle_245 a b c hc habc
  have hb1 := d12_pow_five _ hb
  exact ⟨inv_eq_one.mp hb1, hb1, rfl⟩

/-! ## C. The centraliser of the parity swap in `G ≀ ℤ/2` -/

theorem prodComm_fixed_iff {G : Type*} [Group G] (x : G × G) :
    MulEquiv.prodComm x = x ↔ x.1 = x.2 := by
  obtain ⟨g, h⟩ := x
  change (h, g) = (g, h) ↔ g = h
  constructor
  · intro e; exact (Prod.mk.inj e).2
  · rintro rfl; rfl

/-! ## D. The cover side, as a Conditional class -/

/-- **Conditional (not proved).** Cover-side hypotheses for the link, over the fundamental group
`π` of the 12-punctured icosahedral sphere:
* `mono₁` is the monodromy of the degree-3 Bring cover, onto `S₃` (needs Riemann's existence
  theorem, not in Mathlib);
* `mono₂` is the monodromy of the second trigonal map (the other ruling of Bring's canonical
  quadric, swapped with the first by odd elements of `S₅`), transported to the same base; it is
  conjugate to `mono₁` (both come from one cover composed with an odd automorphism of Bring). -/
class BringTrigonalPair (π : Type*) [Group π] where
  mono₁ : π →* Perm (Fin 3)
  mono₂ : π →* Perm (Fin 3)
  mono₁_surjective : Function.Surjective mono₁
  conj_intertwines : ∃ g : Perm (Fin 3), ∀ x, mono₂ x = g * mono₁ x * g⁻¹

/-- **Conditional on `BringTrigonalPair`.** The flat `G₂`-local system `liftS3 ∘ mono₁` (monodromy
in `SU(3) = Stab(e₁)`, by octonion automorphisms) has monodromy image all of `liftS3(S₃)`, the
second trigonal system is a conjugate of it, and adjoining the commuting involution `kappa` gives
every element of the split `W(G₂)` lift. The step "parity = `kappa`" is not derived: `kappa`
commutes with the monodromy for any cover. -/
theorem realisation_of_trigonalPair (π : Type*) [Group π] [h : BringTrigonalPair π] :
    (∀ g : Perm (Fin 3) × Multiplicative (ZMod 2), ∃ x : π,
        weylLift g = liftS3 (h.mono₁ x) ∘ kappaPow g.2) ∧
      (∃ g : Perm (Fin 3), ∀ x : π,
        liftS3 (h.mono₂ x) = liftS3 g ∘ liftS3 (h.mono₁ x) ∘ liftS3 g⁻¹) ∧
      (∀ x : π, IsOctAut (liftS3 (h.mono₁ x))) := by
  refine ⟨fun g => ?_, ?_, fun x => isOctAut_liftS3 _⟩
  · obtain ⟨x, hx⟩ := h.mono₁_surjective g.1
    exact ⟨x, by rw [hx]; rfl⟩
  · obtain ⟨g, hg⟩ := h.conj_intertwines
    exact ⟨g, fun x => by rw [hg, liftS3_mul, liftS3_mul]; rfl⟩

end QOU.BringsSurface.BringG2WeylOctonion
