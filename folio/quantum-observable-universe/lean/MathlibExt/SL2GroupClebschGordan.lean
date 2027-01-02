import MathlibExt.SL2BinaryForms
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots

/-!
# Clebsch–Gordan for the group, and simplicity of `V(n)` under the unitary elements

* `SL2.clebsch_gordan`: `V(m) ⊗ V(n) ≅ ⊕_{k ≤ min(m,n)} V(m+n−2k)` as representations of the group
  `SL₂(K)`, and for `m = n` the swap is `(−1)^k` on the summand `V(2m−2k)`.
* `SL2.sym2_adjoint_iso`: `Sym²(V(2)) ≅ V(0) ⊕ V(4)` as representations of the group.
* `SL2.unitary K`: for a field with an involution, the subgroup of the elements with `d = ā` and
  `c = −b̄`. For `K = ℂ` it is `SU(2)`.
* `SL2.eq_bot_or_top_of_unitary_stable`: a subspace of `V(n)` stable under `unitary K` is `0` or
  everything, as soon as `K` has a primitive `(2n+2)`-th root of unity `ω` with `ω ω̄ = 1`.

The first two are the theorems of `MathlibExt.Sl2LieClebschGordan` and `MathlibExt.Sl2SymSquareSpinOne`
for the Lie algebra, carried to the group by `Integrates.intertwines`. The last one is direct: the
diagonal elements separate the weights, and one rotation, by `(3/5, 4/5)`, joins them.

## Base ring (§7c)

A field of characteristic `0`, as in `MathlibExt.SL2BinaryForms`.

-- Ref: [fulton-harris1991] Fulton, Harris, "Representation Theory", Lecture 11
-/

set_option autoImplicit false

open TensorProduct Sl2Mod

namespace SL2

variable {K : Type*} [Field K] [CharZero K]

lemma unitsUpTo (B : ℕ) : UnitsUpTo K B := fun k hk _ =>
  isUnit_iff_ne_zero.2 (by exact_mod_cast hk.ne')

/-- **Clebsch–Gordan for the group.** `V(m) ⊗ V(n) ≅ ⊕_{k ≤ min(m,n)} V(m+n−2k)` as
representations of `SL₂(K)`. When `m = n`, the swap of the two factors acts on the summand
`V(2m−2k)` by `(−1)^k`: it lies in the symmetric square for even `k` and in the alternating square
for odd `k`. -/
theorem clebsch_gordan (m n : ℕ) :
    (∃ Φ : CGDom K m n ≃ₗ[K] (Fin (m + 1) → K) ⊗[K] (Fin (n + 1) → K),
      ∀ g y, Φ (Integrates.repPi (fun k : Fin (min m n + 1) => repV (m + n - 2 * k.val)) g y) =
        (repV m).tprod (repV n) g (Φ y)) ∧
    ∃ Φ : CGDom K m m ≃ₗ[K] (Fin (m + 1) → K) ⊗[K] (Fin (m + 1) → K),
      (∀ g y, Φ (Integrates.repPi (fun k : Fin (min m m + 1) => repV (m + m - 2 * k.val)) g y) =
        (repV m).tprod (repV m) g (Φ y)) ∧
      ∀ (k : Fin (min m m + 1)) (v : Fin (m + m - 2 * k.val + 1) → K),
        TensorProduct.comm K _ _ (Φ (Pi.single k v)) = (-1 : K) ^ k.val • Φ (Pi.single k v) := by
  have key : ∀ n, ∃ Φ : CGDom K m n ≃ₗ[K] (Fin (m + 1) → K) ⊗[K] (Fin (n + 1) → K),
      (∀ g y, Φ (Integrates.repPi (fun k : Fin (min m n + 1) => repV (m + n - 2 * k.val)) g y) =
        (repV m).tprod (repV n) g (Φ y)) ∧ ∀ y, Φ y = cgMap K m n y := by
    intro n
    obtain ⟨⟨Φ, hΦ, hy⟩, -⟩ := su2_clebsch_gordan (R := K) m n (unitsUpTo _)
    exact ⟨Φ, fun g y => (Integrates.pi fun k : Fin (min m n + 1) =>
      integrates_repV (K := K) (m + n - 2 * k.val)).intertwines
        ((integrates_repV m).tensor (integrates_repV n)) hΦ g y, hy⟩
  refine ⟨(key n).imp fun _ h => h.1, ?_⟩
  obtain ⟨Φ, hΦ, hy⟩ := key m
  refine ⟨Φ, hΦ, fun k v => ?_⟩
  have : Φ (Pi.single k v) = cgIncl K m m k.val v := by
    rw [hy, cgMap_apply, Finset.sum_eq_single k (fun j _ hj => by
      rw [Pi.single_eq_of_ne hj, map_zero]) (by simp), Pi.single_eq_same]
  rw [this]
  exact comm_cgIncl m k.val (by have := k.isLt; omega) v

section Maps

variable {M N P : Type*} [AddCommGroup M] [Module K M] [AddCommGroup N] [Module K N]
  [AddCommGroup P] [Module K P]

omit [CharZero K]

lemma intertwines_comp {ρ : Rep K M} {σ : Rep K N} {τ : Rep K P} {φ : M →ₗ[K] N} {ψ : N →ₗ[K] P}
    (h : Intertwines ρ σ φ) (h' : Intertwines σ τ ψ) : Intertwines ρ τ (ψ ∘ₗ φ) :=
  ⟨by rw [LinearMap.comp_assoc, h.e, ← LinearMap.comp_assoc, h'.e, LinearMap.comp_assoc],
    by rw [LinearMap.comp_assoc, h.f, ← LinearMap.comp_assoc, h'.f, LinearMap.comp_assoc],
    by rw [LinearMap.comp_assoc, h.h, ← LinearMap.comp_assoc, h'.h, LinearMap.comp_assoc]⟩

lemma intertwines_inl (ρ : Rep K M) (σ : Rep K N) :
    Intertwines ρ (ρ.prod σ) (LinearMap.inl K M N) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext x <;> simp

lemma intertwines_inr (ρ : Rep K M) (σ : Rep K N) :
    Intertwines σ (ρ.prod σ) (LinearMap.inr K M N) := by
  refine ⟨?_, ?_, ?_⟩ <;> ext x <;> simp

lemma intertwines_subtype : Intertwines (symRep K) ((V 2).tensor (V 2)) (symSq K).subtype :=
  ⟨rfl, rfl, rfl⟩

end Maps

/-- **`Sym²(V(2)) ≅ V(0) ⊕ V(4)` for the group**: the symmetric tensors in `V(2) ⊗ V(2)` are stable
under `SL₂(K)`, and isomorphic to `V(0) ⊕ V(4)` by a map that commutes with the group. -/
theorem sym2_adjoint_iso :
    (∀ (g : SL2 K), ∀ x ∈ symSq K, (repV 2).tprod (repV 2) g x ∈ symSq K) ∧
    ∃ Θ : ((Fin 1 → K) × (Fin 5 → K)) ≃ₗ[K] symSq K, ∀ (g : SL2 K) y,
      (Θ (repV 0 g y.1, repV 4 g y.2) : (Fin 3 → K) ⊗[K] (Fin 3 → K)) =
        (repV 2).tprod (repV 2) g (Θ y) := by
  have hT := (integrates_repV (K := K) 2).tensor (integrates_repV (K := K) 2)
  refine ⟨fun g x hx => hT.mem_of_stable (p := symSq K) (fun x hx =>
    ⟨symSq_stable _ (tensor_comm_intertwines (V 2)).e x hx,
      symSq_stable _ (tensor_comm_intertwines (V 2)).f x hx,
      symSq_stable _ (tensor_comm_intertwines (V 2)).h x hx⟩) g hx, ?_⟩
  obtain ⟨Θ, hΘ⟩ := Sl2Mod.sym2_adjoint_iso (R := K) (isUnit_iff_ne_zero.2 (by norm_num))
  refine ⟨Θ, fun g y => ?_⟩
  have h0 := intertwines_comp (intertwines_comp (intertwines_inl (V 0) (V 4)) hΘ)
    (intertwines_subtype (K := K))
  have h4 := intertwines_comp (intertwines_comp (intertwines_inr (V 0) (V 4)) hΘ)
    (intertwines_subtype (K := K))
  have e0 := (integrates_repV (K := K) 0).intertwines hT h0 g y.1
  have e4 := (integrates_repV (K := K) 4).intertwines hT h4 g y.2
  have hs : ∀ (a : Fin 1 → K) (b : Fin 5 → K), (Θ (a, b) : (Fin 3 → K) ⊗[K] (Fin 3 → K)) =
      Θ (a, 0) + Θ (0, b) := fun a b => by
    have := congrArg Subtype.val (Θ.toLinearMap.map_add (a, 0) (0, b))
    rw [Prod.mk_add_mk, add_zero, zero_add] at this
    exact this
  refine (hs _ _).trans (Eq.trans ?_ (congrArg _ (hs y.1 y.2)).symm)
  exact (congrArg₂ (· + ·) e0 e4).trans (map_add _ _ _).symm

section Unitary

variable [StarRing K]

variable (K) in
/-- The unitary elements of `SL₂(K)`, for a field with an involution: `d = ā` and `c = −b̄`. For
`K = ℂ` with complex conjugation this is `SU(2)`. -/
def unitary : Subgroup (SL2 K) where
  carrier := {g | g.d = star g.a ∧ g.c = -star g.b}
  one_mem' := by simp
  mul_mem' := by
    rintro g h ⟨h1, h2⟩ ⟨h3, h4⟩
    refine ⟨?_, ?_⟩ <;> simp only [mul_a, mul_b, mul_c, mul_d, h1, h2, h3, h4, star_add, star_mul',
      star_neg, star_star] <;> ring
  inv_mem' := by
    rintro g ⟨h1, h2⟩
    refine ⟨?_, ?_⟩ <;> simp [h1, h2]

/-- The diagonal element `(ω, ω̄)`. -/
def diagU (ω : K) (h : ω * star ω = 1) : SL2 K := ⟨ω, 0, 0, star ω, by simpa using h⟩

/-- The rotation by `(3/5, 4/5)`. -/
def rot : SL2 K := ⟨3 / 5, 4 / 5, -(4 / 5), 3 / 5, by norm_num⟩

omit [CharZero K] in
lemma diagU_mem (ω : K) (h : ω * star ω = 1) : diagU ω h ∈ unitary K := by
  simp [diagU, unitary]

lemma rot_mem : (rot : SL2 K) ∈ unitary K := by
  simp [rot, unitary]

lemma repV_diagU (n : ℕ) (ω : K) (h : ω * star ω = 1) (c : Fin (n + 1) → K) (i : Fin (n + 1)) :
    repV n (diagU ω h) c i = ω ^ (n - i.val) * star ω ^ i.val * c i := by
  have : repV n (diagU ω h) c = fun i => ω ^ (n - i.val) * star ω ^ i.val * c i := by
    apply form_injective n
    rw [form_repV]
    funext z
    rw [subst_apply, form_apply, form_apply]
    refine Finset.sum_congr rfl fun i _ => ?_
    simp only [diagU, zero_mul, add_zero, zero_add, mul_pow]
    ring
  rw [this]

omit [CharZero K] in
lemma weight_ne {n : ℕ} {ω : K} (h : ω * star ω = 1) (hω : IsPrimitiveRoot ω (2 * n + 2))
    {i j : Fin (n + 1)} (hij : i ≠ j) :
    ω ^ (n - i.val) * star ω ^ i.val ≠ ω ^ (n - j.val) * star ω ^ j.val := by
  have h0 : ω ≠ 0 := left_ne_zero_of_mul_eq_one h
  intro e
  have hs : ∀ i : Fin (n + 1), ω ^ (n + 1) * (ω ^ (n - i.val) * star ω ^ i.val) =
      ω ^ (2 * n + 1 - 2 * i.val) := by
    intro i
    have h1 : ω ^ i.val * star ω ^ i.val = 1 := by rw [← mul_pow, h, one_pow]
    calc _ = ω ^ (n + 1 + (n - i.val)) * star ω ^ i.val := by rw [pow_add]; ring
      _ = ω ^ (2 * n + 1 - 2 * i.val) * (ω ^ i.val * star ω ^ i.val) := by
        rw [← mul_assoc, ← pow_add]; congr 2; omega
      _ = _ := by rw [h1, mul_one]
  have := congrArg (ω ^ (n + 1) * ·) e
  simp only [hs] at this
  have := hω.pow_inj (by omega) (by omega) this
  exact hij (Fin.ext (by omega))

/-- A subspace stable under the diagonal element contains the weight components of its vectors. -/
lemma single_mem {n : ℕ} {ω : K} (h : ω * star ω = 1) (hω : IsPrimitiveRoot ω (2 * n + 2))
    {p : Submodule K (Fin (n + 1) → K)} (hp : ∀ x ∈ p, repV n (diagU ω h) x ∈ p)
    {x : Fin (n + 1) → K} (hx : x ∈ p) {i : Fin (n + 1)} (hi : x i ≠ 0) :
    (Pi.single i 1 : Fin (n + 1) → K) ∈ p := by
  set l : Fin (n + 1) → K := fun i => ω ^ (n - i.val) * star ω ^ i.val with hl
  have key : ∀ S : Finset (Fin (n + 1)), (fun i => (∏ j ∈ S, (l i - l j)) * x i) ∈ p := by
    intro S
    induction S using Finset.induction_on with
    | empty => simpa using hx
    | insert a S ha ih =>
      convert p.sub_mem (hp _ ih) (p.smul_mem (l a) ih) using 1
      funext i
      rw [Finset.prod_insert ha, Pi.sub_apply, repV_diagU, Pi.smul_apply, smul_eq_mul]
      ring
  have h1 := key (Finset.univ.erase i)
  have h2 : (∏ j ∈ Finset.univ.erase i, (l i - l j)) * x i ≠ 0 :=
    mul_ne_zero (Finset.prod_ne_zero_iff.2 fun j hj =>
      sub_ne_zero.2 (weight_ne h hω (Finset.ne_of_mem_erase hj).symm)) hi
  convert p.smul_mem ((∏ j ∈ Finset.univ.erase i, (l i - l j)) * x i)⁻¹ h1 using 1
  funext k
  by_cases hk : k = i
  · subst hk; simp only [Pi.single_eq_same, Pi.smul_apply, smul_eq_mul]
    rw [inv_mul_cancel₀ h2]
  · have h3 : ∏ j ∈ Finset.univ.erase i, (l k - l j) = 0 :=
      Finset.prod_eq_zero (Finset.mem_erase.2 ⟨hk, Finset.mem_univ k⟩) (sub_self (l k))
    rw [Pi.single_eq_of_ne hk, Pi.smul_apply, h3, zero_mul, smul_zero]

/-- **`V(n)` is simple under the unitary elements**: a subspace stable under them is `0` or all of
`V(n)`. -/
theorem eq_bot_or_top_of_unitary_stable {n : ℕ} {ω : K} (h : ω * star ω = 1)
    (hω : IsPrimitiveRoot ω (2 * n + 2)) (p : Submodule K (Fin (n + 1) → K))
    (hp : ∀ g ∈ unitary K, ∀ x ∈ p, repV n g x ∈ p) : p = ⊥ ∨ p = ⊤ := by
  rw [or_iff_not_imp_left]
  intro hne
  obtain ⟨x, hx, hx0⟩ := Submodule.exists_mem_ne_zero_of_ne_bot hne
  obtain ⟨i, hi⟩ := Function.ne_iff.1 hx0
  have hd := fun x hx => hp _ (diagU_mem ω h) x hx
  have hr := fun x hx => hp _ rot_mem x hx
  have hvi := single_mem h hω hd hx hi
  have h0 : (Pi.single 0 1 : Fin (n + 1) → K) ∈ p := by
    refine single_mem h hω hd (hr _ hvi) (i := 0) ?_
    have hv : (Pi.single i 1 : Fin (n + 1) → K) = vn K n i := by
      rw [vn, dif_pos (by omega : i.val ≤ n)]
    have hc : (n.choose i : K) ≠ 0 := by exact_mod_cast (Nat.choose_pos (by omega)).ne'
    rw [repV_zero, hv, form_vn]
    refine mul_ne_zero hc (mul_ne_zero (pow_ne_zero _ ?_) (pow_ne_zero _ ?_)) <;> norm_num [rot]
  have hall : ∀ j, (Pi.single j 1 : Fin (n + 1) → K) ∈ p := by
    intro j
    refine single_mem h hω hd (hr _ h0) ?_
    have hv : (Pi.single 0 1 : Fin (n + 1) → K) = vn K n 0 := by
      rw [vn, dif_pos (Nat.zero_le n)]; rfl
    rw [hv, repV_vn_zero]
    refine mul_ne_zero (pow_ne_zero _ ?_) (pow_ne_zero _ ?_) <;> norm_num [rot]
  rw [eq_top_iff]
  intro y _
  rw [← Finset.univ_sum_single y]
  refine p.sum_mem fun j _ => ?_
  have := p.smul_mem (y j) (hall j)
  rwa [← Pi.single_smul, smul_eq_mul, mul_one] at this

/-- **`Sym²(V_1) ≅ V_0 ⊕ V_2` for the unitary group** (for `K = ℂ`, `SU(2)` itself): the symmetric
tensors of `V_1 ⊗ V_1` are stable under every unitary `g`, and isomorphic to `V_0 ⊕ V_2` by a map
that commutes with every unitary `g`. The restriction of `sym2_adjoint_iso` to `unitary K`. -/
theorem unitary_sym2_adjoint :
    (∀ g ∈ unitary K, ∀ x ∈ symSq K, (repV 2).tprod (repV 2) g x ∈ symSq K) ∧
    ∃ Θ : ((Fin 1 → K) × (Fin 5 → K)) ≃ₗ[K] symSq K, ∀ g ∈ unitary K, ∀ y,
      (Θ (repV 0 g y.1, repV 4 g y.2) : (Fin 3 → K) ⊗[K] (Fin 3 → K)) =
        (repV 2).tprod (repV 2) g (Θ y) := by
  obtain ⟨h, Θ, hΘ⟩ := sym2_adjoint_iso (K := K)
  exact ⟨fun g _ => h g, Θ, fun g _ => hΘ g⟩

end Unitary

end SL2
