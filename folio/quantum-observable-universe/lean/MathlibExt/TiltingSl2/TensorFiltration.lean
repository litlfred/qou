import MathlibExt.TiltingSl2.Filtration
import MathlibExt.TiltingSl2.Twist
import MathlibExt.TiltingSl2.WeylModules

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Filtrations of `M ⊗ V`

`Tw M` is the module `M ⊗ V` of `U q`, where `V` is the two-dimensional module; its elements are the
pairs `(x, y) = x ⊗ v₊ + y ⊗ v₋`.

* `filt_twist_delta`: `Δ(a) ⊗ V` contains `Δ(a+1)`, and the quotient is `Δ(a-1)`, or zero for
  `a = 0`.
* `filt_twist_nabla`: `∇(b) ⊗ V` has the quotient `∇(b+1)`, and the kernel is `∇(b-1)`, or zero for
  `b = 0`.
* `HasDelta.twist`, `HasNabla.twist`: if `M` has a filtration by Weyl modules, or by dual Weyl
  modules, so has `M ⊗ V`.

All this holds over any commutative ring and for every unit `q`.
-/

set_option autoImplicit false

universe u

namespace MathlibExt.TiltingSl2

variable {A : Type u} [CommRing A] {q : Aˣ}

/-! ### The module `M ⊗ V` -/

section Module

/-- The module `M ⊗ V` over `U q`, as `M × M`. -/
def Tw (_ : Aˣ) (M : Type u) : Type u := M × M

variable {M N : Type u} [AddCommGroup M] [Module (U q) M] [AddCommGroup N] [Module (U q) N]

instance : AddCommGroup (Tw q M) := inferInstanceAs (AddCommGroup (M × M))

variable (q M) in
/-- The scalars of `A` on a `U q`-module. -/
@[reducible] noncomputable def scalars : Module A M := Module.compHom M (algebraMap A (U q))

variable (q M) in
/-- The action of `U q` on `M ⊗ V`. -/
noncomputable def twistHom : U q →+* AddMonoid.End (M × M) :=
  letI := scalars q M
  haveI : IsScalarTower A (U q) M := ⟨fun r u x => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  (Module.toAddMonoidEnd (Module.End A (M × M)) (M × M)).comp
    (U.lift ((DP.univ q).map (Algebra.lsmul A A M)).twist).toRingHom

noncomputable instance : Module (U q) (Tw q M) := Module.compHom (M × M) (twistHom q M)

theorem tw_gen (g : Gen) (x y : M) : U.gen q g • (show Tw q M from (x, y)) = (match g with
    | .P μ => ((DP.univ q).P (μ - 1) • x, (DP.univ q).P (μ + 1) • y)
    | .E k => ((sc (z q k) : U q) • (DP.univ q).E k • x + (DP.univ q).E (k - 1) • y,
        (sc (z q (-k)) : U q) • (DP.univ q).E k • y)
    | .F k => ((DP.univ q).F k • x, (sc (z q (k - 1)) : U q) • (DP.univ q).F (k - 1) •
        (DP.univ q).Ki • x + (DP.univ q).F k • y)
    | .K => ((sc (z q 1) : U q) • (DP.univ q).K • x, (sc (z q (-1)) : U q) • (DP.univ q).K • y)
    | .Ki => ((sc (z q (-1)) : U q) • (DP.univ q).Ki • x,
        (sc (z q 1) : U q) • (DP.univ q).Ki • y) : M × M) := by
  letI := scalars q M
  haveI : IsScalarTower A (U q) M := ⟨fun r u x => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  have h : U.gen q g • (show Tw q M from (x, y))
      = (((DP.univ q).map (Algebra.lsmul A A M)).twist.onGen g) ((x, y) : M × M) :=
    congrArg (fun f : Module.End A (M × M) => f (x, y)) (U.lift_gen _ g)
  rw [h]
  cases g with
  | P μ => exact Prod.ext (add_zero _) (zero_add _)
  | E k => exact Prod.ext rfl (zero_add _)
  | F k => exact Prod.ext (add_zero _) rfl
  | K => exact Prod.ext (add_zero _) (zero_add _)
  | Ki => exact Prod.ext (add_zero _) (zero_add _)

theorem tw_P (μ : ℤ) (t : Tw q M) : (DP.univ q).P μ • t
    = ((DP.univ q).P (μ - 1) • t.1, (DP.univ q).P (μ + 1) • t.2) := tw_gen (.P μ) t.1 t.2

theorem tw_E (k : ℤ) (t : Tw q M) : (DP.univ q).E k • t
    = ((sc (z q k) : U q) • (DP.univ q).E k • t.1 + (DP.univ q).E (k - 1) • t.2,
        (sc (z q (-k)) : U q) • (DP.univ q).E k • t.2) := tw_gen (.E k) t.1 t.2

theorem tw_F (k : ℤ) (t : Tw q M) : (DP.univ q).F k • t
    = ((DP.univ q).F k • t.1, (sc (z q (k - 1)) : U q) • (DP.univ q).F (k - 1) •
        (DP.univ q).Ki • t.1 + (DP.univ q).F k • t.2) := tw_gen (.F k) t.1 t.2

theorem tw_sc (r : A) (t : Tw q M) :
    (sc r : U q) • t = ((sc r : U q) • t.1, (sc r : U q) • t.2) := by
  letI := scalars q M
  haveI : IsScalarTower A (U q) M := ⟨fun r u x => by
    rw [Algebra.smul_def, mul_smul]; rfl⟩
  exact congrArg (fun f : Module.End A (M × M) => f t)
    ((U.lift ((DP.univ q).map (Algebra.lsmul A A M)).twist).commutes r)

/-- An additive map that commutes with the scalars and the generators is linear. -/
theorem map_smul_of_gen (f : M →+ N) (h1 : ∀ (r : A) x, f ((sc r : U q) • x) = (sc r : U q) • f x)
    (h2 : ∀ g x, f (U.gen q g • x) = U.gen q g • f x) (u : U q) (x : M) :
    f (u • x) = u • f x := by
  have hu : u ∈ Algebra.adjoin A (Set.range (U.gen q)) := by
    rw [U.adjoin_gen]; exact Algebra.mem_top
  induction hu using Algebra.adjoin_induction generalizing x with
  | mem u hu => obtain ⟨g, rfl⟩ := hu; exact h2 g x
  | algebraMap r => exact h1 r x
  | add u v _ _ hu hv => rw [add_smul, map_add, hu, hv, add_smul]
  | mul u v _ _ hu hv => rw [mul_smul, hu, hv, mul_smul]

/-- The map `f ⊗ id` on `M ⊗ V`. -/
noncomputable def Tw.map (f : M →ₗ[U q] N) : Tw q M →ₗ[U q] Tw q N where
  toFun t := (f t.1, f t.2)
  map_add' s t := Prod.ext (map_add f _ _) (map_add f _ _)
  map_smul' := map_smul_of_gen
    (f := (⟨⟨fun t => ((f t.1, f t.2) : N × N), Prod.ext (map_zero f) (map_zero f)⟩,
      fun s t => Prod.ext (map_add f _ _) (map_add f _ _)⟩ : Tw q M →+ Tw q N))
    (fun r t => by
      rw [tw_sc, tw_sc]; exact Prod.ext (map_smul f _ _) (map_smul f _ _))
    (fun g t => by
      show ((f (U.gen q g • t).1, f (U.gen q g • t).2) : N × N)
        = U.gen q g • (show Tw q N from (f t.1, f t.2))
      rw [show U.gen q g • t = _ from tw_gen g t.1 t.2, tw_gen]
      cases g <;> simp only [map_add, map_smul])

theorem Tw.map_injective {f : M →ₗ[U q] N} (h : Function.Injective f) :
    Function.Injective (Tw.map f) := fun _ _ hst =>
  Prod.ext (h (congrArg Prod.fst hst)) (h (congrArg Prod.snd hst))

theorem Tw.map_surjective {f : M →ₗ[U q] N} (h : Function.Surjective f) :
    Function.Surjective (Tw.map f) := fun t => by
  obtain ⟨x, hx⟩ := h t.1
  obtain ⟨y, hy⟩ := h t.2
  exact ⟨(x, y), Prod.ext hx hy⟩

theorem Tw.range_map {K : Type u} [AddCommGroup K] [Module (U q) K] {i : K →ₗ[U q] M}
    {f : M →ₗ[U q] N} (h : LinearMap.range i = LinearMap.ker f) :
    LinearMap.range (Tw.map i) = LinearMap.ker (Tw.map f) := by
  have h0 : ∀ x, f x = 0 ↔ ∃ y, i y = x := fun x => by
    rw [← LinearMap.mem_ker, ← h, LinearMap.mem_range]
  ext t
  constructor
  · rintro ⟨s, rfl⟩
    exact Prod.ext ((h0 _).2 ⟨_, rfl⟩) ((h0 _).2 ⟨_, rfl⟩)
  · intro ht
    obtain ⟨x, hx⟩ := (h0 t.1).1 (congrArg Prod.fst ht)
    obtain ⟨y, hy⟩ := (h0 t.2).1 (congrArg Prod.snd ht)
    exact ⟨(x, y), Prod.ext hx hy⟩

end Module

/-! ### The classes -/

variable (q) in
/-- `M` has a finite filtration by Weyl modules. -/
def HasDelta (M : Type u) [AddCommGroup M] [Module (U q) M] : Prop :=
  Filt (U := U q) (fun M _ _ => ∃ a, IsDelta q a M) M

variable (q) in
/-- `M` has a finite filtration by dual Weyl modules. -/
def HasNabla (M : Type u) [AddCommGroup M] [Module (U q) M] : Prop :=
  Filt (U := U q) (fun M _ _ => ∃ b, IsNabla q b M) M

theorem iso_delta : Cls.Iso (U := U q) (fun M _ _ => ∃ a, IsDelta q a M) :=
  fun _ _ _ _ _ _ e ⟨a, h⟩ => ⟨a, h.congr e⟩

theorem iso_nabla : Cls.Iso (U := U q) (fun M _ _ => ∃ b, IsNabla q b M) :=
  fun _ _ _ _ _ _ e ⟨b, h⟩ => ⟨b, h.congr e⟩

/-- Extensions of a module with a Weyl filtration by a module with a dual Weyl filtration split. -/
theorem HasDelta.noExt {C N : Type u} [AddCommGroup C] [Module (U q) C] [AddCommGroup N]
    [Module (U q) N] (hC : HasDelta q C) (hN : HasNabla q N) : NoExt (U := U q) C N :=
  hC.noExt_left fun _ _ _ ⟨_, ha⟩ => hN.noExt_right fun _ _ _ ⟨_, hb⟩ => noExt_delta_nabla ha hb

/-! ### Weyl modules -/

section Delta

variable {C : Type u} [AddCommGroup C] [Module (U q) C] {a : ℕ} {v : C}

theorem Prim.Ki (hv : Prim (q := q) a v) : (DP.univ q).Ki • v = (sc (z q (-a)) : U q) • v := by
  conv_lhs => rw [← hv.wt, smul_smul, (DP.univ q).Ki_P, smul_eq_sc, hv.wt]

/-- The last term of a combination. -/
theorem comb_succ (x : C) (c : Fin (a + 1 + 1) → A) : comb (q := q) (a + 1) x c
    = comb (q := q) a x (fun k => c k.castSucc)
      + (sc (c (Fin.last _)) : U q) • (DP.univ q).F ((a + 1 : ℕ) : ℤ) • x :=
  Fin.sum_univ_castSucc _

theorem comb_snoc (x : C) (c : Fin (a + 1) → A) :
    comb (q := q) (a + 1) x (Fin.snoc c 0) = comb (q := q) a x c := by
  rw [comb_succ, Fin.snoc_last, sc, map_zero, zero_smul, add_zero]
  exact congrArg _ (funext fun k => Fin.snoc_castSucc (α := fun _ => A) 0 c k)

/-- The vector `v ⊗ v₊` is primitive of weight `a + 1`. -/
theorem Prim.top (hv : Prim (q := q) a v) :
    Prim (q := q) (M := Tw q C) (a + 1) (show Tw q C from (v, 0)) where
  wt := by
    rw [tw_P]
    refine Prod.ext ?_ (smul_zero _)
    show (DP.univ q).P (((a + 1 : ℕ) : ℤ) - 1) • v = v
    rw [show ((a + 1 : ℕ) : ℤ) - 1 = a by push_cast; ring, hv.wt]
  E k hk := by
    rw [tw_E]
    refine Prod.ext ?_ ?_
    · show (sc _ : U q) • (DP.univ q).E k • v + (DP.univ q).E (k - 1) • (0 : C) = 0
      rw [hv.E k hk, smul_zero, smul_zero, add_zero]
    · show (sc _ : U q) • (DP.univ q).E k • (0 : C) = 0
      rw [smul_zero, smul_zero]
  F k hk := by
    rw [tw_F]
    push_cast at hk
    refine Prod.ext (hv.F k (by omega)) ?_
    show (sc _ : U q) • (DP.univ q).F (k - 1) • (DP.univ q).Ki • v + (DP.univ q).F k • (0 : C) = 0
    rw [hv.Ki, ← sc_comm, hv.F (k - 1) (by omega), smul_zero, smul_zero, smul_zero, add_zero]

/-- The combinations of the `F^{(k)} (v ⊗ v₊)`. -/
theorem comb_top (hv : Prim (q := q) a v) (c : Fin (a + 1 + 1) → A) :
    comb (q := q) (M := Tw q C) (a + 1) (show Tw q C from (v, 0)) c
      = (comb (q := q) a v (fun k => c k.castSucc),
          comb (q := q) a v (fun k => z q ((k : ℕ) - a) * c k.succ)) := by
  have h : ∀ k : Fin (a + 1 + 1), (sc (c k) : U q) • (DP.univ q).F (k : ℕ) •
      (show Tw q C from (v, 0)) = (((sc (c k) : U q) • (DP.univ q).F (k : ℕ) • v,
        (sc (z q ((k : ℕ) - 1 - a) * c k) : U q) • (DP.univ q).F ((k : ℕ) - 1) • v) : C × C) := by
    intro k
    rw [tw_F, tw_sc]
    refine Prod.ext rfl ?_
    show (sc _ : U q) • ((sc _ : U q) • (DP.univ q).F _ • (DP.univ q).Ki • v
      + (DP.univ q).F _ • (0 : C)) = _
    rw [hv.Ki, ← sc_comm, smul_zero, add_zero, smul_smul, smul_smul, ← map_mul, ← map_mul,
      mul_assoc, ← z_add, mul_comm (c k), ← sub_eq_add_neg]
  rw [comb_apply]
  refine (Finset.sum_congr rfl fun k _ => h k).trans (Prod.ext ?_ ?_)
  · refine (Prod.fst_sum (M := C) (N := C)).trans ?_
    rw [Fin.sum_univ_castSucc, comb_apply]
    refine (congrArg _ ?_).trans (add_zero _)
    show (sc _ : U q) • (DP.univ q).F ((a + 1 : ℕ) : ℤ) • v = 0
    rw [hv.F _ (by push_cast; omega), smul_zero]
  · refine (Prod.snd_sum (M := C) (N := C)).trans ?_
    rw [Fin.sum_univ_succ, comb_apply]
    refine (congrArg₂ _ ?_ (Finset.sum_congr rfl fun k _ => ?_)).trans (zero_add _)
    · show (sc _ : U q) • (DP.univ q).F (((0 : ℕ) : ℤ) - 1) • v = 0
      rw [(DP.univ q).F_neg _ (by simp), zero_smul, smul_zero]
    · show (sc (z q (((k : ℕ) + 1 : ℕ) - 1 - a) * c k.succ) : U q)
        • (DP.univ q).F ((((k : ℕ) + 1 : ℕ) : ℤ) - 1) • v = _
      rw [show (((k : ℕ) + 1 : ℕ) : ℤ) - 1 = (k : ℕ) by push_cast; ring]

variable (hv : Prim (q := q) a v) (hb : Function.Bijective (comb (q := q) a v))
include hv hb

theorem comb_top_injective :
    Function.Injective (comb (q := q) (M := Tw q C) (a + 1) (show Tw q C from (v, 0))) := by
  rw [injective_iff_map_eq_zero]
  intro c hc
  rw [comb_top hv] at hc
  have h1 : (fun k : Fin (a + 1) => c k.castSucc) = 0 :=
    (injective_iff_map_eq_zero _).1 hb.1 _ (congrArg Prod.fst hc)
  have h2 := (injective_iff_map_eq_zero _).1 hb.1 _ (congrArg Prod.snd hc)
  funext k
  refine Fin.lastCases ?_ (fun k => congrFun h1 k) k
  have h3 := congrFun h2 (Fin.last a)
  simpa using h3

theorem isDelta_top : IsDelta q (a + 1) hv.top.span := by
  let w : hv.top.span := ⟨_, hv.top.mem_span.2 ⟨_, comb_single_zero _ _⟩⟩
  have hw : ∀ c, (comb (q := q) (a + 1) w c).1 = comb (q := q) (a + 1) w.1 c := fun c =>
    map_comb hv.top.span.subtype _ _ _
  refine ⟨w, ⟨Subtype.ext hv.top.wt, fun k hk => Subtype.ext (hv.top.E k hk),
    fun k hk => Subtype.ext (hv.top.F k hk)⟩, fun c c' h => ?_, fun x => ?_⟩
  · exact comb_top_injective hv hb (by rw [← hw c, ← hw c', h])
  · obtain ⟨c, hc⟩ := x.2
    exact ⟨c, Subtype.ext ((hw c).trans hc)⟩

/-- The quotient of `Δ(a) ⊗ V` by `Δ(a+1)` is `Δ(a-1)`, or zero. -/
theorem filt_top_quot : HasDelta q (Tw q C ⧸ hv.top.span) := by
  have hF : ∀ k : ℤ, (DP.univ q).F k • (show Tw q C from (0, v)) = ((0, (DP.univ q).F k • v) :
      C × C) := fun k => by
    rw [tw_F]
    refine Prod.ext (smul_zero _) ?_
    show (sc _ : U q) • (DP.univ q).F _ • (DP.univ q).Ki • (0 : C) + _ = _
    rw [smul_zero, smul_zero, smul_zero, zero_add]
  -- the elements `(0, F^{(a)} v)` and `(v, 0)` of the submodule
  have mem1 : ((v, 0) : C × C) ∈ hv.top.span := hv.top.mem_span.2 ⟨_, comb_single_zero _ _⟩
  have mem2 : ((0, (DP.univ q).F a • v) : C × C) ∈ hv.top.span := by
    have := hv.top.span.smul_mem ((DP.univ q).F (a + 1)) mem1
    rw [tw_F] at this
    have e : (((DP.univ q).F (a + 1) • v, (sc (z q ((a : ℤ) + 1 - 1)) : U q) •
        (DP.univ q).F ((a : ℤ) + 1 - 1) • (DP.univ q).Ki • v + (DP.univ q).F (a + 1) • (0 : C)) :
        C × C) = (0, (DP.univ q).F a • v) := by
      refine Prod.ext (hv.F _ (by omega)) ?_
      show _ • _ • _ • v + _ = _
      rw [add_sub_cancel_right, hv.Ki, ← sc_comm, smul_zero, add_zero, smul_smul, ← map_mul,
        ← z_add, add_neg_cancel, z_zero, map_one, one_smul]
    exact e ▸ this
  -- every element is congruent to one of the form `(0, y)`, and the last coordinate drops out
  have red : ∀ t : Tw q C, ∃ d : Fin (a + 1) → A,
      t - (show Tw q C from (0, comb (q := q) a v d)) ∈ hv.top.span := by
    intro t
    obtain ⟨c, hc⟩ := hb.2 t.1
    obtain ⟨d, hd⟩ := hb.2 t.2
    let c' : Fin (a + 1 + 1) → A := Fin.snoc c 0
    refine ⟨d - fun k : Fin (a + 1) => z q ((k : ℕ) - a) * c' k.succ, hv.top.mem_span.2 ⟨c', ?_⟩⟩
    rw [comb_top hv]
    refine Prod.ext ?_ ?_
    · show comb (q := q) a v _ = t.1 - 0
      rw [sub_zero, ← hc]
      exact congrArg _ (funext fun k => Fin.snoc_castSucc (α := fun _ => A) 0 c k)
    · show _ = t.2 - comb (q := q) a v _
      rw [map_sub, hd, sub_sub_cancel]
  rcases a with _ | a
  · refine .zero _ ⟨fun x y => ?_⟩
    suffices h : ∀ x : Tw q C ⧸ hv.top.span, x = 0 by rw [h x, h y]
    intro x
    obtain ⟨t, rfl⟩ := Submodule.mkQ_surjective _ x
    obtain ⟨d, hd⟩ := red t
    refine (Submodule.Quotient.mk_eq_zero _).2 ?_
    rw [← sub_add_cancel t (show Tw q C from (0, comb (q := q) 0 v d))]
    refine add_mem hd ?_
    have e : (show Tw q C from (0, comb (q := q) 0 v d))
        = (sc (d 0) : U q) • (show Tw q C from (0, (DP.univ q).F ((0 : ℕ) : ℤ) • v)) := by
      rw [tw_sc]
      refine Prod.ext (smul_zero _).symm ?_
      show comb (q := q) 0 v d = _
      rw [comb_apply]
      exact Fin.sum_univ_one _
    rw [e]
    exact hv.top.span.smul_mem _ mem2
  · set S := hv.top.span
    let w : Tw q C ⧸ S := S.mkQ (show Tw q C from (0, v))
    have hw : ∀ c : Fin (a + 1) → A, comb (q := q) a w c
        = S.mkQ (show Tw q C from (0, comb (q := q) (a + 1) v (Fin.snoc c 0))) := by
      intro c
      rw [← map_comb S.mkQ, comb_snoc, comb_apply]
      simp only [hF, tw_sc]
      refine congrArg _ (Prod.ext ?_ ?_)
      · refine (Prod.fst_sum (M := C) (N := C)).trans ?_
        exact Finset.sum_eq_zero fun k _ => smul_zero _
      · exact Prod.snd_sum (M := C) (N := C)
    refine Filt.of_mem iso_delta ⟨a, w, ⟨?_, fun k hk => ?_, fun k hk => ?_⟩, ?_, fun x => ?_⟩
    · show (DP.univ q).P a • S.mkQ _ = _
      rw [← map_smul, tw_P]
      refine congrArg _ (Prod.ext (smul_zero _) ?_)
      show (DP.univ q).P ((a : ℤ) + 1) • v = v
      exact_mod_cast hv.wt
    · show (DP.univ q).E k • S.mkQ _ = _
      rw [← map_smul, tw_E]
      refine (Submodule.Quotient.mk_eq_zero S).2 ?_
      show ((_ • _ • (0 : C) + (DP.univ q).E (k - 1) • v, _ • (DP.univ q).E k • v) : C × C) ∈ S
      rw [hv.E k hk, smul_zero, smul_zero, smul_zero, zero_add]
      rcases eq_or_lt_of_le (Int.add_one_le_iff.2 hk) with h | h
      · rw [← h, zero_add, sub_self, (DP.univ q).E_zero, one_smul]; exact mem1
      · rw [hv.E (k - 1) (by omega)]; exact S.zero_mem
    · show (DP.univ q).F k • S.mkQ _ = _
      rw [← map_smul, hF]
      refine (Submodule.Quotient.mk_eq_zero S).2 ?_
      rcases eq_or_lt_of_le (Int.add_one_le_iff.2 hk) with h | h
      · rw [← h]; exact_mod_cast mem2
      · rw [hv.F k (by push_cast; omega)]; exact S.zero_mem
    · rw [injective_iff_map_eq_zero]
      intro c hc
      rw [hw] at hc
      obtain ⟨d, hd⟩ := hv.top.mem_span.1 ((Submodule.Quotient.mk_eq_zero S).1 hc)
      rw [comb_top hv] at hd
      have h1 : (fun k : Fin (a + 1 + 1) => d k.castSucc) = 0 :=
        (injective_iff_map_eq_zero _).1 hb.1 _ (congrArg Prod.fst hd)
      have h2 := hb.1 (congrArg Prod.snd hd)
      funext k
      have h3 := congrFun h2 k.castSucc
      rw [Fin.snoc_castSucc] at h3
      rw [← h3, Fin.succ_castSucc, show d k.succ.castSucc = 0 from congrFun h1 k.succ, mul_zero]
      rfl
    · obtain ⟨t, rfl⟩ := S.mkQ_surjective x
      obtain ⟨d, hd⟩ := red t
      refine ⟨fun k => d k.castSucc, ?_⟩
      rw [hw]
      refine ((Submodule.Quotient.eq S).2 ?_).symm
      rw [← sub_add_sub_cancel t (show Tw q C from (0, comb (q := q) (a + 1) v d))]
      refine add_mem hd ?_
      have e : (show Tw q C from (0, comb (q := q) (a + 1) v d))
          - (show Tw q C from (0, comb (q := q) (a + 1) v (Fin.snoc (fun k => d k.castSucc) 0)))
          = (sc (d (Fin.last _)) : U q) •
            (show Tw q C from (0, (DP.univ q).F ((a + 1 : ℕ) : ℤ) • v)) := by
        rw [tw_sc]
        refine Prod.ext ((sub_zero _).trans (smul_zero _).symm) ?_
        show comb (q := q) (a + 1) v d - comb (q := q) (a + 1) v _ = _
        rw [comb_snoc, comb_succ, add_sub_cancel_left]
      rw [e]
      exact S.smul_mem _ mem2

/-- `Δ(a) ⊗ V` has a filtration by Weyl modules. -/
theorem filt_twist_delta : HasDelta q (Tw q C) :=
  Filt.of_exact iso_delta hv.top.span.subtype hv.top.span.mkQ (Submodule.injective_subtype _)
    (Submodule.mkQ_surjective _) (by rw [Submodule.range_subtype, Submodule.ker_mkQ])
    (Filt.of_mem iso_delta ⟨_, isDelta_top hv hb⟩) (filt_top_quot hv hb)

end Delta

/-! ### Dual Weyl modules -/

section Nabla

variable {T N : Type u} [AddCommGroup T] [Module (U q) T] [AddCommGroup N] [Module (U q) N] {b : ℕ}

/-- A linear form of weight `b` that vanishes on the images of `F^{(k)}`, `k > 0`, and of `E^{(k)}`,
`k > b`. It is the same as a map to `∇(b)`. -/
structure Coprim (b : ℕ) (φ : T →+ A) : Prop where
  sc : ∀ r x, φ ((sc r : U q) • x) = r * φ x
  wt : ∀ x, φ ((DP.univ q).P b • x) = φ x
  F : ∀ k : ℤ, 0 < k → ∀ x, φ ((DP.univ q).F k • x) = 0
  E : ∀ k : ℤ, b < k → ∀ x, φ ((DP.univ q).E k • x) = 0

variable {φ : T →+ A}

theorem Coprim.gen_zero (h : Coprim (q := q) b φ) {t : T}
    (ht : ∀ k : ℤ, φ ((DP.univ q).E k • t) = 0) (g : Gen) (j : ℤ) :
    φ ((DP.univ q).E j • U.gen q g • t) = 0 := by
  -- the coordinates of the weight components of `t` vanish
  have hw : ∀ (k μ : ℤ), φ ((DP.univ q).E k • (DP.univ q).P μ • t) = 0 := fun k μ => by
    rw [coord_weight h.wt, P_P]
    split_ifs with e
    · rw [← e, ← coord_weight h.wt, ht]
    · rw [smul_zero, map_zero]
  rcases lt_or_ge j 0 with hj | hj
  · rw [(DP.univ q).E_neg j hj, zero_smul, map_zero]
  lift j to ℕ using hj
  cases g with
  | P μ => exact hw j μ
  | E k =>
    change φ (_ • (DP.univ q).E k • t) = 0
    rcases lt_or_ge k 0 with h0 | h0
    · rw [(DP.univ q).E_neg k h0, zero_smul, smul_zero, map_zero]
    lift k to ℕ using h0
    rw [E_E, h.sc, ht, mul_zero]
  | F k =>
    change φ (_ • (DP.univ q).F k • t) = 0
    rcases lt_or_ge k 0 with h0 | h0
    · rw [(DP.univ q).F_neg k h0, zero_smul, smul_zero, map_zero]
    lift k to ℕ using h0
    rw [coord_weight h.wt, P_F, E_F j k (b - 2 * j + 2 * k) _ (by rw [P_P, if_pos rfl]), map_sum]
    refine Finset.sum_eq_zero fun s _ => ?_
    rw [h.sc]
    rcases lt_trichotomy ((k : ℤ) - s) 0 with h1 | h1 | h1
    · rw [(DP.univ q).F_neg _ h1, zero_smul, map_zero, mul_zero]
    · rw [h1, (DP.univ q).F_zero, one_smul, hw, mul_zero]
    · rw [h.F _ h1, mul_zero]
  | K =>
    change φ (_ • (DP.univ q).K • t) = 0
    rw [coord_weight h.wt, smul_smul ((DP.univ q).P _), (DP.univ q).P_K, smul_eq_sc, ← sc_comm,
      h.sc, hw, mul_zero]
  | Ki =>
    change φ (_ • (DP.univ q).Ki • t) = 0
    rw [coord_weight h.wt, smul_smul ((DP.univ q).P _), (DP.univ q).P_Ki, smul_eq_sc, ← sc_comm,
      h.sc, hw, mul_zero]

/-- The kernel of the map to `∇(b)`. -/
noncomputable def Coprim.ker (h : Coprim (q := q) b φ) : Submodule (U q) T where
  carrier := {t | ∀ k : ℤ, φ ((DP.univ q).E k • t) = 0}
  add_mem' hs ht k := by rw [smul_add, map_add, hs k, ht k, add_zero]
  zero_mem' k := by rw [smul_zero, map_zero]
  smul_mem' u t ht := by
    change ∀ k : ℤ, φ ((DP.univ q).E k • t) = 0 at ht
    change ∀ k : ℤ, φ ((DP.univ q).E k • u • t) = 0
    have hu : u ∈ Algebra.adjoin A (Set.range (U.gen q)) := by
      rw [U.adjoin_gen]; exact Algebra.mem_top
    induction hu using Algebra.adjoin_induction generalizing t with
    | mem u hu => obtain ⟨g, rfl⟩ := hu; exact h.gen_zero ht g
    | algebraMap r => intro k; rw [← sc_comm, h.sc, ht, mul_zero]
    | add u v _ _ hu hv => intro k; rw [add_smul, smul_add, map_add, hu t ht, hv t ht, add_zero]
    | mul u v _ _ hu hv => rw [mul_smul]; exact hu _ (hv t ht)

theorem Coprim.mem_ker (h : Coprim (q := q) b φ) {t : T} :
    t ∈ h.ker ↔ ∀ k : ℤ, φ ((DP.univ q).E k • t) = 0 := Iff.rfl

theorem Coprim.mem_ker_nat (h : Coprim (q := q) b φ) {t : T} :
    t ∈ h.ker ↔ ∀ k : ℕ, k ≤ b → φ ((DP.univ q).E k • t) = 0 := by
  refine ⟨fun ht k _ => ht k, fun ht k => ?_⟩
  rcases lt_or_ge k 0 with h0 | h0
  · rw [(DP.univ q).E_neg k h0, zero_smul, map_zero]
  rcases lt_or_ge (b : ℤ) k with h1 | h1
  · exact h.E k h1 t
  lift k to ℕ using h0
  exact ht k (by omega)

/-- If the coordinates take all values, the quotient by the kernel is `∇(b)`. -/
theorem Coprim.isNabla (h : Coprim (q := q) b φ)
    (hs : Function.Surjective fun (x : T) (j : Fin (b + 1)) => φ ((DP.univ q).E (j : ℕ) • x)) :
    IsNabla q b (T ⧸ h.ker) := by
  have h0 : ∀ t ∈ h.ker, φ t = 0 := fun t ht => by
    have := ht 0
    rwa [(DP.univ q).E_zero, one_smul] at this
  let ψ : (T ⧸ h.ker) →+ A := QuotientAddGroup.lift h.ker.toAddSubgroup φ h0
  have hψ : ∀ t, ψ (h.ker.mkQ t) = φ t := fun t => rfl
  refine ⟨ψ, fun r x => ?_, fun x => ?_, ?_, fun c => ?_⟩
  · obtain ⟨t, rfl⟩ := h.ker.mkQ_surjective x
    rw [← map_smul, hψ, hψ, h.sc]
  · obtain ⟨t, rfl⟩ := h.ker.mkQ_surjective x
    rw [← map_smul, hψ, hψ, h.wt]
  · intro x y hxy
    obtain ⟨s, rfl⟩ := h.ker.mkQ_surjective x
    obtain ⟨t, rfl⟩ := h.ker.mkQ_surjective y
    refine (Submodule.Quotient.eq _).2 (h.mem_ker_nat.2 fun k hk => ?_)
    have := congrFun hxy ⟨k, by omega⟩
    change ψ (_ • h.ker.mkQ s) = ψ (_ • h.ker.mkQ t) at this
    rw [← map_smul, ← map_smul, hψ, hψ] at this
    rw [smul_sub, map_sub]
    exact sub_eq_zero.2 this
  · obtain ⟨t, ht⟩ := hs c
    refine ⟨h.ker.mkQ t, ?_⟩
    rw [← ht]
    funext j
    show ψ (_ • h.ker.mkQ t) = _
    rw [← map_smul, hψ]

/-- The form of `∇(b)` satisfies all conditions. -/
theorem coprim_of_isNabla {φ : N →+ A} (h1 : ∀ r x, φ ((sc r : U q) • x) = r * φ x)
    (h2 : ∀ x, φ ((DP.univ q).P b • x) = φ x)
    (h3 : Function.Injective fun (x : N) (j : Fin (b + 1)) => φ ((DP.univ q).E (j : ℕ) • x)) :
    Coprim (q := q) b φ where
  sc := h1
  wt := h2
  F k hk x := by
    rw [← h2, P_F, eq_zero_of_coord h2 h3 (w := b + 2 * k) (x := (DP.univ q).P (b + 2 * k) • x)
      (by rw [P_P, if_pos rfl]) (fun j _ hw => by omega), smul_zero, map_zero]
  E k hk x := by
    rw [← h2, P_E, eq_zero_of_coord h2 h3 (w := b - 2 * k) (x := (DP.univ q).P (b - 2 * k) • x)
      (by rw [P_P, if_pos rfl]) (fun j hj hw => by omega), smul_zero, map_zero]

variable {φ : N →+ A} (h : Coprim (q := q) b φ)
include h

/-- The form `(x, y) ↦ φ x` on `∇(b) ⊗ V`. -/
theorem Coprim.top : Coprim (q := q) (T := Tw q N) (b + 1) (φ.comp (AddMonoidHom.fst N N)) where
  sc r t := by rw [tw_sc]; exact h.sc r t.1
  wt t := by
    rw [tw_P]
    show φ ((DP.univ q).P (((b + 1 : ℕ) : ℤ) - 1) • t.1) = φ t.1
    rw [show ((b + 1 : ℕ) : ℤ) - 1 = b by push_cast; ring, h.wt]
  F k hk t := by rw [tw_F]; exact h.F k hk t.1
  E k hk t := by
    rw [tw_E]
    push_cast at hk
    show φ (_ • (DP.univ q).E k • t.1 + (DP.univ q).E (k - 1) • t.2) = 0
    rw [map_add, h.sc, h.E k (by omega), h.E (k - 1) (by omega), mul_zero, add_zero]

omit h in
theorem top_coord (t : Tw q N) (hsc : ∀ (r : A) x, φ ((sc r : U q) • x) = r * φ x) (k : ℤ) :
    (φ.comp (AddMonoidHom.fst N N)) ((DP.univ q).E k • t)
      = z q k * φ ((DP.univ q).E k • t.1) + φ ((DP.univ q).E (k - 1) • t.2) := by
  rw [tw_E]
  show φ (_ • (DP.univ q).E k • t.1 + (DP.univ q).E (k - 1) • t.2) = _
  rw [map_add, hsc]

/-- The form `(x, y) ↦ φ y` on the kernel of the map to `∇(b + 1)`. -/
noncomputable def botForm : h.top.ker →+ A :=
  (φ.comp (AddMonoidHom.snd N N)).comp h.top.ker.subtype.toAddMonoidHom

theorem botForm_E (k : ℤ) (t : h.top.ker) :
    botForm h ((DP.univ q).E k • t) = z q (-k) * φ ((DP.univ q).E k • t.1.2) := by
  show φ ((DP.univ q).E k • t.1).2 = _
  rw [tw_E]
  exact h.sc _ _

variable (hb : Function.Bijective fun (x : N) (j : Fin (b + 1)) => φ ((DP.univ q).E (j : ℕ) • x))
include hb

/-- In the kernel, the coordinates of `y` below `b` determine `(x, y)`. -/
theorem bot_eq_zero {t : h.top.ker}
    (ht : ∀ k : ℕ, k < b → φ ((DP.univ q).E k • t.1.2) = 0) : t = 0 := by
  have hk : ∀ k : ℤ, z q k * φ ((DP.univ q).E k • t.1.1) + φ ((DP.univ q).E (k - 1) • t.1.2) = 0 :=
    fun k => by rw [← top_coord _ h.sc]; exact t.2 k
  have hy : t.1.2 = 0 := hb.1 (funext fun k => by
    show φ _ = φ _
    rw [smul_zero, map_zero]
    rcases Nat.lt_succ_iff_lt_or_eq.1 k.2 with h1 | h1
    · exact ht k h1
    · have := hk (b + 1)
      rw [h.E _ (by omega), mul_zero, zero_add, add_sub_cancel_right] at this
      rw [h1, this])
  have hx : t.1.1 = 0 := hb.1 (funext fun k => by
    show φ _ = φ _
    rw [smul_zero, map_zero]
    have := hk (k : ℕ)
    rw [hy, smul_zero, map_zero, add_zero] at this
    calc φ ((DP.univ q).E (k : ℕ) • t.1.1)
        = z q (-((k : ℕ) : ℤ)) * (z q (k : ℕ) * φ ((DP.univ q).E (k : ℕ) • t.1.1)) := by
          rw [← mul_assoc, ← z_add, neg_add_cancel, z_zero, one_mul]
      _ = 0 := by rw [this, mul_zero])
  exact Subtype.ext (Prod.ext hx hy)

theorem isNabla_top : IsNabla q (b + 1) (Tw q N ⧸ h.top.ker) := by
  refine h.top.isNabla fun c => ?_
  obtain ⟨x, hx⟩ := hb.2 (Pi.single 0 (c 0))
  obtain ⟨y, hy⟩ := hb.2 (fun k => c k.succ - z q ((k : ℕ) + 1) *
    φ ((DP.univ q).E ((k : ℕ) + 1) • x))
  refine ⟨(x, y), funext fun k => ?_⟩
  show (φ.comp (AddMonoidHom.fst N N)) _ = _
  rw [top_coord _ h.sc]
  refine Fin.cases ?_ (fun k => ?_) k
  · have := congrFun hx 0
    rw [Pi.single_eq_same] at this
    change φ ((DP.univ q).E ((0 : ℕ) : ℤ) • x) = c 0 at this
    show z q ((0 : ℕ) : ℤ) * φ ((DP.univ q).E ((0 : ℕ) : ℤ) • x)
      + φ ((DP.univ q).E (((0 : ℕ) : ℤ) - 1) • y) = c 0
    rw [this, (DP.univ q).E_neg _ (by simp), zero_smul, map_zero, Nat.cast_zero, z_zero, one_mul,
      add_zero]
  · have := congrFun hy k
    change φ ((DP.univ q).E ((k : ℕ) : ℤ) • y) = _ at this
    show z q (((k : ℕ) + 1 : ℕ) : ℤ) * φ ((DP.univ q).E (((k : ℕ) + 1 : ℕ) : ℤ) • x)
      + φ ((DP.univ q).E ((((k : ℕ) + 1 : ℕ) : ℤ) - 1) • y) = c k.succ
    rw [show (((k : ℕ) + 1 : ℕ) : ℤ) - 1 = (k : ℕ) by push_cast; ring, this]
    push_cast
    ring

theorem filt_top_ker : HasNabla q h.top.ker := by
  rcases b with _ | b
  · exact .zero _ ⟨fun s t => (bot_eq_zero h hb fun k hk => absurd hk (Nat.not_lt_zero k)).trans
      (bot_eq_zero h hb fun k hk => absurd hk (Nat.not_lt_zero k)).symm⟩
  · refine Filt.of_mem iso_nabla ⟨b, botForm h, fun r t => ?_, fun t => ?_, ?_, fun c => ?_⟩
    · show φ ((sc r : U q) • t.1).2 = _
      rw [tw_sc]; exact h.sc r _
    · show φ ((DP.univ q).P b • t.1).2 = φ t.1.2
      rw [tw_P]
      show φ ((DP.univ q).P ((b : ℤ) + 1) • t.1.2) = _
      exact_mod_cast h.wt t.1.2
    · intro s t hst
      rw [← sub_eq_zero]
      refine bot_eq_zero h hb fun k hk => ?_
      have h1 := congrFun hst ⟨k, hk⟩
      change botForm h ((DP.univ q).E (k : ℕ) • s) = botForm h ((DP.univ q).E (k : ℕ) • t) at h1
      have h2 : botForm h ((DP.univ q).E (k : ℕ) • (s - t)) = 0 := by
        rw [smul_sub, map_sub, h1, sub_self]
      rw [botForm_E] at h2
      calc φ ((DP.univ q).E (k : ℕ) • (s - t).1.2)
          = z q (k : ℕ) * (z q (-((k : ℕ) : ℤ)) * φ ((DP.univ q).E (k : ℕ) • (s - t).1.2)) := by
            rw [← mul_assoc, ← z_add, add_neg_cancel, z_zero, one_mul]
        _ = 0 := by rw [h2, mul_zero]
    · obtain ⟨y, hy⟩ := hb.2 (Fin.snoc (fun k : Fin (b + 1) => z q (k : ℕ) * c k) 0)
      have hy1 : ∀ k : Fin (b + 1), φ ((DP.univ q).E (k : ℕ) • y) = z q (k : ℕ) * c k := fun k => by
        have := congrFun hy k.castSucc
        rwa [Fin.snoc_castSucc] at this
      have hy2 : φ ((DP.univ q).E ((b + 1 : ℕ) : ℤ) • y) = 0 := by
        have := congrFun hy (Fin.last _)
        rwa [Fin.snoc_last] at this
      obtain ⟨x, hx⟩ := hb.2 (fun k : Fin (b + 1 + 1) =>
        -(z q (-((k : ℕ) : ℤ)) * φ ((DP.univ q).E ((k : ℕ) - 1) • y)))
      have ht : (show Tw q N from (x, y)) ∈ h.top.ker := by
        refine h.top.mem_ker_nat.2 fun k hk => ?_
        refine (top_coord (show Tw q N from (x, y)) h.sc k).trans ?_
        rcases Nat.lt_succ_iff_lt_or_eq.1 (Nat.lt_succ_of_le hk) with h1 | rfl
        · have := congrFun hx ⟨k, h1⟩
          change φ ((DP.univ q).E (k : ℕ) • x) = -(z q (-(k : ℤ)) * _) at this
          show z q k * φ ((DP.univ q).E (k : ℕ) • x) + φ ((DP.univ q).E ((k : ℤ) - 1) • y) = 0
          rw [this, mul_neg, ← mul_assoc, ← z_add, add_neg_cancel, z_zero, one_mul, neg_add_cancel]
        · show z q _ * φ ((DP.univ q).E _ • x)
            + φ ((DP.univ q).E (((b + 1 + 1 : ℕ) : ℤ) - 1) • y) = 0
          rw [h.E _ (by push_cast; omega), mul_zero, zero_add,
            show ((b + 1 + 1 : ℕ) : ℤ) - 1 = ((b + 1 : ℕ) : ℤ) by push_cast; ring, hy2]
      refine ⟨⟨_, ht⟩, funext fun k => ?_⟩
      show botForm h _ = c k
      rw [botForm_E]
      show z q _ * φ ((DP.univ q).E (k : ℕ) • y) = c k
      rw [hy1, ← mul_assoc, ← z_add, neg_add_cancel, z_zero, one_mul]

theorem filt_twist_nabla : HasNabla q (Tw q N) :=
  Filt.of_exact iso_nabla h.top.ker.subtype h.top.ker.mkQ (Submodule.injective_subtype _)
    (Submodule.mkQ_surjective _) (by rw [Submodule.range_subtype, Submodule.ker_mkQ])
    (filt_top_ker h hb) (Filt.of_mem iso_nabla ⟨_, isNabla_top h hb⟩)

end Nabla

/-! ### Modules with a filtration -/

section Twist

/-- If `S ⊗ V` has a filtration for each factor `S` of `M`, so has `M ⊗ V`. -/
theorem Filt.twist {P : Cls (U q)} (hP : P.Iso)
    (h0 : ∀ (S : Type u) [AddCommGroup S] [Module (U q) S], P S → Filt P (Tw q S))
    {M : Type u} [AddCommGroup M] [Module (U q) M] (h : Filt P M) : Filt P (Tw q M) := by
  induction h with
  | zero M hM => exact .zero _ (inferInstanceAs (Subsingleton (M × M)))
  | step M W _ hq ih =>
    exact .of_exact hP (Tw.map W.subtype) (Tw.map W.mkQ)
      (Tw.map_injective (Submodule.injective_subtype _)) (Tw.map_surjective W.mkQ_surjective)
      (Tw.range_map (by rw [Submodule.range_subtype, Submodule.ker_mkQ])) ih (h0 _ hq)

variable {M : Type u} [AddCommGroup M] [Module (U q) M]

/-- **If `M` has a Weyl filtration, so has `M ⊗ V`.** -/
theorem HasDelta.twist (h : HasDelta q M) : HasDelta q (Tw q M) :=
  Filt.twist iso_delta (fun _ _ _ ⟨_, _, hv, hb⟩ => filt_twist_delta hv hb) h

/-- **If `M` has a dual Weyl filtration, so has `M ⊗ V`.** -/
theorem HasNabla.twist (h : HasNabla q M) : HasNabla q (Tw q M) :=
  Filt.twist iso_nabla
    (fun _ _ _ ⟨_, _, h1, h2, h3⟩ => filt_twist_nabla (coprim_of_isNabla h1 h2 h3.1) h3) h

end Twist

end MathlibExt.TiltingSl2
