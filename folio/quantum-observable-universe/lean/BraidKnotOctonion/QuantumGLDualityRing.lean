import BraidKnotOctonion.QuantumGLNotRootOfUnity
import BraidKnotOctonion.HeckeSpecialization
import BraidKnotOctonion.SkewHowe.TableauUnits
import BraidKnotOctonion.WenzlRingTransfer
import MathlibExt.SplitBicommutant
import Mathlib.RingTheory.Nakayama
import Mathlib.RingTheory.Ideal.Quotient.Basic

/-!
# Quantum Schur–Weyl duality over a commutative ring

Let `R` be a commutative ring in which `q` and the `1 - q^m`, `m ≠ 0`, are units, and `V = R^d`,
`d ≥ 1`. On `V^{⊗(m+1)}` act the Hecke algebra `H = H_{m+1}(q)`, by Jimbo's braiding (`rhoGL`), and
`U_q(gl_d)`, by `E_i`, `F_i` and the Cartan elements, which generate the algebra `uImage`.

* `uImage_eq_centralizer`: the operators that commute with `H` are the image of `U_q(gl_d)`;
* `range_eq_centralizer`: the operators that commute with `U_q(gl_d)` are the image of `H`;
* `finrank_range_rhoGL`: the image of `H` is free of rank `∑ (f^λ)²`, over the partitions `λ` of `m + 1`
  with at most `d` rows, `f^λ` the number of standard tableaux of shape `λ`.

`QuantumGLNotRootOfUnity` proves the first two over a field, with dimension counts.

## Proof

Let `𝔪` be a maximal ideal and `k = R/𝔪`. The hypothesis on `q` passes to `k`, where it says that `q` is
not `0` and not a root of unity, so the duality holds over `k`. The operators over `R` reduce to those
over `k` (`red_rhoGL`, `red_raiseEnd`, `red_lowerEnd`, `red_cartanEnd`).

1. `H` is a product of matrix algebras over `R`, so `End_H(V^{⊗(m+1)})` is the image of a projection of
   `End_R(V^{⊗(m+1)})` (`average`). Hence an element of it that is `0` mod `𝔪` is in `𝔪 · End_H`. By the
   duality over `k` every element of `End_H` is a sum of one of `uImage` and one of `𝔪 · End_H`, for
   every `𝔪`. By Nakayama's lemma `End_H = uImage`.
2. The idempotent of a tableau of shape `λ` acts by an operator that is `0` mod `𝔪` exactly when `λ` has
   more than `d` rows. So it is `0` if `λ` has more than `d` rows, again by Nakayama's lemma, and
   otherwise its coefficients generate `R`. This is the hypothesis of the double centraliser theorem
   `centralizer_centralizer_range`.

-- Ref: [jimbo1986] M. Jimbo, Lett. Math. Phys. 11 (1986) 247–252.
-/

set_option autoImplicit false

namespace QOU.SchurWeyl.DualityRing

open Finset QOU.SchurWeyl QOU.SchurWeyl.GenericParameter QOU.SchurWeyl.QuantumGLRing
open QOU.SchurWeyl.QuantumGL QOU.SchurWeyl.HeckeSpecialization QOU.SkewHowe
open QOU.IwahoriHecke.TensorEmbedGL QOU.SchurWeyl.JimboGL
open Module.SplitIsotypic QOU.Mathlib QOU.SchurWeyl.HeckeInclusion

/-! ### Nakayama's lemma at all maximal ideals -/

section Nakayama

variable {R M : Type*} [CommRing R] [AddCommGroup M] [Module R M]

/-- `S ≤ N` if `S ≤ N + 𝔪 S` for every maximal ideal `𝔪`, `S` finitely generated. -/
theorem le_of_forall_maximal {N S : Submodule R M} (hS : S.FG)
    (h : ∀ I : Ideal R, I.IsMaximal → S ≤ N ⊔ I • S) : S ≤ N := by
  let J : Ideal R :=
    { carrier := {r | ∀ s ∈ S, r • s ∈ N}
      add_mem' := fun {a b} ha hb s hs => by rw [add_smul]; exact N.add_mem (ha s hs) (hb s hs)
      zero_mem' := fun s _ => by rw [zero_smul]; exact N.zero_mem
      smul_mem' := fun c a ha s hs => by rw [smul_eq_mul, mul_smul]; exact N.smul_mem c (ha s hs) }
  by_cases hJ : J = ⊤
  · intro s hs
    have h1 : (1 : R) ∈ J := by rw [hJ]; trivial
    simpa using h1 s hs
  · obtain ⟨I, hI, hJI⟩ := Ideal.exists_le_maximal J hJ
    obtain ⟨r, hr, hr'⟩ :=
      Submodule.exists_sub_one_mem_and_smul_le_of_fg_of_le_sup (P := S) hS le_rfl (h I hI)
    have h2 : r ∈ I := hJI fun s hs => hr' (Submodule.smul_mem_pointwise_smul s r S hs)
    exact absurd ((Ideal.eq_top_iff_one I).2 (by simpa using I.sub_mem h2 hr)) hI.ne_top

end Nakayama

/-- The entries of a matrix unit. -/
theorem single_entry {R ι : Type*} [CommRing R] [DecidableEq ι] (a b i j : ι) :
    Matrix.single a b (1 : R) i j = if a = i ∧ b = j then 1 else 0 := rfl

/-! ### Reduction of operators along a ring map -/

section Reduction

variable {R S : Type*} [CommRing R] [CommRing S] (φ : R →+* S) {d n m : ℕ}

/-- An operator over `R` gives one over `S`, with the images of its coefficients. -/
noncomputable def red : Module.End R (Tensor R d n) →+* Module.End S (Tensor S d n) :=
  ((endOf S d n).toRingHom.comp φ.mapMatrix).comp (endOf R d n).symm.toRingHom

theorem red_endOf (M : Matrix (Fin n → Fin d) (Fin n → Fin d) R) :
    red φ (endOf R d n M) = endOf S d n (M.map φ) :=
  congrArg (fun N => endOf S d n (φ.mapMatrix N)) ((endOf R d n).symm_apply_apply M)

theorem red_smul (r : R) (x : Module.End R (Tensor R d n)) : red φ (r • x) = φ r • red φ x := by
  obtain ⟨M, rfl⟩ := (endOf R d n).surjective x
  rw [← map_smul, red_endOf, red_endOf, ← map_smul]
  congr 1
  ext a b
  exact map_mul φ _ _

theorem red_algebraMap (r : R) :
    red φ (algebraMap R (Module.End R (Tensor R d n)) r) = algebraMap S _ (φ r) := by
  rw [Algebra.algebraMap_eq_smul_one, red_smul, map_one, Algebra.algebraMap_eq_smul_one]

theorem red_single_apply (x : Module.End R (Tensor R d n)) (a b : Fin n → Fin d) :
    red φ x (Pi.single b 1) a = φ (x (Pi.single b 1) a) := by
  obtain ⟨M, rfl⟩ := (endOf R d n).surjective x
  rw [red_endOf, endOf_apply, endOf_apply, sum_eq_single b, sum_eq_single b]
  · simp
  · intro c _ hc; rw [Pi.single_eq_of_ne hc, mul_zero]
  · exact fun h => absurd (mem_univ _) h
  · intro c _ hc; rw [Pi.single_eq_of_ne hc, mul_zero]
  · exact fun h => absurd (mem_univ _) h

theorem red_eq_zero_iff {x : Module.End R (Tensor R d n)} :
    red φ x = 0 ↔ ∀ a b, φ (x (Pi.single b 1) a) = 0 := by
  constructor
  · intro h a b
    rw [← red_single_apply, h]; rfl
  · intro h
    refine LinearMap.pi_ext' fun b => LinearMap.ext_ring (funext fun a => ?_)
    exact (red_single_apply φ x a b).trans (h a b)

theorem red_raiseEnd (q qi : R) (i j : Fin d) :
    red φ (raiseEnd q qi n i j) = raiseEnd (φ q) (φ qi) n i j := by
  rw [raiseEnd, red_endOf, raiseOp_map]; rfl

theorem red_lowerEnd (q qi : R) (i j : Fin d) :
    red φ (lowerEnd q qi n i j) = lowerEnd (φ q) (φ qi) n i j := by
  rw [lowerEnd, red_endOf, lowerOp_map]; rfl

theorem red_cartanEnd (c : Fin d → R) : red φ (cartanEnd (n := n) c) = cartanEnd (φ ∘ c) := by
  rw [← endOf_cartan, red_endOf, cartan_map, endOf_cartan]

theorem red_braidEnd (q qi : R) (a : Fin m) :
    red φ (braidEnd (d := d) q qi a) = braidEnd (φ q) (φ qi) a := by
  rw [braidEnd, red_endOf, strandBraid_map]; rfl

theorem map_mul_eq_one {q qi : R} (hqi : q * qi = 1) : φ q * φ qi = 1 := by
  rw [← map_mul, hqi, map_one]

/-- The Hecke action commutes with the change of rings. -/
theorem red_rhoGL {q qi : R} (hqi : q * qi = 1) (x : Hecke R q qi m) :
    red φ (rhoGL (d := d) q qi hqi m x)
      = rhoGL (φ q) (φ qi) (map_mul_eq_one φ hqi) m (heckeMap φ q qi m x) := by
  have hx : x ∈ Algebra.adjoin R (Set.range (Hecke.σ R q qi m)) := by
    rw [adjoin_range_σ_eq_top R q qi m]; trivial
  induction hx using Algebra.adjoin_induction with
  | mem x h =>
    obtain ⟨a, rfl⟩ := h
    rw [rhoGL_σ, heckeMap_σ, rhoGL_σ, red_braidEnd]
  | algebraMap r =>
    rw [AlgHom.commutes, red_algebraMap, Algebra.algebraMap_eq_smul_one r, heckeMap_smul, map_one,
      ← Algebra.algebraMap_eq_smul_one, AlgHom.commutes]
  | add x y _ _ hx hy => rw [map_add, map_add, hx, hy, map_add, map_add]
  | mul x y _ _ hx hy => rw [map_mul, map_mul, hx, hy, map_mul, map_mul]

theorem genericUnits_map {q : R} (hu : IsUnit q) (hq : GenericUnits q) : GenericUnits (φ q) :=
  fun k hk => by
    rw [← WenzlRingTransfer.map_rzpow φ hu, ← map_one φ, ← map_sub]
    exact (hq k hk).map φ

theorem heckeMap_qJM (q qi : R) (k : ℕ) :
    heckeMap φ q qi m (qJM R q qi m k) = qJM S (φ q) (φ qi) m k := by
  induction k with
  | zero => exact map_one _
  | succ k ih =>
    rw [qJM, qJM]
    split_ifs
    · rw [map_mul, map_mul, heckeMap_σ, ih]
    · exact ih

/-- The idempotent of a tableau reduces to the idempotent of the tableau. -/
theorem heckeMap_tabIdem {q qi : R} (hqi : q * qi = 1) (hq : GenericUnits q)
    {lam : Nat.Partition (m + 1)} (T : Tab lam) :
    heckeMap φ q qi m (tabIdem q qi m T) = tabIdem (φ q) (φ qi) m T := by
  have hu := isUnit_of_mul_eq_one q qi hqi
  have hn : ∀ e : ℤ, φ (node q e) = node (φ q) e := fun e => WenzlRingTransfer.map_rzpow φ hu _
  rw [tabIdem, tabIdem, lagrange, lagrange, map_list_prod, List.map_map]
  congr 1
  refine List.map_congr_left fun p hp => ?_
  obtain ⟨k, e⟩ := p
  have hne := (mem_nodes.1 hp).2.2
  rw [Function.comp_apply, heckeMap_smul,
    WenzlRingTransfer.map_inverse_of_isUnit φ (isUnit_node_sub q qi hqi hq (Ne.symm hne)), map_sub,
    map_sub, heckeMap_qJM, hn, hn, Algebra.algebraMap_eq_smul_one, heckeMap_smul, map_one, hn,
    Algebra.algebraMap_eq_smul_one]

end Reduction

/-! ### The image of `U_q(gl_d)` -/

section Images

variable {R : Type*} [CommRing R] {q qi : R}

/-- The algebra of operators generated by the `E_i`, `F_i` and the Cartan elements. -/
def uImage (d : ℕ) (q qi : R) (m : ℕ) : Subalgebra R (Module.End R (Tensor R d (m + 1))) :=
  Algebra.adjoin R (uqGensCartan (d := d) q qi m)

theorem uImage_le_centralizer (d : ℕ) (hqi : q * qi = 1) (m : ℕ) :
    uImage d q qi m ≤ Subalgebra.centralizer R (Set.range (rhoGL (d := d) q qi hqi m)) := by
  refine Algebra.adjoin_le fun X hX => ?_
  rw [SetLike.mem_coe, Subalgebra.mem_centralizer_iff]
  rintro _ ⟨x, rfl⟩
  exact rhoGL_mem_commutant q qi hqi m x X (uqGensCartan_subset q qi m hX)

end Images

/-! ### Over a field -/

section Field

variable {K : Type*} [Field K] {d m : ℕ} [NeZero d] {q qi : K}

theorem uImage_eq_centralizer_field (hqi : q * qi = 1) (hq : GenericUnits q) :
    uImage d q qi m = Subalgebra.centralizer K (Set.range (rhoGL (d := d) q qi hqi m)) := by
  obtain rfl : qi = q⁻¹ := (inv_eq_of_mul_eq_one_right hqi).symm
  exact uqImage_eq_centralizer_notRoot (d := d) q (left_ne_zero_of_mul_eq_one hqi)
    (notRootOfUnity_iff_genericUnits.2 hq) m

theorem tabIdem_field_iff (hqi : q * qi = 1) (hq : GenericUnits q) (lam : Nat.Partition (m + 1)) :
    rhoGL (d := d) q qi hqi m (tabIdem q qi m (baseTab m lam)) = 0
      ↔ d < (partitionShape lam).colLen 0 := by
  obtain rfl : qi = q⁻¹ := (inv_eq_of_mul_eq_one_right hqi).symm
  have hq0 := left_ne_zero_of_mul_eq_one hqi
  have hq2 := notRootOfUnity_iff_genericUnits.2 hq
  rw [← mult_eq_bot_iff_notRoot (d := d) q hq0 hq2 m lam]
  have h : (AnyChar.heckeWedderburnF q hq0 hq2 m).symm
      (Pi.single lam (Matrix.single (baseTab m lam) (baseTab m lam) 1))
        = tabIdem q q⁻¹ m (baseTab m lam) := by
    rw [AlgEquiv.symm_apply_eq]
    refine funext fun mu => LinearMap.toMatrixAlgEquiv'.symm.injective ?_
    have h1 := congrFun (heckeProductEndOf_tabIdem q q⁻¹ hqi hq m (baseTab m lam)) mu
    refine Eq.trans ?_ h1.symm
    by_cases hmu : mu = lam
    · subst hmu
      rw [Pi.single_eq_same, Pi.single_eq_same]
      refine LinearMap.pi_ext' fun S => LinearMap.ext_ring (funext fun T => ?_)
      change ∑ U, Matrix.single (baseTab m mu) (baseTab m mu) (1 : K) T U * (Pi.single S 1 : Tab mu → K) U
        = (Pi.single (baseTab m mu) ((Pi.single S 1 : Tab mu → K) (baseTab m mu)) : Tab mu → K) T
      rw [sum_eq_single S (fun U _ hU => by rw [Pi.single_eq_of_ne hU, mul_zero])
        fun h => absurd (mem_univ _) h, Pi.single_eq_same, mul_one, single_entry]
      by_cases h1 : baseTab m mu = S
      · subst h1
        by_cases h2 : baseTab m mu = T
        · subst h2; simp
        · rw [if_neg fun h => h2 h.1, Pi.single_eq_of_ne (Ne.symm h2)]
      · rw [if_neg fun h => h1 h.2, Pi.single_eq_of_ne h1, Pi.single_zero, Pi.zero_apply]
    · rw [Pi.single_eq_of_ne hmu, Pi.single_eq_of_ne hmu, map_zero]
  rw [← h]
  exact LinearMap.range_eq_bot.symm

end Field

/-! ### The duality over a commutative ring -/

section Ring

variable {R : Type*} [CommRing R] {q qi : R} (hqi : q * qi = 1) (hq : GenericUnits q) {d m : ℕ}

/-- The blocks of the Hecke algebra, as matrices. -/
noncomputable def blocks (m : ℕ) : Hecke R q qi m ≃ₐ[R]
    ∀ lam : Nat.Partition (m + 1), Matrix (Tab lam) (Tab lam) R :=
  (heckeBlocks q qi hqi hq m).trans (AlgEquiv.piCongrRight fun _ => LinearMap.toMatrixAlgEquiv')

theorem unitA_blocks (lam : Nat.Partition (m + 1)) (T : Tab lam) :
    unitA (blocks hqi hq m) lam T T = tabIdem q qi m T := by
  rw [unitA, AlgEquiv.symm_apply_eq]
  funext mu
  change _ = LinearMap.toMatrixAlgEquiv' (heckeBlocks q qi hqi hq m (tabIdem q qi m T) mu)
  rw [heckeBlocks_tabIdem]
  by_cases hmu : mu = lam
  · subst hmu
    rw [Pi.single_eq_same, Pi.single_eq_same]
    ext S U
    rw [LinearMap.toMatrixAlgEquiv'_apply, single_entry]
    change _ = (Pi.single T ((if T = U then (1 : R) else 0)) : Tab mu → R) S
    by_cases h1 : T = S
    · subst h1; simp
    · rw [if_neg fun h => h1 h.1, Pi.single_eq_of_ne (Ne.symm h1)]
  · rw [Pi.single_eq_of_ne hmu, Pi.single_eq_of_ne hmu, map_zero]

/-- The operator of the idempotent of the chosen tableau of shape `λ`. -/
noncomputable abbrev corner (d : ℕ) (lam : Nat.Partition (m + 1)) :
    Module.End R (Tensor R d (m + 1)) :=
  E (blocks hqi hq m) (rhoGL (d := d) q qi hqi m) lam (baseTab m lam) (baseTab m lam)

theorem corner_eq (lam : Nat.Partition (m + 1)) :
    corner hqi hq d lam = rhoGL q qi hqi m (tabIdem q qi m (baseTab m lam)) := by
  rw [corner, E, unitA_blocks]

/-- An operator that reduces to `0` mod `I` is in `I · End`. -/
theorem mem_smul_top_of_red {I : Ideal R} {x : Module.End R (Tensor R d m)}
    (h : red (Ideal.Quotient.mk I) x = 0) :
    x ∈ I • (⊤ : Submodule R (Module.End R (Tensor R d m))) := by
  rw [red_eq_zero_iff] at h
  have h1 : x = ∑ a, ∑ b, x (Pi.single b 1) a • endOf R d m (Matrix.single a b 1) := by
    refine LinearMap.pi_ext' fun c => LinearMap.ext_ring (funext fun e => ?_)
    change x (Pi.single c 1) e = (∑ a, ∑ b, x (Pi.single b 1) a • endOf R d m (Matrix.single a b 1))
      (Pi.single c 1) e
    simp only [LinearMap.sum_apply, Finset.sum_apply, LinearMap.smul_apply, Pi.smul_apply,
      endOf_apply, single_entry, smul_eq_mul]
    rw [sum_eq_single e, sum_eq_single c, sum_eq_single c]
    · simp
    · intro b _ hb; rw [Pi.single_eq_of_ne hb, mul_zero]
    · exact fun h => absurd (mem_univ _) h
    · intro b _ hb
      rw [sum_eq_zero, mul_zero]
      intro f _
      by_cases hf : b = f
      · subst hf; rw [Pi.single_eq_of_ne hb, mul_zero]
      · rw [if_neg fun h => hf h.2, zero_mul]
    · exact fun h => absurd (mem_univ _) h
    · intro a _ ha
      refine sum_eq_zero fun b _ => ?_
      rw [sum_eq_zero, mul_zero]
      intro f _
      rw [if_neg fun h => ha h.1, zero_mul]
    · exact fun h => absurd (mem_univ _) h
  rw [h1]
  exact Submodule.sum_mem _ fun a _ => Submodule.sum_mem _ fun b _ =>
    Submodule.smul_mem_smul (Ideal.Quotient.eq_zero_iff_mem.1 (h a b)) trivial

variable [NeZero d]

include hq in
theorem red_corner_iff (I : Ideal R) [hI : I.IsMaximal] (lam : Nat.Partition (m + 1)) :
    red (Ideal.Quotient.mk I) (corner hqi hq d lam) = 0 ↔ d < (partitionShape lam).colLen 0 := by
  letI := Ideal.Quotient.field I
  rw [corner_eq, red_rhoGL, heckeMap_tabIdem _ hqi hq]
  exact tabIdem_field_iff _ (genericUnits_map _ (isUnit_of_mul_eq_one q qi hqi) hq) lam

/-- The idempotents of the shapes with more than `d` rows act by `0`. -/
theorem corner_eq_zero {lam : Nat.Partition (m + 1)} (h : d < (partitionShape lam).colLen 0) :
    corner hqi hq d lam = 0 := by
  set c := corner hqi hq d lam with hc
  have hcc : c * c = c := E_mul_same _ _ lam _ _ _
  let μ := LinearMap.mulLeft R c
  have hle : LinearMap.range μ ≤ ⊥ := by
    refine le_of_forall_maximal ?_ fun I hI => ?_
    · rw [LinearMap.range_eq_map]
      exact (Module.finite_def.1 inferInstance).map μ
    · rintro _ ⟨y, rfl⟩
      refine Submodule.mem_sup_right ?_
      have h1 := mem_smul_top_of_red ((red_corner_iff (d := d) hqi hq I lam).2 h)
      have h2 := Submodule.mem_map_of_mem (f := μ ∘ₗ LinearMap.mulRight R y) h1
      rw [Submodule.map_smul''] at h2
      have h3 : (μ ∘ₗ LinearMap.mulRight R y) c = μ y := by
        change c * (c * y) = c * y
        rw [← mul_assoc, hcc]
      rw [← hc, h3] at h2
      refine Submodule.smul_mono le_rfl ?_ h2
      rintro _ ⟨z, -, rfl⟩
      exact ⟨_, rfl⟩
  have := hle ⟨c, rfl⟩
  rwa [Submodule.mem_bot, show μ c = c from hcc] at this

/-- The coefficients of the idempotents of the other shapes generate `R`. -/
theorem corner_unimodular {lam : Nat.Partition (m + 1)} (h : (partitionShape lam).colLen 0 ≤ d) :
    Unimodular (corner hqi hq d lam) := by
  by_contra hc
  let J : Ideal R := Submodule.span R
    {r | ∃ (φ : Tensor R d (m + 1) →ₗ[R] R) (v : Tensor R d (m + 1)), φ (corner hqi hq d lam v) = r}
  obtain ⟨I, hI, hJ⟩ := Ideal.exists_le_maximal J fun hJ => hc ((Ideal.eq_top_iff_one J).1 hJ)
  refine absurd ((red_corner_iff (d := d) hqi hq I lam).1 ?_) (not_lt.2 h)
  rw [red_eq_zero_iff]
  exact fun a b => Ideal.Quotient.eq_zero_iff_mem.2
    (hJ (Submodule.subset_span ⟨LinearMap.proj a, _, rfl⟩))

omit [NeZero d] in
/-- Every operator generated over the residue field comes from one over `R`. -/
theorem exists_red_eq (I : Ideal R) {y : Module.End (R ⧸ I) (Tensor (R ⧸ I) d (m + 1))}
    (hy : y ∈ uImage d (Ideal.Quotient.mk I q) (Ideal.Quotient.mk I qi) m) :
    ∃ x ∈ uImage d q qi m, red (Ideal.Quotient.mk I) x = y := by
  induction hy using Algebra.adjoin_induction with
  | mem y h =>
    rcases h with ⟨i, j, hij, rfl | rfl⟩ | ⟨c, rfl⟩
    · exact ⟨_, Algebra.subset_adjoin (Or.inl ⟨i, j, hij, Or.inl rfl⟩), red_raiseEnd _ q qi i j⟩
    · exact ⟨_, Algebra.subset_adjoin (Or.inl ⟨i, j, hij, Or.inr rfl⟩), red_lowerEnd _ q qi i j⟩
    · choose c' hc' using fun i => Ideal.Quotient.mk_surjective (c i)
      refine ⟨cartanEnd c', Algebra.subset_adjoin (Or.inr ⟨c', rfl⟩), ?_⟩
      rw [red_cartanEnd]
      exact congrArg cartanEnd (funext hc')
  | algebraMap r =>
    obtain ⟨r, rfl⟩ := Ideal.Quotient.mk_surjective r
    exact ⟨_, Subalgebra.algebraMap_mem _ r, red_algebraMap _ r⟩
  | add x y _ _ hx hy =>
    obtain ⟨x', hx', rfl⟩ := hx
    obtain ⟨y', hy', rfl⟩ := hy
    exact ⟨_, add_mem hx' hy', map_add _ _ _⟩
  | mul x y _ _ hx hy =>
    obtain ⟨x', hx', rfl⟩ := hx
    obtain ⟨y', hy', rfl⟩ := hy
    exact ⟨_, mul_mem hx' hy', map_mul _ _ _⟩

include hq in
/-- **Schur–Weyl duality, the `U_q(gl_d)` side**: the operators that commute with the Hecke algebra form
the image of `U_q(gl_d)`. -/
theorem uImage_eq_centralizer :
    uImage d q qi m = Subalgebra.centralizer R (Set.range (rhoGL (d := d) q qi hqi m)) := by
  refine le_antisymm (uImage_le_centralizer d hqi m) ?_
  set P := average (blocks hqi hq m) (rhoGL (d := d) q qi hqi m) (baseTab m) with hP
  have hr := range_average (blocks hqi hq m) (rhoGL (d := d) q qi hqi m) (baseTab m)
  rw [← (Subalgebra.toSubmodule (R := R) (A := Module.End R (Tensor R d (m + 1)))).le_iff_le, ← hr]
  refine le_of_forall_maximal ?_ fun I hI => ?_
  · rw [LinearMap.range_eq_map]
    exact (Module.finite_def.1 inferInstance).map _
  · intro s hs
    have hs' : s ∈ Subalgebra.centralizer R (Set.range (rhoGL (d := d) q qi hqi m)) := by
      rw [hr] at hs; exact hs
    letI := Ideal.Quotient.field I
    have h1 : red (Ideal.Quotient.mk I) s
        ∈ uImage d (Ideal.Quotient.mk I q) (Ideal.Quotient.mk I qi) m := by
      rw [uImage_eq_centralizer_field (map_mul_eq_one _ hqi)
        (genericUnits_map _ (isUnit_of_mul_eq_one q qi hqi) hq), Subalgebra.mem_centralizer_iff]
      rintro _ ⟨x, rfl⟩
      refine rhoGL_commute_of _ _ _ m _ (fun a => ?_) x
      rw [← red_braidEnd, ← map_mul, ← map_mul, ← rhoGL_σ q qi hqi m a]
      exact congrArg _ ((Subalgebra.mem_centralizer_iff R).1 hs' _ ⟨_, rfl⟩)
    obtain ⟨u, hu, hu'⟩ := exists_red_eq I h1
    have h2 : s - u ∈ Subalgebra.centralizer R (Set.range (rhoGL (d := d) q qi hqi m)) :=
      sub_mem hs' (uImage_le_centralizer d hqi m hu)
    have h3 : s - u ∈ I • LinearMap.range P := by
      have h4 := Submodule.mem_map_of_mem (f := P)
        (mem_smul_top_of_red (I := I) (x := s - u) (by rw [map_sub, hu', sub_self]))
      rwa [Submodule.map_smul'', ← LinearMap.range_eq_map, average_of_mem _ _ _ h2] at h4
    rw [← add_sub_cancel u s]
    exact Submodule.add_mem_sup hu h3

include hq in
/-- **Schur–Weyl duality, the Hecke side**: the operators that commute with `U_q(gl_d)` form the image
of the Hecke algebra. -/
theorem range_eq_centralizer :
    (rhoGL (d := d) q qi hqi m).range
      = Subalgebra.centralizer R (uImage d q qi m : Set (Module.End R (Tensor R d (m + 1)))) := by
  rw [uImage_eq_centralizer hqi hq]
  refine (centralizer_centralizer_range (blocks hqi hq m) _ (baseTab m) fun lam => ?_).symm
  rcases lt_or_ge d ((partitionShape lam).colLen 0) with h | h
  · exact Or.inl (corner_eq_zero hqi hq h)
  · exact Or.inr (corner_unimodular hqi hq h)

include hq in
/-- The image of the Hecke algebra is a free module. -/
theorem free_range_rhoGL :
    Module.Free R (LinearMap.range (rhoGL (d := d) q qi hqi m).toLinearMap) :=
  free_range (blocks hqi hq m) _ (baseTab m) (fun lam => (partitionShape lam).colLen 0 ≤ d)
    (fun _ h => corner_eq_zero hqi hq (not_le.1 h)) fun _ h => corner_unimodular hqi hq h

include hq in
/-- **The rank of the image of the Hecke algebra**: `∑ (f^λ)²` over the partitions of `m + 1` with at most
`d` rows. -/
theorem finrank_range_rhoGL [Nontrivial R] :
    Module.finrank R (LinearMap.range (rhoGL (d := d) q qi hqi m).toLinearMap)
      = ∑ lam : RowCapIdx d m, Fintype.card (StandardYoungTableau (partitionShape lam.1)) ^ 2 :=
  finrank_range (blocks hqi hq m) _ (baseTab m) (fun lam => (partitionShape lam).colLen 0 ≤ d)
    (fun _ h => corner_eq_zero hqi hq (not_le.1 h)) fun _ h => corner_unimodular hqi hq h

end Ring

end QOU.SchurWeyl.DualityRing
