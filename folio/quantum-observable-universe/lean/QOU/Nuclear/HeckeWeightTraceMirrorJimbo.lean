import Mathlib.LinearAlgebra.Trace
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.FinCases
import QOU.Nuclear.HeckeWeightTraceMirror

/-!
# Weight-space traces of the Jimbo Hecke action are mirror symmetric, for every `q`

Thread "Prove the 3D binding network conjectures" (2026-12-15); probe
`computations/probes/charge_symmetry_hecke_mirror/` (preregistered, green for `A = 2..6`).
A second route to the Schur-free step of `conj:strong-charge-symmetric`, beside
`LoweringBijectiveEveryN.weightTrace_rev_adjoin` (bean `qou-i9et`), which needs `Generic q`.
Every operator is an element of `Module.End R ((Fin A → Bool) → R)`, the endomorphisms of
`(R²)^{⊗A}`, given by its kernel through `op`; the trace is `LinearMap.trace`. The abstract
step (`trace_weight_mirror`, in `HeckeWeightTraceMirror.lean`) is ring-only. The local `Ř` has
parameters `d₀` (the diagonal `q`) and `h` (`q − q⁻¹`). Its braid relation and invertibility
(`JimboHecke`, Jimbo 1986) are proved here (`jimboHecke_of`, from a window-locality lemma
`opW_mul`, far commutation `opW_comm_far` and the three-site kernel identity `kernel3_braid`,
which holds when `d₀ h = d₀² − 1`: every entry of the defect is `0` or `±h(d₀² − d₀h − 1)`). So
`jimbo_weight_trace_mirror_q` holds for every unit `q` of every commutative ring, roots of unity
included, with no hypothesis left. No `sorry`.
-/

namespace QOU.Nuclear.HeckeWeightTraceMirror

section Kernel

variable {R : Type*} [CommRing R] {ι κ : Type*} [Fintype ι] [DecidableEq ι] [Fintype κ]
  [DecidableEq κ]

/-- Composition of kernels `ι → ι → R`, the coordinates of endomorphisms of `ι → R`. -/
def kmul (K K' : ι → ι → R) : ι → ι → R := fun x z => ∑ y, K x y * K' y z

/-- The identity kernel. -/
def kone : ι → ι → R := fun x y => if x = y then 1 else 0

/-- The diagonal kernel with entries `d`. -/
def kdiag (d : ι → R) : ι → ι → R := fun x y => if x = y then d x else 0

/-- The endomorphism of `ι → R` with kernel `K`: `(op K f) x = ∑ y, K x y * f y`. -/
def op (K : ι → ι → R) : Module.End R (ι → R) where
  toFun f x := ∑ y, K x y * f y
  map_add' f g := by funext x; simp [mul_add, Finset.sum_add_distrib]
  map_smul' c f := by funext x; simp [Finset.mul_sum, mul_left_comm]

omit [DecidableEq ι] in
theorem op_apply (K : ι → ι → R) (f : ι → R) (x : ι) : op K f x = ∑ y, K x y * f y := rfl

omit [DecidableEq ι] in
theorem op_mul (K K' : ι → ι → R) : op K * op K' = op (kmul K K') := by
  refine LinearMap.ext fun f => funext fun x => ?_
  show ∑ y, K x y * (∑ z, K' y z * f z) = ∑ z, (∑ y, K x y * K' y z) * f z
  simp only [Finset.mul_sum, Finset.sum_mul, mul_assoc]
  exact Finset.sum_comm

theorem op_kone : op (kone (R := R) (ι := ι)) = 1 := by
  refine LinearMap.ext fun f => funext fun x => ?_
  show ∑ y, (if x = y then (1 : R) else 0) * f y = f x
  simp

theorem kdiag_kmul (d : ι → R) (K : ι → ι → R) : kmul (kdiag d) K = fun x y => d x * K x y := by
  funext x y; simp [kmul, kdiag]

theorem kmul_kdiag (d : ι → R) (K : ι → ι → R) : kmul K (kdiag d) = fun x y => K x y * d y := by
  funext x y; simp [kmul, kdiag]

/-- Reindex a kernel along an equivalence. -/
def kre (e : κ ≃ ι) (K : ι → ι → R) : κ → κ → R := fun a b => K (e a) (e b)

omit [DecidableEq ι] [DecidableEq κ] in
theorem kmul_kre (e : κ ≃ ι) (K K' : ι → ι → R) : kmul (kre e K) (kre e K') = kre e (kmul K K') := by
  funext a c
  exact Fintype.sum_equiv e _ _ (fun _ => rfl)

omit [Fintype ι] [Fintype κ] in
theorem kone_kre (e : κ ≃ ι) : kre e (kone (R := R)) = kone := by
  funext a b; simp [kre, kone, e.injective.eq_iff]

end Kernel

section Jimbo

variable {R : Type*} [CommRing R] (h : R) {A : ℕ}

/-- Read a spin word at a natural-number position (`false` = up outside the range). -/
def at' (x : Fin A → Bool) (k : ℕ) : Bool := if hk : k < A then x ⟨k, hk⟩ else false

/-- The local Jimbo `Ř` on `R² ⊗ R²`, entry (output `(a, b)`, input `(c, d)`), with `h = q − q⁻¹`
and the diagonal `q` written as `d₀`. Basis `false = ↑`, `true = ↓`. -/
def rloc (d₀ : R) : Bool → Bool → Bool → Bool → R
  | false, false, false, false => d₀
  | true, true, true, true => d₀
  | true, false, false, true => 1
  | false, true, true, false => 1
  | true, false, true, false => h
  | _, _, _, _ => 0

/-- The kernel of `ρ(g_i)` on `(R²)^{⊗A}`: `Ř` on the factors `i, i+1`, identity elsewhere. -/
def gen (d₀ : R) (A i : ℕ) : (Fin A → Bool) → (Fin A → Bool) → R := fun x y =>
  if (∀ k : Fin A, k.val ≠ i → k.val ≠ i + 1 → x k = y k) then
    rloc h d₀ (at' x i) (at' x (i + 1)) (at' y i) (at' y (i + 1))
  else 0

/-- Flip every spin and reverse the order of the factors. -/
def flipRev (x : Fin A → Bool) : Fin A → Bool := fun k => !(x (Fin.rev k))

theorem flipRev_flipRev (x : Fin A → Bool) : flipRev (flipRev x) = x := by
  funext k; simp [flipRev]

/-- The permutation kernel of `flipRev`. -/
def flipRevMat (A : ℕ) : (Fin A → Bool) → (Fin A → Bool) → R := fun x y =>
  if x = flipRev y then 1 else 0

theorem rloc_flip (d₀ : R) (a b c d : Bool) :
    rloc h d₀ (!b) (!a) (!d) (!c) = rloc h d₀ a b c d := by
  cases a <;> cases b <;> cases c <;> cases d <;> rfl

theorem at'_flipRev (x : Fin A → Bool) {i j : ℕ} (hij : i + j + 2 = A) :
    at' (flipRev x) i = !(at' x (j + 1)) ∧ at' (flipRev x) (i + 1) = !(at' x j) := by
  have hi : i < A := by omega
  have hi1 : i + 1 < A := by omega
  have hj : j < A := by omega
  have hj1 : j + 1 < A := by omega
  simp only [at', hi, hi1, hj, hj1, dif_pos, flipRev]
  constructor <;> congr 2 <;> ext <;> simp [Fin.rev] <;> omega

/-- **L1, entrywise.** `ρ(g_i)` at flipped-and-reversed words is `ρ(g_j)`, `i + j + 2 = A`. -/
theorem gen_flipRev (d₀ : R) {i j : ℕ} (hij : i + j + 2 = A) (x y : Fin A → Bool) :
    gen h d₀ A i (flipRev x) (flipRev y) = gen h d₀ A j x y := by
  have hoff : (∀ k : Fin A, k.val ≠ i → k.val ≠ i + 1 → flipRev x k = flipRev y k) ↔
      (∀ k : Fin A, k.val ≠ j → k.val ≠ j + 1 → x k = y k) := by
    constructor
    · intro H k hk1 hk2
      have := H (Fin.rev k) (by simp [Fin.rev]; omega) (by simp [Fin.rev]; omega)
      simpa [flipRev] using this
    · intro H k hk1 hk2
      have := H (Fin.rev k) (by simp [Fin.rev]; omega) (by simp [Fin.rev]; omega)
      simp [flipRev, this]
  obtain ⟨hx1, hx2⟩ := at'_flipRev x hij
  obtain ⟨hy1, hy2⟩ := at'_flipRev y hij
  unfold gen
  rw [if_congr hoff rfl rfl, hx1, hx2, hy1, hy2, rloc_flip]

/-- **L1.** `F ρ(g_i) = ρ(g_j) F` for `i + j + 2 = A`. -/
theorem flipRevMat_mul_gen (d₀ : R) {i j : ℕ} (hij : i + j + 2 = A) :
    kmul (flipRevMat (R := R) A) (gen h d₀ A i) = kmul (gen h d₀ A j) (flipRevMat A) := by
  funext x y
  simp only [kmul, flipRevMat]
  rw [Finset.sum_eq_single (flipRev x), Finset.sum_eq_single (flipRev y)]
  · simp only [flipRev_flipRev, if_true, one_mul, mul_one]
    rw [← gen_flipRev h d₀ hij, flipRev_flipRev]
  all_goals first
    | (intro z _ hz; have h1 : ¬ (x = flipRev z) := fun e => hz (by rw [e, flipRev_flipRev]); simp [h1])
    | (intro z _ hz; simp [hz])
    | simp

theorem flipRevMat_mul_self : kmul (flipRevMat (R := R) A) (flipRevMat A) = kone := by
  funext x y
  simp only [kmul, flipRevMat, kone]
  rw [Finset.sum_eq_single (flipRev x)]
  · simp only [flipRev_flipRev, if_true, one_mul]
    by_cases hxy : x = y
    · subst hxy; simp
    · rw [if_neg (fun e => hxy (by simpa [flipRev_flipRev] using congrArg flipRev e)), if_neg hxy]
  · intro z _ hz; rw [if_neg (by intro e; exact hz (by rw [e, flipRev_flipRev])), zero_mul]
  · simp


/-- The weight `#↓ − #↑` of a spin word (`m = 2T_z` up to the sign convention). -/
def wt (x : Fin A → Bool) : ℤ := ∑ k, (if x k then 1 else -1)

theorem wt_flipRev (x : Fin A → Bool) : wt (flipRev x) = -wt x := by
  unfold wt flipRev
  rw [← Finset.sum_neg_distrib]
  refine Fintype.sum_equiv Fin.revPerm _ _ (fun k => ?_)
  simp only [Fin.revPerm_apply]
  rcases Bool.eq_false_or_eq_true (x k.rev) with hb | hb <;> simp [hb]

/-- The weight projector, as a diagonal kernel. -/
def wproj (A : ℕ) (m : ℤ) : (Fin A → Bool) → (Fin A → Bool) → R :=
  kdiag fun x => if wt x = m then 1 else 0

theorem rloc_ne_zero (d₀ : R) {a b c d : Bool} (hne : rloc h d₀ a b c d ≠ 0) :
    (if a then (1:ℤ) else -1) + (if b then 1 else -1) =
      (if c then 1 else -1) + (if d then 1 else -1) := by
  cases a <;> cases b <;> cases c <;> cases d <;> simp_all [rloc]

/-- `ρ(g_i)` keeps the weight. -/
theorem wt_eq_of_gen_ne_zero (d₀ : R) {i : ℕ} (hi : i + 1 < A) {x y : Fin A → Bool}
    (hne : gen h d₀ A i x y ≠ 0) : wt x = wt y := by
  unfold gen at hne
  by_cases hoff : ∀ k : Fin A, k.val ≠ i → k.val ≠ i + 1 → x k = y k
  swap
  · rw [if_neg hoff] at hne; exact (hne rfl).elim
  rw [if_pos hoff] at hne
  have hloc := rloc_ne_zero h d₀ hne
  set ki : Fin A := ⟨i, by omega⟩
  set kj : Fin A := ⟨i + 1, hi⟩
  have hkk : ki ≠ kj := by simp [ki, kj, Fin.ext_iff]
  have hsub : ∀ z : Fin A → Bool, wt z = ∑ k ∈ ({ki, kj} : Finset (Fin A)), (if z k then (1:ℤ) else -1)
      + ∑ k ∈ (Finset.univ \ {ki, kj}), (if z k then (1:ℤ) else -1) := by
    intro z; unfold wt
    rw [← Finset.sum_sdiff (Finset.subset_univ ({ki, kj} : Finset (Fin A))), add_comm]
  rw [hsub x, hsub y, Finset.sum_pair hkk, Finset.sum_pair hkk]
  have hrest : ∑ k ∈ (Finset.univ \ {ki, kj}), (if x k then (1:ℤ) else -1)
      = ∑ k ∈ (Finset.univ \ {ki, kj}), (if y k then (1:ℤ) else -1) := by
    refine Finset.sum_congr rfl fun k hk => ?_
    simp only [Finset.mem_sdiff, Finset.mem_insert, Finset.mem_singleton, not_or] at hk
    rw [hoff k (fun e => hk.2.1 (Fin.ext e)) (fun e => hk.2.2 (Fin.ext e))]
  have ex1 : at' x i = x ki := by simp [at', ki, show i < A by omega]
  have ex2 : at' x (i + 1) = x kj := by simp [at', kj, hi]
  have ey1 : at' y i = y ki := by simp [at', ki, show i < A by omega]
  have ey2 : at' y (i + 1) = y kj := by simp [at', kj, hi]
  rw [ex1, ex2, ey1, ey2] at hloc
  rw [hrest, hloc]

/-- **L0.** The weight projectors commute with every `ρ(g_i)`. -/
theorem wproj_commute_gen (d₀ : R) {i : ℕ} (hi : i + 1 < A) (m : ℤ) :
    kmul (wproj (R := R) A m) (gen h d₀ A i) = kmul (gen h d₀ A i) (wproj A m) := by
  simp only [wproj, kdiag_kmul, kmul_kdiag]
  funext x y
  by_cases hz : gen h d₀ A i x y = 0
  · simp [hz]
  · rw [wt_eq_of_gen_ne_zero h d₀ hi hz]; ring

/-- `F P_m = P_{−m} F`. -/
theorem flipRevMat_mul_wproj (m : ℤ) :
    kmul (flipRevMat (R := R) A) (wproj A m) = kmul (wproj A (-m)) (flipRevMat A) := by
  simp only [wproj, kdiag_kmul, kmul_kdiag]
  funext x y
  simp only [flipRevMat]
  by_cases hxy : x = flipRev y
  · subst hxy
    rw [wt_flipRev]
    simp only [if_true, one_mul, mul_one]
    congr 1
    exact propext ⟨fun e => by rw [e], fun e => neg_inj.mp e⟩
  · simp [hxy]

end Jimbo

section JimboMirror

variable {R : Type*} [CommRing R]

/-- The Jimbo operator `ρ(g_i)`, an endomorphism of `(Fin A → Bool) → R = (R²)^{⊗A}`. -/
def genE (h d₀ : R) (A i : ℕ) : Module.End R ((Fin A → Bool) → R) := op (gen h d₀ A i)

/-- **Jimbo's representation (Jimbo 1986; Kassel 1995, VIII.2).** The local operators
`genE h d₀ A i` are invertible and satisfy Artin's relations on `(R²)^{⊗A}`. Proved for
`d₀` a unit with `d₀ h = d₀² − 1` by `jimboHecke_of` below; also checked exactly for `A = 2..6`
by `computations/probes/charge_symmetry_hecke_mirror/`. -/
structure JimboHecke (h d₀ : R) (A : ℕ) : Prop where
  braid : BraidRel (genE h d₀ A) (A - 1)
  unit : ∀ i, i < A - 1 → IsUnit (genE h d₀ A i)

/-- **Strong charge symmetry of Hecke weight-space traces.** For every element `X` of the
algebra generated by the Jimbo operators (every Hecke word, every cup-cap `q − g_i`, every
combination), the trace on the weight space `m = #↓ − #↑` equals the trace on `−m`. Ring-first:
no field, no semisimplicity, no Schur lemma, no value of `q`. -/
theorem jimbo_weight_trace_mirror {h d₀ : R} {A : ℕ} (hJ : JimboHecke h d₀ A) (m : ℤ)
    {X : Module.End R ((Fin A → Bool) → R)}
    (hX : X ∈ Algebra.adjoin R (genE h d₀ A '' {i | i < A - 1})) :
    LinearMap.trace R _ (op (wproj A m) * X) = LinearMap.trace R _ (op (wproj A (-m)) * X) := by
  have hFF : op (flipRevMat (R := R) A) * op (flipRevMat A) = 1 := by
    rw [op_mul, flipRevMat_mul_self, op_kone]
  refine trace_weight_mirror (LinearMap.trace R _) (fun a b => LinearMap.trace_mul_comm R a b)
    hJ.braid hJ.unit (P := fun m => op (wproj A m))
    (fun m i hi => by
      show op _ * op _ = op _ * op _
      rw [op_mul, op_mul, wproj_commute_gen h d₀ (by omega) m])
    (F := op (flipRevMat A)) ⟨⟨_, _, hFF, hFF⟩, rfl⟩
    (fun i j hij => by
      simp only [genE]
      rw [op_mul, op_mul, flipRevMat_mul_gen h d₀ (i := i) (j := j) (by omega)])
    (fun m => by
      simp only
      rw [op_mul, op_mul, flipRevMat_mul_wproj]) m hX

end JimboMirror

section Local

variable {R : Type*} [CommRing R] {A : ℕ}

/-- The window of length `L` starting at `i`. -/
def win (L i : ℕ) (x : Fin A → Bool) : Fin L → Bool := fun j => at' x (i + j)

/-- Two words agree off the window. -/
def offW (L i : ℕ) (x y : Fin A → Bool) : Prop :=
  ∀ k : Fin A, (k.val < i ∨ i + L ≤ k.val) → x k = y k

/-- Overwrite the window. -/
def setW (L i : ℕ) (x : Fin A → Bool) (t : Fin L → Bool) : Fin A → Bool :=
  fun k => if hk : i ≤ k.val ∧ k.val < i + L then t ⟨k.val - i, by omega⟩ else x k

instance (L i : ℕ) (x y : Fin A → Bool) : Decidable (offW L i x y) := by
  unfold offW; infer_instance

/-- The kernel acting by `T` on the window and by the identity elsewhere. -/
def opW (L i : ℕ) (T : (Fin L → Bool) → (Fin L → Bool) → R) :
    (Fin A → Bool) → (Fin A → Bool) → R :=
  fun x y => if offW L i x y then T (win L i x) (win L i y) else 0

variable {L i : ℕ}

theorem offW_refl (x : Fin A → Bool) : offW L i x x := fun _ _ => rfl

theorem offW_trans {x y z : Fin A → Bool} (h1 : offW L i x y) (h2 : offW L i y z) :
    offW L i x z := fun k hk => (h1 k hk).trans (h2 k hk)

theorem offW_symm {x y : Fin A → Bool} (h : offW L i x y) : offW L i y x :=
  fun k hk => (h k hk).symm

theorem win_setW (hw : i + L ≤ A) (x : Fin A → Bool) (t : Fin L → Bool) :
    win L i (setW L i x t) = t := by
  funext j
  simp only [win, at', setW]
  rw [dif_pos (by omega), dif_pos (by simp)]
  congr 1; ext; simp

theorem offW_setW (x : Fin A → Bool) (t : Fin L → Bool) : offW L i x (setW L i x t) := by
  intro k hk
  simp only [setW]
  rw [dif_neg (by omega)]

theorem setW_win (hw : i + L ≤ A) {x z : Fin A → Bool} (h : offW L i x z) :
    setW L i x (win L i z) = z := by
  funext k
  simp only [setW, win, at']
  split_ifs with h1 h2
  · congr 1; ext; simp; omega
  · exact absurd (by omega) h2
  · exact h k (by omega)

theorem win_eq_of (hw : i + L ≤ A) {x y : Fin A → Bool} (h : offW L i x y)
    (hwin : win L i x = win L i y) : x = y := by
  rw [← setW_win hw (offW_refl x), hwin, setW_win hw h]

/-- **Locality.** Window kernels compose by composing their local kernels. -/
theorem opW_mul (hw : i + L ≤ A) (T T' : (Fin L → Bool) → (Fin L → Bool) → R) :
    kmul (opW (A := A) L i T) (opW L i T') = opW L i (kmul T T') := by
  funext x y
  simp only [kmul, opW]
  by_cases hxy : offW L i x y
  · rw [if_pos hxy]
    have hf : ∀ z, (if offW L i x z then T (win L i x) (win L i z) else 0) *
        (if offW L i z y then T' (win L i z) (win L i y) else 0) =
        if offW L i x z then T (win L i x) (win L i z) * T' (win L i z) (win L i y) else 0 := by
      intro z
      by_cases hz : offW L i x z
      · rw [if_pos hz, if_pos hz, if_pos (offW_trans (offW_symm hz) hxy)]
      · rw [if_neg hz, if_neg hz, zero_mul]
    simp only [hf]
    rw [← Finset.sum_filter]
    refine Finset.sum_nbij' (win L i) (setW L i x) ?_ ?_ ?_ ?_ ?_
    · intro _ _; exact Finset.mem_univ _
    · intro t _; simp [offW_setW]
    · intro z hz
      have hz' : offW L i x z := by simpa using hz
      exact setW_win hw hz'
    · intro t _; exact win_setW hw x t
    · intro z _; rfl
  · rw [if_neg hxy]
    refine Finset.sum_eq_zero fun z _ => ?_
    by_cases hz : offW L i x z
    · rw [if_neg (fun h2 => hxy (offW_trans hz h2)), mul_zero]
    · rw [if_neg hz, zero_mul]

theorem opW_one (hw : i + L ≤ A) : opW (A := A) (R := R) L i kone = kone := by
  funext x y
  simp only [opW, kone]
  by_cases hxy : x = y
  · subst hxy; simp [offW_refl]
  · rw [if_neg hxy]
    split_ifs with h1 h2
    · exact absurd (win_eq_of hw h1 h2) hxy
    · rfl
    · rfl

end Local

section JimboLocal

variable {R : Type*} [CommRing R]

def KL3 (h d₀ : R) : (Bool × Bool × Bool) → (Bool × Bool × Bool) → R :=
  fun a b => rloc h d₀ a.1 a.2.1 b.1 b.2.1 * if a.2.2 = b.2.2 then 1 else 0

def KR3 (h d₀ : R) : (Bool × Bool × Bool) → (Bool × Bool × Bool) → R :=
  fun a b => (if a.1 = b.1 then 1 else 0) * rloc h d₀ a.2.1 a.2.2 b.2.1 b.2.2

set_option maxHeartbeats 4000000 in
theorem kernel3_braid (h d₀ : R) (hdh : d₀ * h = d₀ ^ 2 - 1) :
    kmul (kmul (KL3 h d₀) (KR3 h d₀)) (KL3 h d₀) = kmul (kmul (KR3 h d₀) (KL3 h d₀)) (KR3 h d₀) := by
  funext a b
  obtain ⟨a0, a1, a2⟩ := a
  obtain ⟨b0, b1, b2⟩ := b
  simp only [kmul, Fintype.sum_prod_type, Fintype.sum_bool, KL3, KR3]
  cases a0 <;> cases a1 <;> cases a2 <;> cases b0 <;> cases b1 <;> cases b2 <;>
    simp only [rloc, Bool.false_eq_true, Bool.true_eq_false, if_true, if_false, mul_one, mul_zero,
      zero_mul, one_mul, add_zero, zero_add] <;>
    first | ring1 | linear_combination h * hdh | linear_combination (-h) * hdh

def e3 : (Fin 3 → Bool) ≃ Bool × Bool × Bool where
  toFun a := (a 0, a 1, a 2)
  invFun t := ![t.1, t.2.1, t.2.2]
  left_inv a := by funext j; fin_cases j <;> rfl
  right_inv t := rfl

/-- The local `Ř` as a kernel on pairs. -/
def KB2 (h d₀ : R) : (Bool × Bool) → (Bool × Bool) → R := fun a b => rloc h d₀ a.1 a.2 b.1 b.2

/-- Its inverse, with `e = d₀⁻¹`. -/
def rlocInv (h e : R) : Bool → Bool → Bool → Bool → R
  | false, false, false, false => e
  | true, true, true, true => e
  | true, false, false, true => 1
  | false, true, true, false => 1
  | false, true, false, true => -h
  | _, _, _, _ => 0

def KB2inv (h e : R) : (Bool × Bool) → (Bool × Bool) → R := fun a b => rlocInv h e a.1 a.2 b.1 b.2

theorem KB2_mul_inv (h d₀ e : R) (hu : d₀ * e = 1) : kmul (KB2 h d₀) (KB2inv h e) = kone := by
  funext a b
  obtain ⟨a0, a1⟩ := a
  obtain ⟨b0, b1⟩ := b
  simp only [kmul, Fintype.sum_prod_type, Fintype.sum_bool, KB2, KB2inv, kone]
  cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> simp [rloc, rlocInv, hu]

theorem KB2_inv_mul (h d₀ e : R) (hu : d₀ * e = 1) : kmul (KB2inv h e) (KB2 h d₀) = kone := by
  funext a b
  obtain ⟨a0, a1⟩ := a
  obtain ⟨b0, b1⟩ := b
  simp only [kmul, Fintype.sum_prod_type, Fintype.sum_bool, KB2, KB2inv, kone]
  cases a0 <;> cases a1 <;> cases b0 <;> cases b1 <;> simp [rloc, rlocInv, hu, mul_comm e d₀]

def e2 : (Fin 2 → Bool) ≃ Bool × Bool where
  toFun a := (a 0, a 1)
  invFun t := ![t.1, t.2]
  left_inv a := by funext j; fin_cases j <;> rfl
  right_inv t := rfl

variable {A : ℕ} {i : ℕ}

theorem win2_e2 (x : Fin A → Bool) : e2 (win 2 i x) = (at' x i, at' x (i + 1)) := rfl
theorem win3_e3 (x : Fin A → Bool) :
    e3 (win 3 i x) = (at' x i, at' x (i + 1), at' x (i + 2)) := rfl

theorem at'_eq_of_offW {L : ℕ} {x y : Fin A → Bool} (h : offW L i x y) {k : ℕ}
    (hk : k < i ∨ i + L ≤ k) : at' x k = at' y k := by
  unfold at'; split_ifs with hkA
  · exact h ⟨k, hkA⟩ hk
  · rfl

/-- `ρ(g_i)` is the window operator of `Ř`. -/
theorem gen_eq_opW (h d₀ : R) (hi : i + 2 ≤ A) :
    gen h d₀ A i = opW 2 i (kre e2 (KB2 h d₀)) := by
  funext x y
  simp only [gen, opW, kre, win2_e2, KB2]
  congr 1
  exact propext ⟨fun H k hk => H k (by omega) (by omega), fun H k h1 h2 => H k (by omega)⟩

theorem opW2_eq_left (h d₀ : R) (hi : i + 3 ≤ A) :
    opW (A := A) 2 i (kre e2 (KB2 h d₀)) = opW 3 i (kre e3 (KL3 h d₀)) := by
  funext x y
  simp only [opW, kre, win2_e2, win3_e3, KB2, KL3]
  by_cases h2 : offW 2 i x y
  · have h3 : offW 3 i x y := fun k hk => h2 k (by omega)
    have h22 : at' x (i + 2) = at' y (i + 2) := at'_eq_of_offW h2 (by omega)
    rw [if_pos h2, if_pos h3, if_pos h22, mul_one]
  · rw [if_neg h2]
    by_cases h3 : offW 3 i x y
    · rw [if_pos h3]
      have h22 : at' x (i + 2) ≠ at' y (i + 2) := by
        intro e
        apply h2
        intro k hk
        by_cases hk2 : k.val = i + 2
        · have := e; simp only [at', show i + 2 < A by omega, dif_pos] at this
          have hk' : k = ⟨i + 2, by omega⟩ := Fin.ext hk2
          rw [hk']; exact this
        · exact h3 k (by omega)
      rw [if_neg h22, mul_zero]
    · rw [if_neg h3]

theorem opW2_eq_right (h d₀ : R) (hi : i + 3 ≤ A) :
    opW (A := A) 2 (i + 1) (kre e2 (KB2 h d₀)) = opW 3 i (kre e3 (KR3 h d₀)) := by
  funext x y
  simp only [opW, kre, win2_e2, win3_e3, KB2, KR3]
  have ea : i + 1 + 1 = i + 2 := rfl
  rw [ea]
  by_cases h2 : offW 2 (i + 1) x y
  · have h3 : offW 3 i x y := fun k hk => h2 k (by omega)
    have h00 : at' x i = at' y i := at'_eq_of_offW h2 (by omega)
    rw [if_pos h2, if_pos h3, if_pos h00, one_mul]
  · rw [if_neg h2]
    by_cases h3 : offW 3 i x y
    · rw [if_pos h3]
      have h00 : at' x i ≠ at' y i := by
        intro e
        apply h2
        intro k hk
        by_cases hk2 : k.val = i
        · have := e; simp only [at', show i < A by omega, dif_pos] at this
          have hk' : k = ⟨i, by omega⟩ := Fin.ext hk2
          rw [hk']; exact this
        · exact h3 k (by omega)
      rw [if_neg h00, zero_mul]
    · rw [if_neg h3]

/-- The braid relation for the Jimbo kernels, given `d₀ h = d₀² − 1`. -/
theorem gen_braid_k (h d₀ : R) (hdh : d₀ * h = d₀ ^ 2 - 1) (hi : i + 3 ≤ A) :
    kmul (kmul (gen h d₀ A i) (gen h d₀ A (i + 1))) (gen h d₀ A i) =
      kmul (kmul (gen h d₀ A (i + 1)) (gen h d₀ A i)) (gen h d₀ A (i + 1)) := by
  rw [gen_eq_opW h d₀ (by omega), gen_eq_opW h d₀ (by omega), opW2_eq_left h d₀ hi,
    opW2_eq_right h d₀ hi, opW_mul (by omega), opW_mul (by omega), opW_mul (by omega),
    opW_mul (by omega), kmul_kre, kmul_kre, kmul_kre, kmul_kre, kernel3_braid h d₀ hdh]

/-- **The braid relation for the Jimbo operators**, given `d₀ h = d₀² − 1`. -/
theorem gen_braid (h d₀ : R) (hdh : d₀ * h = d₀ ^ 2 - 1) (hi : i + 3 ≤ A) :
    genE h d₀ A i * genE h d₀ A (i + 1) * genE h d₀ A i =
      genE h d₀ A (i + 1) * genE h d₀ A i * genE h d₀ A (i + 1) := by
  simp only [genE, op_mul]
  rw [gen_braid_k h d₀ hdh hi]

/-- `ρ(g_i)` is invertible when `d₀` is. -/
theorem gen_isUnit (h d₀ e : R) (hu : d₀ * e = 1) (hi : i + 2 ≤ A) : IsUnit (genE h d₀ A i) := by
  unfold genE
  rw [gen_eq_opW h d₀ hi]
  refine ⟨⟨op (opW 2 i (kre e2 (KB2 h d₀))), op (opW 2 i (kre e2 (KB2inv h e))), ?_, ?_⟩, rfl⟩
  · rw [op_mul, opW_mul (by omega), kmul_kre, KB2_mul_inv h d₀ e hu, kone_kre, opW_one (by omega),
      op_kone]
  · rw [op_mul, opW_mul (by omega), kmul_kre, KB2_inv_mul h d₀ e hu, kone_kre, opW_one (by omega),
      op_kone]

end JimboLocal

section Far

variable {R : Type*} [CommRing R] {A L i j : ℕ}

/-- Agreement off two windows. -/
def offBoth (L i j : ℕ) (x y : Fin A → Bool) : Prop :=
  ∀ k : Fin A, (k.val < i ∨ i + L ≤ k.val) → (k.val < j ∨ j + L ≤ k.val) → x k = y k

theorem setW_apply_in {x : Fin A → Bool} {t : Fin L → Bool} {k : Fin A} (hk : i ≤ k.val ∧ k.val < i + L) :
    setW L i x t k = t ⟨k.val - i, by omega⟩ := by simp [setW, hk]

theorem setW_apply_out {x : Fin A → Bool} {t : Fin L → Bool} {k : Fin A} (hk : ¬ (i ≤ k.val ∧ k.val < i + L)) :
    setW L i x t k = x k := by simp [setW, hk]

theorem win_apply_eq (hw : i + L ≤ A) (y : Fin A → Bool) {k : Fin A} (hk : i ≤ k.val ∧ k.val < i + L) :
    win L i y ⟨k.val - i, by omega⟩ = y k := by
  show at' y (i + (k.val - i)) = y k
  unfold at'
  rw [dif_pos (by omega)]
  congr 1; ext; simp; omega

instance (L i j : ℕ) (x y : Fin A → Bool) : Decidable (offBoth L i j x y) := by
  unfold offBoth; infer_instance

theorem opW_mul_far (hd : i + L ≤ j ∨ j + L ≤ i) (hi : i + L ≤ A) (hj : j + L ≤ A)
    (T T' : (Fin L → Bool) → (Fin L → Bool) → R) (x y : Fin A → Bool) :
    kmul (opW (A := A) L i T) (opW L j T') x y =
      if offBoth L i j x y then T (win L i x) (win L i y) * T' (win L j x) (win L j y) else 0 := by
  set z0 := setW L i x (win L i y) with hz0
  have ha : offW L i x z0 := offW_setW x _
  have hb : win L i z0 = win L i y := win_setW hi x _
  have hc : win L j z0 = win L j x := by
    funext m
    simp only [win, at']
    split_ifs with hm
    · rw [hz0, setW_apply_out (L := L) (i := i) (x := x) (t := win L i y) (k := ⟨j + m, hm⟩)
        (by simp only; omega)]
    · rfl
  have hd' : offW L j z0 y ↔ offBoth L i j x y := by
    constructor
    · intro H k hk1 hk2
      rw [← setW_apply_out (L := L) (i := i) (x := x) (t := win L i y) (k := k) (by omega)]
      exact H k hk2
    · intro H k hk
      by_cases hin : i ≤ k.val ∧ k.val < i + L
      · rw [hz0, setW_apply_in hin, win_apply_eq hi y hin]
      · rw [hz0, setW_apply_out hin]; exact H k (by omega) hk
  have he : ∀ z, offW L i x z → offW L j z y → z = z0 := by
    intro z h1 h2
    funext k
    by_cases hin : i ≤ k.val ∧ k.val < i + L
    · rw [hz0, setW_apply_in hin, win_apply_eq hi y hin]; exact h2 k (by omega)
    · rw [hz0, setW_apply_out hin]; exact (h1 k (by omega)).symm
  unfold kmul
  rw [Finset.sum_eq_single z0]
  · simp only [opW]
    rw [if_pos ha, hb, hc]
    by_cases hob : offBoth L i j x y
    · rw [if_pos (hd'.mpr hob), if_pos hob]
    · rw [if_neg (fun h' => hob (hd'.mp h')), if_neg hob, mul_zero]
  · intro z _ hz
    simp only [opW]
    by_cases h1 : offW L i x z
    · rw [if_neg (fun h2 => hz (he z h1 h2)), mul_zero]
    · rw [if_neg h1, zero_mul]
  · simp

theorem offBoth_comm {x y : Fin A → Bool} : offBoth L i j x y ↔ offBoth L j i x y :=
  ⟨fun H k h1 h2 => H k h2 h1, fun H k h1 h2 => H k h2 h1⟩

/-- **Far commutation.** Window kernels on disjoint windows commute. -/
theorem opW_comm_far (hd : i + L ≤ j) (hj : j + L ≤ A)
    (T T' : (Fin L → Bool) → (Fin L → Bool) → R) :
    kmul (opW (A := A) L i T) (opW L j T') = kmul (opW L j T') (opW L i T) := by
  funext x y
  rw [opW_mul_far (Or.inl hd) (by omega) hj, opW_mul_far (Or.inr hd) hj (by omega)]
  by_cases hob : offBoth L i j x y
  · rw [if_pos hob, if_pos (offBoth_comm.mp hob), mul_comm]
  · rw [if_neg hob, if_neg (fun h' => hob (offBoth_comm.mpr h'))]

end Far

section JimboFinal
variable {R : Type*} [CommRing R]

/-- **The cited input is a theorem.** For `d₀` a unit and `d₀ h = d₀² − 1` (so `d₀ = q`,
`h = q − q⁻¹`), the Jimbo operators are invertible and satisfy Artin's relations. -/
theorem jimboHecke_of (h d₀ e : R) (hu : d₀ * e = 1) (hdh : d₀ * h = d₀ ^ 2 - 1) (A : ℕ) :
    JimboHecke h d₀ A where
  braid := ⟨fun i hi => gen_braid h d₀ hdh (by omega),
    fun i j hij hj => by
      simp only [genE, op_mul]
      rw [gen_eq_opW h d₀ (by omega), gen_eq_opW h d₀ (by omega),
        opW_comm_far (by omega) (by omega) _ _]⟩
  unit := fun i hi => gen_isUnit h d₀ e hu (by omega)

/-- **Strong charge symmetry of Hecke weight-space traces, unconditional.** For every unit `q`
of any commutative ring and every `X` in the algebra generated by the Jimbo operators, the trace
on weight `m` equals the trace on weight `−m`. -/
theorem jimbo_weight_trace_mirror_q (q : Rˣ) (A : ℕ) (m : ℤ)
    {X : Module.End R ((Fin A → Bool) → R)}
    (hX : X ∈ Algebra.adjoin R (genE ((q : R) - ↑q⁻¹) q A '' {i | i < A - 1})) :
    LinearMap.trace R _ (op (wproj A m) * X) = LinearMap.trace R _ (op (wproj A (-m)) * X) :=
  jimbo_weight_trace_mirror (jimboHecke_of _ _ _ q.mul_inv
    (by have := q.mul_inv; linear_combination -this) A) m hX

end JimboFinal

end QOU.Nuclear.HeckeWeightTraceMirror
