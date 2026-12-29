import MathlibExt.TiltingSl2.TensorFiltration

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Tilting modules of `U_q(sl₂)` are direct summands of sums of tensor powers

Let `A` be a commutative ring, `q ∈ Aˣ`, and `U q` the algebra of divided powers. A module is
**tilting** if it has a finite filtration by Weyl modules `Δ(a)` and a finite filtration by dual
Weyl modules `∇(b)` (`IsTilting`). `tpow n` is `V^{⊗ n}`, for the two-dimensional module `V`.

* `isTilting_tpow`: `V^{⊗ n}` is tilting.
* `exists_embedding`: a module with a Weyl filtration embeds in a finite direct sum `T` of modules
  `V^{⊗ n}` so that the cokernel has a Weyl filtration.
* `IsTilting.exists_summand`: **every tilting module is a direct summand of a finite direct sum of
  modules `V^{⊗ n}`**, over every commutative ring and for every unit `q`. In particular this holds
  at roots of unity.

For the last statement let `M` be tilting and `M ⊆ T` as in the second. The cokernel has a Weyl
filtration and `M` has a dual Weyl filtration, so the extension splits (`HasDelta.noExt`). No
indecomposable modules and no uniqueness of decompositions enter, which is why the ring is
arbitrary.

-- Ref: [andersen1992] Andersen, Tensor products of quantized tilting modules, CMP 149 (1992)
-/

set_option autoImplicit false

universe u

namespace MathlibExt.TiltingSl2

open QuantumWeight

variable {A : Type u} [CommRing A] {q : Aˣ}

/-! ### The trivial module -/

section Trivial

variable (q) in
/-- The trivial system: everything has weight zero. -/
noncomputable def DP.triv : DP q A where
  P μ := if μ = 0 then 1 else 0
  E k := if k = 0 then 1 else 0
  F k := if k = 0 then 1 else 0
  K := 1
  Ki := 1
  P_mul μ := by split_ifs <;> simp
  P_ne μ ν h := by
    by_cases h1 : μ = 0
    · rw [if_neg (show ¬ ν = 0 from fun h2 => h (h1.trans h2.symm)), mul_zero]
    · rw [if_neg h1, zero_mul]
  E_zero := if_pos rfl
  F_zero := if_pos rfl
  E_neg k h := if_neg h.ne
  F_neg k h := if_neg h.ne
  E_mul a b := by
    rcases a with _ | a
    · simp [qBinom_zero]
    · rw [if_neg (show ¬ ((a + 1 : ℕ) : ℤ) = 0 by omega),
        if_neg (show ¬ ((a + 1 : ℕ) : ℤ) + b = 0 by omega), zero_mul, smul_zero]
  F_mul a b := by
    rcases a with _ | a
    · simp [qBinom_zero]
    · rw [if_neg (show ¬ ((a + 1 : ℕ) : ℤ) = 0 by omega),
        if_neg (show ¬ ((a + 1 : ℕ) : ℤ) + b = 0 by omega), zero_mul, smul_zero]
  E_P k μ := by
    by_cases h : k = 0
    · rw [h, mul_zero, add_zero, mul_comm]
    · rw [if_neg h, zero_mul, mul_zero]
  F_P k μ := by
    by_cases h : k = 0
    · rw [h, mul_zero, sub_zero, mul_comm]
    · rw [if_neg h, zero_mul, mul_zero]
  K_Ki := one_mul _
  Ki_K := one_mul _
  K_P μ := by
    by_cases h : μ = 0
    · rw [h, z_zero, one_smul, one_mul]
    · rw [if_neg h, mul_zero, smul_zero]
  P_K μ := by
    by_cases h : μ = 0
    · rw [h, z_zero, one_smul, mul_one]
    · rw [if_neg h, zero_mul, smul_zero]
  K_E k := by
    by_cases h : k = 0
    · rw [h, mul_zero, z_zero, one_smul, mul_comm]
    · rw [if_neg h, zero_mul, mul_zero, smul_zero]
  K_F k := by
    by_cases h : k = 0
    · rw [h, mul_zero, neg_zero, z_zero, one_smul, mul_comm]
    · rw [if_neg h, zero_mul, mul_zero, smul_zero]
  EF a b μ := by
    rw [Finset.sum_range_succ, Finset.sum_eq_zero, zero_add]
    · by_cases hμ : μ = 0
      · subst hμ
        by_cases hb : b = a
        · subst hb
          rcases b with _ | b
          · simp [qbz_zero]
          · have : qbz q (0 + ((b + 1 : ℕ) : ℤ) - ((b + 1 : ℕ) : ℤ)) (b + 1) = 0 := by
              rw [show (0 : ℤ) + ((b + 1 : ℕ) : ℤ) - ((b + 1 : ℕ) : ℤ) = ((0 : ℕ) : ℤ) by simp,
                qbz_nat, qBinom_eq_zero q (Nat.succ_pos b)]
            rw [this, zero_smul, if_neg (by omega), zero_mul, zero_mul]
        · rw [if_neg (show ¬ (b : ℤ) - a = 0 by omega), zero_mul, zero_mul, smul_zero]
          rcases a with _ | a
          · rw [if_neg (show ¬ (b : ℤ) = 0 by omega), mul_zero, zero_mul]
          · rw [if_neg (show ¬ ((a + 1 : ℕ) : ℤ) = 0 by omega), zero_mul, zero_mul]
      · rw [if_neg hμ, mul_zero, mul_zero, smul_zero]
    · intro t ht
      rw [if_neg (show ¬ (a : ℤ) - t = 0 by have := Finset.mem_range.1 ht; omega), mul_zero,
        zero_mul, smul_zero]

/-- The trivial module. -/
def Triv (_ : Aˣ) : Type u := A

instance : AddCommGroup (Triv q) := inferInstanceAs (AddCommGroup A)

noncomputable instance : Module (U q) (Triv q) :=
  Module.compHom A (U.lift (DP.triv q)).toRingHom

theorem triv_gen (g : Gen) (x : Triv q) :
    U.gen q g • x = ((DP.triv q).onGen g * (show A from x) : A) :=
  congrArg (· * (show A from x)) (U.lift_gen (DP.triv q) g)

theorem triv_sc (r : A) (x : Triv q) : (sc r : U q) • x = (r * (show A from x) : A) :=
  congrArg (· * (show A from x)) ((U.lift (DP.triv q)).commutes r)

instance : Subsingleton (Fin (0 + 1)) := inferInstanceAs (Subsingleton (Fin 1))

theorem isDelta_triv : IsDelta q 0 (Triv q) := by
  refine ⟨(1 : A), ⟨?_, fun k hk => ?_, fun k hk => ?_⟩, ?_⟩
  · exact (triv_gen (.P 0) _).trans (by simp [DP.onGen, DP.triv])
  · exact (triv_gen (.E k) _).trans (by simp [DP.onGen, DP.triv, hk.ne'])
  · exact (triv_gen (.F k) _).trans (by
      have : k ≠ 0 := by simpa using hk.ne'
      simp [DP.onGen, DP.triv, this])
  · have h : ∀ c, comb (q := q) (M := Triv q) 0 (1 : A) c = c 0 := fun c => by
      rw [comb_apply]
      refine (Fin.sum_univ_one _).trans ((triv_sc _ _).trans ?_)
      rw [show (DP.univ q).F (((0 : Fin (0 + 1)) : ℕ) : ℤ) • (show Triv q from (1 : A))
          = (1 : A) from
        (triv_gen (.F 0) _).trans (by simp [DP.onGen, DP.triv])]
      exact mul_one (c 0)
    refine ⟨fun c c' hc => funext fun k => ?_, fun x => ⟨fun _ => x, h _⟩⟩
    rw [h, h] at hc
    rw [Subsingleton.elim k 0, hc]

theorem isNabla_triv : IsNabla q 0 (Triv q) := by
  have h : ∀ (x : Triv q) (k : Fin (0 + 1)), (DP.univ q).E (k : ℕ) • x = x := fun x k => by
    rw [Subsingleton.elim k 0]
    exact (triv_gen (.E 0) x).trans (by simp [DP.onGen, DP.triv])
  refine ⟨AddMonoidHom.id A, fun r x => triv_sc r x, fun x => ?_, fun x y hxy => ?_, fun c => ?_⟩
  · exact (triv_gen (.P 0) x).trans (by simp [DP.onGen, DP.triv]; rfl)
  · have := congrFun hxy 0
    change (DP.univ q).E _ • x = (DP.univ q).E _ • y at this
    rwa [h, h] at this
  · refine ⟨c 0, funext fun k => ?_⟩
    show (DP.univ q).E _ • (show Triv q from c 0) = c k
    rw [h, Subsingleton.elim k 0]

end Trivial

/-! ### Tensor powers -/

variable (q) in
/-- `M` is tilting: it has a Weyl filtration and a dual Weyl filtration. -/
def IsTilting (M : Type u) [AddCommGroup M] [Module (U q) M] : Prop :=
  HasDelta q M ∧ HasNabla q M

variable (q) in
/-- A module with its structure. -/
structure Obj where
  carrier : Type u
  [grp : AddCommGroup carrier]
  [mod : Module (U q) carrier]

instance (X : Obj q) : AddCommGroup X.carrier := X.grp
noncomputable instance (X : Obj q) : Module (U q) X.carrier := X.mod

variable (q) in
/-- The tensor power `V^{⊗ n}`. -/
noncomputable def tpow : ℕ → Obj q
  | 0 => ⟨Triv q⟩
  | n + 1 => ⟨Tw q (tpow n).carrier⟩

variable (q) in
/-- The direct sum of the `V^{⊗ n}`, for `n` in a list. -/
noncomputable def tpowSum : List ℕ → Obj q
  | [] => ⟨PUnit⟩
  | n :: l => ⟨(tpow q n).carrier × (tpowSum l).carrier⟩

theorem isTilting_tpow (n : ℕ) : IsTilting q (tpow q n).carrier := by
  induction n with
  | zero => exact ⟨.of_mem iso_delta ⟨0, isDelta_triv⟩, .of_mem iso_nabla ⟨0, isNabla_triv⟩⟩
  | succ n ih => exact ⟨ih.1.twist, ih.2.twist⟩

theorem isTilting_tpowSum (l : List ℕ) : IsTilting q (tpowSum q l).carrier := by
  induction l with
  | nil => exact ⟨.zero _ (inferInstanceAs (Subsingleton PUnit)),
      .zero _ (inferInstanceAs (Subsingleton PUnit))⟩
  | cons n l ih => exact ⟨.prod iso_delta (isTilting_tpow n).1 ih.1,
      .prod iso_nabla (isTilting_tpow n).2 ih.2⟩

/-- Two Weyl modules of the same highest weight are isomorphic. -/
theorem IsDelta.nonempty_equiv {a : ℕ} {C D : Type u} [AddCommGroup C] [Module (U q) C]
    [AddCommGroup D] [Module (U q) D] (hC : IsDelta q a C) (hD : IsDelta q a D) :
    Nonempty (C ≃ₗ[U q] D) := by
  obtain ⟨v, hv, hb⟩ := hC
  obtain ⟨w, hw, hb'⟩ := hD
  obtain ⟨f, hf⟩ := exists_lift hv hb hw
  obtain ⟨g, hg⟩ := exists_lift hw hb' hv
  exact ⟨LinearEquiv.ofLinear f g
    (hom_ext_of_comb hb'.2 (by rw [LinearMap.comp_apply, hg, hf]; rfl))
    (hom_ext_of_comb hb.2 (by rw [LinearMap.comp_apply, hf, hg]; rfl))⟩

variable (q) in
/-- There is a Weyl module `Δ(n)` for every `n`. -/
theorem exists_isDelta (n : ℕ) :
    ∃ (C : Type u) (_ : AddCommGroup C) (_ : Module (U q) C), IsDelta q n C := by
  induction n with
  | zero => exact ⟨Triv q, _, _, isDelta_triv⟩
  | succ n ih =>
    obtain ⟨C, _, _, v, hv, hb⟩ := ih
    exact ⟨hv.top.span, _, _, isDelta_top hv hb⟩

/-- `Δ(n)` is a submodule of `V^{⊗ n}`, and the quotient has a Weyl filtration. -/
theorem exists_delta_tpow (n : ℕ) {D : Type u} [AddCommGroup D] [Module (U q) D]
    (hD : IsDelta q n D) : ∃ ι : D →ₗ[U q] (tpow q n).carrier, Function.Injective ι ∧
      HasDelta q ((tpow q n).carrier ⧸ LinearMap.range ι) := by
  induction n generalizing D with
  | zero =>
    obtain ⟨e⟩ := hD.nonempty_equiv (isDelta_triv (q := q))
    refine ⟨e.toLinearMap, e.injective, .zero _ ?_⟩
    rw [LinearEquiv.range]
    exact Submodule.Quotient.subsingleton_iff.2 rfl
  | succ n ih =>
    -- any Weyl module for the weight `n` will do; take the one generated by the top vector
    suffices H : ∃ (C : Type u) (_ : AddCommGroup C) (_ : Module (U q) C), IsDelta q n C by
      obtain ⟨C, _, _, hC⟩ := H
      obtain ⟨ι, hι, hq⟩ := ih hC
      obtain ⟨v, hv, hb⟩ := hC
      obtain ⟨e⟩ := hD.nonempty_equiv (isDelta_top hv hb)
      let S := hv.top.span
      let j : D →ₗ[U q] Tw q (tpow q n).carrier := Tw.map ι ∘ₗ S.subtype ∘ₗ e.toLinearMap
      have hr : LinearMap.range j = S.map (Tw.map ι) := by
        rw [LinearMap.range_comp, LinearMap.range_comp, LinearEquiv.range, Submodule.map_top,
          Submodule.range_subtype]
      refine ⟨j, (Tw.map_injective hι).comp ((Submodule.injective_subtype S).comp e.injective), ?_⟩
      let p : (Tw q (tpow q n).carrier ⧸ LinearMap.range j) →ₗ[U q]
          Tw q ((tpow q n).carrier ⧸ LinearMap.range ι) :=
        (LinearMap.range j).liftQ (Tw.map (LinearMap.range ι).mkQ) (by
          rintro _ ⟨d, rfl⟩
          exact Prod.ext ((Submodule.Quotient.mk_eq_zero _).2 ⟨_, rfl⟩)
            ((Submodule.Quotient.mk_eq_zero _).2 ⟨_, rfl⟩))
      let i : (Tw q C ⧸ S) →ₗ[U q] (Tw q (tpow q n).carrier ⧸ LinearMap.range j) :=
        S.mapQ _ (Tw.map ι) (by rw [hr]; exact Submodule.le_comap_map _ _)
      refine Filt.of_exact iso_delta i p ?_ ?_ ?_ (filt_top_quot hv hb) hq.twist
      · rw [injective_iff_map_eq_zero]
        intro x hx
        obtain ⟨x, rfl⟩ := S.mkQ_surjective x
        have hx' : Tw.map ι x ∈ S.map (Tw.map ι) := hr ▸ (Submodule.Quotient.mk_eq_zero _).1 hx
        obtain ⟨s, hs, he⟩ := hx'
        exact (Submodule.Quotient.mk_eq_zero S).2 (Tw.map_injective hι he ▸ hs)
      · intro x
        obtain ⟨t, rfl⟩ := Tw.map_surjective (LinearMap.range ι).mkQ_surjective x
        exact ⟨(LinearMap.range j).mkQ t, rfl⟩
      · have hex := Tw.range_map (q := q) (i := ι) (f := (LinearMap.range ι).mkQ)
          (by rw [Submodule.ker_mkQ])
        ext x
        constructor
        · rintro ⟨y, rfl⟩
          obtain ⟨y, rfl⟩ := S.mkQ_surjective y
          have : Tw.map ι y ∈ LinearMap.ker (Tw.map (LinearMap.range ι).mkQ) :=
            hex ▸ LinearMap.mem_range_self _ y
          exact this
        · intro hx
          obtain ⟨t, rfl⟩ := (LinearMap.range j).mkQ_surjective x
          have : t ∈ LinearMap.range (Tw.map ι) := by rw [hex]; exact hx
          obtain ⟨y, rfl⟩ := this
          exact ⟨S.mkQ y, rfl⟩
    exact exists_isDelta q n

/-! ### The theorem -/

/-- A module with a Weyl filtration embeds in a sum of tensor powers, with a cokernel that has a
Weyl filtration. -/
theorem exists_embedding {M : Type u} [AddCommGroup M] [Module (U q) M] (h : HasDelta q M) :
    ∃ (l : List ℕ) (j : M →ₗ[U q] (tpowSum q l).carrier), Function.Injective j ∧
      HasDelta q ((tpowSum q l).carrier ⧸ LinearMap.range j) := by
  induction h with
  | zero M hM =>
    exact ⟨[], 0, fun x y _ => Subsingleton.elim x y, .zero _ ⟨fun x y => by
      obtain ⟨x, rfl⟩ := Submodule.mkQ_surjective _ x
      obtain ⟨y, rfl⟩ := Submodule.mkQ_surjective _ y
      exact congrArg _ (Subsingleton.elim (α := PUnit) x y)⟩⟩
  | step M W _ hq ih =>
    obtain ⟨l, u, hu, hcu⟩ := ih
    obtain ⟨n, hn⟩ := hq
    obtain ⟨ι, hι, hcι⟩ := exists_delta_tpow n hn
    obtain ⟨g, hg⟩ := NoExt.exists_extend W
      (HasDelta.noExt (.of_mem iso_delta ⟨n, hn⟩) (isTilting_tpowSum l).2) u
    have hgu : g.domRestrict W = u := LinearMap.ext hg
    refine ⟨n :: l, (ι ∘ₗ W.mkQ).prod g, ?_, Filt.coker_prod iso_delta W ι g hι hcι (hgu ▸ hcu)⟩
    rw [injective_iff_map_eq_zero]
    intro x hx
    have h1 : W.mkQ x = 0 := hι ((congrArg Prod.fst hx).trans (map_zero ι).symm)
    have h2 : x ∈ W := (Submodule.Quotient.mk_eq_zero W).1 h1
    have h3 : u ⟨x, h2⟩ = 0 := (hg ⟨x, h2⟩).symm.trans (congrArg Prod.snd hx)
    exact congrArg Subtype.val (hu (h3.trans (map_zero u).symm))

/-- **Every tilting module of `U_q(sl₂)` is a direct summand of a finite direct sum of tensor powers
of the two-dimensional module**, over every commutative ring and for every unit `q`. -/
theorem IsTilting.exists_summand {M : Type u} [AddCommGroup M] [Module (U q) M]
    (h : IsTilting q M) : ∃ (l : List ℕ) (j : M →ₗ[U q] (tpowSum q l).carrier)
      (r : (tpowSum q l).carrier →ₗ[U q] M), r ∘ₗ j = LinearMap.id := by
  obtain ⟨l, j, hj, hc⟩ := exists_embedding h.1
  obtain ⟨r, hr⟩ := NoExt.exists_extend (LinearMap.range j) (hc.noExt h.2)
    (LinearEquiv.ofInjective j hj).symm.toLinearMap
  refine ⟨l, j, r, LinearMap.ext fun x => ?_⟩
  refine (hr ⟨j x, x, rfl⟩).trans ((LinearEquiv.symm_apply_eq _).2 rfl)

end MathlibExt.TiltingSl2
