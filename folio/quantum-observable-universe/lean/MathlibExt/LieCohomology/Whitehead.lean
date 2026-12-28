import MathlibExt.LieCohomology.ExactSequence
import MathlibExt.LieCohomology.SemisimpleCasimir

/-!
# Whitehead's lemmas and Weyl's theorem

Let `L` be a semisimple Lie algebra of finite dimension over a field `K` of characteristic zero.

* `exact_of_isIrreducible`: `H^{n+1}(L, M) = 0` for every `n` if `M` is simple, of finite dimension
  and not trivial; `eq_zero_of_isIrreducible` is the case of degree `0`.
* `whitehead_one`, `whitehead_two`: `H¹(L, M) = 0` and `H²(L, M) = 0` for every module `M` that is a
  union of submodules of finite dimension.
* `exists_isCompl`: **Weyl's theorem**. In a module of finite dimension every submodule has a
  complement.

The first lemma follows from the Casimir operator for simple modules that are not trivial, from
`[L, L] = L` for trivial ones, and by induction on the dimension in general. The second lemma for a
trivial module `M` is the first lemma for the module of linear maps from `L` to `M`.

References: J. H. C. Whitehead, *On the decomposition of an infinitesimal group*, Proc. Cambridge
Philos. Soc. 32 (1936), 229–237; H. Weyl, *Theorie der Darstellung kontinuierlicher halb-einfacher
Gruppen durch lineare Transformationen*, Math. Z. 23–24 (1925–26).
-/

set_option autoImplicit false

namespace LieCohomology

open Finset Function Module LieAlgebra

variable {K L : Type*} [Field K] [CharZero K] [LieRing L] [LieAlgebra K L] [FiniteDimensional K L]
variable [IsSemisimple K L]

universe u v w

section Module

variable {M : Type*} [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]

/-- All positive degrees vanish for a simple module that is not trivial. -/
theorem exact_of_isIrreducible [FiniteDimensional K M] [LieModule.IsIrreducible K L M]
    (hM : ¬ LieModule.IsTrivial L M) (n : ℕ) : Exact K L M n := by
  obtain ⟨κ, _, e, e', h, hC⟩ := exists_invariantPair_bijective (K := K) hM
  exact fun f hf => exists_d_eq h hC f hf

/-- No element other than `0` of such a module is killed by `L`. -/
theorem eq_zero_of_isIrreducible [FiniteDimensional K M] [LieModule.IsIrreducible K L M]
    (hM : ¬ LieModule.IsTrivial L M) (f : L [⋀^Fin 0]→ₗ[K] M) (hf : d K L M 0 f = 0) : f = 0 := by
  obtain ⟨κ, _, e, e', h, hC⟩ := exists_invariantPair_bijective (K := K) hM
  exact eq_zero_of_d_eq_zero hC.1 f hf

omit [CharZero K] [FiniteDimensional K L] [LieRingModule L M] [LieModule K L M] in
/-- A linear map that is zero on all brackets is zero, because `[L, L] = L`. -/
theorem eq_zero_of_lie {f : L →ₗ[K] M} (hf : ∀ x y : L, f ⁅x, y⁆ = 0) (x : L) : f x = 0 := by
  obtain ⟨I, hI⟩ := exists_isCompl (⁅(⊤ : LieIdeal K L), (⊤ : LieIdeal K L)⁆)
  have hab : ⁅I, I⁆ = (⊥ : LieIdeal K L) := by
    rw [eq_bot_iff, ← hI.inf_eq_bot]
    exact le_inf (LieSubmodule.mono_lie le_top le_top) (LieSubmodule.lie_le_right _ _)
  have hI0 : I = ⊥ := by
    have : IsSolvable I := by
      have : IsLieAbelian I := ⟨fun u v => Subtype.ext (by
        have : ⁅(u : L), (v : L)⁆ ∈ (⁅I, I⁆ : LieIdeal K L) := LieSubmodule.lie_mem_lie u.2 v.2
        rw [hab] at this
        simpa using this)⟩
      infer_instance
    exact HasTrivialRadical.eq_bot_of_isSolvable I
  have hx : x ∈ ⁅(⊤ : LieIdeal K L), (⊤ : LieIdeal K L)⁆ := by
    have := hI.sup_eq_top
    rw [hI0, sup_bot_eq] at this
    rw [this]; trivial
  rw [← LieSubmodule.mem_toSubmodule, LieSubmodule.lieIdeal_oper_eq_linear_span'] at hx
  refine Submodule.span_induction ?_ (map_zero f) (fun a b _ _ ha hb => by rw [map_add, ha, hb, add_zero])
    (fun c a _ ha => by rw [map_smul, ha, smul_zero]) hx
  rintro _ ⟨u, -, v, -, rfl⟩
  exact hf u v

omit [CharZero K] [FiniteDimensional K L] [IsSemisimple K L] in
theorem lieDer_one (x y : L) (f : L [⋀^Fin 1]→ₗ[K] M) :
    lieDer 1 x f ![y] = ⁅x, f ![y]⁆ - f ![⁅x, y⁆] := by
  rw [lieDer_apply, Fin.sum_univ_one]
  congr 2
  ext i; fin_cases i; rfl

omit [CharZero K] [FiniteDimensional K L] [IsSemisimple K L] [LieRingModule L M] [LieModule K L M] in
theorem curry_one (f : L [⋀^Fin 1]→ₗ[K] M) (x : L) (v : Fin 0 → L) :
    f.curryLeft x v = f ![x] := by
  rw [curryLeft_apply_cons]; congr 1; ext i; fin_cases i; rfl

omit [CharZero K] [FiniteDimensional K L] [IsSemisimple K L] in
/-- The differential of a `1`-cochain. -/
theorem d_one_apply (f : L [⋀^Fin 1]→ₗ[K] M) (x y : L) :
    d K L M 1 f ![x, y] = ⁅x, f ![y]⁆ - ⁅y, f ![x]⁆ - f ![⁅x, y⁆] := by
  have h : (d K L M 1 f).curryLeft x ![y] = d K L M 1 f ![x, y] := rfl
  have h0 : d K L M 0 (f.curryLeft x) ![y] = ⁅y, f ![x]⁆ := by
    change (d K L M 0 (f.curryLeft x)).curryLeft y ![] = _
    rw [curryLeft_d_zero, lieDer_apply, univ_eq_empty, sum_empty, sub_zero, curry_one]
  rw [← h, curryLeft_d_succ, AlternatingMap.sub_apply, lieDer_one, h0]
  abel

omit [CharZero K] [FiniteDimensional K L] [IsSemisimple K L] in
/-- The differential of a `2`-cochain with values in a trivial module. -/
theorem d_two_apply [LieModule.IsTrivial L M] (f : L [⋀^Fin 2]→ₗ[K] M) (x y z : L) :
    d K L M 2 f ![x, y, z] = f ![x, ⁅y, z⁆] - f ![⁅x, y⁆, z] - f ![y, ⁅x, z⁆] := by
  have h : (d K L M 2 f).curryLeft x ![y, z] = d K L M 2 f ![x, y, z] := rfl
  have h1 : d K L M 1 (f.curryLeft x) ![y, z] = -f ![x, ⁅y, z⁆] := by
    rw [d_one_apply, trivial_lie_zero, trivial_lie_zero, sub_zero, zero_sub]; rfl
  have h2 : lieDer 2 x f ![y, z] = -(f ![⁅x, y⁆, z] + f ![y, ⁅x, z⁆]) := by
    rw [lieDer_apply, trivial_lie_zero, zero_sub, Fin.sum_univ_two]
    congr 3 <;> (ext i; fin_cases i <;> rfl)
  rw [← h, curryLeft_d_succ, AlternatingMap.sub_apply, h1, h2]
  abel

omit [CharZero K] [FiniteDimensional K L] in
/-- The first lemma for a trivial module: it is `[L, L] = L`. -/
theorem exact_zero_of_isTrivial [LieModule.IsTrivial L M] : Exact K L M 0 := fun f hf => by
  have e : ∀ x, (AlternatingMap.ofSubsingleton K L M (0 : Fin 1)).symm f x = f ![x] := fun x => by
    change f _ = f _; congr 1; ext i; fin_cases i; rfl
  have h : ∀ x, f ![x] = 0 := fun x => by
    rw [← e]
    refine eq_zero_of_lie (K := K) (fun x y => ?_) x
    have h1 := DFunLike.congr_fun hf ![x, y]
    rw [d_one_apply, trivial_lie_zero, trivial_lie_zero, sub_zero, zero_sub] at h1
    rw [e]; exact neg_eq_zero.1 h1
  refine ⟨0, ?_⟩
  rw [map_zero]
  ext v
  rw [AlternatingMap.zero_apply, ← h (v 0)]
  congr 1; ext i; fin_cases i; rfl

omit [CharZero K] [FiniteDimensional K L] [IsSemisimple K L] in
/-- The second lemma for a trivial module, from the first one for `Hom(L, M)`. -/
theorem exact_one_of_isTrivial [LieModule.IsTrivial L M] (hH : Exact K L (L →ₗ[K] M) 0) :
    Exact K L M 1 := fun f hf => by
  have u0 : ∀ x y a : L, update ![x, y] 0 a = ![a, y] := fun x y a => by
    ext i; fin_cases i <;> rfl
  have u1 : ∀ x y a : L, update ![x, y] 1 a = ![x, a] := fun x y a => by
    ext i; fin_cases i <;> rfl
  let φ : L →ₗ[K] L →ₗ[K] M := LinearMap.mk₂ K (fun x y => f ![x, y])
    (fun x x' y => by have := f.map_update_add ![x, y] 0 x x'; rwa [u0, u0, u0] at this)
    (fun c x y => by have := f.map_update_smul ![x, y] 0 c x; rwa [u0, u0] at this)
    (fun x y y' => by have := f.map_update_add ![x, y] 1 y y'; rwa [u1, u1, u1] at this)
    (fun c x y => by have := f.map_update_smul ![x, y] 1 c y; rwa [u1, u1] at this)
  let F : L [⋀^Fin 1]→ₗ[K] (L →ₗ[K] M) := AlternatingMap.ofSubsingleton K L _ (0 : Fin 1) φ
  have hF : ∀ x, F ![x] = φ x := fun x => rfl
  have h2 : ∀ v : Fin 2 → L, v = ![v 0, v 1] := fun v => by ext i; fin_cases i <;> rfl
  obtain ⟨g, hg⟩ := hH F (by
    ext v z
    rw [h2 v, d_one_apply, hF, hF, hF]
    have := DFunLike.congr_fun hf ![v 0, v 1, z]
    rw [d_two_apply] at this
    simp only [LinearMap.sub_apply, LieHom.lie_apply, trivial_lie_zero, zero_sub]
    change -f ![v 1, ⁅v 0, z⁆] - -f ![v 0, ⁅v 1, z⁆] - f ![⁅v 0, v 1⁆, z] = 0
    have h0 : f ![v 0, ⁅v 1, z⁆] - f ![⁅v 0, v 1⁆, z] - f ![v 1, ⁅v 0, z⁆] = 0 := this
    rw [← h0]; abel)
  refine ⟨AlternatingMap.ofSubsingleton K L _ (0 : Fin 1) (g ![]), ?_⟩
  ext v
  rw [h2 v, d_one_apply, trivial_lie_zero, trivial_lie_zero, sub_zero, zero_sub]
  have h3 := LinearMap.congr_fun (DFunLike.congr_fun hg ![v 0]) (v 1)
  rw [hF] at h3
  have h4 : d K L (L →ₗ[K] M) 0 g ![v 0] = ⁅v 0, g ![]⁆ := by
    change (d K L _ 0 g).curryLeft (v 0) ![] = _
    rw [curryLeft_d_zero, lieDer_apply, univ_eq_empty, sum_empty, sub_zero]
  rw [h4, LieHom.lie_apply, trivial_lie_zero, zero_sub] at h3
  exact h3

end Module

/-- Induction on the dimension: a degree in which the trivial modules are exact is exact for every
module of finite dimension. -/
theorem exact_of_trivial (n : ℕ)
    (ht : ∀ (M : Type u) [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
      [FiniteDimensional K M] [LieModule.IsTrivial L M], Exact K L M n) :
    ∀ (r : ℕ) (M : Type u) [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]
      [FiniteDimensional K M], finrank K M = r → Exact K L M n := by
  intro r
  induction r using Nat.strong_induction_on with
  | _ r ih =>
    intro M _ _ _ _ _ hr
    by_cases h : ∃ N : LieSubmodule K L M, N ≠ ⊥ ∧ N ≠ ⊤
    · obtain ⟨N, h0, h1⟩ := h
      have e := Submodule.finrank_quotient_add_finrank N.toSubmodule
      have p0 : 0 < finrank K N := by
        rw [Nat.pos_iff_ne_zero]
        exact fun h => h0 ((LieSubmodule.toSubmodule_eq_bot N).1 (Submodule.finrank_eq_zero.1 h))
      have p1 : 0 < finrank K (M ⧸ N) := by
        rw [Nat.pos_iff_ne_zero]
        intro h
        have : finrank K N = finrank K M := by
          have h' : finrank K (M ⧸ N.toSubmodule) = 0 := h
          have e' : finrank K N.toSubmodule = finrank K N := rfl
          omega
        exact h1 ((LieSubmodule.toSubmodule_eq_top N).1 (Submodule.eq_top_of_finrank_eq this))
      have e2 : finrank K (M ⧸ N) + finrank K N = finrank K M := e
      have hN := ih (finrank K N) (by omega) N rfl
      have hQ := ih (finrank K (M ⧸ N)) (by omega) (M ⧸ N) rfl
      obtain ⟨s, hs⟩ := N.toSubmodule.mkQ.exists_rightInverse_of_surjective
        (LinearMap.range_eq_top.2 N.toSubmodule.mkQ_surjective)
      exact hN.of_submodule hQ s fun q => LinearMap.congr_fun hs q
    · push_neg at h
      rcases subsingleton_or_nontrivial M with hs | hs
      · have : LieModule.IsTrivial L M := ⟨fun _ _ => Subsingleton.elim _ _⟩
        exact ht M
      · have : LieModule.IsIrreducible K L M := LieModule.IsIrreducible.mk h
        by_cases hT : LieModule.IsTrivial L M
        · exact ht M
        · exact exact_of_isIrreducible hT n

section Lemmas

variable {M : Type*} [AddCommGroup M] [Module K M] [LieRingModule L M] [LieModule K L M]

theorem exact_zero [FiniteDimensional K M] : Exact K L M 0 :=
  exact_of_trivial 0 (fun _ => exact_zero_of_isTrivial) _ M rfl

theorem exact_one [FiniteDimensional K M] : Exact K L M 1 :=
  exact_of_trivial 1 (fun _ => exact_one_of_isTrivial exact_zero) _ M rfl

omit [CharZero K] [IsSemisimple K L] in
/-- The values of a cochain on a Lie algebra of finite dimension lie in a submodule of finite
dimension, if every element does. -/
theorem exists_values (hM : ∀ m : M, ∃ N : LieSubmodule K L M, m ∈ N ∧ FiniteDimensional K N)
    {n : ℕ} (f : L [⋀^Fin n]→ₗ[K] M) :
    ∃ N : LieSubmodule K L M, (∀ v, f v ∈ N) ∧ FiniteDimensional K N := by
  choose N hN hf using hM
  let b := finBasis K L
  let P : LieSubmodule K L M := ⨆ i : Fin n → Fin (finrank K L), N (f (b ∘ i))
  refine ⟨P, fun v => ?_, ?_⟩
  · have h : (LieSubmodule.Quotient.mk' P : M →ₗ[K] M ⧸ P).compAlternatingMap f = 0 :=
      Basis.ext_alternating b fun i _ =>
        LieSubmodule.Quotient.mk_eq_zero'.2 (le_iSup (fun i => N (f (b ∘ i))) i (hN _))
    exact LieSubmodule.Quotient.mk_eq_zero'.1 (DFunLike.congr_fun h v)
  · change FiniteDimensional K P.toSubmodule
    rw [LieSubmodule.iSup_toSubmodule]
    have : ∀ i, FiniteDimensional K (N (f (b ∘ i))).toSubmodule := fun i => hf _
    infer_instance

/-- **Whitehead's first lemma**, `H¹(L, M) = 0`. -/
theorem whitehead_one (hM : ∀ m : M, ∃ N : LieSubmodule K L M, m ∈ N ∧ FiniteDimensional K N) :
    Exact K L M 0 := exact_of_forall_values fun f => by
  obtain ⟨N, h, _⟩ := exists_values hM f
  exact ⟨N, h, exact_zero⟩

/-- **Whitehead's second lemma**, `H²(L, M) = 0`. -/
theorem whitehead_two (hM : ∀ m : M, ∃ N : LieSubmodule K L M, m ∈ N ∧ FiniteDimensional K N) :
    Exact K L M 1 := exact_of_forall_values fun f => by
  obtain ⟨N, h, _⟩ := exists_values hM f
  exact ⟨N, h, exact_one⟩

/-- **Weyl's theorem**: a submodule of a module of finite dimension has a complement. -/
theorem exists_isCompl_of_isSemisimple [FiniteDimensional K M] (N : LieSubmodule K L M) :
    ∃ N' : LieSubmodule K L M, IsCompl N N' := by
  obtain ⟨π', hπ⟩ := N.toSubmodule.subtype.exists_leftInverse_of_injective
    (LinearMap.ker_eq_bot.2 N.toSubmodule.injective_subtype)
  let π : M →ₗ[K] N := π'
  have hπ1 : ∀ m : N, π m = m := fun m => LinearMap.congr_fun hπ m
  -- the maps from `M` to `N` that are zero on `N`
  let W : LieSubmodule K L (M →ₗ[K] N) :=
    { carrier := {φ | ∀ m ∈ N, φ m = 0}
      add_mem' := fun ha hb m hm => by rw [LinearMap.add_apply, ha m hm, hb m hm, add_zero]
      zero_mem' := fun _ _ => rfl
      smul_mem' := fun c φ h m hm => by rw [LinearMap.smul_apply, h m hm, smul_zero]
      lie_mem := fun {x φ} h m hm => by
        rw [LieHom.lie_apply, h m hm, h _ (N.lie_mem hm), lie_zero, sub_zero] }
  let p : L [⋀^Fin 0]→ₗ[K] (M →ₗ[K] N) := AlternatingMap.constOfIsEmpty K L (Fin 0) π
  have hv : ∀ (g : L [⋀^Fin 0]→ₗ[K] (M →ₗ[K] N)) (v : Fin 1 → L),
      d K L (M →ₗ[K] N) 0 g v = ⁅v 0, g ![]⁆ := fun g v => by
    change (d K L _ 0 g).curryLeft (v 0) (Fin.tail v) = _
    rw [curryLeft_d_zero, lieDer_apply, univ_eq_empty, sum_empty, sub_zero]
    congr 2; exact Subsingleton.elim _ _
  obtain ⟨f', hf', e⟩ := exists_restrict W (d K L _ 0 p) (d_d p) fun v m hm => by
    rw [hv]
    change ⁅v 0, π⁆ m = 0
    rw [LieHom.lie_apply, hπ1 ⟨m, hm⟩, hπ1 ⟨_, N.lie_mem hm⟩]
    exact sub_self _
  obtain ⟨k, hk⟩ := (exact_zero (K := K) (L := L) (M := W)) f' hf'
  let ψ : M →ₗ[K] N := π - (k ![] : M →ₗ[K] N)
  have hψ1 : ∀ m : N, ψ m = m := fun m => by
    change π m - (k ![] : M →ₗ[K] N) m = m
    rw [hπ1, (k ![]).2 m m.2, sub_zero]
  have hψ : ∀ x : L, ⁅x, ψ⁆ = 0 := fun x => by
    have h1 := DFunLike.congr_fun e ![x]
    rw [← hk, ← d_postcomp, hv, hv] at h1
    rw [lie_sub, sub_eq_zero]
    exact h1.symm
  refine ⟨{ LinearMap.ker ψ with
    lie_mem := fun {x m} hm => by
      have := LinearMap.congr_fun (hψ x) m
      rw [LieHom.lie_apply, show ψ m = 0 from hm, lie_zero, zero_sub] at this
      exact neg_eq_zero.1 this }, ?_⟩
  rw [← LieSubmodule.isCompl_toSubmodule]
  exact LinearMap.isCompl_of_proj (p := N.toSubmodule) hψ1

end Lemmas

end LieCohomology
