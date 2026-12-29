import MathlibContrib.Algebra.GolodShafarevich
import MathlibExt.StephensonZhang
import MathlibExt.VolumeFormRing
import Mathlib.RingTheory.Ideal.Quotient.Operations

/-!
# The inequality of Golod and Shafarevich for relations of one degree

`MathlibContrib.Algebra.GolodShafarevich` treats quadratic relations. This module treats relations
of any one degree `d + 1`.
-/

open Finsupp

namespace GolodShafarevich

variable {K : Type*} [Field K] {X : Type*} [DecidableEq X] {Rel : Submodule K (F K X)}

/-! ### Relations of any one degree

The same inequality for relations of degree `d + 1`, the grading of the quotient, and the
consequence: at most as many relations as letters, of degree at least three, on three or more
letters, never give a left Noetherian ring. -/

section Degree

variable {d : ℕ}

/-- The two-sided ideal of the relations, as a subspace. -/
noncomputable def relSpace (Rel : Submodule K (F K X)) : Submodule K (F K X) := ⊤ * Rel * ⊤

omit [DecidableEq X] in
theorem relSpace_eq (Rel : Submodule K (F K X)) :
    relSpace Rel = ⨆ i, ⨆ j, D K X i * Rel * D K X j := by
  rw [relSpace, ← iSup_D, Submodule.iSup_mul, Submodule.mul_iSup]
  simp_rw [Submodule.iSup_mul]
  exact iSup_comm

omit [DecidableEq X] in
theorem piece_le_relSpace (i j : ℕ) : D K X i * Rel * D K X j ≤ relSpace Rel :=
  mul_le_mul' (mul_le_mul' le_top le_rfl) le_top

theorem piece_le_D (hR : Rel ≤ D K X (d + 1)) (i j : ℕ) :
    D K X i * Rel * D K X j ≤ D K X (i + (d + 1) + j) :=
  mul_le_D (mul_le_D le_rfl hR) le_rfl

/-- The projection to degree `k` keeps the ideal: its image lies in any `S` that contains the
products of total degree `k`. -/
theorem map_proj_le (hR : Rel ≤ D K X (d + 1)) (k : ℕ) (S : Submodule K (F K X))
    (hS : ∀ i j, i + (d + 1) + j = k → D K X i * Rel * D K X j ≤ S) :
    Submodule.map (proj k) (relSpace Rel) ≤ S := by
  rw [relSpace_eq]
  simp only [Submodule.map_iSup, iSup_le_iff]
  rintro i j _ ⟨y, hy, rfl⟩
  by_cases hk : i + (d + 1) + j = k
  · rw [proj_of_mem (hk ▸ piece_le_D hR i j hy)]; exact hS i j hk hy
  · rw [proj_of_mem_ne hk (piece_le_D hR i j hy)]; exact zero_mem _

theorem inf_D_le (hR : Rel ≤ D K X (d + 1)) (k : ℕ) (S : Submodule K (F K X))
    (hS : ∀ i j, i + (d + 1) + j = k → D K X i * Rel * D K X j ≤ S) :
    relSpace Rel ⊓ D K X k ≤ S := by
  rintro x ⟨hx, hxD⟩
  rw [← proj_of_mem hxD]
  exact map_proj_le hR k S hS ⟨x, hx, rfl⟩

theorem D_mul (p q : ℕ) : D K X p * D K X q = D K X (p + q) := by
  rw [← pow_D_one p, ← pow_D_one q, ← pow_add, pow_D_one]

omit [DecidableEq X] in
theorem relSpace_mul_le (P : Submodule K (F K X)) : relSpace Rel * P ≤ relSpace Rel := by
  rw [relSpace, mul_assoc]; exact mul_le_mul' le_rfl le_top

omit [DecidableEq X] in
theorem mul_relSpace_le (P : Submodule K (F K X)) : P * relSpace Rel ≤ relSpace Rel := by
  rw [relSpace, ← mul_assoc, ← mul_assoc]
  exact mul_le_mul' (mul_le_mul' le_top le_rfl) le_rfl

/-- Below the degree of the relations the ideal has nothing. -/
theorem inf_D_eq_bot (hR : Rel ≤ D K X (d + 1)) {k : ℕ} (hk : k ≤ d) :
    relSpace Rel ⊓ D K X k = ⊥ :=
  le_bot_iff.1 (inf_D_le hR k ⊥ fun i j h => by omega)

/-- The rank of the degree-`k` part of the quotient. -/
noncomputable def rk (Rel : Submodule K (F K X)) (k : ℕ) : ℕ :=
  Module.finrank K (D K X k) - Module.finrank K (relSpace Rel ⊓ D K X k : Submodule K (F K X))

instance fd_D [Finite X] (k : ℕ) : FiniteDimensional K (D K X k) := by
  have h1 : FiniteDimensional K (D K X 1) := by
    rw [D, MonoidAlgebra.supported_eq_span_single]
    refine FiniteDimensional.span_of_finite K (Set.Finite.image _ ?_)
    refine (Set.finite_range fun x : X => FreeMonoid.of x).subset ?_
    intro w hw
    obtain ⟨x, hx⟩ := FreeMonoid.length_eq_one.1 hw
    exact ⟨x, hx.symm⟩
  rw [← pow_D_one]; exact fd_pow _ k

theorem finrank_D_succ [Finite X] (k : ℕ) : Module.finrank K (D K X (k + 1)) =
    Module.finrank K (D K X k) * Module.finrank K (D K X 1) := by
  rw [← D_mul]; exact finrank_mul _ _ le_rfl le_rfl

variable [Finite X]

theorem rk_add (k : ℕ) : rk Rel k + Module.finrank K (relSpace Rel ⊓ D K X k : Submodule K (F K X)) =
    Module.finrank K (D K X k) :=
  Nat.sub_add_cancel (Submodule.finrank_mono inf_le_right)

/-- Below the degree of the relations the quotient is free. -/
theorem rk_low (hR : Rel ≤ D K X (d + 1)) {k : ℕ} (hk : k < d) :
    Module.finrank K (D K X 1) * rk Rel k ≤ rk Rel (k + 1) := by
  rw [rk, rk, inf_D_eq_bot hR hk.le, inf_D_eq_bot hR hk, finrank_bot, Nat.sub_zero, Nat.sub_zero,
    finrank_D_succ k, mul_comm]

/-- **The inequality of Golod and Shafarevich for relations of degree `d + 1`.** -/
theorem golodShafarevich_degree (hR : Rel ≤ D K X (d + 1)) (k : ℕ) :
    Module.finrank K (D K X 1) * rk Rel (k + d) ≤
      rk Rel (k + d + 1) + Module.finrank K Rel * rk Rel k := by
  have : FiniteDimensional K Rel := Submodule.finiteDimensional_of_le hR
  set I : ℕ → Submodule K (F K X) := fun k => relSpace Rel ⊓ D K X k with hI
  have fI : ∀ j, FiniteDimensional K (I j) := fun j => Submodule.finiteDimensional_of_le inf_le_right
  have : FiniteDimensional K (I (k + d) * D K X 1 : Submodule K (F K X)) := fd_mul _ _
  have : FiniteDimensional K (D K X k * Rel : Submodule K (F K X)) := fd_mul _ _
  have cover : I (k + d + 1) ≤ I (k + d) * D K X 1 ⊔ D K X k * Rel := by
    refine inf_D_le hR _ _ fun i j h => ?_
    rcases j with _ | j
    · obtain rfl : i = k := by omega
      refine le_sup_of_le_right ?_
      exact (mul_le_mul_right D_zero_le_one _).trans (by rw [mul_one])
    · refine le_sup_of_le_left ?_
      rw [← D_mul j 1, ← mul_assoc]
      refine mul_le_mul_left (le_inf (piece_le_relSpace i j) ?_) _
      have e : i + (d + 1) + j = k + d := by omega
      exact e ▸ piece_le_D hR i j
  have overlap : I k * Rel ≤ I (k + d) * D K X 1 ⊓ D K X k * Rel := by
    refine le_inf ?_ (mul_le_mul_left inf_le_right _)
    refine (mul_le_mul_right (hR.trans (D_mul d 1).ge) _).trans ?_
    rw [← mul_assoc]
    refine mul_le_mul_left (le_inf ?_ ?_) _
    · exact (mul_le_mul_left inf_le_left _).trans (relSpace_mul_le _)
    · exact mul_le_D inf_le_right le_rfl
  have : FiniteDimensional K (I (k + d) * D K X 1 ⊓ D K X k * Rel : Submodule K (F K X)) :=
    Submodule.finiteDimensional_of_le inf_le_left
  have h1 := Submodule.finrank_mono cover
  have h2 := Submodule.finrank_mono overlap
  have h3 := Submodule.finrank_sup_add_finrank_inf_eq (I (k + d) * D K X 1) (D K X k * Rel)
  rw [finrank_mul (I (k + d)) (D K X 1) inf_le_right le_rfl,
    finrank_mul (D K X k) Rel le_rfl hR] at h3
  rw [finrank_mul (I k) Rel inf_le_right hR] at h2
  have e0 := rk_add (Rel := Rel) k
  have e1 := rk_add (Rel := Rel) (k + d)
  have e2 := rk_add (Rel := Rel) (k + d + 1)
  rw [finrank_D_succ] at e2
  change _ + Module.finrank K (I k) = _ at e0
  change _ + Module.finrank K (I (k + d)) = _ at e1
  change _ + Module.finrank K (I (k + d + 1)) = _ at e2
  rw [← e0] at h3
  rw [← e1] at e2
  nlinarith

/-! ### The graded quotient -/

/-- The two-sided ideal of the relations. -/
noncomputable def relIdeal (Rel : Submodule K (F K X)) : Ideal (F K X) where
  carrier := relSpace Rel
  add_mem' := (relSpace Rel).add_mem
  zero_mem' := (relSpace Rel).zero_mem
  smul_mem' _ _ hx := mul_relSpace_le ⊤ (Submodule.mul_mem_mul Submodule.mem_top hx)

omit [Finite X] in
theorem mem_relIdeal {x : F K X} : x ∈ relIdeal Rel ↔ x ∈ relSpace Rel := Iff.rfl

instance : (relIdeal Rel).IsTwoSided :=
  ⟨fun _ hx => relSpace_mul_le ⊤ (Submodule.mul_mem_mul hx Submodule.mem_top)⟩

omit [Finite X] in
theorem rel_le_relIdeal {x : F K X} (hx : x ∈ Rel) : x ∈ relIdeal Rel := by
  have := Submodule.mul_mem_mul (Submodule.mul_mem_mul (Submodule.mem_top (x := (1 : F K X))) hx)
    (Submodule.mem_top (x := (1 : F K X)))
  rwa [one_mul, mul_one] at this

/-- The quotient map, linear over `K`. -/
noncomputable def toQuot (Rel : Submodule K (F K X)) : F K X →ₐ[K] F K X ⧸ relIdeal Rel :=
  Ideal.Quotient.mkₐ K (relIdeal Rel)

omit [Finite X] in
theorem toQuot_eq_zero {x : F K X} : toQuot Rel x = 0 ↔ x ∈ relSpace Rel :=
  Ideal.Quotient.eq_zero_iff_mem

/-- The degree-`k` part of the quotient. -/
noncomputable def piece (Rel : Submodule K (F K X)) (k : ℕ) : Submodule K (F K X ⧸ relIdeal Rel) :=
  (D K X k).map (toQuot Rel).toLinearMap

instance : SetLike.GradedMonoid (piece Rel) where
  one_mem := ⟨1, one_mem_D_zero, map_one (toQuot Rel)⟩
  mul_mem := by
    rintro i j _ _ ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩
    exact ⟨x * y, mul_le_D le_rfl le_rfl (Submodule.mul_mem_mul hx hy), map_mul (toQuot Rel) x y⟩

omit [Finite X] in
theorem proj_mem_relSpace (hR : Rel ≤ D K X (d + 1)) (k : ℕ) {x : F K X} (hx : x ∈ relSpace Rel) :
    proj k x ∈ relSpace Rel :=
  map_proj_le hR k _ (fun i j _ => piece_le_relSpace i j) ⟨x, hx, rfl⟩

omit [Finite X] in
theorem piece_internal (hR : Rel ≤ D K X (d + 1)) : DirectSum.IsInternal (piece Rel) := by
  rw [DirectSum.isInternal_submodule_iff_iSupIndep_and_iSup_eq_top]
  constructor
  · intro k
    rw [Submodule.disjoint_def]
    rintro _ ⟨x, hx, rfl⟩ hy
    have h : (⨆ j, ⨆ (_ : j ≠ k), piece Rel j) =
        (⨆ j, ⨆ (_ : j ≠ k), D K X j).map (toQuot Rel).toLinearMap := by
      simp only [piece, Submodule.map_iSup]
    rw [h] at hy
    obtain ⟨y, hy, e⟩ := hy
    have hy0 : proj k y = 0 := by
      have : (⨆ j, ⨆ (_ : j ≠ k), D K X j) ≤ LinearMap.ker (proj (K := K) (X := X) k) :=
        iSup₂_le fun j hj z hz => proj_of_mem_ne hj hz
      exact this hy
    have hm : y - x ∈ relSpace Rel := toQuot_eq_zero.1 (by rw [map_sub]; exact sub_eq_zero.2 e)
    have := proj_mem_relSpace hR k hm
    rw [map_sub, hy0, proj_of_mem hx, zero_sub, neg_mem_iff] at this
    exact toQuot_eq_zero.2 this
  · have h : (⨆ k, piece Rel k) = (⨆ k, D K X k).map (toQuot Rel).toLinearMap :=
      (Submodule.map_iSup _ _).symm
    rw [h, iSup_D, Submodule.map_top]
    exact LinearMap.range_eq_top.2 (Ideal.Quotient.mkₐ_surjective K _)

theorem finrank_piece (k : ℕ) : Module.finrank K (piece Rel k) = rk Rel k := by
  let f : D K X k →ₗ[K] F K X ⧸ relIdeal Rel := (toQuot Rel).toLinearMap ∘ₗ (D K X k).subtype
  have hr : LinearMap.range f = piece Rel k := by
    rw [LinearMap.range_comp, Submodule.range_subtype]; rfl
  have hk : LinearMap.ker f = (relSpace Rel).comap (D K X k).subtype := by
    ext x; exact toQuot_eq_zero
  have h := LinearMap.finrank_range_add_finrank_ker f
  rw [hr, hk] at h
  have e : Module.finrank K ((relSpace Rel).comap (D K X k).subtype) =
      Module.finrank K (relSpace Rel ⊓ D K X k : Submodule K (F K X)) := by
    rw [inf_comm, ← Submodule.map_comap_subtype]
    exact (LinearEquiv.finrank_eq (Submodule.equivMapOfInjective _ (D K X k).injective_subtype _))
  rw [e, ← rk_add (Rel := Rel) k] at h
  omega

/-- **At most as many relations as letters, all of one degree at least three, on three or more
letters, never give a left Noetherian ring.** -/
theorem not_isNoetherianRing_quotient (hR : Rel ≤ D K X (d + 1)) (hd : 2 ≤ d)
    (hn : 3 ≤ Module.finrank K (D K X 1))
    (hr : Module.finrank K Rel ≤ Module.finrank K (D K X 1)) :
    ¬ IsNoetherianRing (F K X ⧸ relIdeal Rel) := by
  intro hN
  letI := (piece_internal hR).chooseDecomposition
  letI : GradedAlgebra (piece Rel) := { }
  have : ∀ k, Module.Finite K (piece Rel k) := fun k => Module.Finite.map _ _
  obtain ⟨N, hN⟩ := MathlibExt.StephensonZhang.finrank_growth (R := K) (piece Rel) 2 le_rfl
  have h0 : rk Rel 0 = 1 := by
    rw [rk, inf_D_eq_bot hR (Nat.zero_le _), finrank_bot, Nat.sub_zero, ← pow_D_one, pow_zero,
      Submodule.one_eq_span]
    exact finrank_span_singleton one_ne_zero
  have h := MathlibExt.VolumeFormRing.two_pow_le (a := rk Rel) hn hd h0
    (fun t ht => rk_low hR ht)
    (fun t => (golodShafarevich_degree hR t).trans
      (Nat.add_le_add_left (Nat.mul_le_mul_right _ hr) _)) N
  have h' := hN N le_rfl
  rw [finrank_piece] at h'
  exact absurd (by exact_mod_cast h : ((2 : ℕ) : ℤ) ^ N ≤ (rk Rel N : ℤ)) (not_le.2 h')

/-- The degree-one part has the letters as a basis. -/
theorem finrank_D_one [Fintype X] : Module.finrank K (D K X 1) = Fintype.card X := by
  let g : X → F K X := fun x => MonoidAlgebra.single (FreeMonoid.of x) 1
  have hl : LinearIndependent K g := by
    have h := (Finsupp.linearIndependent_single_one K (FreeMonoid X)).comp _
      (FreeMonoid.of_injective (α := X))
    exact h.map' (MonoidAlgebra.coeffLinearEquiv (S := K) K).symm.toLinearMap (LinearEquiv.ker _)
  have hs : D K X 1 = Submodule.span K (Set.range g) := by
    rw [D, MonoidAlgebra.supported_eq_span_single]
    congr 1
    ext y
    constructor
    · rintro ⟨w, hw, rfl⟩
      obtain ⟨x, rfl⟩ := FreeMonoid.length_eq_one.1 hw
      exact ⟨x, rfl⟩
    · rintro ⟨x, rfl⟩
      exact ⟨_, FreeMonoid.length_of x, rfl⟩
  rw [hs, finrank_span_eq_card hl]

end Degree

end GolodShafarevich
