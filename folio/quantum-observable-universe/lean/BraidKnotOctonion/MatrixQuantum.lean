import BraidKnotOctonion.MatrixSites
import BraidKnotOctonion.PolynomialBraiding

/-!
# Operators on two columns of a matrix, and the quantum Weyl group element

Let `P` be the polynomials in `n+1` variables (`Fock`). An operator `A` on `P ⊗ P` acts on the polynomials in a matrix through two of its
columns, by `lift2 j j' A`. This is a map of algebras (`lift2`). So `U_q(𝔰𝔩₂)` acts on every pair of columns (`pairRep`).

**`colL_weylOp`**: on monomials of total degree `< K`, Lusztig's quantum Weyl group element of the columns `j`, `j+1` is the R-matrix
braiding `P_j R_{j,j+1}` of `U_q(𝔤𝔩_{n+1})`, times `(−q)^{d_j}`, with `d_j` the degree of the column `j`.

*Proof.* This is `weylOp_eq_columnR` for the two columns; the other columns do not matter. ∎

Base ring: any commutative ring in which `q − q⁻¹` and the quantum integers are units.

-- Ref: [toledano-laredo2000] Theorem 6.5.
-/

set_option autoImplicit false

open TensorProduct

namespace QOU.SchurWeyl.MatrixFock

open QOU.Mass.QuantumSl2 QOU.Mass.QuantumSl2.Alg QOU.SchurWeyl.SymWords QOU.SchurWeyl.GhostStrands QOU.SchurWeyl.SiteEmbedding
  QOU.SchurWeyl.QuantumGLRing QOU.SchurWeyl.PolyR QOU.SchurWeyl.SiteRMatrix QOU.SchurWeyl.PolyGl QOU.SchurWeyl.PolyBraid
  QOU.SchurWeyl.GlCasimir QOU.SchurWeyl.CasimirSites

variable {R : Type*} [CommRing R] {m n N k D : ℕ}

/-- `α` with the columns `j`, `j'` replaced by `a`, `b`. -/
def put (j j' : Fin (m + 1)) (α : Exps m n) (a b : Fin (n + 1) → ℕ) : Exps m n := fun c => if c = j then a else if c = j' then b else α c

theorem put_fst (j j' : Fin (m + 1)) (α : Exps m n) (a b : Fin (n + 1) → ℕ) : put j j' α a b j = a := if_pos rfl

theorem put_snd {j j' : Fin (m + 1)} (h : j ≠ j') (α : Exps m n) (a b : Fin (n + 1) → ℕ) : put j j' α a b j' = b :=
  (if_neg h.symm).trans (if_pos rfl)

theorem put_put (j j' : Fin (m + 1)) (α : Exps m n) (a b a' b' : Fin (n + 1) → ℕ) : put j j' (put j j' α a b) a' b' = put j j' α a' b' :=
  funext fun c => by simp only [put]; split_ifs <;> rfl

theorem put_self (j j' : Fin (m + 1)) (α : Exps m n) : put j j' α (α j) (α j') = α := funext fun c => by
  simp only [put]; split_ifs with h h'
  · rw [h]
  · rw [h']
  · rfl

variable (R) in
/-- `f ⊗ g` in the columns `j`, `j'` and the monomials `α` in the others. -/
noncomputable def mslot (j j' : Fin (m + 1)) (α : Exps m n) : Fock R n ⊗[R] Fock R n →ₗ[R] MFock R m n :=
  (rowBasis R n).constr R fun p => Finsupp.single (put j j' α p.1 p.2) 1

theorem mslot_mon (j j' : Fin (m + 1)) (α : Exps m n) (a b : Fin (n + 1) → ℕ) :
    mslot R j j' α (rowMon R a b) = Finsupp.single (put j j' α a b) 1 := by
  rw [← rowBasis_apply, mslot, Module.Basis.constr_basis]

theorem mslot_put (j j' : Fin (m + 1)) (α : Exps m n) (a b : Fin (n + 1) → ℕ) : mslot R j j' (put j j' α a b) = mslot R j j' α :=
  ext_rowMon fun a' b' => by rw [mslot_mon, mslot_mon, put_put]

/-- The operator `A` on the columns `j`, `j'`. -/
noncomputable def lift2Fun (j j' : Fin (m + 1)) (A : Module.End R (Fock R n ⊗[R] Fock R n)) : Module.End R (MFock R m n) :=
  Finsupp.lsum R fun M => LinearMap.toSpanSingleton R _ (mslot R j j' M (A (rowMon R (M j) (M j'))))

theorem lift2Fun_mon (j j' : Fin (m + 1)) (A : Module.End R (Fock R n ⊗[R] Fock R n)) (M : Exps m n) :
    lift2Fun j j' A (Finsupp.single M 1) = mslot R j j' M (A (rowMon R (M j) (M j'))) := by
  rw [lift2Fun, Finsupp.lsum_single, LinearMap.toSpanSingleton_apply, one_smul]

theorem lift2Fun_mslot {j j' : Fin (m + 1)} (h : j ≠ j') (A : Module.End R (Fock R n ⊗[R] Fock R n)) (α : Exps m n)
    (x : Fock R n ⊗[R] Fock R n) : lift2Fun j j' A (mslot R j j' α x) = mslot R j j' α (A x) :=
  LinearMap.congr_fun (show lift2Fun j j' A ∘ₗ mslot R j j' α = mslot R j j' α ∘ₗ A from ext_rowMon fun a b => by
    rw [LinearMap.comp_apply, LinearMap.comp_apply, mslot_mon, lift2Fun_mon, mslot_put, put_fst, put_snd h]) x

/-- **Operators on two columns**, as a map of algebras. -/
noncomputable def lift2 {j j' : Fin (m + 1)} (h : j ≠ j') :
    Module.End R (Fock R n ⊗[R] Fock R n) →ₐ[R] Module.End R (MFock R m n) :=
  AlgHom.ofLinearMap
    { toFun := lift2Fun j j'
      map_add' := fun A B => ext_M fun M => by
        rw [LinearMap.add_apply, lift2Fun_mon, lift2Fun_mon, lift2Fun_mon, LinearMap.add_apply, map_add]
      map_smul' := fun c A => ext_M fun M => by
        rw [RingHom.id_apply, LinearMap.smul_apply, lift2Fun_mon, lift2Fun_mon, LinearMap.smul_apply, map_smul] }
    (ext_M fun M => by
      change lift2Fun j j' 1 _ = _
      rw [lift2Fun_mon, Module.End.one_apply, mslot_mon, put_self, Module.End.one_apply])
    fun A B => ext_M fun M => by
      change lift2Fun j j' (A * B) _ = lift2Fun j j' A (lift2Fun j j' B _)
      rw [lift2Fun_mon, lift2Fun_mon, lift2Fun_mslot h, Module.End.mul_apply]

theorem lift2_mon {j j' : Fin (m + 1)} (h : j ≠ j') (A : Module.End R (Fock R n ⊗[R] Fock R n)) (M : Exps m n) :
    lift2 h A (Finsupp.single M 1) = mslot R j j' M (A (rowMon R (M j) (M j'))) := lift2Fun_mon j j' A M

/-- An algebra map applied to a representation of `U_q(𝔰𝔩₂)`. -/
def mapRep {q qi : R} {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (f : A →ₐ[R] B) (ρ : RepIn q qi A) : RepIn q qi B where
  E := f ρ.E
  F := f ρ.F
  Kp := f ρ.Kp
  Km := f ρ.Km
  Kp_Km := by rw [← map_mul, ρ.Kp_Km, map_one]
  Km_Kp := by rw [← map_mul, ρ.Km_Kp, map_one]
  KE := by rw [← map_mul, ← map_mul, ρ.KE, map_smul]
  KF := by rw [← map_mul, ← map_mul, ρ.KF, map_smul]
  EF := by rw [← map_mul, ← map_mul, ← map_sub, ← map_smul, ρ.EF, map_sub]

theorem weylOp_mapRep {q qi : R} {A B : Type*} [Ring A] [Algebra R A] [Ring B] [Algebra R B] (f : A →ₐ[R] B) (ρ : RepIn q qi A)
    (N : ℕ) (w : ℤ) : weylOp (mapRep f ρ) N w = f (weylOp ρ N w) := by
  have h : ∀ (x : A) r, divPow q qi (f x) r = f (divPow q qi x r) := fun x r => by rw [divPow, divPow, map_smul, map_pow]
  rw [weylOp, weylOp, map_sum]
  refine Finset.sum_congr rfl fun i _ => ?_
  rw [map_sum]
  refine Finset.sum_congr rfl fun k _ => ?_
  split_ifs
  · rw [map_smul, map_mul, map_mul, ← h, ← h, ← h]; rfl
  · rw [map_zero]

variable {s si : R}

/-- **`U_q(𝔰𝔩₂)` on two columns of a matrix.** -/
noncomputable def pairRep (hsi : s * si = 1) (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ r, IsUnit (qintOf (s ^ 2) (si ^ 2) (r + 1)))
    {j j' : Fin (m + 1)} (h : j ≠ j') : RepIn (s ^ 2) (si ^ 2) (Module.End R (MFock R m n)) := mapRep (lift2 h) (rowRepn hsi hu' hu n)

/-- `colL` on two columns. -/
theorem colL_mslot (mon : Num n N D) {j j' : Fin (m + 1)} (h : j ≠ j') (α : Fin (m + 1) → Fin D) :
    colL R m mon ∘ₗ mslot R j j' (fun c => (mon (α c)).1) = slot R j j' α ∘ₗ trunc2 R mon := ext_rowMon fun a b => funext fun w => by
  rw [LinearMap.comp_apply, LinearMap.comp_apply, mslot_mon, trunc2_mon, slot_apply, trunc_apply, trunc_apply, colL_apply,
    Finsupp.single_apply, Finsupp.single_apply, Finsupp.single_apply]
  have e : put j j' (fun c => (mon (α c)).1) a b = (fun c => (mon (w c)).1) ↔
      (∀ c, c ≠ j → c ≠ j' → w c = α c) ∧ a = (mon (w j)).1 ∧ b = (mon (w j')).1 := by
    refine ⟨fun h1 => ⟨fun c hc hc' => ?_, ?_, ?_⟩, fun h1 => funext fun c => ?_⟩
    · have := congrFun h1 c
      rw [put, if_neg hc, if_neg hc'] at this
      exact (mon.injective (Subtype.ext this)).symm
    · rw [← congrFun h1 j, put_fst]
    · rw [← congrFun h1 j', put_snd h]
    · rw [put]
      split_ifs with hc hc'
      · rw [hc, h1.2.1]
      · rw [hc', h1.2.2]
      · rw [h1.1 c hc hc']
  rw [if_congr e rfl rfl]
  by_cases h1 : ∀ c, c ≠ j → c ≠ j' → w c = α c
  · rw [if_pos h1, ite_zero_mul_ite_zero, one_mul]
    exact if_congr (and_iff_right h1) rfl rfl
  · rw [if_neg h1, if_neg fun h => h1 h.1]

/-- **The quantum Weyl group element is the R-matrix braiding** of two adjacent columns, times `(−q)^d`.

Here `K` only has to be larger than the degrees, and the R-matrix is that of `U_q(𝔤𝔩_{n+1})`. The R-matrix of `U_q(𝔰𝔩_{n+1})`, which the source uses, is
`q^{−d d'/(n+1)}` times this one on columns of degrees `d`, `d'`.

Cited result: arxiv-math-0009181v3#theorem:6.5 -/
theorem colL_weylOp (hsi : s * si = 1) (hu' : IsUnit (s ^ 2 - si ^ 2)) (hu : ∀ r, IsUnit (qintOf (s ^ 2) (si ^ 2) (r + 1)))
    (mon : Num n (k + 1) D) (j : Fin m) {K : ℕ} {M : Exps m n} (hM : ∀ c, ∑ l, M c l ≤ k + 1)
    (hK : ∑ l, M j.castSucc l + ∑ l, M j.succ l < K) :
    colL R m mon (weylOp (pairRep hsi hu' hu (Fin.castSucc_lt_succ (i := j)).ne) K
        (((∑ l, M j.castSucc l : ℕ) : ℤ) - (∑ l, M j.succ l : ℕ)) (Finsupp.single M 1)) =
      braidP s si K m mon j (degS mon j.castSucc (fun d => (-s ^ 2) ^ d) (colL R m mon (Finsupp.single M 1))) := by
  have hne := (Fin.castSucc_lt_succ (i := j)).ne
  let α : Fin (m + 1) → Fin D := fun c => mon.symm ⟨M c, hM c⟩
  have hα : (fun c => (mon (α c)).1) = M := funext fun c => by rw [Equiv.apply_symm_apply]
  have h1 := fun x => LinearMap.congr_fun (colL_mslot (R := R) mon hne α) x
  simp only [LinearMap.comp_apply, hα] at h1
  have h2 := fun x => LinearMap.congr_fun (braidP_slot (s := s) (si := si) (K := K) (mon := mon) j α) x
  have h3 := fun x => LinearMap.congr_fun (polyR_trunc (R := R) mon (s := s) (si := si) (K := K)) x
  simp only [LinearMap.comp_apply] at h2 h3
  have h4 : ∀ x, trunc2 R mon (TensorProduct.comm R (Fock R n) (Fock R n) x) = flp R D (trunc2 R mon x) := fun x =>
    LinearMap.congr_fun (show trunc2 R mon ∘ₗ (TensorProduct.comm R (Fock R n) (Fock R n)).toLinearMap = flp R D ∘ₗ trunc2 R mon from
      TensorProduct.ext' fun f g => rfl) x
  have h5 : degS mon j.castSucc (fun d => (-s ^ 2) ^ d) (colL R m mon (Finsupp.single M 1)) =
      (-s ^ 2) ^ (∑ l, M j.castSucc l) • colL R m mon (Finsupp.single M 1) := by
    rw [← LinearMap.comp_apply, ← colL_degS, LinearMap.comp_apply, mop_mon, map_smul, id]
  have h6 : (Finsupp.single M 1 : MFock R m n) = mslot R j.castSucc j.succ M (rowMon R (M j.castSucc) (M j.succ)) := by
    rw [mslot_mon, put_self]
  rw [pairRep, weylOp_mapRep, lift2_mon, weylOp_eq_columnR hu' hu K _ _ hK, h1, h4, h3, h5, h6, h1, ← map_smul, h2, rowDeg,
    diagOp_rowMon, map_smul, map_smul]

end QOU.SchurWeyl.MatrixFock
