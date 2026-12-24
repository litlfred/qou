import MathlibExt.DGBimodule.Cone
import MathlibExt.DGBimodule.OfFamily
import MathlibExt.DGBimodule.SyzygyFlat

/-!
# Replacing the tail of a resolution by a module of cocycles

* `exists_tail`: let `F → Y` be a quasi-isomorphism and `Y` zero in degree `q + 1`. The complex that has the terms of `F` above
  degree `q`, the cocycles of degree `q + 1` in degree `q`, and nothing below, is quasi-isomorphic to the part of `Y` above
  degree `q`.
* `good_cocycles`: for an exact complex whose terms have flat dimension at most `m`, and are flat below a degree `a`, the cocycles
  of degree at most `a - m` are flat.
-/

set_option autoImplicit false

open DirectSum TensorProduct

noncomputable section

namespace MathlibExt.DGBimodule

universe u

variable {R L : Type u} [CommRing R] [Ring L] [Algebra R L] {𝓛 : ℤ → Submodule R L}

section Good

variable {M A B : Type u} [AddCommGroup M] [Module R M] [AddCommGroup A] [Module R A] [AddCommGroup B] [Module R B]

/-- Sums, summands and isomorphic modules. -/
theorem Good.of_two {i : ℕ} (hA : Good R i A) (hB : Good R i B) (a : M →ₗ[R] A) (b : M →ₗ[R] B) (a' : A →ₗ[R] M) (b' : B →ₗ[R] M)
    (h : ∀ x, x = a' (a x) + b' (b x)) : Good R i M := fun W _ _ hW n p hp => by
  have key : ∀ {C : Type u} [AddCommGroup C] [Module R C] (_ : Good R i C) (c : M →ₗ[R] C) (z : LinearMap.ker p ⊗[R] M),
      (LinearMap.ker p).subtype.rTensor M z = 0 → c.lTensor (LinearMap.ker p) z = 0 := fun hC c z hz => hC W hW n p hp (by
    rw [map_zero, ← LinearMap.comp_apply, LinearMap.rTensor_comp_lTensor, ← LinearMap.lTensor_comp_rTensor, LinearMap.comp_apply,
      hz, map_zero])
  refine (injective_iff_map_eq_zero _).2 fun z hz => ?_
  have h1 : (LinearMap.id : M →ₗ[R] M) = a' ∘ₗ a + b' ∘ₗ b := LinearMap.ext h
  rw [← LinearMap.id_apply (R := R) z, ← LinearMap.lTensor_id, h1, LinearMap.lTensor_add, LinearMap.lTensor_comp,
    LinearMap.lTensor_comp, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.comp_apply, key hA a z hz, key hB b z hz, map_zero,
    map_zero, add_zero]

theorem Good.of_retract {i : ℕ} (hA : Good R i A) (a : M →ₗ[R] A) (a' : A →ₗ[R] M) (h : ∀ x, a' (a x) = x) : Good R i M :=
  hA.of_two hA a 0 a' 0 fun x => by rw [h, LinearMap.zero_apply, add_zero]

theorem good_prod {i : ℕ} {p : Submodule R A} {q : Submodule R B} (hp : Good R i p) (hq : Good R i q) : Good R i (p.prod q) :=
  hp.of_two hq ((LinearMap.fst R A B ∘ₗ (p.prod q).subtype).codRestrict p fun x => x.2.1)
    ((LinearMap.snd R A B ∘ₗ (p.prod q).subtype).codRestrict q fun x => x.2.2)
    ((LinearMap.inl R A B ∘ₗ p.subtype).codRestrict (p.prod q) fun x => ⟨x.2, zero_mem _⟩)
    ((LinearMap.inr R A B ∘ₗ q.subtype).codRestrict (p.prod q) fun x => ⟨zero_mem _, x.2⟩)
    fun _ => Subtype.ext (Prod.ext (add_zero _).symm (zero_add _).symm)

end Good

section Cocycles

variable {T : Bi 𝓛} (hT : T.Exact)

/-- The homogeneous cocycles. -/
abbrev cyc (T : Bi 𝓛) (i : ℤ × ℤ) : Submodule R T.X := T.gr i ⊓ LinearMap.ker T.d

include hT in
theorem good_cyc_step [IsNoetherianRing R] {k : ℕ} {p g : ℤ} (h1 : Good R k (T.gr (p, g))) (h2 : Good R (k + 1) (cyc T (p + 1, g))) :
    Good R k (cyc T (p, g)) := by
  refine h1.ker h2 (f := Submodule.inclusion inf_le_left)
    (g := (T.d ∘ₗ (T.gr (p, g)).subtype).codRestrict _ fun x => ⟨T.d_mem x.2, T.d_d _⟩) (Submodule.inclusion_injective _)
    (fun y => ?_) fun x => ⟨fun hx => ⟨⟨x.1, x.2, congrArg Subtype.val hx⟩, rfl⟩, ?_⟩
  · obtain ⟨w, hw, e⟩ := BiCpx.exists_homogeneous y.2.1 (hT _ _ y.2.1 y.2.2)
    rw [add_sub_cancel_right] at hw
    exact ⟨⟨w, hw⟩, Subtype.ext e.symm⟩
  · rintro ⟨y, rfl⟩; exact Subtype.ext y.2.2

include hT in
/-- **Cocycles in low degrees are flat.** -/
theorem good_cocycles [IsNoetherianRing R] {m : ℕ} {a b g : ℤ} (hb : ∀ p, b < p → T.gr (p, g) = ⊥)
    (h1 : ∀ p, Good R m (T.gr (p, g))) {q : ℤ} (h2 : ∀ p, q ≤ p → p < a → Module.Flat R (T.gr (p, g))) (hq : q ≤ a - m) :
    Good R 0 (cyc T (q, g)) := by
  have s1 : ∀ n : ℕ, Good R m (cyc T (b + 1 - n, g)) := fun n => by
    induction n with
    | zero =>
      have e : cyc T (b + 1 - (0 : ℕ), g) = ⊥ := by
        rw [cyc, hb _ (by push_cast; omega), bot_inf_eq]
      rw [e]; exact good_of_flat m
    | succ n ih =>
      refine good_cyc_step hT (h1 _) ?_
      rw [show b + 1 - ((n + 1 : ℕ) : ℤ) + 1 = b + 1 - n by push_cast; ring]
      exact ih.succ
  have s1' : ∀ p, Good R m (cyc T (p, g)) := fun p => by
    by_cases hp : b < p
    · have e : cyc T (p, g) = ⊥ := by rw [cyc, hb _ hp, bot_inf_eq]
      rw [e]; exact good_of_flat m
    · have := s1 (b + 1 - p).toNat
      rwa [Int.toNat_of_nonneg (by omega), show b + 1 - (b + 1 - p) = p by ring] at this
  have s2 : ∀ n : ℕ, q ≤ a - n → Good R (m - n) (cyc T (a - n, g)) := fun n => by
    induction n with
    | zero => exact fun _ => s1' _
    | succ n ih =>
      intro hn
      push_cast at hn
      haveI := h2 (a - ((n + 1 : ℕ) : ℤ)) (by push_cast; omega) (by push_cast; omega)
      refine good_cyc_step hT (good_of_flat _) ?_
      rw [show a - ((n + 1 : ℕ) : ℤ) + 1 = a - n by push_cast; ring]
      have h3 := ih (by omega)
      by_cases hnm : n < m
      · rwa [show m - (n + 1) + 1 = m - n by omega]
      · rw [show m - n = 0 by omega] at h3
        rw [show m - (n + 1) = 0 by omega]; exact h3.succ
  have := s2 (a - q).toNat (by omega)
  rwa [show m - (a - q).toNat = 0 by omega, Int.toNat_of_nonneg (by omega), show a - (a - q) = q by ring] at this

end Cocycles


section Tail

/-- The parts of cohomological degrees above `q`. -/
def upGr (F : Bi 𝓛) (q : ℤ) (i : ℤ × ℤ) : Submodule R F.X := if q < i.1 then F.gr i else ⊥

theorem upGr_le (F : Bi 𝓛) (q : ℤ) (i : ℤ × ℤ) : upGr F q i ≤ F.gr i := by
  rw [upGr]; split_ifs; exacts [le_rfl, bot_le]

theorem mem_upGr {F : Bi 𝓛} {q : ℤ} {i : ℤ × ℤ} (h : q < i.1) {x : F.X} (hx : x ∈ F.gr i) : x ∈ upGr F q i := by
  rw [upGr, if_pos h]; exact hx

theorem upGr_zero {F : Bi 𝓛} {q : ℤ} {i : ℤ × ℤ} (h : ¬ q < i.1) {x : F.X} (hx : x ∈ upGr F q i) : x = 0 := by
  rw [upGr, if_neg h] at hx; exact (Submodule.mem_bot R).1 hx

/-- The subcomplex of cohomological degrees above `q`. -/
def upCpx (h : IsInternal 𝓛) (F : Bi 𝓛) (q : ℤ) : Bi 𝓛 :=
  ofFamily (V := F.X) h (opGr_internal h) (upGr F q) (proj F.internal)
    (fun i x hx => proj_same _ (upGr_le F q i hx)) (fun i j hij x hx => proj_ne _ hij (upGr_le F q j hx))
    (fun {p g k a x} ha hx => by
      by_cases hq : q < p
      · exact mem_upGr (i := (p, g + k)) hq (F.left_mem ha (upGr_le F q _ hx))
      · rw [upGr_zero (i := (p, k)) hq hx, smul_zero]; exact zero_mem _)
    (fun {p g k a x} ha hx => by
      by_cases hq : q < p
      · exact mem_upGr (i := (p, g + k)) hq (F.right_mem ha (upGr_le F q _ hx))
      · rw [upGr_zero (i := (p, k)) hq hx, smul_zero]; exact zero_mem _)
    F.d F.d_left F.d_right (fun {p g x} hx => by
      by_cases hq : q < p
      · exact mem_upGr (i := (p + 1, g)) (by change q < p + 1; omega) (F.d_mem (upGr_le F q _ hx))
      · rw [upGr_zero (i := (p, g)) hq hx, map_zero]; exact zero_mem _) F.d_d

/-- The cocycles of cohomological degree `q`. -/
def atGr (F : Bi 𝓛) (q : ℤ) (i : ℤ × ℤ) : Submodule R F.X := if i.1 = q then cyc F i else ⊥

theorem atGr_le (F : Bi 𝓛) (q : ℤ) (i : ℤ × ℤ) : atGr F q i ≤ cyc F i := by
  rw [atGr]; split_ifs; exacts [le_rfl, bot_le]

theorem mem_atGr {F : Bi 𝓛} {q : ℤ} {i : ℤ × ℤ} (h : i.1 = q) {x : F.X} (hx : x ∈ cyc F i) : x ∈ atGr F q i := by
  rw [atGr, if_pos h]; exact hx

theorem atGr_zero {F : Bi 𝓛} {q : ℤ} {i : ℤ × ℤ} (h : i.1 ≠ q) {x : F.X} (hx : x ∈ atGr F q i) : x = 0 := by
  rw [atGr, if_neg h] at hx; exact (Submodule.mem_bot R).1 hx

/-- The complex of cocycles of degree `q`, with zero differential. -/
def atCpx (h : IsInternal 𝓛) (F : Bi 𝓛) (q : ℤ) : Bi 𝓛 :=
  ofFamily (V := F.X) h (opGr_internal h) (atGr F q) (proj F.internal)
    (fun i x hx => proj_same _ (atGr_le F q i hx).1) (fun i j hij x hx => proj_ne _ hij (atGr_le F q j hx).1)
    (fun {p g k a x} ha hx => by
      by_cases hq : p = q
      · exact mem_atGr (i := (p, g + k)) hq ⟨F.left_mem ha (atGr_le F q _ hx).1, by
          change F.d _ = 0
          rw [F.d_left, show F.d x = 0 from (atGr_le F q _ hx).2, smul_zero]⟩
      · rw [atGr_zero (i := (p, k)) hq hx, smul_zero]; exact zero_mem _)
    (fun {p g k a x} ha hx => by
      by_cases hq : p = q
      · exact mem_atGr (i := (p, g + k)) hq ⟨F.right_mem ha (atGr_le F q _ hx).1, by
          change F.d _ = 0
          rw [F.d_right, show F.d x = 0 from (atGr_le F q _ hx).2, smul_zero]⟩
      · rw [atGr_zero (i := (p, k)) hq hx, smul_zero]; exact zero_mem _)
    F.d F.d_left F.d_right (fun {p g x} hx => by
      rw [show F.d x = 0 from (atGr_le F q _ hx).2]; exact zero_mem _) F.d_d

theorem atCpx_d {h : IsInternal 𝓛} {F : Bi 𝓛} {q : ℤ} (x : (atCpx h F q).X) : F.d x.1 = 0 :=
  (iSup_le (fun i => (atGr_le F q i).trans inf_le_right) : (⨆ i, atGr F q i) ≤ LinearMap.ker F.d) x.2

theorem at_le_up (F : Bi 𝓛) (q : ℤ) : (⨆ i, atGr F (q + 1) i) ≤ ⨆ i, upGr F q i := by
  refine iSup_mono fun i x hx => ?_
  by_cases hi : i.1 = q + 1
  · exact mem_upGr (by omega) (atGr_le F _ i hx).1
  · rw [atGr_zero hi hx]; exact zero_mem _

/-- The cocycles of degree `q + 1`, in the complex of degrees above `q`. -/
def atUp (h : IsInternal 𝓛) (F : Bi 𝓛) (q : ℤ) : BiCpx.Hom (atCpx h F (q + 1)) (upCpx h F q) where
  f := Submodule.inclusion (at_le_up F q)
  left _ _ := rfl
  right _ _ := rfl
  mem {i x} hx := by
    by_cases hi : i.1 = q + 1
    · exact mem_upGr (by omega) (atGr_le F _ i hx).1
    · rw [show x = 0 from Subtype.ext (atGr_zero hi hx), map_zero]; exact zero_mem _
  comm _ := rfl

/-- **The tail.** The complex with the terms of `F` above degree `q` and the cocycles of degree `q + 1` in degree `q`. -/
def tailCpx (h : IsInternal 𝓛) (F : Bi 𝓛) (q : ℤ) : Bi 𝓛 := cone (atUp h F q)

variable {h : IsInternal 𝓛} {F Y : Bi 𝓛} {q : ℤ}

theorem mem_tailCpx {i : ℤ × ℤ} {x : (atCpx h F (q + 1)).X} {y : (upCpx h F q).X} :
    ((x, y) : (tailCpx h F q).X) ∈ (tailCpx h F q).gr i ↔ x.1 ∈ atGr F (q + 1) (i.1 + 1, i.2) ∧ y.1 ∈ upGr F q i := Iff.rfl

/-- The tail is quasi-isomorphic to `Y`, if `Y` vanishes in degrees at most `q + 1`. -/
theorem exists_tail {f : BiCpx.Hom F Y} (hf : f.IsQuasiIso) (hY : ∀ p g, p ≤ q + 1 → Y.gr (p, g) = ⊥) :
    ∃ φ : BiCpx.Hom (tailCpx h F q) Y, φ.IsQuasiIso := by
  have h0 : ∀ z : (atCpx h F (q + 1)).X, f.f z.1 = 0 := fun z => by
    refine (iSup_le (fun i => ?_) : (⨆ i, atGr F (q + 1) i) ≤ LinearMap.ker f.f) z.2
    intro x hx
    by_cases hi : i.1 = q + 1
    · have := f.mem (atGr_le F _ i hx).1
      rwa [show i = (i.1, i.2) from rfl, hY _ _ hi.le, Submodule.mem_bot] at this
    · rw [atGr_zero hi hx]; exact zero_mem _
  let φ : BiCpx.Hom (tailCpx h F q) Y :=
    { f := (f.f ∘ₗ (⨆ i, upGr F q i).subtype) ∘ₗ LinearMap.snd R _ _
      left := fun a x => f.left a x.2.1
      right := fun a x => f.right a x.2.1
      mem := fun {i x} hx => f.mem (upGr_le F q i hx.2)
      comm := fun x => by
        change f.f (x.1.1 + F.d x.2.1) = Y.d (f.f x.2.1)
        rw [map_add, h0, zero_add, f.comm] }
  refine ⟨φ, BiCpx.Hom.isQuasiIso_of_homogeneous _ (fun i y hy hdy => ?_) fun i x hx hdx hz => ?_⟩
  · obtain ⟨p, g⟩ := i
    by_cases hp : q < p
    · obtain ⟨x, hx, hdx, z, -, e⟩ := hf.surj_homogeneous hy hdy
      refine ⟨(0, ⟨x, Submodule.mem_iSup_of_mem (p, g) (mem_upGr hp hx)⟩), Prod.ext ?_ (Subtype.ext ?_), z, e⟩
      · change -(atCpx h F (q + 1)).d 0 = 0; rw [map_zero, neg_zero]
      · change (0 : F.X) + F.d x = 0; rw [zero_add, hdx]
    · rw [hY p g (by omega), Submodule.mem_bot] at hy
      exact ⟨0, map_zero _, 0, by rw [hy, map_zero, map_zero, add_zero]⟩
  · obtain ⟨p, g⟩ := i
    obtain ⟨z, x⟩ := x
    obtain ⟨hx1, hx2⟩ := mem_tailCpx.1 hx
    have h1 : z.1 + F.d x.1 = 0 := congrArg (fun w => w.2.1) hdx
    by_cases hp : q < p
    · have hz0 : z.1 = 0 := atGr_zero (i := (p + 1, g)) (by change p + 1 ≠ q + 1; omega) hx1
      rw [hz0, zero_add] at h1
      obtain ⟨v, hv, e⟩ := BiCpx.exists_homogeneous (upGr_le F q _ hx2) (hf.inj x.1 h1 hz)
      by_cases hp' : q < p - 1
      · refine ⟨(0, ⟨v, Submodule.mem_iSup_of_mem (p - 1, g) (mem_upGr hp' hv)⟩), Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)⟩
        · change z.1 = -F.d 0; rw [hz0, map_zero, neg_zero]
        · change x.1 = 0 + F.d v; rw [zero_add, e]
      · have hx3 : x.1 ∈ atGr F (q + 1) (p, g) := mem_atGr (by change p = q + 1; omega) ⟨upGr_le F q _ hx2, h1⟩
        refine ⟨(⟨x.1, Submodule.mem_iSup_of_mem (p, g) hx3⟩, 0), Prod.ext (Subtype.ext ?_) (Subtype.ext ?_)⟩
        · change z.1 = -F.d x.1; rw [hz0, h1, neg_zero]
        · change x.1 = x.1 + F.d 0; rw [map_zero, add_zero]
    · have hx0 : x.1 = 0 := upGr_zero (i := (p, g)) hp hx2
      rw [hx0, map_zero, add_zero] at h1
      exact ⟨0, by rw [map_zero]; exact Prod.ext (Subtype.ext h1) (Subtype.ext hx0)⟩

end Tail

end MathlibExt.DGBimodule
