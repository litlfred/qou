import CompactQuantumMetrics.BringCanonicalRing.SerreDuality
import Mathlib.LinearAlgebra.Dual.Basis

/-!
# The canonical ring of Bring's curve and Serre duality, in one statement

`global_basis`: the sections of the `n`-th power of the sheaf of differentials that are regular on both
charts, as functions on the overlap, have the basis `x₃^p x₀^i x₁^j`, `i ≤ 2`, `j ≤ 1`, `p + i + j ≤ n`.
So they are the constants for `n = 0`, have the basis `1, x₃, x₀, x₁` for `n = 1`, and vanish for
`n < 0`. With `serre_duality` this gives `H¹(ω) ≅ k`, `H¹(𝒪)` free of rank four and `H¹(ω^m) = 0` for
`m ≥ 2`. `bring_canonical_ring_serre_duality` states every item of the page.

**Status:** no sorry; no axioms beyond Lean's standard three.
-/

namespace QOU.BringCanonicalRing

open KaehlerDifferential MathlibExt.SymmetricDifferentials

/-- If the quotient by `U` is dual to the zero module, then `U` is everything. -/
theorem eq_top_of_equiv_dual {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]
    (U W : Submodule k V) (hW : W = ⊥) (e : (V ⧸ U) ≃ₗ[k] Module.Dual k ↥W) : U = ⊤ := by
  subst hW
  exact Submodule.Quotient.subsingleton_iff.1 e.toEquiv.subsingleton

section Global

variable (k : Type*) [CommRing k]

theorem linearIndependent_xfam : LinearIndependent k (xfam k) := by
  refine linearIndependent_iff.2 fun c hc => Finsupp.ext fun j => ?_
  have h := MathlibExt.CechDuality.form_left (resForm k) (x := xfam k) (y := yfam k) (residue_dual k) c j
  rw [hc, map_zero] at h
  exact h.symm

/-- The sections regular on both charts are spanned by the monomials regular on both charts. -/
theorem global_eq_span (n : ℤ) :
    im₄ k ⊓ im₃ k n = Submodule.span k (xfam k '' {i | 0 ≤ i.2 ∧ i.2 ≤ n - wt i.1}) := by
  rw [im₄_x, im₃_x]
  refine le_antisymm (fun a ha => ?_) (le_inf (Submodule.span_mono (Set.image_mono fun _ h => h.1))
    (Submodule.span_mono (Set.image_mono fun _ h => h.2)))
  obtain ⟨c, hc, hca⟩ := (Finsupp.mem_span_image_iff_linearCombination k).1 ha.1
  obtain ⟨d, hd, hda⟩ := (Finsupp.mem_span_image_iff_linearCombination k).1 ha.2
  obtain rfl : c = d := linearIndependent_xfam k (hca.trans hda.symm)
  exact (Finsupp.mem_span_image_iff_linearCombination k).2 ⟨c, fun i hi => ⟨hc hi, hd hi⟩, hca⟩

/-- A basis of the sections regular on both charts. -/
theorem global_basis (n : ℤ) : ∃ B : Module.Basis {i : Idx // 0 ≤ i.2 ∧ i.2 ≤ n - wt i.1} k
    ↥(im₄ k ⊓ im₃ k n), ∀ i, (B i : Overlap k) = xfam k i.1 := by
  have h := (linearIndependent_xfam k).comp (Subtype.val : {i : Idx // 0 ≤ i.2 ∧ i.2 ≤ n - wt i.1} → Idx)
    Subtype.val_injective
  have e : Submodule.span k (Set.range (xfam k ∘ (Subtype.val : {i : Idx // 0 ≤ i.2 ∧ i.2 ≤ n - wt i.1} → Idx)))
      = im₄ k ⊓ im₃ k n := by
    rw [global_eq_span, Set.range_comp]
    exact congrArg (fun S => Submodule.span k (xfam k '' S)) Subtype.range_coe
  refine ⟨(Module.Basis.span h).map (LinearEquiv.ofEq _ _ e), fun i => ?_⟩
  rw [Module.Basis.map_apply, LinearEquiv.coe_ofEq_apply, Module.Basis.span_apply]
  rfl

/-- For `n < 0` there are none. -/
theorem global_eq_bot {n : ℤ} (hn : n < 0) : im₄ k ⊓ im₃ k n = ⊥ := by
  have e : {i : Idx | 0 ≤ i.2 ∧ i.2 ≤ n - wt i.1} = ∅ := Set.eq_empty_of_forall_notMem fun i h => by
    have := h.1; have := h.2; unfold wt at this; omega
  rw [global_eq_span, e, Set.image_empty, Submodule.span_empty]

/-- For `n = 0` they are the constants. -/
theorem global_zero : ∃ B : Module.Basis (Fin 1) k ↥(im₄ k ⊓ im₃ k 0), (B 0 : Overlap k) = 1 := by
  obtain ⟨B, hB⟩ := global_basis k 0
  let g : Fin 1 → {i : Idx // 0 ≤ i.2 ∧ i.2 ≤ 0 - wt i.1} := fun _ => ⟨((0, 0), 0), by simp [wt]⟩
  have hg : Function.Bijective g := by
    refine ⟨fun a b _ => Subsingleton.elim a b, ?_⟩
    rintro ⟨⟨⟨i, j⟩, p⟩, h1, h2⟩
    refine ⟨0, Subtype.ext ?_⟩
    have h1' : 0 ≤ p := h1
    have h2' : p ≤ 0 - ((i : ℕ) + (j : ℕ) : ℤ) := h2
    exact Prod.ext (Prod.ext (Fin.ext (by show 0 = (i : ℕ); omega)) (Fin.ext (by show 0 = (j : ℕ); omega)))
      (by show 0 = p; omega)
  refine ⟨B.reindex (Equiv.ofBijective g hg).symm, ?_⟩
  rw [Module.Basis.reindex_apply, Equiv.symm_symm, Equiv.ofBijective_apply, hB]
  simp [g, xfam, bas]

/-- For `n = 1` they have the basis `x₀, x₁, x₃, x₄` with `x₄ = 1`. -/
theorem global_one : ∃ B : Module.Basis (Fin 4) k ↥(im₄ k ⊓ im₃ k 1),
    ∀ i, (B i : Overlap k) = res₄ k (![cx k 0, cx k 1, cx k 3, 1] i) := by
  obtain ⟨B, hB⟩ := global_basis k 1
  let g : Fin 4 → {i : Idx // 0 ≤ i.2 ∧ i.2 ≤ 1 - wt i.1} :=
    ![⟨((1, 0), 0), by simp [wt]⟩, ⟨((0, 1), 0), by simp [wt]⟩, ⟨((0, 0), 1), by simp [wt]⟩,
      ⟨((0, 0), 0), by simp [wt]⟩]
  have hg : Function.Bijective g := by
    constructor
    · intro a b h
      have h' := congrArg Subtype.val h
      fin_cases a <;> fin_cases b <;> first | rfl | exact absurd h' (by simp [g])
    · rintro ⟨⟨⟨i, j⟩, p⟩, h1, h2⟩
      have h1' : 0 ≤ p := h1
      have h2' : p ≤ 1 - ((i : ℕ) + (j : ℕ) : ℤ) := h2
      fin_cases i <;> fin_cases j
      · have : p = 0 ∨ p = 1 := by simp at h2'; omega
        rcases this with rfl | rfl
        exacts [⟨3, rfl⟩, ⟨2, rfl⟩]
      · obtain rfl : p = 0 := by simp at h2'; omega
        exact ⟨1, rfl⟩
      · obtain rfl : p = 0 := by simp at h2'; omega
        exact ⟨0, rfl⟩
      · exfalso; simp at h2'; omega
      · exfalso; simp at h2'; omega
      · exfalso; simp at h2'; omega
  refine ⟨B.reindex (Equiv.ofBijective g hg).symm, fun i => ?_⟩
  rw [Module.Basis.reindex_apply, Equiv.symm_symm, Equiv.ofBijective_apply, hB]
  fin_cases i <;> simp [g, xfam, bas, uu]

/-- A function is regular on the chart `x₄ = 1` exactly when it multiplies the regular functions into
themselves. -/
theorem mem_im₄_iff (b : Overlap k) : b ∈ im₄ k ↔ ∀ c ∈ im₄ k, b * c ∈ im₄ k := by
  refine ⟨?_, fun h => ?_⟩
  · rintro ⟨f, rfl⟩ _ ⟨g, rfl⟩
    exact ⟨f * g, map_mul (res₄ k) f g⟩
  · have := h 1 ⟨1, map_one (res₄ k)⟩
    rwa [mul_one] at this

/-- On the chart `x₃ = 1` the sections of the `n`-th power are the functions that multiply the sections of
the `(-n)`-th power into the regular functions. -/
theorem mem_im₃_iff (n : ℤ) (b : Overlap k) : b ∈ im₃ k n ↔ ∀ c ∈ im₃ k (-n), b * c ∈ im₃ k 0 := by
  have e : ((trans k ^ n : (Overlap k)ˣ) : Overlap k) * ((trans k ^ (-n) : (Overlap k)ˣ) : Overlap k) = 1 := by
    rw [← Units.val_mul, ← zpow_add, add_neg_cancel, zpow_zero, Units.val_one]
  refine ⟨fun hb c hc => ?_, fun h => ?_⟩
  · obtain ⟨f, rfl⟩ := (mem_im₃ k).1 hb
    obtain ⟨g, rfl⟩ := (mem_im₃ k).1 hc
    refine (mem_im₃ k).2 ⟨f * g, ?_⟩
    rw [zpow_zero, Units.val_one, one_mul, map_mul]
    linear_combination (-(res₃ k f * res₃ k g)) * e
  · obtain ⟨g, hg⟩ := (mem_im₃ k).1 (h _ ((mem_im₃ k).2 ⟨1, rfl⟩))
    refine (mem_im₃ k).2 ⟨g, ?_⟩
    rw [zpow_zero, Units.val_one, one_mul, map_one, mul_one] at hg
    rw [hg]
    linear_combination b * e

end Global

/-- **All items of the page**, for a commutative ring `k` in which `10` is invertible.
(1) On the chart `x₄ = 1` the differentials are free on `η`, with the stated coefficients.
(2) The ring `k[x₀, …, x₄] / (e₁, e₂, e₃)` is the ring of pairs of sections of the symmetric powers of the
differentials on the charts `x₄ = 1` and `x₃ = 1` that agree on the overlap: `x_i` goes to `x_i η`, and
degree goes to degree. (3) `H¹(ω^m)` is the overlap modulo `im₄ + im₃ m`, and `H⁰(ω^n)` is `im₄ ∩ im₃ n`:
for `m ≥ 0` these are the sections of the `m`-th symmetric power that extend to one chart, written in a
generator, and a negative power is the dual of the positive one on each chart: a section of it is a function
that multiplies the sections of the positive power into the regular functions. The residue is an isomorphism
`H¹(ω) ≅ k`; the product followed by the residue is the duality for every integer `n`; `H¹(𝒪)` has a basis
dual to the basis `x₀, x₁, x₃, x₄` of `H⁰(ω)`; and `H¹(ω^m) = 0` for `m ≥ 2`. -/
theorem bring_canonical_ring_serre_duality (k : Type*) [CommRing k] (h10 : IsUnit (10 : k)) :
    (∃ η : Ω[Chart k⁄k],
      ((Function.Bijective fun f : Chart k => f • η) ∧
        D k (Chart k) (cx k 0) = vdm (cx k 1) (cx k 2) (cx k 3) • η ∧
        D k (Chart k) (cx k 1) = (-vdm (cx k 0) (cx k 2) (cx k 3)) • η ∧
        D k (Chart k) (cx k 2) = vdm (cx k 0) (cx k 1) (cx k 3) • η ∧
        D k (Chart k) (cx k 3) = (-vdm (cx k 0) (cx k 1) (cx k 2)) • η) ∧
      ∃ e : BringRing k ≃ₐ[k] CanonicalRing k,
        (∀ i, (e (coord k i)).1.1 =
          SymmetricAlgebra.ι (Chart k) _ (![cx k 0, cx k 1, cx k 2, cx k 3, 1] i • η)) ∧
        ∀ r m, r ∈ piece k m ↔
          (e r).1.1 ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m ∧
          (e r).1.2 ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m) ∧
    (∃ η : Ω[Overlap k⁄k], ∀ m : ℕ,
      (Function.Injective fun b : Overlap k => b • SymmetricAlgebra.ι (Overlap k) _ η ^ m) ∧
      (∀ s, s ∈ LinearMap.range (SymmetricAlgebra.ι (Overlap k) (Ω[Overlap k⁄k])) ^ m ↔
        ∃ b : Overlap k, b • SymmetricAlgebra.ι (Overlap k) _ η ^ m = s) ∧
      (∀ b, b ∈ im₄ k ↔ ∃ s ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m,
        symRes (res₄ k) s = b • SymmetricAlgebra.ι (Overlap k) _ η ^ m) ∧
      ∀ b, b ∈ im₃ k m ↔ ∃ s ∈ LinearMap.range (SymmetricAlgebra.ι (Chart k) (Ω[Chart k⁄k])) ^ m,
        symRes (res₃ k) s = b • SymmetricAlgebra.ι (Overlap k) _ η ^ m) ∧
    ((∀ b, b ∈ im₄ k ↔ ∀ c ∈ im₄ k, b * c ∈ im₄ k) ∧
      ∀ (n : ℤ) (b), b ∈ im₃ k n ↔ ∀ c ∈ im₃ k (-n), b * c ∈ im₃ k 0) ∧
    (∃ e : (Overlap k ⧸ (im₄ k ⊔ im₃ k 1)) ≃ₗ[k] k, ∀ a, e (Submodule.Quotient.mk a) = residue k a) ∧
    (∀ n : ℤ, ∃ e : (Overlap k ⧸ (im₄ k ⊔ im₃ k (1 - n))) ≃ₗ[k] Module.Dual k ↥(im₄ k ⊓ im₃ k n),
      ∀ a b, e (Submodule.Quotient.mk a) b = residue k (a * b)) ∧
    (∃ (B : Module.Basis (Fin 4) k ↥(im₄ k ⊓ im₃ k 1))
        (B' : Module.Basis (Fin 4) k (Overlap k ⧸ (im₄ k ⊔ im₃ k 0))),
      (∀ i, (B i : Overlap k) = res₄ k (![cx k 0, cx k 1, cx k 3, 1] i)) ∧
      ∀ i j a, Submodule.Quotient.mk a = B' i → residue k (a * B j) = if j = i then 1 else 0) ∧
    ∀ m : ℤ, 2 ≤ m → im₄ k ⊔ im₃ k m = ⊤ := by
  obtain ⟨w, hw⟩ := isUnit_iff_exists_inv.1 h10
  refine ⟨⟨gen k w, ⟨gen_bijective hw, d_cx hw 0, d_cx hw 1, d_cx hw 2, d_cx hw 3⟩, canonicalEquiv hw,
    canonicalEquiv_coord hw, mem_piece_iff_sections hw⟩, exists_power_generator hw, ⟨mem_im₄_iff k, mem_im₃_iff k⟩,
    ?_, serre_duality k, ?_,
    fun m hm => ?_⟩
  · have hs := serre_duality k 0
    rw [sub_zero] at hs
    obtain ⟨e, he⟩ := hs
    obtain ⟨B, hB⟩ := global_zero k
    refine ⟨e.trans (B.dualBasis.equivFun.trans (LinearEquiv.funUnique (Fin 1) k k)), fun a => ?_⟩
    show B.dualBasis.repr (e (Submodule.Quotient.mk a)) 0 = _
    rw [Module.Basis.dualBasis_repr, he, hB, mul_one]
  · have hs := serre_duality k 1
    rw [sub_self] at hs
    obtain ⟨e, he⟩ := hs
    obtain ⟨B, hB⟩ := global_one k
    refine ⟨B, B.dualBasis.map e.symm, hB, fun i j a h => ?_⟩
    rw [← he, h, Module.Basis.map_apply, LinearEquiv.apply_symm_apply, Module.Basis.dualBasis_apply_self]
  · have hs := serre_duality k (1 - m)
    rw [sub_sub_cancel] at hs
    obtain ⟨e, -⟩ := hs
    exact eq_top_of_equiv_dual _ _ (global_eq_bot k (by omega)) e

end QOU.BringCanonicalRing
