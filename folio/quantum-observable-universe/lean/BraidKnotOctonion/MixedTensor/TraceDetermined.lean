import BraidKnotOctonion.MixedTensor.Inner
import HeckeTemperleyLieb.HeckeCocenterCycleTypes

/-!
# A trace on the two-sided Hecke algebra is determined by its values on the standard elements

Halverson, *A q-rational Murnaghan–Nakayama rule*, Theorem 1.4: a character of `H^r_{m,n}(t)` is determined by its values on
the elements `T_ζ`. The proof here is in the presented algebra, for every trace, that is every linear map `χ` with
`χ(xy) = χ(yx)`, with values in any module over any commutative ring, if `t` and `[r] = 1 + t + ⋯ + t^{r−1}` are units
(`TwoHecke.trace_ext`).

* `eq_zero_of_cycles`: the theorem of Geck and Pfeiffer for one Hecke algebra (`HeckeCocenterCycleTypes`), for ascending words.
* `TwoHecke.e_mul_mul_e`: `e x e ∈ e · H^r_{m,n}(t)` for every `x`, the subalgebra by `inner`.
* `TwoHecke.mem_decomp`: the algebra is the sum of the product of its two Hecke algebras and the ideal of `e`.
* So `χ(x e y) = [r]⁻¹ χ(e (y x) e)`, which is a trace on `H^r_{m,n}(t)`, and the theorem follows by induction.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.MixedTensor

open Finset QOU.SchurWeyl QOU.SchurWeyl.HeckeFrobenius
open QOU.IwahoriHecke.JonesNormalForm QOU.IwahoriHecke.HeckeTraceReversal QOU.IwahoriHecke.HeckeCocenter

variable {R M A : Type*} [CommRing R] [AddCommGroup M] [Module R M] [Ring A] [Algebra R A]

/-! ## One Hecke algebra -/

section Hecke

variable {N : ℕ} {a b : R} {s : ℕ → A}

theorem rev_rev (x : Pres N a b) : rev N a b (rev N a b x) = x := by
  induction mem_Hk_top N a b x using Algebra.adjoin_induction with
  | mem x hx =>
    obtain ⟨i, -, rfl⟩ := hx
    rw [rev_pgen, rev_pgen]
  | algebraMap r => rw [rev_algebraMap, rev_algebraMap]
  | add x y _ _ hx hy => rw [rev_add, rev_add, hx, hy]
  | mul x y _ _ hx hy => rw [rev_mul, rev_mul, hx, hy]

theorem rev_dprod (j : ℕ) : ∀ k, rev N a b (dprod (pgen N a b) j k) = run (fun i => pgen N a b (j + i)) k
  | 0 => rev_one
  | k + 1 => by rw [dprod_succ, rev_mul, rev_dprod j k, rev_pgen, run]

theorem rev_blockWord : ∀ l : List ℕ, rev N a b (blockWord (pgen N a b) (l.map (· + 1))) = cycles (pgen N a b) l
  | [] => rev_one
  | k :: l => by
    rw [List.map_cons, blockWord_cons, rev_mul, rev_blockWord l, rev_dprod, cycles]
    rfl

/-- **A trace on a Hecke algebra that is `0` on one ascending word for each partition is `0`.** The list `l` is that of the
parts minus `1`, the last part first. -/
theorem pres_eq_zero {b' : R} (hb : b * b' = 1) (φ : Pres N a b →ₗ[R] M) (hφ : ∀ x y, φ (x * y) = φ (y * x))
    (h : ∀ l : List ℕ, l.Pairwise (· ≤ ·) → size l = N + 1 → φ (cycles (pgen N a b) l) = 0) (x : Pres N a b) : φ x = 0 := by
  let ψ : Pres N a b →ₗ[R] M :=
    { toFun := fun x => φ (rev N a b x)
      map_add' := fun x y => by rw [rev_add, map_add]
      map_smul' := fun c x => by rw [rev_smul, map_smul]; rfl }
  have hψ : ∀ x y, ψ (x * y) = ψ (y * x) := fun x y => by
    change φ (rev N a b (x * y)) = φ (rev N a b (y * x))
    rw [rev_mul, rev_mul, hφ]
  have h1 := trace_eq_zero_of_blockWord N le_rfl ψ (fun x _ y _ => hψ x y) (fun L hpos hsum => by
    have hp := (List.perm_insertionSort (· ≤ ·) L).symm
    rw [trace_blockWord_perm hb hp N le_rfl hsum.le ψ fun x _ y _ => hψ x y]
    have hs : (L.insertionSort (· ≤ ·)).Pairwise (· ≤ ·) := List.pairwise_insertionSort (· ≤ ·) L
    generalize L.insertionSort (· ≤ ·) = L' at hp hs
    have h2 : (L'.map (· - 1)).map (· + 1) = L' := by
      rw [List.map_map]
      refine (List.map_congr_left fun p hp' => ?_).trans (List.map_id _)
      have := hpos p (hp.mem_iff.2 hp')
      simp only [Function.comp_apply, id]; omega
    rw [← h2]
    change φ (rev N a b _) = 0
    rw [rev_blockWord]
    refine h _ (List.pairwise_map.2 (hs.imp fun h => Nat.sub_le_sub_right h 1)) ?_
    rw [size, h2, ← hp.sum_eq, hsum]) (rev N a b x) (mem_Hk_top _ _ _ _)
  change φ (rev N a b (rev N a b x)) = 0 at h1
  rwa [rev_rev] at h1

variable (hs : HeckeFamily N a b s)

include hs

theorem exists_lift {x : A} (hx : x ∈ Algebra.adjoin R (s '' Set.Iio N)) : ∃ y, lift hs y = x := by
  have h : Algebra.adjoin R (s '' Set.Iio N) ≤ (lift hs).range := by
    refine Algebra.adjoin_le ?_
    rintro _ ⟨i, hi, rfl⟩
    exact ⟨_, lift_pgen hs hi⟩
  exact h hx

theorem lift_mem (y : Pres N a b) : lift hs y ∈ Algebra.adjoin R (s '' Set.Iio N) :=
  lift_mem_adjoin hs le_rfl (mem_Hk_top _ _ _ y)

/-- The same for a Hecke algebra in another algebra. -/
theorem eq_zero_of_cycles {b' : R} (hb : b * b' = 1) (φ : A →ₗ[R] M)
    (hφ : ∀ x ∈ Algebra.adjoin R (s '' Set.Iio N), ∀ y ∈ Algebra.adjoin R (s '' Set.Iio N), φ (x * y) = φ (y * x))
    (h : ∀ l : List ℕ, l.Pairwise (· ≤ ·) → size l = N + 1 → φ (cycles s l) = 0) {x : A}
    (hx : x ∈ Algebra.adjoin R (s '' Set.Iio N)) : φ x = 0 := by
  obtain ⟨y, rfl⟩ := exists_lift hs hx
  refine pres_eq_zero hb (φ ∘ₗ (lift hs).toLinearMap) (fun x y => ?_) (fun l hl hN => ?_) y
  · change φ (lift hs (x * y)) = φ (lift hs (y * x))
    rw [map_mul (lift hs), map_mul (lift hs)]; exact hφ _ (lift_mem hs x) _ (lift_mem hs y)
  · change φ (lift hs _) = 0
    rw [map_cycles, cycles_congr fun i hi => lift_pgen hs (show i < N by omega)]
    exact h l hl hN

/-- **Double cosets** of the Hecke algebra of the first `N − 1` generators. -/
theorem mem_coset {x : A} (hx : x ∈ Algebra.adjoin R (s '' Set.Iio N)) :
    x ∈ Submodule.span R {z | ∃ d₁ ∈ Algebra.adjoin R (s '' Set.Iio (N - 1)), ∃ d₂ ∈ Algebra.adjoin R (s '' Set.Iio (N - 1)),
      ∃ u, (u = 1 ∨ 0 < N ∧ u = s (N - 1)) ∧ z = d₁ * u * d₂} := by
  obtain ⟨y, rfl⟩ := exists_lift hs hx
  have hy := mem_Hk_top N a b y
  cases N with
  | zero =>
    rw [Hk_zero, Algebra.mem_bot] at hy
    obtain ⟨c, rfl⟩ := hy
    refine Submodule.subset_span ⟨_, Subalgebra.algebraMap_mem _ c, 1, one_mem _, 1, Or.inl rfl, ?_⟩
    rw [AlgHom.commutes, mul_one, mul_one]
  | succ k =>
    refine (Submodule.span_le (p := (Submodule.span R _).comap (lift hs).toLinearMap)).2 ?_ (mem_span_succ le_rfl hy)
    rintro z (hz | ⟨x, hx, d, hd, rfl⟩)
    · exact Submodule.subset_span ⟨_, lift_mem_adjoin hs (Nat.le_succ k) hz, 1, one_mem _, 1, Or.inl rfl, by
        rw [mul_one, mul_one]; rfl⟩
    · refine Submodule.subset_span ⟨_, lift_mem_adjoin hs (Nat.le_succ k) hx, _, lift_mem_adjoin hs (Nat.le_succ k) hd, _,
        Or.inr ⟨Nat.succ_pos k, rfl⟩, ?_⟩
      change lift hs _ = _
      rw [map_mul, map_mul, lift_pgen hs (Nat.lt_succ_self k)]; rfl

end Hecke

theorem commute_of_adjoin {S T : Set A} (h : ∀ x ∈ S, ∀ y ∈ T, Commute x y) {x y : A} (hx : x ∈ Algebra.adjoin R S)
    (hy : y ∈ Algebra.adjoin R T) : Commute x y := by
  have h1 : ∀ x ∈ S, Commute x y := fun x hx =>
    Algebra.commute_of_mem_adjoin_of_forall_mem_commute hy fun y hy => h x hx y hy
  exact (Algebra.commute_of_mem_adjoin_of_forall_mem_commute hx fun x hx => (h1 x hx).symm).symm

namespace TwoHecke

variable {t : Rˣ} {r m n : ℕ}

/-! ## The two Hecke algebras in the two-sided Hecke algebra -/

theorem famV : HeckeFamily (m - 1) ((t : R) - 1) (t : R) (g t r m n) where
  quad i hi := (rels t r m n).quad i (by omega)
  braid i hi := ((rels t r m n).braid i (by omega)).symm
  comm i j hij hj := (rels t r m n).comm i j (by omega) (by omega)

theorem gsi_quad {j : ℕ} (hj : j + 1 < n) : gsi t r m n j * gsi t r m n j =
    (((t⁻¹ : Rˣ) : R) - 1) • gsi t r m n j + ((t⁻¹ : Rˣ) : R) • 1 := by
  have h1 := gsi_mul_gs t r m n hj
  have h2 : gs t r m n j = (t : R) • gsi t r m n j + ((t : R) - 1) • 1 := by
    rw [gsi, smul_smul, t.mul_inv, one_smul, sub_add_cancel]
  rw [h2, mul_add, mul_smul_comm, mul_smul_comm, mul_one] at h1
  have h3 := congrArg (((t⁻¹ : Rˣ) : R) • ·) h1
  simp only [smul_add, smul_smul, t.inv_mul, one_smul] at h3
  rw [eq_sub_of_add_eq h3, mul_sub, t.inv_mul, mul_one]
  module

theorem gsi_braid {j : ℕ} (hj : j + 2 < n) : gsi t r m n j * gsi t r m n (j + 1) * gsi t r m n j =
    gsi t r m n (j + 1) * gsi t r m n j * gsi t r m n (j + 1) :=
  inv_braid (gs_mul_gsi t r m n (by omega)) (gsi_mul_gs t r m n (by omega)) (gs_mul_gsi t r m n (by omega))
    (gsi_mul_gs t r m n (by omega)) ((rels t r m n).braids j hj).symm

theorem gsi_comm {i j : ℕ} (hij : i + 1 < j) (hj : j + 1 < n) : Commute (gsi t r m n j) (gsi t r m n i) := by
  have h := gs_gsi_comm (t := t) (r := r) (m := m) hij hj
  exact (h.sub_left ((Commute.one_left _).smul_left _)).smul_left _

theorem famW : HeckeFamily (n - 1) (((t⁻¹ : Rˣ) : R) - 1) ((t⁻¹ : Rˣ) : R) (gsi t r m n) where
  quad i hi := gsi_quad (by omega)
  braid i hi := gsi_braid (by omega)
  comm i j hij hj := (gsi_comm (by omega) (by omega)).symm

/-- The second Hecke algebra, with the generators in the other order. -/
theorem famW' : HeckeFamily (n - 1) (((t⁻¹ : Rˣ) : R) - 1) ((t⁻¹ : Rˣ) : R) (fun i => gsi t r m n (n - 2 - i)) where
  quad i hi := gsi_quad (by omega)
  braid i hi := by
    have h := gsi_braid (t := t) (r := r) (m := m) (n := n) (j := n - 2 - (i + 1)) (by omega)
    rw [show n - 2 - (i + 1) + 1 = n - 2 - i by omega] at h
    exact h.symm
  comm i j hij hj := gsi_comm (by omega) (by omega)

variable (t r m n) in
/-- The Hecke algebra of the `g_i`. -/
def HV : Subalgebra R (TwoHecke t r m n) := Algebra.adjoin R (g t r m n '' Set.Iio (m - 1))

variable (t r m n) in
/-- The Hecke algebra of the `g*_j`. -/
def HW : Subalgebra R (TwoHecke t r m n) := Algebra.adjoin R (gsi t r m n '' Set.Iio (n - 1))

theorem HV_HW {x y : TwoHecke t r m n} (hx : x ∈ HV t r m n) (hy : y ∈ HW t r m n) : Commute x y := by
  refine commute_of_adjoin ?_ hx hy
  rintro _ ⟨i, hi, rfl⟩ _ ⟨j, hj, rfl⟩
  simp only [Set.mem_Iio] at hi hj
  exact g_gsi_comm (by omega) (by omega)

theorem gs_mem_HW {j : ℕ} (hj : j + 1 < n) : gs t r m n j ∈ HW t r m n := by
  have h2 : gs t r m n j = (t : R) • gsi t r m n j + ((t : R) - 1) • 1 := by
    rw [gsi, smul_smul, t.mul_inv, one_smul, sub_add_cancel]
  rw [h2]
  exact add_mem (Subalgebra.smul_mem _ (show gsi t r m n j ∈ HW t r m n from Algebra.subset_adjoin ⟨j, by simp only [Set.mem_Iio]; omega, rfl⟩) _)
    (Subalgebra.smul_mem _ (one_mem _) _)

/-- A submodule that is stable under right multiplication by the generators is a right ideal. -/
theorem mul_mem_of_generators (U : Submodule R (TwoHecke t r m n))
    (hg : ∀ i, i + 1 < m → ∀ u ∈ U, u * g t r m n i ∈ U) (hgs : ∀ j, j + 1 < n → ∀ u ∈ U, u * gs t r m n j ∈ U)
    (he : 0 < m → 0 < n → ∀ u ∈ U, u * e t r m n ∈ U) (z : TwoHecke t r m n) : ∀ u ∈ U, u * z ∈ U := by
  obtain ⟨z, rfl⟩ := RingQuot.mkAlgHom_surjective R (TwoRel t r m n) z
  induction z using FreeAlgebra.induction with
  | grade0 c =>
    intro u hu
    rw [AlgHom.commutes, ← Algebra.commutes, ← Algebra.smul_def]; exact U.smul_mem c hu
  | grade1 x =>
    cases x with
    | g i h =>
      have h1 : RingQuot.mkAlgHom R (TwoRel t r m n) (FreeAlgebra.ι R (.g i h)) = g t r m n i := by rw [g, fG, dif_pos h]; rfl
      rw [h1]; exact hg i h
    | gs j h =>
      have h1 : RingQuot.mkAlgHom R (TwoRel t r m n) (FreeAlgebra.ι R (.gs j h)) = gs t r m n j := by rw [gs, fGs, dif_pos h]; rfl
      rw [h1]; exact hgs j h
    | e h =>
      have h1 : RingQuot.mkAlgHom R (TwoRel t r m n) (FreeAlgebra.ι R (.e h)) = e t r m n := by rw [e, fE, dif_pos h]; rfl
      rw [h1]; exact he h.1 h.2
  | mul a b ha hb => intro u hu; rw [map_mul, ← mul_assoc]; exact hb _ (ha u hu)
  | add a b ha hb => intro u hu; rw [map_add, mul_add]; exact U.add_mem (ha u hu) (hb u hu)

/-- **The algebra is spanned by the products of the two Hecke algebras and the ideal of `e`.** -/
theorem mem_decomp (z : TwoHecke t r m n) : z ∈ Submodule.span R ({u | ∃ x ∈ HV t r m n, ∃ y ∈ HW t r m n, u = x * y} ∪
    {u | ∃ x y, u = x * e t r m n * y}) := by
  have key := mul_mem_of_generators (t := t) (r := r) (m := m) (n := n) (Submodule.span R
    ({u | ∃ x ∈ HV t r m n, ∃ y ∈ HW t r m n, u = x * y} ∪ {u | ∃ x y, u = x * e t r m n * y})) ?_ ?_ ?_ z 1
    (Submodule.subset_span (Or.inl ⟨1, one_mem _, 1, one_mem _, (one_mul 1).symm⟩))
  · rwa [one_mul] at key
  · intro i hi u hu
    refine (Submodule.span_le (p := (Submodule.span R _).comap (LinearMap.mulRight R (g t r m n i)))).2 ?_ hu
    rintro _ (⟨x, hx, y, hy, rfl⟩ | ⟨x, y, rfl⟩)
    · have hgi : g t r m n i ∈ HV t r m n := Algebra.subset_adjoin ⟨i, by simp only [Set.mem_Iio]; omega, rfl⟩
      refine Submodule.subset_span (Or.inl ⟨x * g t r m n i, mul_mem hx hgi, y, hy, ?_⟩)
      rw [LinearMap.mulRight_apply, mul_assoc, ← (HV_HW hgi hy).eq, mul_assoc]
    · exact Submodule.subset_span (Or.inr ⟨x, y * g t r m n i, by rw [LinearMap.mulRight_apply, mul_assoc]⟩)
  · intro j hj u hu
    refine (Submodule.span_le (p := (Submodule.span R _).comap (LinearMap.mulRight R (gs t r m n j)))).2 ?_ hu
    rintro _ (⟨x, hx, y, hy, rfl⟩ | ⟨x, y, rfl⟩)
    · exact Submodule.subset_span (Or.inl ⟨x, hx, y * gs t r m n j, mul_mem hy (gs_mem_HW hj), by
        rw [LinearMap.mulRight_apply, mul_assoc]⟩)
    · exact Submodule.subset_span (Or.inr ⟨x, y * gs t r m n j, by rw [LinearMap.mulRight_apply, mul_assoc]⟩)
  · intro _ _ u _
    exact Submodule.subset_span (Or.inr ⟨u, 1, (mul_one _).symm⟩)

/-! ## The corner of `e` -/

variable (t r m n) in
/-- The submodule `e · H^r_{m,n}(t)`. -/
noncomputable def corner : Submodule R (TwoHecke t r (m + 1) (n + 1)) :=
  LinearMap.range (LinearMap.mulLeft R (e t r (m + 1) (n + 1)) ∘ₗ (inner t r m n).toLinearMap)

theorem mem_corner (b : TwoHecke t r m n) : e t r (m + 1) (n + 1) * inner t r m n b ∈ corner t r m n := ⟨b, rfl⟩

theorem mul_corner (b b' : TwoHecke t r m n) {z : TwoHecke t r (m + 1) (n + 1)} (hz : z ∈ corner t r m n) :
    inner t r m n b * z * inner t r m n b' ∈ corner t r m n := by
  obtain ⟨c, rfl⟩ := hz
  refine ⟨b * c * b', ?_⟩
  change e t r (m + 1) (n + 1) * inner t r m n (b * c * b') = inner t r m n b * (e t r (m + 1) (n + 1) * inner t r m n c) * _
  rw [map_mul, map_mul, ← mul_assoc (inner t r m n b), ← (e_mul_inner b).eq]
  simp only [mul_assoc]

theorem e_mem_corner : e t r (m + 1) (n + 1) ∈ corner t r m n := ⟨1, by
  change e t r (m + 1) (n + 1) * inner t r m n 1 = _; rw [map_one, mul_one]⟩

/-- `e u u' e` for `u ∈ {1, g_m}` and `u' ∈ {1, g*_1⁻¹}`. -/
theorem core_mem {u u' : TwoHecke t r (m + 1) (n + 1)} (hu : u = 1 ∨ 0 < m ∧ u = g t r (m + 1) (n + 1) (m - 1))
    (hu' : u' = 1 ∨ 0 < n ∧ u' = gsi t r (m + 1) (n + 1) 0) :
    e t r (m + 1) (n + 1) * u * u' * e t r (m + 1) (n + 1) ∈ corner t r m n := by
  have H := rels t r (m + 1) (n + 1)
  rcases hu with rfl | ⟨hm, rfl⟩ <;> rcases hu' with rfl | ⟨hn, rfl⟩
  · rw [mul_one, mul_one, H.e_e (by omega) (by omega)]; exact Submodule.smul_mem _ _ e_mem_corner
  · rw [mul_one, e_gsi_e hn]; exact Submodule.smul_mem _ _ e_mem_corner
  · have h := H.e_g_e (by omega) (by omega)
    rw [show m + 1 - 2 = m - 1 by omega] at h
    rw [mul_one, h]; exact Submodule.smul_mem _ _ e_mem_corner
  · rw [e_g_gsi_e hm hn, ← (e_mul_ctr_one hm hn).1, ← inner_e hm hn]; exact mem_corner _

theorem mid_mem {x y : TwoHecke t r (m + 1) (n + 1)} (hx : x ∈ HV t r (m + 1) (n + 1)) (hy : y ∈ HW t r (m + 1) (n + 1)) :
    e t r (m + 1) (n + 1) * x * y * e t r (m + 1) (n + 1) ∈ corner t r m n := by
  have hy' : y ∈ Algebra.adjoin R ((fun i => gsi t r (m + 1) (n + 1) (n + 1 - 2 - i)) '' Set.Iio (n + 1 - 1)) := by
    refine Algebra.adjoin_mono ?_ hy
    rintro _ ⟨j, hj, rfl⟩
    simp only [Set.mem_Iio] at hj
    exact ⟨n - 1 - j, by simp only [Set.mem_Iio]; omega, by simp only; congr 1; omega⟩
  -- the smaller algebras are in the image
  have hV : ∀ d ∈ Algebra.adjoin R (g t r (m + 1) (n + 1) '' Set.Iio (m + 1 - 1 - 1)), ∃ b, inner t r m n b = d := by
    intro d hd
    have h : Algebra.adjoin R (g t r (m + 1) (n + 1) '' Set.Iio (m + 1 - 1 - 1)) ≤ (inner t r m n).range := by
      refine Algebra.adjoin_le ?_
      rintro _ ⟨i, hi, rfl⟩
      simp only [Set.mem_Iio] at hi
      exact ⟨_, inner_g (by omega)⟩
    exact h hd
  have hW : ∀ d ∈ Algebra.adjoin R ((fun i => gsi t r (m + 1) (n + 1) (n + 1 - 2 - i)) '' Set.Iio (n + 1 - 1 - 1)),
      ∃ b, inner t r m n b = d := by
    intro d hd
    have h : Algebra.adjoin R ((fun i => gsi t r (m + 1) (n + 1) (n + 1 - 2 - i)) '' Set.Iio (n + 1 - 1 - 1)) ≤
        (inner t r m n).range := by
      refine Algebra.adjoin_le ?_
      rintro _ ⟨i, hi, rfl⟩
      simp only [Set.mem_Iio] at hi
      refine ⟨_, (inner_gsi (j := n - 2 - i) (by omega)).trans ?_⟩
      simp only; congr 1; omega
    exact h hd
  have hVle : Algebra.adjoin R (g t r (m + 1) (n + 1) '' Set.Iio (m + 1 - 1 - 1)) ≤ HV t r (m + 1) (n + 1) :=
    Algebra.adjoin_mono (Set.image_mono (Set.Iio_subset_Iio (by omega)))
  have hWle : Algebra.adjoin R ((fun i => gsi t r (m + 1) (n + 1) (n + 1 - 2 - i)) '' Set.Iio (n + 1 - 1 - 1)) ≤
      HW t r (m + 1) (n + 1) := by
    refine Algebra.adjoin_mono ?_
    rintro _ ⟨i, hi, rfl⟩
    simp only [Set.mem_Iio] at hi
    exact ⟨_, by simp only [Set.mem_Iio]; omega, rfl⟩
  refine (Submodule.span_le (p := (corner t r m n).comap (LinearMap.mulRight R (e t r (m + 1) (n + 1)) ∘ₗ
    LinearMap.mulRight R y ∘ₗ LinearMap.mulLeft R (e t r (m + 1) (n + 1))))).2 ?_ (mem_coset famV hx)
  rintro _ ⟨d₁, hd₁, d₂, hd₂, u, hu, rfl⟩
  refine (Submodule.span_le (p := (corner t r m n).comap (LinearMap.mulRight R (e t r (m + 1) (n + 1)) ∘ₗ
    LinearMap.mulLeft R (e t r (m + 1) (n + 1) * (d₁ * u * d₂))))).2 ?_ (mem_coset famW' hy')
  rintro _ ⟨f₁, hf₁, f₂, hf₂, u', hu', rfl⟩
  have hu1 : u ∈ HV t r (m + 1) (n + 1) := by
    rcases hu with rfl | ⟨h, rfl⟩
    · exact one_mem _
    · exact Algebra.subset_adjoin ⟨_, by simp only [Set.mem_Iio]; omega, rfl⟩
  have hu1' : u' ∈ HW t r (m + 1) (n + 1) := by
    rcases hu' with rfl | ⟨h, rfl⟩
    · exact one_mem _
    · exact Algebra.subset_adjoin ⟨_, by simp only [Set.mem_Iio]; omega, rfl⟩
  have c1 := HV_HW (hVle hd₂) (hWle hf₁)
  have c2 := HV_HW hu1 (hWle hf₁)
  have c3 := HV_HW (hVle hd₂) hu1'
  obtain ⟨b₁, rfl⟩ := hV _ hd₁
  obtain ⟨b₂, rfl⟩ := hV _ hd₂
  obtain ⟨c₁, rfl⟩ := hW _ hf₁
  obtain ⟨c₂, rfl⟩ := hW _ hf₂
  have h1 := mul_corner (b₁ * c₁) (b₂ * c₂) (core_mem (t := t) (r := r) (m := m) (n := n) (u := u) (u' := u') hu (by
    refine hu'.imp id fun h => ⟨by omega, h.2.trans ?_⟩
    exact congrArg _ (by omega)))
  refine (congrArg (· ∈ corner t r m n) ?_).mp h1
  change _ = e t r (m + 1) (n + 1) * (inner t r m n b₁ * u * inner t r m n b₂) * (inner t r m n c₁ * u' * inner t r m n c₂) *
    e t r (m + 1) (n + 1)
  have e1 := (e_mul_inner (t := t) (r := r) (b₁ * c₁)).eq
  have e2 := (e_mul_inner (t := t) (r := r) (b₂ * c₂)).eq
  rw [map_mul] at e1 e2 ⊢
  rw [map_mul]
  calc _ = (inner t r m n b₁ * inner t r m n c₁ * e t r (m + 1) (n + 1)) * u * u' *
        (e t r (m + 1) (n + 1) * (inner t r m n b₂ * inner t r m n c₂)) := by simp only [mul_assoc]
    _ = e t r (m + 1) (n + 1) * inner t r m n b₁ * (inner t r m n c₁ * u) * (u' * inner t r m n b₂) * inner t r m n c₂ *
        e t r (m + 1) (n + 1) := by rw [← e1, e2]; simp only [mul_assoc]
    _ = e t r (m + 1) (n + 1) * inner t r m n b₁ * u * (inner t r m n c₁ * inner t r m n b₂) * u' * inner t r m n c₂ *
        e t r (m + 1) (n + 1) := by rw [← c2.eq, ← c3.eq]; simp only [mul_assoc]
    _ = _ := by rw [← c1.eq]; simp only [mul_assoc]

/-- **The corner**: `e z e ∈ e · H^r_{m,n}(t)`. -/
theorem e_mul_mul_e (z : TwoHecke t r (m + 1) (n + 1)) :
    ∃ b, e t r (m + 1) (n + 1) * z * e t r (m + 1) (n + 1) = e t r (m + 1) (n + 1) * inner t r m n b := by
  let U : Submodule R (TwoHecke t r (m + 1) (n + 1)) := Submodule.span R {u | ∃ b, ∃ x ∈ HV t r (m + 1) (n + 1),
    ∃ y ∈ HW t r (m + 1) (n + 1), u = inner t r m n b * e t r (m + 1) (n + 1) * x * y}
  have hc : ∀ w ∈ corner t r m n, w ∈ U := by
    rintro _ ⟨b, rfl⟩
    refine Submodule.subset_span ⟨b, 1, one_mem _, 1, one_mem _, ?_⟩
    rw [mul_one, mul_one, ← (e_mul_inner b).eq]; rfl
  have hUe : ∀ u ∈ U, u * e t r (m + 1) (n + 1) ∈ corner t r m n := by
    intro u hu
    refine (Submodule.span_le (p := (corner t r m n).comap (LinearMap.mulRight R (e t r (m + 1) (n + 1))))).2 ?_ hu
    rintro _ ⟨b, x, hx, y, hy, rfl⟩
    have h := mul_corner b 1 (mid_mem hx hy)
    rw [map_one, mul_one] at h
    refine (congrArg (· ∈ corner t r m n) ?_).mp h
    rw [LinearMap.mulRight_apply]; simp only [mul_assoc]
  have key := mul_mem_of_generators U ?_ ?_ (fun _ _ u hu => hc _ (hUe u hu)) z (e t r (m + 1) (n + 1)) (hc _ e_mem_corner)
  · obtain ⟨b, hb⟩ := hUe _ key
    exact ⟨b, hb.symm⟩
  · intro i hi u hu
    refine (Submodule.span_le (p := U.comap (LinearMap.mulRight R (g t r (m + 1) (n + 1) i)))).2 ?_ hu
    rintro _ ⟨b, x, hx, y, hy, rfl⟩
    have hgi : g t r (m + 1) (n + 1) i ∈ HV t r (m + 1) (n + 1) :=
      Algebra.subset_adjoin ⟨i, by simp only [Set.mem_Iio]; omega, rfl⟩
    refine Submodule.subset_span ⟨b, x * g t r (m + 1) (n + 1) i, mul_mem hx hgi, y, hy, ?_⟩
    rw [LinearMap.mulRight_apply, mul_assoc _ y, ← (HV_HW hgi hy).eq]; simp only [mul_assoc]
  · intro j hj u hu
    refine (Submodule.span_le (p := U.comap (LinearMap.mulRight R (gs t r (m + 1) (n + 1) j)))).2 ?_ hu
    rintro _ ⟨b, x, hx, y, hy, rfl⟩
    refine Submodule.subset_span ⟨b, x, hx, y * gs t r (m + 1) (n + 1) j, mul_mem hy (gs_mem_HW hj), ?_⟩
    rw [LinearMap.mulRight_apply, mul_assoc _ y]

/-! ## The theorem -/

theorem exists_list (g : ℕ → A) {k : ℕ} {l : List ℕ} (hl : l.Pairwise (· ≤ ·)) (h : size l = k - 1 + 1) :
    ∃ l₀ : List ℕ, l₀.Pairwise (· ≤ ·) ∧ size l₀ = k ∧ cycles g l₀ = cycles g l := by
  by_cases hk : 1 ≤ k
  · exact ⟨l, hl, by omega, rfl⟩
  · refine ⟨[], List.Pairwise.nil, by simp [size]; omega, ?_⟩
    have h1 : ∀ {l : List ℕ}, size l = 1 → cycles g l = 1
      | [], _ => rfl
      | a :: l, h => by
        rw [size_cons] at h
        obtain rfl : a = 0 := by omega
        have h2 : l = [] := by
          cases l with
          | nil => rfl
          | cons a l => rw [size_cons] at h; omega
        subst h2; exact one_mul 1
    exact (h1 (by omega)).symm

/-- A trace that is `0` on the standard elements with no contraction is `0` on the products of the two Hecke algebras. -/
theorem trace_hecke {χ : TwoHecke t r m n →ₗ[R] M} (hχ : ∀ x y, χ (x * y) = χ (y * x))
    (h : ∀ l l' : List ℕ, l.Pairwise (· ≤ ·) → l'.Pairwise (· ≤ ·) → size l = m → size l' = n → χ (std t r m n 0 l l') = 0)
    {x y : TwoHecke t r m n} (hx : x ∈ HV t r m n) (hy : y ∈ HW t r m n) : χ (x * y) = 0 := by
  have hcy : ∀ l : List ℕ, size l = n - 1 + 1 → cycles (gsi t r m n) l ∈ HW t r m n := fun l hl => by
    have h1 : cycles (gsi t r m n) l = lift famW (cycles (pgen (n - 1) _ _) l) := by
      rw [map_cycles]; exact (cycles_congr fun i hi => lift_pgen famW (show i < n - 1 by omega)).symm
    rw [h1]; exact lift_mem famW _
  refine eq_zero_of_cycles famW (b' := (t : R)) t.inv_mul (χ ∘ₗ LinearMap.mulLeft R x) (fun y hy z hz => ?_) (fun l' hl' hs' => ?_) hy
  · change χ (x * (y * z)) = χ (x * (z * y))
    rw [← mul_assoc, hχ, ← mul_assoc, ← (HV_HW hx hz).eq, mul_assoc]
  · refine eq_zero_of_cycles famV (b' := ((t⁻¹ : Rˣ) : R)) t.mul_inv (χ ∘ₗ LinearMap.mulRight R (cycles (gsi t r m n) l'))
      (fun y hy z hz => ?_) (fun l hl hs => ?_) hx
    · change χ (y * z * _) = χ (z * y * _)
      rw [mul_assoc, hχ, mul_assoc, ← (HV_HW hy (hcy l' hs')).eq, ← mul_assoc]
    · obtain ⟨l₀, h1, h2, h3⟩ := exists_list (g t r m n) hl hs
      obtain ⟨l₀', h1', h2', h3'⟩ := exists_list (gsi t r m n) hl' hs'
      have h4 := h l₀ l₀' h1 h1' h2 h2'
      rw [std, run, mul_one] at h4
      simp only [zero_add] at h4
      rw [h3, h3'] at h4
      exact h4

theorem e_eq_zero (h : ¬ (0 < m ∧ 0 < n)) : e t r m n = 0 := by rw [e, fE, dif_neg h, map_zero]

/-- **A trace that is `0` on the standard elements is `0`.** -/
theorem trace_eq_zero (hr : IsUnit (∑ k ∈ range r, (t : R) ^ k)) : ∀ (m n : ℕ) (χ : TwoHecke t r m n →ₗ[R] M)
    (_ : ∀ x y, χ (x * y) = χ (y * x))
    (_ : ∀ (h : ℕ) (l l' : List ℕ), l.Pairwise (· ≤ ·) → l'.Pairwise (· ≤ ·) → size l + h = m → size l' + h = n →
      χ (std t r m n h l l') = 0), χ = 0 := by
  have key : ∀ {m n : ℕ} (χ : TwoHecke t r m n →ₗ[R] M), (∀ x y, χ (x * y) = χ (y * x)) →
      (∀ (h : ℕ) (l l' : List ℕ), l.Pairwise (· ≤ ·) → l'.Pairwise (· ≤ ·) → size l + h = m → size l' + h = n →
        χ (std t r m n h l l') = 0) → (∀ z, χ (e t r m n * z) = 0) → χ = 0 := by
    intro m n χ hχ h he
    refine LinearMap.ext fun z => ?_
    refine (Submodule.span_le (p := LinearMap.ker χ)).2 ?_ (mem_decomp z)
    rintro _ (⟨x, hx, y, hy, rfl⟩ | ⟨x, y, rfl⟩)
    · exact trace_hecke hχ (fun l l' h1 h2 h3 h4 => h 0 l l' h1 h2 h3 h4) hx hy
    · change χ (x * e t r m n * y) = 0
      rw [mul_assoc, hχ, mul_assoc]; exact he _
  intro m
  induction m with
  | zero =>
    intro n χ hχ h
    exact key χ hχ h fun z => by rw [e_eq_zero (by omega), zero_mul, map_zero]
  | succ m ih =>
    intro n χ hχ h
    cases n with
    | zero => exact key χ hχ h fun z => by rw [e_eq_zero (by omega), zero_mul, map_zero]
    | succ n =>
      have h0 := ih n (χ ∘ₗ LinearMap.mulLeft R (e t r (m + 1) (n + 1)) ∘ₗ (inner t r m n).toLinearMap)
        (fun x y => by
          change χ (e t r (m + 1) (n + 1) * inner t r m n (x * y)) = χ (e t r (m + 1) (n + 1) * inner t r m n (y * x))
          rw [map_mul (inner t r m n), map_mul (inner t r m n), ← mul_assoc, hχ, ← mul_assoc, ← (e_mul_inner y).eq, mul_assoc])
        (fun k l l' h1 h2 h3 h4 => by
          change χ (e t r (m + 1) (n + 1) * inner t r m n (std t r m n k l l')) = 0
          rw [e_mul_inner_std h3 h4]
          exact h (k + 1) l l' h1 h2 (by omega) (by omega))
      refine key χ hχ h fun z => ?_
      obtain ⟨b, hb⟩ := e_mul_mul_e z
      have h1 : (∑ k ∈ range r, (t : R) ^ k) • χ (e t r (m + 1) (n + 1) * z) = 0 := by
        rw [← map_smul, ← smul_mul_assoc, ← (rels t r (m + 1) (n + 1)).e_e (by omega) (by omega), mul_assoc, hχ, hb]
        exact LinearMap.congr_fun h0 b
      obtain ⟨c, hc⟩ := hr
      rw [← hc] at h1
      have h2 := congrArg (((c⁻¹ : Rˣ) : R) • ·) h1
      simpa only [smul_smul, c.inv_mul, one_smul, smul_zero] using h2

/-- **Theorem 1.4** (Halverson 1995): two traces on `H^r_{m,n}(t)` that agree on the standard elements `T_ζ` are equal. Here
`ζ⁺ ⊢ m − h` and `ζ⁻ ⊢ n − h`, given by the lists of their parts minus `1`, the last part first. -/
theorem trace_ext (hr : IsUnit (∑ k ∈ range r, (t : R) ^ k)) {χ χ' : TwoHecke t r m n →ₗ[R] M}
    (hχ : ∀ x y, χ (x * y) = χ (y * x)) (hχ' : ∀ x y, χ' (x * y) = χ' (y * x))
    (h : ∀ (h : ℕ) (l l' : List ℕ), l.Pairwise (· ≤ ·) → l'.Pairwise (· ≤ ·) → size l + h = m → size l' + h = n →
      χ (std t r m n h l l') = χ' (std t r m n h l l')) : χ = χ' :=
  sub_eq_zero.1 (trace_eq_zero hr m n (χ - χ') (fun x y => by rw [LinearMap.sub_apply, LinearMap.sub_apply, hχ, hχ'])
    fun k l l' h1 h2 h3 h4 => by rw [LinearMap.sub_apply, h k l l' h1 h2 h3 h4, sub_self])

end TwoHecke

end QOU.SchurWeyl.MixedTensor
