import BraidKnotOctonion.MatrixPrimitive
import BraidKnotOctonion.QuantumWeylModule

/-!
# From the polynomials in a matrix to every finite-dimensional module

Let `M ν` be a family of operators on each `𝔰𝔩_{m+1}`-module `rows ν` that commutes with the maps between these modules. It extends uniquely to a natural
family on every finite-dimensional module (`rowSystem`), because the maps to the modules `rows ν` separate vectors (`exists_map`).

**`conj_all`**: let a second natural family be given on the modules of `U_q(𝔰𝔩_{m+1})`, `q` equal to `1` or not a root of unity. If on every `rows ν` one linear map
carries the first family to the second, then this holds for all finite-dimensional modules `V` of `𝔰𝔩_{m+1}` and `W` of `U_q(𝔰𝔩_{m+1})` with the same weight multiplicities.

*Proof.* By `conj_of_prim` it suffices to treat simple modules. Induct downwards on the highest weight, written as a sequence `ν` with a fixed sum, in the lexicographic
order. In `rows ν` the highest weight `ν` occurs once, and all others are greater (`finrank_prim_top`, `prim_lt`), so `conj_of_big` applies. ∎

`lusztigSystem`: Lusztig's operators as a natural family.

Base ring: a field of characteristic `0`.
-/

set_option autoImplicit false

universe u

namespace QOU.SchurWeyl.MatrixFock

open QuantumWeight QuantumWeight.QWt QOU.BraidsAndKnots.CasimirFlatness

variable {K : Type u} [Field K] [CharZero K] {m : ℕ}

/-- Some power, which depends only on the set of weights, kills all `E_i`. -/
theorem exists_pow_E_weights {I : Type*} [DecidableEq I] [Fintype I] {a : I → I → ℤ} {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
    (S : Finset (I → ℤ)) : ∃ N, ∀ {A 𝓔 : Type u} [CommRing A] [Ring 𝓔] [Algebra A 𝓔] {q : Aˣ} {d : I → ℕ} (ρ : QWt q a d 𝓔), ρ.S = S →
      ∀ i, ρ.E i ^ N = 0 := by
  obtain ⟨B, hB⟩ := (S.image fun ν => ht ν).exists_le
  obtain ⟨C, hC⟩ := (S.image fun ν => -ht ν).exists_le
  refine ⟨(B + C + 1).toNat, fun {A 𝓔} _ _ _ {q d} ρ hS i => ?_⟩
  subst hS
  have hmem : ∀ {ν}, ρ.P ν ≠ 0 → ν ∈ ρ.S := fun {ν} h => by_contra fun h' => h (ρ.P_eq_zero h')
  have h1 : ∀ (n : ℕ) (μ : I → ℤ), ρ.E i ^ n * ρ.P μ = ρ.P (μ + n • root a i) * ρ.E i ^ n := fun n => by
    induction n with
    | zero => intro μ; rw [pow_zero, one_mul, mul_one, zero_smul, add_zero]
    | succ n ih => intro μ; rw [pow_succ', mul_assoc, ih, ← mul_assoc, ρ.E_P, mul_assoc, succ_nsmul, add_assoc]
  rw [← mul_one (ρ.E i ^ _), ← ρ.P_sum, Finset.mul_sum]
  refine Finset.sum_eq_zero fun μ hμ => ?_
  rw [h1]
  by_cases h2 : ρ.P (μ + (B + C + 1).toNat • root a i) = 0
  · rw [h2, zero_mul]
  · have h3 := hB _ (Finset.mem_image_of_mem _ (hmem h2))
    have h4 := hC _ (Finset.mem_image_of_mem _ hμ)
    rw [map_add, map_nsmul, nsmul_eq_mul] at h3
    have h5 := mul_le_mul_of_nonneg_left (show (1 : ℤ) ≤ ht (root a i) from hht i) (Int.natCast_nonneg (B + C + 1).toNat)
    have h6 := Int.self_le_toNat (B + C + 1)
    omega

omit [CharZero K] in
/-- In a finite-dimensional module some power kills all `E_i`. -/
theorem exists_pow_E {I : Type*} [DecidableEq I] [Fintype I] {q : Kˣ} {a : I → I → ℤ} {d : I → ℕ} {ht : (I → ℤ) →+ ℤ} (hht : ∀ i, 0 < ht (root a i))
    {V : Type u} [AddCommGroup V] [Module K V] (ρ : QWt q a d (Module.End K V)) : ∃ N, ∀ i, ρ.E i ^ N = 0 := by
  obtain ⟨N, hN⟩ := exists_pow_E_weights hht ρ.S
  exact ⟨N, hN ρ rfl⟩

/-- A map that commutes with the simple raising and lowering operators commutes with all `x_{ab}`, `a ≠ b`. -/
theorem offdiag_of_simple {R V W : Type*} [CommRing R] [AddCommGroup V] [Module R V] [AddCommGroup W] [Module R W]
    {x : Fin (m + 1) → Fin (m + 1) → Module.End R V} {y : Fin (m + 1) → Fin (m + 1) → Module.End R W} (hx : GLRelations x) (hy : GLRelations y)
    {f : V →ₗ[R] W} (hE : ∀ (i : Fin m) v, f (x i.castSucc i.succ v) = y i.castSucc i.succ (f v))
    (hF : ∀ (i : Fin m) v, f (x i.succ i.castSucc v) = y i.succ i.castSucc (f v)) (a b : Fin (m + 1)) (hab : a ≠ b) : f ∘ₗ x a b = y a b ∘ₗ f := by
  -- one step from the neighbour
  have key : ∀ a c b, a ≠ b → (∀ v, f (x a c v) = y a c (f v)) → (∀ v, f (x c b v) = y c b (f v)) → ∀ v, f (x a b v) = y a b (f v) :=
    fun a c b hab h1 h2 v => by
      have e1 := LinearMap.congr_fun (hx a c c b) v
      have e2 := LinearMap.congr_fun (hy a c c b) (f v)
      rw [if_pos rfl, if_neg hab.symm, sub_zero, LinearMap.sub_apply, Module.End.mul_apply, Module.End.mul_apply] at e1 e2
      rw [← e1, ← e2, map_sub, h1, h2, h2, h1]
  have up : ∀ (n : ℕ) (a b : Fin (m + 1)), b.val = a.val + n + 1 → (∀ v, f (x a b v) = y a b (f v)) ∧ ∀ v, f (x b a v) = y b a (f v) := fun n => by
    induction n with
    | zero =>
      intro a b h
      let i : Fin m := ⟨a.val, by omega⟩
      have h1 : a = i.castSucc := rfl
      have h2 : b = i.succ := Fin.ext (by simp [i]; omega)
      rw [h1, h2]; exact ⟨hE i, hF i⟩
    | succ n ih =>
      intro a b h
      let i : Fin m := ⟨a.val + n + 1, by omega⟩
      have h2 : b = i.succ := Fin.ext (by simp [i]; omega)
      have h3 := ih a i.castSucc rfl
      have h4 : a ≠ b := fun e => by rw [e] at h; omega
      rw [h2] at h4 ⊢
      exact ⟨key a i.castSucc i.succ h4 h3.1 (hE i), key i.succ i.castSucc a h4.symm (hF i) h3.2⟩
  refine LinearMap.ext fun v => ?_
  rcases lt_or_gt_of_ne hab with h | h
  · exact (up (b.val - a.val - 1) a b (by have : a.val < b.val := h; omega)).1 v
  · exact (up (a.val - b.val - 1) b a (by have : b.val < a.val := h; omega)).2 v

omit [CharZero K] in
/-- Lusztig's operators are natural. -/
noncomputable def lusztigSystem (q : Kˣ) (a : Fin m → Fin m → ℤ) (d : Fin m → ℕ) : OpSystem (K := K) (Fin m) q a d where
  T ρ t := ∃ N₀, ∀ N, N₀ ≤ N → ∀ j, t j = ρ.lusztigT N j
  nat := by
    rintro V W _ _ _ _ _ _ ρ σ t s ⟨N, hN⟩ ⟨N', hN'⟩ f hf j x
    rw [hN (max N N') (le_max_left _ _) j, hN' (max N N') (le_max_right _ _) j]
    exact lusztigT_intertwine hf _ j x
  summand := by
    rintro V W _ _ _ _ ρ σ t ⟨N, hN⟩ i p hi _ hpi
    refine ⟨N, fun N' hN' j => LinearMap.ext fun x => ?_⟩
    rw [LinearMap.comp_apply, LinearMap.comp_apply, hN N' hN' j, ← lusztigT_intertwine hi]
    exact LinearMap.congr_fun hpi _

/-- The natural family given by operators on the modules `rows ν`. -/
noncomputable def rowSystem {J : Type} (M : ∀ ν : Fin (m + 1) → ℕ, J → Module.End K (rows K m ν)) :
    OpSystem (K := K) J 1 (cartanA m) (fun _ => 1) where
  T ρ t := ∀ (ν : Fin (m + 1) → ℕ) (f : _ →ₗ[K] rows K m ν), Intertwines ρ (rowsClassical K m ν) f → ∀ j x, f (t j x) = M ν j (f x)
  nat := fun {V W _ _ _ _ _ _ ρ σ t s} ht hs f hf j x => by
    by_contra h
    obtain ⟨ν, g, hg, h0⟩ := exists_map σ (sub_ne_zero.2 h)
    refine h0 ?_
    have h1 := ht ν (g ∘ₗ f) ⟨fun i x => (congrArg g (hf.E i x)).trans (hg.E i _), fun i x => (congrArg g (hf.F i x)).trans (hg.F i _),
      fun i x => (congrArg g (hf.P i x)).trans (hg.P i _)⟩ j x
    rw [map_sub, hs ν g hg, ← show g (f (t j x)) = M ν j (g (f x)) from h1, sub_self]
  summand := fun {V W _ _ _ _ ρ σ t} ht {i p} hi hp hpi ν f hf j x => by
    have h1 := ht ν (f ∘ₗ p) ⟨fun i x => (congrArg f (hp.E i x)).trans (hf.E i _), fun i x => (congrArg f (hp.F i x)).trans (hf.F i _),
      fun i x => (congrArg f (hp.P i x)).trans (hf.P i _)⟩ j (i x)
    exact h1.trans (congrArg (M ν j ∘ f) (LinearMap.congr_fun hpi x))

/-- A sequence with dominant weight is `tot λ`. -/
theorem exists_tot_eq {ν : Fin (m + 1) → ℕ} (h : ∀ i, 0 ≤ dif ν i) : ∃ lam, tot lam = ν := by
  let lam : Fin (m + 1) → ℕ := Fin.snoc (fun i => (dif ν i).toNat) (ν (Fin.last m))
  have h1 : dif (tot lam) = dif ν := funext fun i => by
    rw [dif_tot, show lam i.castSucc = (dif ν i).toNat from Fin.snoc_castSucc _ _ _]; exact Int.toNat_of_nonneg (h i)
  have h2 : tot lam (Fin.last m) = ν (Fin.last m) := by
    rw [tot, Finset.sum_apply, Finset.sum_eq_single (Fin.last m) (fun p _ hp => ?_) fun h => absurd (Finset.mem_univ _) h, Pi.smul_apply, ini,
      if_pos le_rfl, smul_eq_mul, mul_one]
    · exact Fin.snoc_last _ _
    · rw [Pi.smul_apply, ini, if_neg fun h => hp (le_antisymm (Fin.le_last p) h), smul_zero]
  have h3 : ∀ a, (tot lam a : ℤ) - ν a = 0 := fun a => by
    induction a using Fin.reverseInduction with
    | last => rw [h2, sub_self]
    | cast i ih => have := congrFun h1 i; simp only [dif] at this; omega
  exact ⟨lam, funext fun a => by have := h3 a; omega⟩

section Main

variable {q : Kˣ} (hq : Regular q) {J : Type} {M : ∀ ν : Fin (m + 1) → ℕ, J → Module.End K (rows K m ν)}
  (hM : ∀ {ν ν' : Fin (m + 1) → ℕ} (f : rows K m ν →ₗ[K] rows K m ν'), Intertwines (rowsClassical K m ν) (rowsClassical K m ν') f →
    ∀ j x, f (M ν j x) = M ν' j (f x))
  (𝒮 : OpSystem (K := K) J q (cartanA m) (fun _ => 1))
  (hR : ∀ ν : Fin (m + 1) → ℕ, ∃ (σ : QWt q (cartanA m) (fun _ => 1) (Module.End K (rows K m ν))) (s : J → Module.End K (rows K m ν)),
    𝒮.T σ s ∧ (∀ μ, σ.P μ = (rowsClassical K m ν).P μ) ∧ Conj (M ν) s)
include hq hM hR

theorem match_all (r : ℕ) (ν : {x : Lex (Fin (m + 1) → ℕ) // ∑ i, ofLex x i = r}) : Match (rowSystem M) 𝒮 (dif (ofLex ν.1)) := by
  have hT := finType_cartanA m
  obtain ⟨ht, hht⟩ := hT.exists_ht
  haveI : Finite {x : Lex (Fin (m + 1) → ℕ) // ∑ i, ofLex x i = r} :=
    ((Set.finite_Iic fun _ : Fin (m + 1) => r).subset fun a (ha : ∑ i, a i = r) i =>
      (Finset.single_le_sum (f := a) (fun _ _ => Nat.zero_le _) (Finset.mem_univ i)).trans ha.le).to_subtype
  induction ν using WellFoundedGT.induction with
  | _ ν ih =>
    obtain ⟨ν, hν⟩ := ν
    by_cases hdom : ∀ i, 0 ≤ dif (ofLex ν) i
    · obtain ⟨lam, hlam⟩ := exists_tot_eq hdom
      obtain ⟨σ, s, hs, hP, hU⟩ := hR (ofLex ν)
      have hwt : ∀ μ, Module.finrank K (LinearMap.range ((rowsClassical K m (ofLex ν)).P μ)) = Module.finrank K (LinearMap.range (σ.P μ)) :=
        fun μ => by rw [hP]
      refine conj_of_big hT cartanA_nonpos (Or.inl rfl) hq (rowSystem M) 𝒮 hwt
        (fun μ => (prim_eq_all hT cartanA_nonpos hq σ (rowsClassical K m (ofLex ν)) (fun μ => (hwt μ).symm) μ).symm) (fun ν' f hf => hM f hf) hs hU ?_
        fun μ hμ hp => ?_
      · rw [← hlam]; exact finrank_prim_top lam
      · obtain ⟨ν', h1, h2, rfl⟩ := prim_lt hμ hp
        exact ih ⟨toLex ν', h1.trans hν⟩ h2
    · refine ⟨fun hv hv0 _ _ _ _ => absurd (fun i => ?_) hdom⟩
      exact dominant_of_generic hht hT.diag (fun i _ hm => (qIntZ_ne_zero_all hT (Or.inl rfl) i hm).isUnit) hv.P_v hv.E_v hv0 i

/-- **From the polynomials to every finite-dimensional module.** -/
theorem conj_all {V W : Type u} [AddCommGroup V] [Module K V] [FiniteDimensional K V] [AddCommGroup W] [Module K W] [FiniteDimensional K W]
    {ρ : QWt (1 : Kˣ) (cartanA m) (fun _ => 1) (Module.End K V)} {σ : QWt q (cartanA m) (fun _ => 1) (Module.End K W)} {t : J → Module.End K V}
    {s : J → Module.End K W} (hwt : ∀ μ, Module.finrank K (LinearMap.range (ρ.P μ)) = Module.finrank K (LinearMap.range (σ.P μ)))
    (ht : ∀ (ν : Fin (m + 1) → ℕ) (f : V →ₗ[K] rows K m ν), Intertwines ρ (rowsClassical K m ν) f → ∀ j x, f (t j x) = M ν j (f x)) (hs : 𝒮.T σ s) :
    Conj t s := by
  have hT := finType_cartanA m
  obtain ⟨h', hht⟩ := hT.exists_ht
  refine conj_of_prim hT cartanA_nonpos (Or.inl rfl) hq (rowSystem M) 𝒮 _ rfl hwt ht hs fun μ hμ => ?_
  obtain ⟨v, hv, hv0⟩ := (Submodule.ne_bot_iff _).1 hμ
  rw [mem_prim] at hv
  obtain ⟨lam, rfl⟩ := exists_tot (dominant_of_generic hht hT.diag (fun i _ hm => (qIntZ_ne_zero_all hT (Or.inl rfl) i hm).isUnit) hv.1 hv.2 hv0)
  exact match_all hq hM 𝒮 hR _ ⟨toLex (tot lam), rfl⟩

end Main

end QOU.SchurWeyl.MatrixFock
