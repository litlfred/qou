import MathlibExt.GarsiaProcesi.Basis
import Mathlib.RingTheory.Ideal.Quotient.Operations
import Mathlib.RepresentationTheory.Basic

/-!
# The Garsia–Procesi ring

`GP n R c` is the polynomial ring in `n` variables over a commutative ring `R` modulo the Tanisaki
ideal of the partition with columns `c`.

* `GP.basis`: it is free on the monomials of Garsia and Procesi;
* `GP.deg d`: the part of degree `d`, free on the monomials of degree `d` (`GP.degBasis`);
* `GP.rep`: the action of the symmetric group by permuting the variables, and `GP.repDeg` its
  restriction to a degree;
* `GP.sum_finrank`: the Hilbert series as a sum over the monomials.
-/

open scoped BigOperators
open Finset hiding map
open MvPolynomial Module

namespace GarsiaProcesi

/-- The Tanisaki ideal of the partition with columns `c`. -/
noncomputable def tanisaki (n : ℕ) (R : Type*) [CommRing R] (c : ℕ → ℕ) :
    Ideal (MvPolynomial (Fin n) R) :=
  Ideal.span {p | ∃ S r, Cond c univ S r ∧ p = E R S r}

/-- The Garsia–Procesi ring. -/
abbrev GP (n : ℕ) (R : Type*) [CommRing R] (c : ℕ → ℕ) : Type _ :=
  MvPolynomial (Fin n) R ⧸ tanisaki n R c

variable {n : ℕ} {R : Type*} [CommRing R] {c : ℕ → ℕ}

lemma mem_tanisaki {p : MvPolynomial (Fin n) R} : p ∈ tanisaki n R c ↔ p ∈ J R c univ := by
  constructor
  · intro h
    refine Submodule.span_induction (p := fun p _ => p ∈ J R c univ) ?_ (Submodule.zero_mem _)
      (fun _ _ _ _ => Submodule.add_mem _) (fun g p _ hp => ?_) h
    · rintro _ ⟨S, r, hS, rfl⟩
      rw [← one_mul (E R S r)]
      exact mono_mul_E_mem hS 1
    · exact mul_mem_J (by rw [coe_univ, supported_univ]; exact Algebra.mem_top) hp
  · intro h
    refine J_le (P := (tanisaki n R c).restrictScalars R) (fun e S r hS => ?_) h
    exact Ideal.mul_mem_left _ _ (Ideal.subset_span ⟨S, r, hS, rfl⟩)

namespace GP

/-- The class of a polynomial. -/
noncomputable def mk (R : Type*) [CommRing R] (c : ℕ → ℕ) :
    MvPolynomial (Fin n) R →ₐ[R] GP n R c := Ideal.Quotient.mkₐ R (tanisaki n R c)

lemma mk_surjective : Function.Surjective (mk (n := n) R c) := Ideal.Quotient.mk_surjective

lemma mk_eq_zero {p : MvPolynomial (Fin n) R} : mk R c p = 0 ↔ p ∈ J R c univ :=
  Ideal.Quotient.eq_zero_iff_mem.trans mem_tanisaki

lemma basis_li (hc : IsCols n c) :
    LinearIndependent R fun k => mk R c (monomial (ex n c k) 1) := by
  refine Fintype.linearIndependent_iff.2 fun z hz k => ?_
  have h : mk R c (∑ k, z k • monomial (ex n c k) 1) = 0 := by
    rw [map_sum, ← hz]
    exact sum_congr rfl fun k _ => map_smul _ _ _
  have h2 := (ker_nf R hc).ge (mk_eq_zero.1 h)
  rw [LinearMap.mem_ker, map_sum] at h2
  have h3 := congrFun h2 k
  simp only [map_smul, nf_mons, Finset.sum_apply, Pi.smul_apply, Pi.single_apply, smul_eq_mul,
    mul_ite, mul_one, mul_zero, sum_ite_eq, mem_univ, if_true, Pi.zero_apply] at h3
  exact h3

lemma basis_span (hc : IsCols n c) :
    ⊤ ≤ Submodule.span R (Set.range fun k => mk R c (monomial (ex n c k) 1)) := by
  intro x _
  obtain ⟨p, rfl⟩ := mk_surjective x
  obtain ⟨z, hz⟩ := exists_coords hc R p
  rw [← mk_eq_zero, map_sub, sub_eq_zero, map_sum] at hz
  rw [hz]
  refine Submodule.sum_mem _ fun k _ => ?_
  rw [map_smul]
  exact Submodule.smul_mem _ _ (Submodule.subset_span ⟨k, rfl⟩)

/-- **The monomials of Garsia and Procesi are a basis of the ring**, over every commutative
ring. -/
noncomputable def basis (R : Type*) [CommRing R] (hc : IsCols n c) :
    Basis (Fin (num n c)) R (GP n R c) := Basis.mk (basis_li hc) (basis_span hc)

lemma basis_apply (hc : IsCols n c) (k : Fin (num n c)) :
    basis R hc k = mk R c (monomial (ex n c k) 1) := Basis.mk_apply _ _ k

/-! ### The grading -/

/-- The part of degree `d`. -/
noncomputable def deg (R : Type*) [CommRing R] (c : ℕ → ℕ) (d : ℕ) : Submodule R (GP n R c) :=
  (homogeneousSubmodule (Fin n) R d).map (mk R c).toLinearMap

lemma deg_eq_span (hc : IsCols n c) (d : ℕ) :
    deg R c d = Submodule.span R (Set.range fun k : {k // (ex n c k).degree = d} =>
      basis R hc k.1) := by
  apply le_antisymm
  · rintro _ ⟨p, hp, rfl⟩
    obtain ⟨b, hb, t, ht, h⟩ := mem_B_sup_J hc p
    have h1 := congrArg (homogeneousComponent d) h
    rw [map_add, homogeneousComponent_of_mem hp, if_pos rfl] at h1
    have h2 : mk R c p = mk R c (homogeneousComponent d b) := by
      rw [← h1, map_add, mk_eq_zero.2 (hc_mem_J ht d), add_zero]
    show mk R c p ∈ _
    rw [h2]
    have h3 := hc_mem_Bd hb d
    rw [Bd_eq] at h3
    have h4 := Submodule.mem_map_of_mem (f := (mk R c).toLinearMap) h3
    rw [Submodule.map_span, Set.image_image] at h4
    refine Submodule.span_mono ?_ h4
    rintro _ ⟨k, hk, rfl⟩
    exact ⟨⟨k, hk⟩, basis_apply hc k⟩
  · rw [Submodule.span_le]
    rintro _ ⟨⟨k, rfl⟩, rfl⟩
    exact ⟨monomial (ex n c k) 1, (mem_homogeneousSubmodule _ _).2 (isHomogeneous_monomial 1 rfl),
      (basis_apply hc k).symm⟩

/-- **The part of degree `d` is free on the monomials of degree `d`.** -/
noncomputable def degBasis (R : Type*) [CommRing R] (hc : IsCols n c) (d : ℕ) :
    Basis {k // (ex n c k).degree = d} R (deg (n := n) R c d) :=
  (Basis.span ((basis R hc).linearIndependent.comp (fun k : {k // (ex n c k).degree = d} => k.1)
    Subtype.val_injective)).map (LinearEquiv.ofEq _ _ (deg_eq_span hc d).symm)

lemma finrank_deg [Nontrivial R] (hc : IsCols n c) (d : ℕ) :
    finrank R (deg (n := n) R c d) = #{k | (ex n c k).degree = d} := by
  rw [finrank_eq_card_basis (degBasis R hc d), Fintype.card_subtype]

lemma free_deg (hc : IsCols n c) (d : ℕ) : Module.Free R (deg (n := n) R c d) :=
  Module.Free.of_basis (degBasis R hc d)

lemma finite_deg (hc : IsCols n c) (d : ℕ) : Module.Finite R (deg (n := n) R c d) :=
  Module.Finite.of_basis (degBasis R hc d)

/-! ### Hilbert series -/

lemma sum_flatMap {α : Type*} (f : α → List ℕ) :
    ∀ l : List α, (l.flatMap f).sum = (l.map fun a => (f a).sum).sum
  | [] => rfl
  | a :: l => by
    rw [List.flatMap_cons, List.sum_append, sum_flatMap f l, List.map_cons, List.sum_cons]

lemma sum_get {α : Type*} (f : α → ℕ) : ∀ l : List α, (l.map f).sum = ∑ k, f (l.get k)
  | [] => rfl
  | a :: l => by
    rw [List.map_cons, List.sum_cons, sum_get f l]
    exact (Fin.sum_univ_succ fun k : Fin (l.length + 1) => f ((a :: l).get k)).symm

/-- `∑ q^deg` over the monomials of Garsia and Procesi. -/
noncomputable def hilb {σ : Type*} (l : List σ) (c : ℕ → ℕ) (q : ℕ) : ℕ :=
  ((mons l c).map fun e => q ^ e.degree).sum

lemma hilb_nil {σ : Type*} (c : ℕ → ℕ) (q : ℕ) : hilb ([] : List σ) c q = 1 := by
  simp [hilb, mons]

/-- **The recursion of Garsia and Procesi.** -/
lemma hilb_cons {σ : Type*} (a : σ) (l : List σ) (c : ℕ → ℕ) (q : ℕ) :
    hilb (a :: l) c q = ∑ j ∈ range (l.length + 1),
      (∑ i ∈ Ico (c (j + 1)) (c j), q ^ i) * hilb l (dec c j) q := by
  unfold hilb
  simp only [mons, List.map_flatMap, sum_flatMap, List.map_map]
  refine congrArg List.sum (List.map_congr_left fun j _ => ?_)
  rw [show ∑ i ∈ Ico (c (j + 1)) (c j), q ^ i =
    ((List.range' (c (j + 1)) (c j - c (j + 1))).map (q ^ ·)).sum from rfl, ← List.sum_map_mul_right]
  refine congrArg List.sum (List.map_congr_left fun i _ => ?_)
  rw [← List.sum_map_mul_left]
  refine congrArg List.sum (List.map_congr_left fun e _ => ?_)
  simp only [Function.comp_apply, Finsupp.degree_add, Finsupp.degree_single, pow_add]

lemma hilb_eq_sum (n : ℕ) (c : ℕ → ℕ) (q : ℕ) :
    hilb (List.finRange n) c q = ∑ k, q ^ (ex n c k).degree := sum_get _ _

/-- The Hilbert series of the ring. -/
theorem sum_finrank [Nontrivial R] (hc : IsCols n c) (q D : ℕ)
    (hD : ∀ k, (ex n c k).degree < D) :
    ∑ d ∈ range D, finrank R (deg (n := n) R c d) * q ^ d = hilb (List.finRange n) c q := by
  rw [hilb_eq_sum, ← sum_fiberwise_of_maps_to (g := fun k => (ex n c k).degree) (t := range D)
    fun k _ => mem_range.2 (hD k)]
  refine sum_congr rfl fun d _ => ?_
  rw [finrank_deg hc, ← smul_eq_mul, ← sum_const]
  exact sum_congr rfl fun k hk => by rw [(mem_filter.1 hk).2]

/-- `∑_j c_j (c_j - 1) / 2`, the dimension of the Springer fibre. -/
def top (n : ℕ) (c : ℕ → ℕ) : ℕ := ∑ j ∈ range n, (c j).choose 2

/-- Removing the last cell of column `j` lowers `top` by its row index. -/
lemma top_dec {n : ℕ} {c : ℕ → ℕ} (hc : IsCols (n + 1) c) {j : ℕ} (hj : j < n + 1)
    (h : c (j + 1) < c j) : top n (dec c j) + (c j - 1) = top (n + 1) c := by
  have h4 : top n (dec c j) = top (n + 1) (dec c j) := by
    rw [top, top, sum_range_succ, (IsCols.dec hc h).zero _ le_rfl, Nat.choose_zero_succ, add_zero]
  rw [h4]
  unfold top dec
  rw [← add_sum_erase _ _ (mem_range.2 hj), ← add_sum_erase _ _ (mem_range.2 hj),
    Function.update_self, sum_congr rfl fun i hi => by
      rw [Function.update_of_ne (ne_of_mem_erase hi)]]
  obtain ⟨m, hm⟩ : ∃ m, c j = m + 1 := ⟨c j - 1, by omega⟩
  rw [hm, Nat.add_sub_cancel, show (m + 1).choose 2 = m + m.choose 2 by
    rw [Nat.choose_succ_succ' m 1, Nat.choose_one_right]]
  omega

/-- The degrees are at most `top`. -/
lemma degree_le {σ : Type*} : ∀ (l : List σ) (c : ℕ → ℕ), IsCols l.length c →
    ∀ e ∈ mons l c, e.degree ≤ top l.length c
  | [], _, _, e, he => by
    rw [mons, List.mem_singleton] at he
    rw [he, Finsupp.degree_zero]; exact Nat.zero_le _
  | a :: l, c, hc, e, he => by
    obtain ⟨j, hj, i, h1, h2, e', he', rfl⟩ := mem_mons_cons.1 he
    have hc' : IsCols l.length (dec c j) := IsCols.dec hc (by omega)
    have h3 := degree_le l _ hc' e' he'
    have h5 := top_dec hc hj (h1.trans_lt h2)
    rw [Finsupp.degree_add, Finsupp.degree_single, List.length_cons]
    omega

/-- The degree `top` occurs. -/
lemma exists_degree_top {σ : Type*} : ∀ (l : List σ) (c : ℕ → ℕ), IsCols l.length c →
    ∃ e ∈ mons l c, e.degree = top l.length c
  | [], _, _ => ⟨0, by simp [mons], by rw [Finsupp.degree_zero]; rfl⟩
  | a :: l, c, hc => by
    have h0 : 0 < c 0 := by
      by_contra h
      have h1 : csum c (l.length + 1) = 0 := sum_eq_zero fun i _ => by
        have := hc.anti (Nat.zero_le i)
        omega
      have h2 : csum c (l.length + 1) = l.length + 1 := hc.sum
      omega
    obtain ⟨j, hj, h1, h2⟩ := exists_col hc (show c 0 - 1 < c 0 by omega)
    have hlt := h1.trans_lt h2
    obtain ⟨e, he, h3⟩ := exists_degree_top l (dec c j) (IsCols.dec hc hlt)
    refine ⟨Finsupp.single a (c 0 - 1) + e, mem_mons_cons.2 ⟨j, hj, _, h1, h2, e, he, rfl⟩, ?_⟩
    have h4 := top_dec hc hj hlt
    have h5 := hc.anti (Nat.zero_le j)
    rw [Finsupp.degree_add, Finsupp.degree_single, h3, List.length_cons]
    omega

lemma ex_degree_le (hc : IsCols n c) (k : Fin (num n c)) : (ex n c k).degree ≤ top n c := by
  have h := degree_le (List.finRange n) c (by rwa [List.length_finRange]) (ex n c k)
    (List.get_mem _ _)
  rwa [List.length_finRange] at h

/-- The ring does not vanish in the top degree. -/
theorem finrank_top_pos [Nontrivial R] (hc : IsCols n c) :
    0 < finrank R (deg (n := n) R c (top n c)) := by
  obtain ⟨e, he, h⟩ := exists_degree_top (List.finRange n) c (by rwa [List.length_finRange])
  obtain ⟨k, rfl⟩ := List.mem_iff_get.1 he
  rw [List.length_finRange] at h
  rw [finrank_deg hc]
  exact card_pos.2 ⟨k, mem_filter.2 ⟨mem_univ k, h⟩⟩

/-- Above the top degree the ring vanishes. -/
theorem deg_eq_bot (hc : IsCols n c) {d : ℕ} (hd : top n c < d) : deg (n := n) R c d = ⊥ := by
  rw [deg_eq_span hc, Submodule.span_eq_bot]
  rintro _ ⟨⟨k, hk⟩, rfl⟩
  exact absurd (ex_degree_le hc k) (by omega)

/-! ### The symmetric group -/

lemma rename_E (σ : Equiv.Perm (Fin n)) (S : Finset (Fin n)) (r : ℕ) :
    rename σ (E R S r) = E R (S.map σ.toEmbedding) r := by
  simp only [E, map_sum, map_prod, rename_X, powersetCard_map, sum_map]
  refine sum_congr rfl fun t _ => ?_
  exact (prod_map t σ.toEmbedding fun i => (X i : MvPolynomial (Fin n) R)).symm

lemma rename_mem (σ : Equiv.Perm (Fin n)) {p : MvPolynomial (Fin n) R}
    (hp : p ∈ tanisaki n R c) : rename σ p ∈ tanisaki n R c := by
  refine (Ideal.span_le (I := (tanisaki n R c).comap (rename σ))).2 ?_ hp
  rintro _ ⟨S, r, hS, rfl⟩
  show rename σ (E R S r) ∈ tanisaki n R c
  rw [rename_E]
  exact Ideal.subset_span ⟨_, r, ⟨subset_univ _, by rw [card_map]; exact hS.2⟩, rfl⟩

/-- A permutation of the variables on the ring. -/
noncomputable def perm (R : Type*) [CommRing R] (c : ℕ → ℕ) (σ : Equiv.Perm (Fin n)) :
    GP n R c →ₐ[R] GP n R c :=
  Ideal.quotientMapₐ _ (rename σ) fun _ hp => rename_mem σ hp

@[simp] lemma perm_mk (σ : Equiv.Perm (Fin n)) (p : MvPolynomial (Fin n) R) :
    perm R c σ (mk R c p) = mk R c (rename σ p) := rfl

/-- **The action of the symmetric group** by permuting the variables. -/
noncomputable def rep (R : Type*) [CommRing R] (c : ℕ → ℕ) :
    Representation R (Equiv.Perm (Fin n)) (GP n R c) where
  toFun σ := (perm R c σ).toLinearMap
  map_one' := LinearMap.ext fun x => by
    obtain ⟨p, rfl⟩ := mk_surjective x
    show mk R c (rename id p) = _
    rw [rename_id_apply]; rfl
  map_mul' σ τ := LinearMap.ext fun x => by
    obtain ⟨p, rfl⟩ := mk_surjective x
    show mk R c (rename (σ ∘ τ) p) = mk R c (rename σ (rename τ p))
    rw [rename_rename]

@[simp] lemma rep_mk (σ : Equiv.Perm (Fin n)) (p : MvPolynomial (Fin n) R) :
    rep R c σ (mk R c p) = mk R c (rename σ p) := rfl

lemma rep_mem_deg (σ : Equiv.Perm (Fin n)) {d : ℕ} {x : GP n R c} (hx : x ∈ deg R c d) :
    rep R c σ x ∈ deg R c d := by
  obtain ⟨p, hp, rfl⟩ := hx
  exact ⟨rename σ p, (mem_homogeneousSubmodule _ _).2 (IsHomogeneous.rename_isHomogeneous
    ((mem_homogeneousSubmodule _ _).1 hp)), rfl⟩

/-- The action of the symmetric group on the part of degree `d`. -/
noncomputable def repDeg (R : Type*) [CommRing R] (c : ℕ → ℕ) (d : ℕ) :
    Representation R (Equiv.Perm (Fin n)) (deg (n := n) R c d) where
  toFun σ := (rep R c σ).restrict fun _ hx => rep_mem_deg σ hx
  map_one' := LinearMap.ext fun x => Subtype.ext (by
    rw [LinearMap.restrict_coe_apply, map_one]; rfl)
  map_mul' σ τ := LinearMap.ext fun x => Subtype.ext (by
    rw [LinearMap.restrict_coe_apply, map_mul]; rfl)

@[simp] lemma repDeg_coe (d : ℕ) (σ : Equiv.Perm (Fin n)) (x : deg (n := n) R c d) :
    (repDeg R c d σ x : GP n R c) = rep R c σ x := rfl

end GP

end GarsiaProcesi
