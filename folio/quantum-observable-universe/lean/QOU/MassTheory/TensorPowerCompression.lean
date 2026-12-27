import MathlibExt.QuantumSL2.Coaction
import QOU.MassTheory.FlipSymmetryGenInverse

/-!
# Restricting the braid generator on `V^{⊗n}` to a list of words

`V = R²`, and `V^{⊗n}` is realised as `St n → R`, functions on the words `Fin n → Bool`
(`false = u = 0`, `true = d = 1`). The braid generator on strands `i, j` is `genEnd q h i j` of
`FlipSymmetryFirstOrder`: the strand swap plus a diagonal operator, equal to Jimbo's `Ř` on the
two strands (`genEnd_eq_Rcheck`).

`genEnd_eq_braidingEnd` states the two-strand case without coordinates: in the basis `bᵢ ⊗ bⱼ` of a
free rank-two module, `genEnd` on `V ⊗ V` is the operator `braidingEnd` of `MathlibExt.QuantumSL2`.

The nucleon and nuclear files compute on a weight space, or on all of `V^{⊗n}`, in an ordered basis
`e : ι → St n` of words. This file gives the passage. `compress e M` applies `M` to the span of the
words `e` and reads the result on the same words.

* `compress_mul`: if `N` keeps the span of the words `e`, then
  `compress e (M * N) = compress e M * compress e N`.
* `trace_eq_sum_compress`: if finitely many lists of words together run through every word once,
  the trace on `V^{⊗n}` is the sum of the traces of the compressions.
* `sgen q i j` is the scaled generator `q·σ` over any commutative ring, with
  `sgen q i j = q • genEnd q h i j` whenever `q·h = q² − 1`; `sgenInv q i j = q·σ⁻¹`.
* Both keep the span of all words with a given number of `d`s (`keeps_sgen`, `keeps_sgenInv`),
  because a strand swap does not change that number.

Over any commutative ring. No division, no measured value.
-/

namespace QOU.MassTheory.TensorPowerCompression

open QOU.MassTheory.FlipSymmetryAtOne QOU.MassTheory.FlipSymmetryFirstOrder

variable {R : Type*} [CommRing R] {n : ℕ} {ι : Type*} [Fintype ι]

/-! ## Compression to a list of words -/

/-- The vector of `V^{⊗n}` with coordinate `v i` on the word `e i`. -/
def extend (e : ι → St n) : (ι → R) →ₗ[R] (St n → R) where
  toFun v s := ∑ i, if e i = s then v i else 0
  map_add' v w := by
    funext s; simp only [Pi.add_apply, ← Finset.sum_add_distrib]
    exact Finset.sum_congr rfl fun i _ => by split_ifs <;> simp
  map_smul' a v := by
    funext s; simp only [Pi.smul_apply, smul_eq_mul, RingHom.id_apply, Finset.mul_sum]
    exact Finset.sum_congr rfl fun i _ => by split_ifs <;> simp

theorem extend_apply (e : ι → St n) (v : ι → R) (s : St n) :
    extend e v s = ∑ i, if e i = s then v i else 0 := rfl

theorem extend_word {e : ι → St n} (he : Function.Injective e) (v : ι → R) (i : ι) :
    extend e v (e i) = v i := by
  rw [extend_apply, Finset.sum_eq_single i (fun j _ hj => if_neg fun h => hj (he h))
    (fun h => absurd (Finset.mem_univ i) h), if_pos rfl]

theorem extend_eq_zero (e : ι → St n) (v : ι → R) {s : St n} (hs : ∀ i, e i ≠ s) :
    extend e v s = 0 :=
  Finset.sum_eq_zero fun i _ => if_neg (hs i)

/-- `M` applied to the span of the words `e`, read on the same words. -/
def compress (e : ι → St n) (M : Module.End R (St n → R)) : Module.End R (ι → R) :=
  LinearMap.funLeft R R e ∘ₗ M ∘ₗ extend e

theorem compress_apply (e : ι → St n) (M : Module.End R (St n → R)) (v : ι → R) (i : ι) :
    compress e M v i = M (extend e v) (e i) := rfl

/-- `N` maps the span of the words `e` to itself. -/
def Keeps (e : ι → St n) (N : Module.End R (St n → R)) : Prop :=
  ∀ (v : ι → R) (s : St n), (∀ i, e i ≠ s) → N (extend e v) s = 0

theorem extend_compress {e : ι → St n} (he : Function.Injective e)
    {N : Module.End R (St n → R)} (hN : Keeps e N) (v : ι → R) :
    extend e (compress e N v) = N (extend e v) := by
  funext s
  by_cases hs : ∃ i, e i = s
  · obtain ⟨i, rfl⟩ := hs
    rw [extend_word he, compress_apply]
  · have hs' : ∀ i, e i ≠ s := fun i h => hs ⟨i, h⟩
    rw [extend_eq_zero e _ hs', hN v s hs']

/-- Compression respects products when the right factor keeps the span. -/
theorem compress_mul {e : ι → St n} (he : Function.Injective e)
    (M : Module.End R (St n → R)) {N : Module.End R (St n → R)} (hN : Keeps e N) :
    compress e (M * N) = compress e M * compress e N := by
  refine LinearMap.ext fun v => funext fun i => ?_
  rw [Module.End.mul_apply, compress_apply, compress_apply, extend_compress he hN,
    Module.End.mul_apply]

theorem compress_one {e : ι → St n} (he : Function.Injective e) :
    compress e (1 : Module.End R (St n → R)) = 1 :=
  LinearMap.ext fun v => funext fun i => extend_word he v i

theorem compress_smul (e : ι → St n) (a : R) (M : Module.End R (St n → R)) :
    compress e (a • M) = a • compress e M := rfl

theorem extend_single [DecidableEq ι] (e : ι → St n) (i : ι) :
    extend e (Pi.single i (1 : R)) = Pi.single (e i) 1 := by
  funext s
  rw [extend_apply, Finset.sum_eq_single i (fun j _ hj => by simp [Pi.single_eq_of_ne hj])
    (fun h => absurd (Finset.mem_univ i) h), Pi.single_eq_same, Pi.single_apply]
  simp only [eq_comm]

/-- The trace of an endomorphism of `ι → R`, read in the standard basis. -/
theorem trace_eq_sum_single {κ : Type*} [Fintype κ] [DecidableEq κ] (f : Module.End R (κ → R)) :
    LinearMap.trace R _ f = ∑ i, f (Pi.single i 1) i := by
  have hsum : f = ∑ i, (LinearMap.proj (R := R) (φ := fun _ : κ => R) i ∘ₗ f).smulRight
      (Pi.single i 1) := by
    refine LinearMap.ext fun v => ?_
    conv_lhs => rw [← Finset.univ_sum_single (f v)]
    simp only [LinearMap.coeFn_sum, Finset.sum_apply, LinearMap.smulRight_apply,
      LinearMap.comp_apply, LinearMap.coe_proj, Function.eval]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [← Pi.single_smul, smul_eq_mul, mul_one]
  conv_lhs => rw [hsum]
  simp only [map_sum, LinearMap.trace_smulRight, LinearMap.comp_apply, LinearMap.coe_proj,
    Function.eval]

/-- If the lists `e m` together run through every word exactly once, the trace on `V^{⊗n}` is the
sum of the traces of the compressions. -/
theorem trace_eq_sum_compress {κ : Type*} [Fintype κ] {J : κ → Type*} [∀ m, Fintype (J m)]
    [∀ m, DecidableEq (J m)] (e : ∀ m, J m → St n)
    (he : Function.Bijective fun p : Σ m, J m => e p.1 p.2) (M : Module.End R (St n → R)) :
    LinearMap.trace R _ M = ∑ m, LinearMap.trace R _ (compress (e m) M) := by
  rw [trace_eq_sum_single, ← he.sum_comp fun s => M (Pi.single s 1) s, Fintype.sum_sigma]
  refine Finset.sum_congr rfl fun m _ => ?_
  rw [trace_eq_sum_single]
  exact Finset.sum_congr rfl fun i _ => by rw [compress_apply, extend_single]

/-! ## The scaled generators -/

/-- `q·σ` on strands `i, j`: `q` times the strand swap plus a diagonal operator, in `ℤ[q]`. -/
def sgen (q : R) (i j : Fin n) : Module.End R (St n → R) :=
  q • swapOp i j + diagOp fun s => if s i = s j then q ^ 2 - q else if s i = false then 0
    else q ^ 2 - 1

/-- `q·σ⁻¹ = q·σ − (q² − 1)` on strands `i, j`. -/
def sgenInv (q : R) (i j : Fin n) : Module.End R (St n → R) :=
  sgen q i j - (q ^ 2 - 1) • 1

theorem sgen_eq_smul_genEnd {q h : R} (hh : q * h = q ^ 2 - 1) (i j : Fin n) :
    sgen q i j = q • genEnd q h i j := by
  refine LinearMap.ext fun x => funext fun s => ?_
  simp only [sgen, genEnd, diagOp, LinearMap.add_apply, LinearMap.smul_apply, Pi.add_apply,
    Pi.smul_apply, smul_eq_mul, LinearMap.coe_mk, AddHom.coe_mk, mul_add]
  congr 1
  split_ifs
  · ring
  · ring
  · rw [← hh, mul_assoc]

theorem sgenInv_eq_smul {q h : R} (hh : q * h = q ^ 2 - 1) (i j : Fin n) :
    sgenInv q i j = q • (genEnd q h i j - h • 1) := by
  rw [sgenInv, sgen_eq_smul_genEnd hh, smul_sub, smul_smul, hh]

theorem sgen_apply (q : R) (i j : Fin n) (x : St n → R) (s : St n) :
    sgen q i j x s = q * x (s ∘ Equiv.swap i j)
      + (if s i = s j then q ^ 2 - q else if s i = false then 0 else q ^ 2 - 1) * x s := rfl

theorem sgenInv_apply (q : R) (i j : Fin n) (x : St n → R) (s : St n) :
    sgenInv q i j x s = sgen q i j x s - (q ^ 2 - 1) * x s := rfl

/-- A list of words closed under exchanging strands `i` and `j`. -/
def SwapClosed (e : ι → St n) (i j : Fin n) : Prop :=
  ∀ a, ∃ b, e b = e a ∘ Equiv.swap i j

theorem keeps_sgen {e : ι → St n} {i j : Fin n} (he : SwapClosed e i j) (q : R) :
    Keeps e (sgen q i j) := by
  intro v s hs
  have hs' : ∀ a, e a ≠ s ∘ Equiv.swap i j := by
    intro a ha
    obtain ⟨b, hb⟩ := he a
    exact hs b (by rw [hb, ha, comp_swap_swap])
  rw [sgen_apply, extend_eq_zero e v hs, extend_eq_zero e v hs', mul_zero, mul_zero, add_zero]

theorem keeps_sgenInv {e : ι → St n} {i j : Fin n} (he : SwapClosed e i j) (q : R) :
    Keeps e (sgenInv q i j) := by
  intro v s hs
  rw [sgenInv_apply, keeps_sgen he q v s hs, extend_eq_zero e v hs, mul_zero, sub_zero]

omit [Fintype ι] in
/-- The list of all words with `m` letters `u` is closed under every strand exchange. -/
theorem swapClosed_of_uCount {e : ι → St n} {m : ℕ} (he : ∀ s, uCount s = m ↔ ∃ a, e a = s)
    (i j : Fin n) : SwapClosed e i j := by
  intro a
  refine (he _).1 ?_
  rw [← (he (e a)).2 ⟨a, rfl⟩]
  exact Finset.card_equiv (Equiv.swap i j) fun k => by simp

/-- The compressed generator, coordinate by coordinate: `p` is the exchange of strands `i, j`
read on the list of words. -/
theorem compress_sgen_apply {e : ι → St n} (he : Function.Injective e) {i j : Fin n} (p : ι → ι)
    (hp : ∀ a, e (p a) = e a ∘ Equiv.swap i j) (q : R) (v : ι → R) (a : ι) :
    compress e (sgen q i j) v a = q * v (p a)
      + (if e a i = e a j then q ^ 2 - q else if e a i = false then 0 else q ^ 2 - 1) * v a := by
  rw [compress_apply, sgen_apply, ← hp, extend_word he, extend_word he]

theorem compress_sgenInv_apply {e : ι → St n} (he : Function.Injective e) {i j : Fin n}
    (p : ι → ι) (hp : ∀ a, e (p a) = e a ∘ Equiv.swap i j) (q : R) (v : ι → R) (a : ι) :
    compress e (sgenInv q i j) v a = q * v (p a)
      + (if e a i = e a j then q ^ 2 - q else if e a i = false then 0 else q ^ 2 - 1) * v a
      - (q ^ 2 - 1) * v a := by
  rw [← compress_sgen_apply he p hp, compress_apply, sgenInv_apply, extend_word he, compress_apply]

theorem genEnd_apply (q h : R) (i j : Fin n) (x : St n → R) (s : St n) :
    genEnd q h i j x s = x (s ∘ Equiv.swap i j)
      + (if s i = s j then q - 1 else if s i = false then 0 else h) * x s := rfl

/-- The unscaled generator, compressed to a list of words closed under the exchange `p`. -/
theorem compress_genEnd_apply {e : ι → St n} (he : Function.Injective e) {i j : Fin n}
    (p : ι → ι) (hp : ∀ a, e (p a) = e a ∘ Equiv.swap i j) (q h : R) (v : ι → R) (a : ι) :
    compress e (genEnd q h i j) v a = v (p a)
      + (if e a i = e a j then q - 1 else if e a i = false then 0 else h) * v a := by
  rw [compress_apply, genEnd_apply, ← hp, extend_word he, extend_word he]

theorem compress_invLetter_apply {e : ι → St n} (he : Function.Injective e) {i j : Fin n}
    (p : ι → ι) (hp : ∀ a, e (p a) = e a ∘ Equiv.swap i j) (q h : R) (v : ι → R) (a : ι) :
    compress e (genEnd q h i j - h • 1) v a = v (p a)
      + (if e a i = e a j then q - 1 else if e a i = false then 0 else h) * v a - h * v a := by
  rw [← compress_genEnd_apply he p hp]
  show genEnd q h i j (extend e v) (e a) - h * extend e v (e a) = _
  rw [extend_word he]; rfl

/-- A diagonal operator, compressed. -/
theorem compress_diagOp_apply {e : ι → St n} (he : Function.Injective e) (d : St n → R)
    (v : ι → R) (a : ι) : compress e (diagOp d) v a = d (e a) * v a := by
  show d (e a) * extend e v (e a) = _
  rw [extend_word he]

/-- A relabelling of words, compressed: `p` is the relabelling `r` read on the list. -/
theorem compress_funLeft_apply {e : ι → St n} (he : Function.Injective e) {r : St n → St n}
    (p : ι → ι) (hp : ∀ a, e (p a) = r (e a)) (v : ι → R) (a : ι) :
    compress e (LinearMap.funLeft R R r) v a = v (p a) := by
  show extend e v (r (e a)) = _
  rw [← hp, extend_word he]

/-- A diagonal operator that is the constant `c` on the words `e` compresses to `c`. -/
theorem compress_diagOp_mul (e : ι → St n) {d : St n → R} {c : R} (hd : ∀ i, d (e i) = c)
    (M : Module.End R (St n → R)) : compress e (diagOp d * M) = c • compress e M := by
  refine LinearMap.ext fun v => funext fun i => ?_
  show d (e i) * M (extend e v) (e i) = c * M (extend e v) (e i)
  rw [hd]

/-! ## Two strands, without coordinates -/

section TwoStrands

open MathlibExt.QuantumSL2 TensorProduct

variable {V : Type*} [AddCommGroup V] [Module R V] (b : Module.Basis (Fin 2) R V)

/-- The coordinates of a vector of `V ⊗ V` in the basis `bᵢ ⊗ bⱼ`, indexed by words of length two
(`false ↦ 0`, `true ↦ 1`). -/
noncomputable def coords : V ⊗[R] V →ₗ[R] (St 2 → R) :=
  LinearMap.pi fun s => (b.tensorProduct b).coord (bif s 0 then 1 else 0, bif s 1 then 1 else 0)

/-- The braid generator on two strands is the braiding `braidingEnd` of `V ⊗ V`, read in the
basis `bᵢ ⊗ bⱼ`. -/
theorem genEnd_eq_braidingEnd (q : Rˣ) :
    coords b ∘ₗ braidingEnd b q = genEnd (q : R) ((q : R) - ((q⁻¹ : Rˣ) : R)) 0 1 ∘ₗ coords b := by
  refine (b.tensorProduct b).ext fun ⟨k, l⟩ => funext fun s => ?_
  rw [LinearMap.comp_apply, LinearMap.comp_apply, genEnd_apply]
  have hb : braidingEnd b q ((b.tensorProduct b) (k, l)) = _ := Module.Basis.constr_basis _ _ _ _
  rw [hb]
  cases h0 : s 0 <;> cases h1 : s 1 <;> fin_cases k <;> fin_cases l <;>
    simp [coords, h0, h1, Module.Basis.tensorProduct_repr_tmul_apply]

end TwoStrands

end QOU.MassTheory.TensorPowerCompression
