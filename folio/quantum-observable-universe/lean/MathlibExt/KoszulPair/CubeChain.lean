import MathlibExt.VolumeFormChain
import Mathlib.LinearAlgebra.TensorProduct.Basis
import Mathlib.Data.Finsupp.Order
import Mathlib.Algebra.Order.Antidiag.Finsupp

/-!
# A chain with a monomial basis is exact

Let a chain of parts `B t` and partials `P j` have bases `β m`, `m` the exponents of degree `t`, and `u I`, `I` the
sets of `j` letters, over a commutative ring, with

`d (β m ⊗ u I) = ∑_{i ∈ I} c m I i • β (m + e_i) ⊗ u (I \ i)`,

units `c m I i`, and the two orders of removing two letters cancelling. Then the chain is exact
(`exact_of_monomial`). The contraction puts back the least letter of `m` and `I`. No number is inverted besides the
given units, so the result holds at every root of unity.
-/

set_option autoImplicit false

namespace MathlibExt.RegularRank

open TensorProduct Module Finset

variable {K : Type*} [CommRing K] {k : ℕ}

/-- The exponents of degree `t`. -/
abbrev Expo (k t : ℕ) := {m : Fin k →₀ ℕ // m.degree = t}

/-- The sets of `j` letters. -/
abbrev Letters (k j : ℕ) := {I : Finset (Fin k) // I.card = j}

/-- Combinations of pairs of an exponent and a set of letters. -/
abbrev Cube (K : Type*) [CommRing K] (k : ℕ) := (Fin k →₀ ℕ) × Finset (Fin k) →₀ K

open Finsupp (single)

section Cube

variable (c : (Fin k →₀ ℕ) → Finset (Fin k) → Fin k → Kˣ)

/-- The map on pairs: each letter of `I` in turn goes over to the exponent. -/
noncomputable def cubeD : Cube K k →ₗ[K] Cube K k :=
  Finsupp.linearCombination K fun p => ∑ i ∈ p.2, single (p.1 + single i 1, p.2.erase i) (c p.1 p.2 i : K)

theorem cubeD_single (m : Fin k →₀ ℕ) (I : Finset (Fin k)) :
    cubeD c (single (m, I) 1) = ∑ i ∈ I, single (m + single i 1, I.erase i) (c m I i : K) := by
  simp [cubeD]

/-- The letters that occur. -/
def letters (p : (Fin k →₀ ℕ) × Finset (Fin k)) : Finset (Fin k) := p.1.support ∪ p.2

theorem letters_move {m : Fin k →₀ ℕ} {I : Finset (Fin k)} {i : Fin k} (hi : i ∈ I) :
    letters (m + single i 1, I.erase i) = letters (m, I) := by
  ext l
  by_cases h : l = i
  · subst h; simp [letters, hi]
  · simp [letters, h]

open Classical in
/-- The contraction puts one letter back, always the same for the same letters. -/
noncomputable def cubeH : Cube K k →ₗ[K] Cube K k :=
  Finsupp.linearCombination K fun p =>
    if h : (letters p).Nonempty then
      if h.choose ∈ p.2 then 0
      else single (p.1 - single h.choose 1, insert h.choose p.2)
        ((c (p.1 - single h.choose 1) (insert h.choose p.2) h.choose)⁻¹ : Kˣ).val
    else 0

/-- One letter for each nonempty set. -/
noncomputable def pick (S : Finset (Fin k)) (h : S.Nonempty) : Fin k := h.choose

theorem cubeH_mem {m : Fin k →₀ ℕ} {I : Finset (Fin k)} (h : (letters (m, I)).Nonempty)
    (hi : pick _ h ∈ I) : cubeH c (single (m, I) 1) = 0 := by
  have hi' : h.choose ∈ I := hi
  simp [cubeH, h, hi']

theorem cubeH_notMem {m : Fin k →₀ ℕ} {I : Finset (Fin k)} (h : (letters (m, I)).Nonempty)
    (hi : pick _ h ∉ I) : cubeH c (single (m, I) 1) = single (m - single (pick _ h) 1, insert (pick _ h) I)
      ((c (m - single (pick _ h) 1) (insert (pick _ h) I) (pick _ h))⁻¹ : Kˣ).val := by
  have hi' : h.choose ∉ I := hi
  simp [cubeH, h, hi', pick]

/-- The value of the contraction, when its letter is known. -/
theorem cubeH_add {m : Fin k →₀ ℕ} {I : Finset (Fin k)} {l : Fin k} (h : (letters (m + single l 1, I)).Nonempty)
    (hl : pick _ h = l) (hi : l ∉ I) : cubeH c (single (m + single l 1, I) 1) =
      single (m, insert l I) ((c m (insert l I) l)⁻¹ : Kˣ).val := by
  rw [cubeH_notMem c h (by rwa [hl]), hl, add_tsub_cancel_right]

theorem smul_eq_single_one (p : (Fin k →₀ ℕ) × Finset (Fin k)) (r : K) :
    (single p r : Cube K k) = r • single p 1 := by simp

/-- The two orders of moving two letters cancel. -/
def Cancels : Prop := ∀ m I i l, i ∈ I → l ∈ I → i ≠ l →
  (c m I i : K) * c (m + single i 1) (I.erase i) l + c m I l * c (m + single l 1) (I.erase l) i = 0

variable {c}

theorem cubeD_cubeD (hc : Cancels c) (z : Cube K k) : cubeD c (cubeD c z) = 0 := by
  suffices h : cubeD c ∘ₗ cubeD c = 0 from LinearMap.congr_fun h z
  refine Finsupp.lhom_ext' fun ⟨m, I⟩ => LinearMap.ext_ring ?_
  change cubeD c (cubeD c (single (m, I) 1)) = 0
  have e : cubeD c (cubeD c (single (m, I) 1)) = ∑ i ∈ I, ∑ l ∈ I.erase i,
      (single (m + single i 1 + single l 1, (I.erase i).erase l)
        ((c m I i : K) * c (m + single i 1) (I.erase i) l) : Cube K k) := by
    rw [cubeD_single, map_sum]
    refine sum_congr rfl fun i _ => ?_
    rw [smul_eq_single_one, map_smul, cubeD_single, smul_sum]
    exact sum_congr rfl fun l _ => by rw [Finsupp.smul_single, smul_eq_mul]
  rw [e, sum_sigma']
  refine sum_involution (fun p _ => ⟨p.2, p.1⟩) (fun ⟨i, l⟩ hp => ?_) (fun ⟨i, l⟩ hp _ h => ?_)
    (fun ⟨i, l⟩ hp => ?_) (fun ⟨i, l⟩ _ => rfl)
  · simp only [mem_sigma, mem_erase] at hp
    have h1 : m + single l 1 + single i 1 = m + single i 1 + single l 1 := by abel
    change single _ _ + single _ _ = (0 : Cube K k)
    rw [h1, erase_right_comm (a := l), ← Finsupp.single_add, hc m I i l hp.1 hp.2.2 (Ne.symm hp.2.1),
      Finsupp.single_zero]
  · simp only [mem_sigma, mem_erase] at hp
    exact hp.2.1 (congrArg Sigma.fst h)
  · simp only [mem_sigma, mem_erase] at hp ⊢
    exact ⟨hp.2.2, Ne.symm hp.2.1, hp.1⟩

/-- **The contraction**: `d h + h d = 1` wherever a letter occurs. -/
theorem cube_homotopy (hc : Cancels c) {m : Fin k →₀ ℕ} {I : Finset (Fin k)} (h : (letters (m, I)).Nonempty) :
    cubeD c (cubeH c (single (m, I) 1)) + cubeH c (cubeD c (single (m, I) 1)) = single (m, I) 1 := by
  have hp : pick _ h ∈ letters (m, I) := h.choose_spec
  have same : ∀ {n : Fin k →₀ ℕ} {J : Finset (Fin k)} (e : letters (n, J) = letters (m, I)),
      pick _ (e ▸ h : (letters (n, J)).Nonempty) = pick _ h := fun e => by congr 1
  generalize hl : pick _ h = l at hp same
  have dsum : cubeH c (cubeD c (single (m, I) 1)) =
      ∑ i ∈ I, (c m I i : K) • cubeH c (single (m + single i 1, I.erase i) 1) := by
    rw [cubeD_single, map_sum]
    exact sum_congr rfl fun i _ => by rw [smul_eq_single_one, map_smul]
  by_cases hi : l ∈ I
  · rw [cubeH_mem c h (by rwa [hl]), map_zero, zero_add, dsum, sum_eq_single_of_mem l hi fun i hI hil => ?_]
    · rw [cubeH_add c _ (same (letters_move hi)) (notMem_erase l I), insert_erase hi, Finsupp.smul_single, smul_eq_mul,
        Units.mul_inv]
    · rw [cubeH_mem c _ (by rw [same (letters_move hI)]; exact mem_erase.2 ⟨Ne.symm hil, hi⟩), smul_zero]
  · obtain ⟨n, rfl⟩ : ∃ n, m = n + single l 1 := by
      have : l ∈ m.support := by simpa [letters, hi] using hp
      refine ⟨m - single l 1, (tsub_add_cancel_of_le ?_).symm⟩
      rw [Finsupp.single_le_iff]
      exact Nat.one_le_iff_ne_zero.2 (Finsupp.mem_support_iff.1 this)
    rw [cubeH_add c h hl hi, smul_eq_single_one, map_smul, cubeD_single, sum_insert hi, erase_insert hi, smul_add,
      Finsupp.smul_single, smul_eq_mul, Units.inv_mul, add_assoc, add_eq_left, dsum, smul_sum, ← sum_add_distrib]
    refine sum_eq_zero fun i hI => ?_
    have hil : i ≠ l := fun e => hi (e ▸ hI)
    have e1 : n + single l 1 + single i 1 = n + single i 1 + single l 1 := by abel
    have h1 : letters (n + single i 1 + single l 1, I.erase i) = letters (n + single l 1, I) := by
      rw [← e1]; exact letters_move hI
    rw [e1, cubeH_add c _ (same h1) fun h => hi (mem_of_mem_erase h), erase_insert_of_ne (Ne.symm hil),
      Finsupp.smul_single, Finsupp.smul_single, ← Finsupp.single_add, smul_eq_mul, smul_eq_mul]
    have h2 := hc n (insert l I) i l (mem_insert_of_mem hI) (mem_insert_self l I) hil
    rw [erase_insert hi, erase_insert_of_ne (Ne.symm hil)] at h2
    have u1 := Units.inv_mul (c n (insert l I) l)
    have u2 := Units.mul_inv (c (n + single i 1) (insert l (I.erase i)) l)
    refine (congrArg _ ?_).trans (Finsupp.single_zero _)
    linear_combination (((c n (insert l I) l)⁻¹ : Kˣ).val *
      ((c (n + single i 1) (insert l (I.erase i)) l)⁻¹ : Kˣ).val) * h2 -
      (((c n (insert l I) l)⁻¹ : Kˣ).val * (c n (insert l I) i : K)) * u2 -
      ((c (n + single l 1) I i : K) * ((c (n + single i 1) (insert l (I.erase i)) l)⁻¹ : Kˣ).val) * u1

theorem cubeH_zero (I : Finset (Fin k)) : cubeH c (single (0, I) 1) = 0 := by
  by_cases h : (letters (0, I)).Nonempty
  · refine cubeH_mem c h ?_
    have : pick _ h ∈ letters (0, I) := h.choose_spec
    simpa [letters] using this
  · simp [cubeH, h]

end Cube

/-! ### From the pairs to a chain -/

section Chain

variable {V : Type*} [AddCommGroup V] [Module K V] {X : Chain K V}
  (bB : ∀ t, Basis (Expo k t) K (X.B t)) (bP : ∀ j, Basis (Letters k j) K (X.P j))

/-- A term of the chain, in pairs. -/
noncomputable def toCube (t j : ℕ) : X.B t ⊗[K] X.P j →ₗ[K] Cube K k :=
  Finsupp.lmapDomain K K (fun p : Expo k t × Letters k j => (p.1.1, p.2.1)) ∘ₗ
    ((bB t).tensorProduct (bP j)).repr.toLinearMap

theorem toCube_tmul {t j : ℕ} (m : Expo k t) (I : Letters k j) :
    toCube bB bP t j (bB t m ⊗ₜ bP j I) = single (m.1, I.1) 1 := by
  rw [← Basis.tensorProduct_apply]
  simp only [toCube, LinearMap.comp_apply, LinearEquiv.coe_coe, Basis.repr_self, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single]

theorem toCube_injective (t j : ℕ) : Function.Injective (toCube bB bP t j) := by
  refine (Finsupp.mapDomain_injective fun p p' h => ?_).comp (LinearEquiv.injective _)
  exact Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))

/-- Two maps on a term agree if they agree on the basis. -/
theorem tensor_ext {t j : ℕ} {M : Type*} [AddCommGroup M] [Module K M] {f g : X.B t ⊗[K] X.P j →ₗ[K] M}
    (h : ∀ m I, f (bB t m ⊗ₜ bP j I) = g (bB t m ⊗ₜ bP j I)) : f = g :=
  ((bB t).tensorProduct (bP j)).ext fun p => by rw [Basis.tensorProduct_apply]; exact h _ _

variable {bB bP} {c : (Fin k →₀ ℕ) → Finset (Fin k) → Fin k → Kˣ}

/-- The contraction goes one step back in the chain. -/
theorem cubeH_mem_range {t j : ℕ} (z : X.B (t + 1) ⊗[K] X.P j) :
    cubeH c (toCube bB bP (t + 1) j z) ∈ LinearMap.range (toCube bB bP t (j + 1)) := by
  suffices h : ⊤ ≤ (LinearMap.range (toCube bB bP t (j + 1))).comap (cubeH c ∘ₗ toCube bB bP (t + 1) j) from
    h (Submodule.mem_top (x := z))
  rw [← ((bB (t + 1)).tensorProduct (bP j)).span_eq, Submodule.span_le]
  rintro _ ⟨⟨⟨m, hm⟩, ⟨I, hI⟩⟩, rfl⟩
  rw [Basis.tensorProduct_apply]
  change cubeH c (toCube bB bP (t + 1) j _) ∈ LinearMap.range (toCube bB bP t (j + 1))
  rw [toCube_tmul]
  have hne : (letters (m, I)).Nonempty := by
    have : m ≠ 0 := by rintro rfl; simp at hm
    obtain ⟨i, hi⟩ := Finsupp.support_nonempty_iff.2 this
    exact ⟨i, by simp only [letters, mem_union]; exact Or.inl hi⟩
  by_cases hl : pick _ hne ∈ I
  · rw [cubeH_mem c hne hl]; exact Submodule.zero_mem _
  · rw [cubeH_notMem c hne hl, smul_eq_single_one]
    refine Submodule.smul_mem _ _ ?_
    have hs : pick _ hne ∈ letters (m, I) := hne.choose_spec
    have hle : single (pick _ hne) 1 ≤ m := by
      rw [Finsupp.single_le_iff]
      exact Nat.one_le_iff_ne_zero.2 (Finsupp.mem_support_iff.1 ((mem_union.1 hs).resolve_right hl))
    have hd : (m - single (pick _ hne) 1).degree = t := by
      have := congrArg Finsupp.degree (tsub_add_cancel_of_le hle)
      rw [map_add, Finsupp.degree_single, hm] at this
      omega
    exact ⟨bB t ⟨_, hd⟩ ⊗ₜ bP (j + 1) ⟨_, by rw [card_insert_of_notMem hl, hI]⟩, toCube_tmul bB bP _ _⟩

theorem toCube_homotopy (hc : Cancels c) {t j : ℕ} (h : 0 < t + j) (z : X.B t ⊗[K] X.P j) :
    cubeD c (cubeH c (toCube bB bP t j z)) + cubeH c (cubeD c (toCube bB bP t j z)) = toCube bB bP t j z := by
  have e : (cubeD c ∘ₗ cubeH c + cubeH c ∘ₗ cubeD c) ∘ₗ toCube bB bP t j = toCube bB bP t j :=
    tensor_ext bB bP fun ⟨m, hm⟩ ⟨I, hI⟩ => by
      simp only [LinearMap.comp_apply, LinearMap.add_apply, toCube_tmul]
      refine cube_homotopy hc ?_
      by_contra hn
      rw [not_nonempty_iff_eq_empty, letters, union_eq_empty] at hn
      obtain ⟨h1, h2⟩ := hn
      change I = ∅ at h2
      change m.support = ∅ at h1
      rw [Finsupp.support_eq_empty.1 h1, map_zero] at hm
      rw [h2, card_empty] at hI
      omega
  exact LinearMap.congr_fun e z

variable [Nontrivial K]

/-- **A chain with a monomial basis is exact.** -/
theorem exact_of_monomial (hc : Cancels c)
    (hd : ∀ t j m I, toCube bB bP (t + 1) j (X.d t j (bB t m ⊗ₜ bP (j + 1) I)) = cubeD c (single (m.1, I.1) 1)) :
    X.Exact k := by
  have comm : ∀ t j z, toCube bB bP (t + 1) j (X.d t j z) = cubeD c (toCube bB bP t (j + 1) z) := fun t j z =>
    LinearMap.congr_fun (tensor_ext bB bP (f := toCube bB bP (t + 1) j ∘ₗ X.d t j)
      (g := cubeD c ∘ₗ toCube bB bP t (j + 1)) fun m I => by
        rw [LinearMap.comp_apply, LinearMap.comp_apply, toCube_tmul, hd]) z
  have back : ∀ t j (z : X.B (t + 1) ⊗[K] X.P j), cubeD c (toCube bB bP (t + 1) j z) = 0 →
      ∃ y, X.d t j y = z := fun t j z hz => by
    obtain ⟨y, hy⟩ := cubeH_mem_range (bB := bB) (bP := bP) (c := c) z
    refine ⟨y, toCube_injective bB bP _ _ ?_⟩
    have := toCube_homotopy (bB := bB) (bP := bP) hc (by omega) z
    rwa [hz, map_zero, add_zero, ← hy, ← comm] at this
  refine ⟨?_, ?_, fun j hj => ?_, fun t z => back t 0 z ?_, fun t j => ?_, fun j => ?_⟩
  · rw [finrank_eq_nat_card_basis (bB 0), Nat.card_eq_one_iff_unique]
    exact ⟨⟨fun a b => Subtype.ext (((Finsupp.degree_eq_zero_iff _).1 a.2).trans
      ((Finsupp.degree_eq_zero_iff _).1 b.2).symm)⟩, ⟨⟨0, map_zero _⟩⟩⟩
  · rw [finrank_eq_nat_card_basis (bP 0), Nat.card_eq_one_iff_unique]
    exact ⟨⟨fun a b => Subtype.ext ((card_eq_zero.1 a.2).trans (card_eq_zero.1 b.2).symm)⟩, ⟨⟨∅, card_empty⟩⟩⟩
  · have : IsEmpty (Letters k j) := ⟨fun I => by
      have := card_le_univ I.1
      rw [I.2, Fintype.card_fin] at this
      omega⟩
    rw [finrank_eq_nat_card_basis (bP j), Nat.card_of_isEmpty]
  · have : cubeD c ∘ₗ toCube bB bP (t + 1) 0 = 0 := tensor_ext bB bP fun m ⟨I, hI⟩ => by
      obtain rfl : I = ∅ := card_eq_zero.1 hI
      rw [LinearMap.comp_apply, toCube_tmul, cubeD_single, sum_empty, LinearMap.zero_apply]
    exact LinearMap.congr_fun this z
  · refine le_antisymm (fun z hz => back t (j + 1) z ?_) ?_
    · rw [← comm, LinearMap.mem_ker.1 hz, map_zero]
    · rintro _ ⟨y, rfl⟩
      refine LinearMap.mem_ker.2 (toCube_injective bB bP _ _ ?_)
      rw [comm, comm, cubeD_cubeD hc, map_zero]
  · refine (injective_iff_map_eq_zero _).2 fun z hz => toCube_injective bB bP _ _ ?_
    have h0 : cubeH c ∘ₗ toCube bB bP 0 (j + 1) = 0 := tensor_ext bB bP fun ⟨m, hm⟩ I => by
      obtain rfl : m = 0 := (Finsupp.degree_eq_zero_iff _).1 hm
      rw [LinearMap.comp_apply, toCube_tmul, cubeH_zero, LinearMap.zero_apply]
    have := toCube_homotopy (bB := bB) (bP := bP) hc (by omega) z
    rw [← comm, hz, map_zero, map_zero, add_zero, show cubeH c (toCube bB bP 0 (j + 1) z) = 0 from
      LinearMap.congr_fun h0 z, map_zero] at this
    rw [← this, map_zero]

end Chain

/-! ### The number of exponents -/

/-- An exponent of degree `t` is a word of `k` numbers at most `t`. -/
def expoWord (k t : ℕ) (m : Expo k t) (i : Fin k) : Fin (t + 1) :=
  ⟨m.1 i, Nat.lt_succ_of_le ((Finsupp.le_degree i m.1).trans_eq m.2)⟩

theorem expoWord_injective (k t : ℕ) : Function.Injective (expoWord k t) := fun _ _ h =>
  Subtype.ext (Finsupp.ext fun i => congrArg Fin.val (congrFun h i))

instance (k t : ℕ) : Finite (Expo k t) := Finite.of_injective _ (expoWord_injective k t)

theorem card_expo_le (k t : ℕ) : Nat.card (Expo k t) ≤ (t + 1) ^ k := by
  refine (Nat.card_le_card_of_injective _ (expoWord_injective k t)).trans ?_
  simp

end MathlibExt.RegularRank
