import MathlibExt.BurnsideDensity
import Mathlib.GroupTheory.Abelianization.Defs
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas

/-!
# Reducible groups of automorphisms of a plane

`V` is a free module of rank two and `H` a group of automorphisms of `V`. A line is *fixed* when
every element of `H` multiplies its vectors by scalars. The scalars do not change under a multiple
of an element of `H`, so these are statements on the image of `H` in the projective group.

* `fixed_iff_triangular`, over a field: a fixed line exists exactly when all elements of `H` are
  upper triangular in one basis.
* `two_fixed_iff_diagonal`, over a field: two fixed lines exist exactly when all elements of `H`
  are diagonal in one basis.
* `exists_characters`, over a commutative ring: in the triangular case the two diagonal entries are
  characters of `H`, equal to `1` on the commutator subgroup. An element of the commutator subgroup
  is unipotent, and any two of them commute.
* `trefoil_pair`, over a commutative ring: if `t² − t + 1 = 0`, the triangular automorphisms
  `x (a, b) = (t a, b)` and `y (a, b) = (t a + b, b)` satisfy `x y x = y x y`, but `x y` is not a scalar
  multiple of `y x`, and no basis makes both diagonal.
* `no_fixed_iff_span`, over an algebraically closed field: there is no fixed line exactly when `H`
  spans all endomorphisms.
-/

namespace MathlibExt.Reducible

open MathlibExt.Burnside

variable {K V : Type*} [CommRing K] [AddCommGroup V] [Module K V]

/-- Every element of `H` multiplies `v` by a scalar. -/
def Fixes (H : Subgroup (V ≃ₗ[K] V)) (v : V) : Prop := ∀ h ∈ H, ∃ t : K, h v = t • v

/-- The elements of `H` are upper triangular in the basis `b`. -/
def Triangular (H : Subgroup (V ≃ₗ[K] V)) (b : Module.Basis (Fin 2) K V) : Prop :=
  ∀ h ∈ H, b.repr (h (b 0)) 1 = 0

/-- The elements of `H` are diagonal in the basis `b`. -/
def Diagonal (H : Subgroup (V ≃ₗ[K] V)) (b : Module.Basis (Fin 2) K V) : Prop :=
  ∀ h ∈ H, b.repr (h (b 0)) 1 = 0 ∧ b.repr (h (b 1)) 0 = 0

theorem expand (b : Module.Basis (Fin 2) K V) (v : V) : v = b.repr v 0 • b 0 + b.repr v 1 • b 1 := by
  conv_lhs => rw [← b.sum_repr v, Fin.sum_univ_two]

theorem Triangular.zero {H : Subgroup (V ≃ₗ[K] V)} {b : Module.Basis (Fin 2) K V}
    (hb : Triangular H b) {h : V ≃ₗ[K] V} (hh : h ∈ H) : h (b 0) = b.repr (h (b 0)) 0 • b 0 := by
  have := expand b (h (b 0))
  rwa [hb h hh, zero_smul, add_zero] at this

theorem fixed_iff_triangular (hK : IsField K) (b₀ : Module.Basis (Fin 2) K V)
    (H : Subgroup (V ≃ₗ[K] V)) :
    (∃ v, v ≠ 0 ∧ Fixes H v) ↔ ∃ b : Module.Basis (Fin 2) K V, Triangular H b := by
  haveI := hK.nontrivial
  constructor
  · rintro ⟨v, hv, h⟩
    obtain ⟨b, hb⟩ : ∃ b : Module.Basis (Fin 2) K V, b 0 = v := by
      letI := hK.toField
      have hd : Module.finrank K V = 2 := by simp [Module.finrank_eq_card_basis b₀]
      haveI : Module.Finite K V := Module.Finite.of_basis b₀
      obtain ⟨w, hw⟩ : ∃ w, w ∉ Submodule.span K {v} := by
        by_contra hc
        push_neg at hc
        have h1 : Submodule.span K {v} = ⊤ := eq_top_iff.2 fun x _ => hc x
        have h2 := finrank_span_singleton (K := K) hv
        rw [h1, finrank_top, hd] at h2
        omega
      have hl : LinearIndependent K ![v, w] := by
        rw [LinearIndependent.pair_iff' hv]
        exact fun a ha => hw (Submodule.mem_span_singleton.2 ⟨a, ha⟩)
      exact ⟨basisOfLinearIndependentOfCardEqFinrank hl (by simp [hd]), by simp⟩
    refine ⟨b, fun g hg => ?_⟩
    obtain ⟨t, ht⟩ := h g hg
    rw [hb, ht, ← hb]
    simp
  · rintro ⟨b, hb⟩
    exact ⟨b 0, b.ne_zero 0, fun h hh => ⟨_, hb.zero hh⟩⟩

theorem two_fixed_iff_diagonal (hK : IsField K) (b₀ : Module.Basis (Fin 2) K V)
    (H : Subgroup (V ≃ₗ[K] V)) :
    (∃ v w, LinearIndependent K ![v, w] ∧ Fixes H v ∧ Fixes H w) ↔
      ∃ b : Module.Basis (Fin 2) K V, Diagonal H b := by
  constructor
  · rintro ⟨v, w, hl, hv, hw⟩
    obtain ⟨b, h0, h1⟩ : ∃ b : Module.Basis (Fin 2) K V, b 0 = v ∧ b 1 = w := by
      letI := hK.toField
      have hd : Module.finrank K V = 2 := by simp [Module.finrank_eq_card_basis b₀]
      haveI : Module.Finite K V := Module.Finite.of_basis b₀
      exact ⟨basisOfLinearIndependentOfCardEqFinrank hl (by simp [hd]), by simp, by simp⟩
    refine ⟨b, fun g hg => ?_⟩
    obtain ⟨t, ht⟩ := hv g hg
    obtain ⟨s, hs⟩ := hw g hg
    rw [h0, h1, ht, hs, ← h0, ← h1]
    simp
  · rintro ⟨b, hb⟩
    refine ⟨b 0, b 1, ?_, fun h hh => ⟨b.repr (h (b 0)) 0, ?_⟩, fun h hh => ⟨b.repr (h (b 1)) 1, ?_⟩⟩
    · convert b.linearIndependent using 1
      funext i; fin_cases i <;> rfl
    · have := expand b (h (b 0))
      rwa [(hb h hh).1, zero_smul, add_zero] at this
    · have := expand b (h (b 1))
      rwa [(hb h hh).2, zero_smul, zero_add] at this

section Characters

variable {H : Subgroup (V ≃ₗ[K] V)} {b : Module.Basis (Fin 2) K V}

/-- The first diagonal entry. -/
noncomputable def chi0 (hb : Triangular H b) : H →* K where
  toFun h := b.repr (h.1 (b 0)) 0
  map_one' := by simp
  map_mul' g h := by
    change b.repr (g.1 (h.1 (b 0))) 0 = _
    conv_lhs => rw [hb.zero h.2]
    simp [mul_comm]

/-- The second diagonal entry. -/
noncomputable def chi1 (hb : Triangular H b) : H →* K where
  toFun h := b.repr (h.1 (b 1)) 1
  map_one' := by simp
  map_mul' g h := by
    change b.repr (g.1 (h.1 (b 1))) 1 = _
    conv_lhs => rw [expand b (h.1 (b 1))]
    simp [hb g.1 g.2, mul_comm]

theorem character_commutator {G : Type*} [Group G] (χ : G →* K) {x : G} (hx : x ∈ commutator G) :
    χ x = 1 := by
  have := Abelianization.commutator_subset_ker χ.toHomUnits hx
  rw [MonoidHom.mem_ker] at this
  simpa using congrArg Units.val this

theorem exists_characters (hb : Triangular H b) :
    ∃ χ₀ χ₁ : H →* K,
      (∀ h : H, h.1 (b 0) = χ₀ h • b 0 ∧ ∃ s : K, h.1 (b 1) = s • b 0 + χ₁ h • b 1) ∧
      (∀ h ∈ commutator H, χ₀ h = 1 ∧ χ₁ h = 1) ∧
      ∀ g ∈ commutator H, ∀ h ∈ commutator H, g * h = h * g := by
  have h0 : ∀ h : H, h.1 (b 0) = chi0 hb h • b 0 := fun h => hb.zero h.2
  have h1 : ∀ h : H, h.1 (b 1) = b.repr (h.1 (b 1)) 0 • b 0 + chi1 hb h • b 1 :=
    fun h => expand b _
  refine ⟨chi0 hb, chi1 hb, fun h => ⟨h0 h, _, h1 h⟩,
    fun h hh => ⟨character_commutator _ hh, character_commutator _ hh⟩, fun g hg h hh => ?_⟩
  have g0 := h0 g
  have g1 := h1 g
  have k0 := h0 h
  have k1 := h1 h
  rw [character_commutator _ hg, one_smul] at g0 g1
  generalize b.repr (g.1 (b 1)) 0 = r at g1
  rw [character_commutator _ hh, one_smul] at k0 k1
  generalize b.repr (h.1 (b 1)) 0 = s at k1
  refine Subtype.ext (LinearEquiv.toLinearMap_injective (b.ext fun i => ?_))
  change g.1 (h.1 (b i)) = h.1 (g.1 (b i))
  match i with
  | 0 => rw [k0, g0, k0]
  | 1 => rw [k1, g1, map_add, map_add, map_smul, map_smul, g0, k0, g1, k1]; abel

end Characters

section Trefoil

/-- `e₀ ↦ t e₀`, `e₁ ↦ s e₀ + e₁`, with `t` a unit. -/
def aff (t : Kˣ) (s : K) : (Fin 2 → K) ≃ₗ[K] (Fin 2 → K) where
  toFun v := ![(t : K) * v 0 + s * v 1, v 1]
  invFun v := ![((t⁻¹ : Kˣ) : K) * (v 0 - s * v 1), v 1]
  map_add' v w := by
    funext i; fin_cases i <;> simp <;> ring
  map_smul' c v := by
    funext i; fin_cases i <;> simp <;> ring
  left_inv v := by
    funext i; fin_cases i <;> simp
  right_inv v := by
    funext i; fin_cases i <;> simp

theorem aff_apply (t : Kˣ) (s : K) (v : Fin 2 → K) : aff t s v = ![(t : K) * v 0 + s * v 1, v 1] := rfl

theorem trefoil_pair [Nontrivial K] {t : K} (ht : t ^ 2 - t + 1 = 0) :
    ∃ x y : (Fin 2 → K) ≃ₗ[K] (Fin 2 → K), (∀ v, x v = ![t * v 0, v 1]) ∧ (∀ v, y v = ![t * v 0 + v 1, v 1]) ∧
      x * y * x = y * x * y ∧ (∀ r : K, ¬ ∀ v, x (y v) = r • y (x v)) ∧ x * y ≠ y * x ∧
      Triangular (Subgroup.closure {x, y}) (Pi.basisFun K (Fin 2)) ∧
      ∀ b : Module.Basis (Fin 2) K (Fin 2 → K), ¬ Diagonal (Subgroup.closure {x, y}) b := by
  let u : Kˣ := ⟨t, 1 - t, by linear_combination -ht, by linear_combination -ht⟩
  have hu : (u : K) = t := rfl
  have hxy : aff u 0 * aff u 1 ≠ aff u 1 * aff u 0 := fun h => by
    have h1 := congrFun (LinearEquiv.congr_fun h ![0, 1]) 0
    simp only [LinearEquiv.mul_apply, aff_apply, hu] at h1
    simp at h1
    rw [h1] at ht
    exact one_ne_zero (by linear_combination ht : (1 : K) = 0)
  have hr : ∀ r : K, ¬ ∀ v, aff u 0 (aff u 1 v) = r • aff u 1 (aff u 0 v) := fun r h => by
    have h0 := congrFun (h ![0, 1]) 0
    have h1 := congrFun (h ![0, 1]) 1
    simp [aff_apply, hu] at h0 h1
    rw [h0, ← h1] at ht
    exact one_ne_zero (by linear_combination ht : (1 : K) = 0)
  refine ⟨aff u 0, aff u 1, fun v => ?_, fun v => ?_, ?_, hr, hxy, ?_, fun b hb => hxy ?_⟩
  · simp [aff_apply, hu]
  · simp [aff_apply, hu]
  · refine LinearEquiv.ext fun v => ?_
    simp only [LinearEquiv.mul_apply, aff_apply, hu]
    funext i
    fin_cases i
    · simp
      linear_combination (-(v 1)) * ht
    · simp
  · -- the line of `e₀` is preserved by the generators, so by the group
    have key : ∀ h ∈ Subgroup.closure {aff u 0, aff u 1}, ∃ r : Kˣ, h ![1, 0] = (r : K) • ![1, 0] := by
      intro h hh
      induction hh using Subgroup.closure_induction with
      | mem g hg =>
        rcases hg with rfl | rfl <;>
        · refine ⟨u, ?_⟩
          rw [aff_apply]
          funext i; fin_cases i <;> simp
      | one => exact ⟨1, by simp⟩
      | mul g h _ _ hg hh =>
        obtain ⟨r, hr⟩ := hg
        obtain ⟨s, hs⟩ := hh
        exact ⟨r * s, by rw [LinearEquiv.mul_apply, hs, map_smul, hr, smul_smul, Units.val_mul, mul_comm]⟩
      | inv g _ hg =>
        obtain ⟨r, hr⟩ := hg
        refine ⟨r⁻¹, ?_⟩
        change g.symm _ = _
        rw [LinearEquiv.symm_apply_eq, map_smul, hr, smul_smul, Units.inv_mul, one_smul]
    intro h hh
    obtain ⟨r, hr⟩ := key h hh
    have h0 : (Pi.basisFun K (Fin 2)) 0 = ![1, 0] := by
      funext i; fin_cases i <;> simp
    rw [h0, hr]
    simp
  · have hx := hb (aff u 0) (Subgroup.subset_closure (by simp))
    have hy := hb (aff u 1) (Subgroup.subset_closure (by simp))
    refine LinearEquiv.toLinearMap_injective (b.ext fun i => ?_)
    change aff u 0 (aff u 1 (b i)) = aff u 1 (aff u 0 (b i))
    have e0 := expand b (aff u 0 (b 0))
    have e1 := expand b (aff u 0 (b 1))
    have f0 := expand b (aff u 1 (b 0))
    have f1 := expand b (aff u 1 (b 1))
    rw [hx.1, zero_smul, add_zero] at e0
    rw [hx.2, zero_smul, zero_add] at e1
    rw [hy.1, zero_smul, add_zero] at f0
    rw [hy.2, zero_smul, zero_add] at f1
    generalize b.repr (aff u 0 (b 0)) 0 = r0 at e0
    generalize b.repr (aff u 0 (b 1)) 1 = r1 at e1
    generalize b.repr (aff u 1 (b 0)) 0 = s0 at f0
    generalize b.repr (aff u 1 (b 1)) 1 = s1 at f1
    match i with
    | 0 => rw [f0, e0, map_smul, map_smul, f0, e0, smul_comm]
    | 1 => rw [f1, e1, map_smul, map_smul, f1, e1, smul_comm]

end Trefoil

/-- `H` as a monoid of endomorphisms. -/
def endMonoid (H : Subgroup (V ≃ₗ[K] V)) : Submonoid (Module.End K V) where
  carrier := {f | ∃ h ∈ H, (h : V →ₗ[K] V) = f}
  one_mem' := ⟨1, one_mem _, rfl⟩
  mul_mem' := by
    rintro _ _ ⟨g, hg, rfl⟩ ⟨h, hh, rfl⟩
    exact ⟨g * h, mul_mem hg hh, rfl⟩

/-- **Burnside's theorem for a group**, in any finite dimension. -/
theorem span_of_irreducible (hK : IsField K) (hc : @IsAlgClosed K hK.toField) [Module.Finite K V]
    (H : Subgroup (V ≃ₗ[K] V)) (hV : ∃ v : V, v ≠ 0)
    (hH : ∀ W : Submodule K V, (∀ h ∈ H, ∀ v ∈ W, h v ∈ W) → W = ⊥ ∨ W = ⊤) :
    Submodule.span K {f : Module.End K V | ∃ h ∈ H, (h : V →ₗ[K] V) = f} = ⊤ :=
  span_eq_top hK hc (endMonoid H) ⟨hV, fun W hW => hH W fun h hh v hv => hW _ ⟨h, hh, rfl⟩ v hv⟩

theorem no_fixed_iff_span (hK : IsField K) (hc : @IsAlgClosed K hK.toField)
    (b₀ : Module.Basis (Fin 2) K V) (H : Subgroup (V ≃ₗ[K] V)) :
    (¬ ∃ v, v ≠ 0 ∧ Fixes H v) ↔
      Submodule.span K {f : Module.End K V | ∃ h ∈ H, (h : V →ₗ[K] V) = f} = ⊤ := by
  haveI := hK.nontrivial
  constructor
  · intro hf
    haveI : Module.Finite K V := Module.Finite.of_basis b₀
    refine span_of_irreducible hK hc H ⟨b₀ 0, b₀.ne_zero 0⟩ fun W hW => ?_
    by_contra hn
    push_neg at hn
    apply hf
    letI := hK.toField
    have hd : Module.finrank K V = 2 := by simp [Module.finrank_eq_card_basis b₀]
    have h1 : Module.finrank K W = 1 := by
      have h2 := Submodule.finrank_lt (K := K) (V := V) (lt_top_iff_ne_top.2 hn.2).ne
      have h3 : Module.finrank K W ≠ 0 := fun h => hn.1 (Submodule.finrank_eq_zero.1 h)
      omega
    obtain ⟨⟨v, hv⟩, h0, h2⟩ := finrank_eq_one_iff'.1 h1
    refine ⟨v, fun h => h0 (Subtype.ext h), fun h hh => ?_⟩
    obtain ⟨t, ht⟩ := h2 ⟨h v, hW h hh v hv⟩
    exact ⟨t, (congrArg Subtype.val ht).symm⟩
  · rintro hs ⟨v, hv, hf⟩
    obtain ⟨b, hb⟩ := (fixed_iff_triangular hK b₀ H).1 ⟨v, hv, hf⟩
    -- the endomorphism that exchanges the two basis vectors is not triangular
    have key : ∀ f ∈ Submodule.span K {f : Module.End K V | ∃ h ∈ H, (h : V →ₗ[K] V) = f},
        b.repr (f (b 0)) 1 = 0 := by
      intro f hf
      induction hf using Submodule.span_induction with
      | mem f hf => obtain ⟨h, hh, rfl⟩ := hf; exact hb h hh
      | zero => simp
      | add f g _ _ hf hg => simp [hf, hg]
      | smul t f _ hf => simp [hf]
    have := key (b.constr K fun _ => b 1) (hs ▸ Submodule.mem_top)
    simp at this

end MathlibExt.Reducible
