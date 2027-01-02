import QOU.BraidsAndKnots.DoubleAffineHecke
import QOU.BraidsAndKnots.EllipticHallPentagon
import Mathlib.RingTheory.Idempotents

/-!
# The pentagon in the spherical double affine Hecke algebra

Let `S` be the symmetriser of the Hecke algebra, `T_i S = S T_i = v S`, `S² = S`. In the spherical
algebra `S H S` of `GL_{r+1}` put, with `c_n = 1 / (qⁿ - 1)`,

  `e_{(n,0)} = c_n S (∑ x_iⁿ) S`, `e_{(0,n)} = c_n S (∑ Y_iⁿ) S`, `e_{(n,n)} = c_n S (∑ Z_iⁿ) S`,

where `Z` is the commuting family of the twisted generator `x_0 w`. `relations` proves the relations
that the pentagon needs, for any number of variables, and `pentagon` is the pentagon

  `T_{(0,1)}(v) T_{(1,0)}(u) = T_{(1,0)}(u) T_{(1,1)}(uv) T_{(0,1)}(v)`

under one condition: in positive degree in `w` only `0` commutes with `∑ x_i`.

**Why the relations hold.** The elements next to a ray are, up to one constant,
`S x_0ᵃ w S` and `S P Y_rᵇ S` and `S P Z_rᵃ S`. Moving a power sum past `w` or `P` produces exactly
one more such term (`Data.w_powX`, `Data.powY_P`). The three descriptions agree where two of them
apply, because `P Y_r = x_0 w`.

-- Ref: [schiffmann-vasserot2011] O. Schiffmann, E. Vasserot, *The elliptic Hall algebra, Cherednik
--      Hecke algebras and Macdonald polynomials*, Compositio Math. 147 (2011), 188-234: Theorem 3.1
--      maps the elliptic Hall algebra onto the spherical algebra of `GL_n`, and Theorem 4.6 shows
--      that on the positive part these maps for all `n` together are injective.
-/

set_option autoImplicit false

namespace QOU.BraidsAndKnots.DoubleAffinePentagon

open Finset DoubleAffineHecke EllipticHallPentagon

variable {k : Type*} [CommRing k] {H : Type*} [Ring H] [Algebra k H]

/-- `S` is the symmetriser: an idempotent on which every `T_i` is the number `v`. -/
structure Symmetriser (r : ℕ) (v : k) (T : ℕ → H) (S : H) : Prop where
  idem : IsIdempotentElem S
  left : ∀ i < r, T i * S = v • S
  right : ∀ i < r, S * T i = v • S

variable {r : ℕ} {v vi q : k} {T U x : ℕ → H} {w S : H}

/-- The constant `∑_{i=0}^{r} v^{r-2i}`, written without negative powers. -/
def qNumber (r : ℕ) (v vi : k) : k := ∑ i ∈ range (r + 1), (vi * vi) ^ i * v ^ r

/-- The elements `e_{(a,b)}` before symmetrisation. Only the three rays and their neighbours are
used. -/
def gen (r : ℕ) (v vi : k) (c : ℕ → k) (T U x : ℕ → H) (w : H) (a b : ℕ) : H :=
  if b = 0 then c (a - 1) • pow x r a
  else if a = 0 then c (b - 1) • pow (Data.Y r T U w) r b
  else if a = b then c (a - 1) • pow (Data.Y r T U (x 0 * w)) r a
  else if b = 1 then (qNumber r v vi * c 0) • (x 0 ^ a * w)
  else if a = 1 then (qNumber r v vi * c 0) • (Data.P r T x * Data.Y r T U w r ^ b)
  else if a = b + 1 then
    (qNumber r v vi * c 0) • (Data.P r T x * Data.Y r T U (x 0 * w) r ^ b)
  else 0

section Sandwich

variable (D : Data r (v - vi) q T U x w) (hS : Symmetriser r v T S) (hv : v * vi = 1)
include D hS hv

lemma U_left {i : ℕ} (hi : i < r) : U i * S = vi • S := by
  have h1 : U i * (T i * S) = S := by rw [← mul_assoc, D.UT i hi, one_mul]
  rw [hS.left i hi, mul_smul_comm] at h1
  calc U i * S = (vi * v) • (U i * S) := by rw [mul_comm, hv, one_smul]
    _ = vi • S := by rw [mul_smul, h1]

lemma U_right {i : ℕ} (hi : i < r) : S * U i = vi • S := by
  have h1 : S * T i * U i = S := by rw [mul_assoc, D.TU i hi, mul_one]
  rw [hS.right i hi, smul_mul_assoc] at h1
  calc S * U i = (vi * v) • (S * U i) := by rw [mul_comm, hv, one_smul]
    _ = vi • S := by rw [mul_smul, h1]

omit D hv in
lemma desc_left {j : ℕ} (hj : j ≤ r) : desc T j * S = v ^ j • S := by
  induction j with
  | zero => simp [desc]
  | succ j ih =>
    rw [desc, mul_assoc, ih (by omega), mul_smul_comm, hS.left j (by omega), smul_smul, pow_succ]

omit D hv in
lemma asc_left {j : ℕ} (hj : j ≤ r) : asc T j * S = v ^ j • S := by
  induction j with
  | zero => simp [asc]
  | succ j ih =>
    rw [asc, mul_assoc, hS.left j (by omega), mul_smul_comm, ih (by omega), smul_smul, pow_succ']

/-- `S (∑ Y_i) S = [r+1] S w S`. -/
lemma sandwich_Y : S * pow (Data.Y r T U w) r 1 * S = qNumber r v vi • (S * w * S) := by
  have e : ∀ i ≤ r, S * Data.Y r T U w i * S = ((vi * vi) ^ i * v ^ r) • (S * w * S) := by
    intro i hi
    induction i with
    | zero =>
      change S * (w * desc T r) * S = _
      rw [mul_assoc, mul_assoc w, desc_left hS le_rfl]
      simp only [mul_smul_comm, pow_zero, one_mul, mul_assoc]
    | succ i ih =>
      rw [Data.Y_succ]
      calc S * (U i * Data.Y r T U w i * U i) * S
          = S * U i * Data.Y r T U w i * (U i * S) := by simp only [mul_assoc]
        _ = (vi * vi) • (S * Data.Y r T U w i * S) := by
          rw [U_left D hS hv (by omega), U_right D hS hv (by omega)]
          simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
        _ = _ := by rw [ih (by omega), smul_smul]; congr 1; ring
  rw [pow, mul_sum, sum_mul, qNumber, sum_smul]
  exact sum_congr rfl fun i hi => by
    rw [pow_one, e i (by simpa [Nat.lt_succ_iff] using hi)]

/-- `S (∑ x_i) S = [r+1] S P S`. -/
lemma sandwich_x : S * pow x r 1 * S = qNumber r v vi • (S * Data.P r T x * S) := by
  have e : ∀ i ≤ r, S * x i * S = (v * v) ^ i • (S * x 0 * S) := by
    intro i hi
    induction i with
    | zero => simp
    | succ i ih =>
      rw [D.xT i (by omega)]
      calc S * (T i * x i * T i) * S = S * T i * x i * (T i * S) := by simp only [mul_assoc]
        _ = (v * v) • (S * x i * S) := by
          rw [hS.left i (by omega), hS.right i (by omega)]
          simp only [smul_mul_assoc, mul_smul_comm, smul_smul]
        _ = _ := by rw [ih (by omega), smul_smul]; congr 1; ring
  have eP : S * Data.P r T x * S = v ^ r • (S * x 0 * S) := by
    rw [Data.P, mul_assoc, mul_assoc (x 0), asc_left hS le_rfl]
    simp only [mul_smul_comm, mul_assoc]
  have hn : qNumber r v vi * v ^ r = ∑ i ∈ range (r + 1), (v * v) ^ i := by
    rw [qNumber, sum_mul, ← sum_range_reflect (fun i => (v * v) ^ i)]
    refine sum_congr rfl fun i hi => ?_
    have hi' := mem_range.1 hi
    obtain ⟨j, rfl⟩ : ∃ j, r = i + j := ⟨r - i, by omega⟩
    rw [show i + j + 1 - 1 - i = j by omega]
    calc (vi * vi) ^ i * v ^ (i + j) * v ^ (i + j)
        = (v * vi) ^ i * (v * vi) ^ i * (v * v) ^ j := by ring
      _ = (v * v) ^ j := by rw [hv]; ring
  rw [eP, smul_smul, hn, pow, mul_sum, sum_mul, sum_smul]
  exact sum_congr rfl fun i hi => by
    rw [pow_one, e i (by simpa [Nat.lt_succ_iff] using hi)]

/-! ### The generators next to the rays, by one formula each -/

variable (c : ℕ → k)

omit hS hv D in
private lemma pull (m : k) (z : H) : S * (m • z) * S = m • (S * z * S) := by
  rw [mul_smul_comm, smul_mul_assoc]

lemma gen_right (a : ℕ) : S * gen r v vi c T U x w a 1 * S =
    (qNumber r v vi * c 0) • (S * (x 0 ^ a * w) * S) := by
  rcases a with _ | _ | a
  · simp only [gen, one_ne_zero, ite_false, ite_true, Nat.sub_self, pull, sandwich_Y D hS hv, smul_smul,
      pow_zero, one_mul, mul_comm (c 0)]
  · simp only [gen, zero_add, one_ne_zero, ite_false, ite_true, Nat.sub_self, pull,
      sandwich_Y D.twist hS hv, smul_smul, pow_one, mul_comm (c 0)]
  · simp [gen]

lemma gen_left (b : ℕ) : S * gen r v vi c T U x w 1 b * S =
    (qNumber r v vi * c 0) • (S * (Data.P r T x * Data.Y r T U w r ^ b) * S) := by
  rcases b with _ | _ | b
  · simp only [gen, ite_true, Nat.sub_self, pull, sandwich_x D hS hv, smul_smul, pow_zero, mul_one,
      mul_comm (c 0)]
  · rw [zero_add, gen_right D hS hv c 1, pow_one, pow_one, D.P_Y_last]
  · simp [gen]

lemma gen_next (a : ℕ) : S * gen r v vi c T U x w (a + 1) a * S =
    (qNumber r v vi * c 0) • (S * (Data.P r T x * Data.Y r T U (x 0 * w) r ^ a) * S) := by
  rcases a with _ | _ | a
  · rw [zero_add, gen_left D hS hv c 0, pow_zero, pow_zero]
  · rw [zero_add, gen_right D hS hv c, pow_one, D.twist.P_Y_last, pow_succ, pow_one,
      mul_assoc (x 0)]
  · simp [gen]

end Sandwich

/-! ### The spherical algebra -/

/-- The spherical algebra is an algebra over the rational numbers if `H` is one. -/
instance cornerAlgebra [Algebra ℚ H] (hi : IsIdempotentElem S) : Algebra ℚ hi.Corner where
  smul a z := ⟨a • z.1, by
    obtain ⟨y, hy⟩ := z.2
    exact ⟨a • y, by rw [← hy]; simp only [mul_smul_comm, smul_mul_assoc]⟩⟩
  algebraMap :=
    { toFun a := ⟨a • S, S * (a • 1) * S, by simp only [mul_smul_comm, smul_mul_assoc, mul_one, hi.eq]⟩
      map_one' := Subtype.ext (one_smul ℚ S)
      map_mul' a b := Subtype.ext (by
        change (a * b) • S = a • S * b • S
        rw [smul_mul_assoc, mul_smul_comm, hi.eq, smul_smul])
      map_zero' := Subtype.ext (zero_smul ℚ S)
      map_add' a b := Subtype.ext (add_smul a b S) }
  commutes' a z := Subtype.ext (by
    have h := (Subsemigroup.mem_corner_iff hi).mp z.2
    change a • S * z.1 = z.1 * a • S
    rw [smul_mul_assoc, mul_smul_comm, h.1, h.2])
  smul_def' a z := Subtype.ext (by
    have h := (Subsemigroup.mem_corner_iff hi).mp z.2
    change a • z.1 = a • S * z.1
    rw [smul_mul_assoc, h.1])

/-- The element `S z S` of the spherical algebra. -/
def sph (hi : IsIdempotentElem S) (z : H) : hi.Corner := ⟨S * z * S, z, rfl⟩

/-- The generators `e_{(a,b)}` of the spherical algebra. -/
def e (hi : IsIdempotentElem S) (r : ℕ) (v vi : k) (c : ℕ → k) (T U x : ℕ → H) (w : H) (a b : ℕ) :
    hi.Corner := sph hi (gen r v vi c T U x w a b)

section Relations

variable (D : Data r (v - vi) q T U x w) (hS : Symmetriser r v T S)

omit [Algebra k H] in
/-- An element that commutes with all `T_i` commutes with what is built from them. -/
private lemma corner_mul (hi : IsIdempotentElem S) {p z : H} (hp : Commute S p) :
    (S * p * S) * (S * z * S) = S * (p * z) * S ∧ (S * z * S) * (S * p * S) = S * (z * p) * S := by
  have e1 : S * p * S = p * S := by rw [hp.eq, mul_assoc, hi.eq]
  have e2 : S * p * S = S * p := by rw [mul_assoc, ← hp.eq, ← mul_assoc, hi.eq]
  constructor
  · calc S * p * S * (S * z * S) = S * p * (S * S) * z * S := by simp only [mul_assoc]
      _ = S * (p * z) * S := by rw [hi.eq, e2]; simp only [mul_assoc]
  · calc S * z * S * (S * p * S) = S * z * (S * S * p * S) := by simp only [mul_assoc]
      _ = S * (z * p) * S := by rw [hi.eq, e1]; simp only [mul_assoc]

/-- The symmetriser commutes with whatever commutes with all `T_i`. This is part of the data: in the
Hecke algebra `S` is a polynomial in the `T_i`. -/
def Central (r : ℕ) (T : ℕ → H) (S : H) : Prop := ∀ z, (∀ i < r, Commute (T i) z) → Commute S z

include D hS in
/-- **The spherical algebra of `GL_{r+1}` satisfies the relations that the pentagon needs**, for
every `r`. -/
theorem relations (hv : v * vi = 1) (hC : Central r T S) {c : ℕ → k}
    (hc : ∀ n, c n * (q ^ (n + 1) - 1) = 1) :
    EllipticHallPentagon.Relations (e hS.idem r v vi c T U x w) := by
  have cX : ∀ m, Commute S (pow x r m) := fun m => hC _ fun i hi => D.powX_T hi m
  have cY : ∀ m, Commute S (pow (Data.Y r T U w) r m) := fun m => hC _ fun i hi => D.powY_T hi m
  have cZ : ∀ m, Commute S (pow (Data.Y r T U (x 0 * w)) r m) :=
    fun m => hC _ fun i hi => D.twist.powY_T hi m
  have ray : ∀ {p p' : H} (m m' : k), Commute S p → Commute S p' → Commute p p' →
      Commute (sph hS.idem (m • p)) (sph hS.idem (m' • p')) := fun {p p'} m m' h1 h2 h3 =>
    Subtype.ext (by
      change S * (m • p) * S * (S * (m' • p') * S) = S * (m' • p') * S * (S * (m • p) * S)
      rw [pull, pull, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, mul_smul_comm,
        (corner_mul hS.idem h1).1, (corner_mul hS.idem h2).1, h3.eq, smul_comm])
  have split : ∀ (n : ℕ) (m : k) (A B : H),
      m • (c n • (A + (q ^ (n + 1) - 1) • B)) = m • (c n • A) + m • B := fun n m A B => by
    rw [smul_add, smul_smul, hc, one_smul, smul_add]
  -- one commutator next to a ray
  have next : ∀ {p z z' : H} (n : ℕ), Commute S p →
      p * z = z * p + (q ^ (n + 1) - 1) • z' → ∀ m : k,
      S * (c n • p) * S * (m • (S * z * S)) =
        m • (S * z * S) * (S * (c n • p) * S) + m • (S * z' * S) := fun {p z z'} n h1 h2 m => by
    rw [pull, smul_mul_assoc, mul_smul_comm, smul_mul_assoc, mul_smul_comm,
      (corner_mul hS.idem h1).1, (corner_mul hS.idem h1).2, h2, mul_add, add_mul, pull,
      smul_comm (c n) m, split]
  have gh : ∀ n, gen r v vi c T U x w (n + 1) 0 = c n • pow x r (n + 1) := fun n => by simp [gen]
  have gv : ∀ n, gen r v vi c T U x w 0 (n + 1) = c n • pow (Data.Y r T U w) r (n + 1) :=
    fun n => by simp [gen]
  have gd : ∀ n, gen r v vi c T U x w (n + 1) (n + 1) =
      c n • pow (Data.Y r T U (x 0 * w)) r (n + 1) := fun n => by simp [gen]
  refine ⟨fun m n => ?_, fun m n => ?_, fun m n => ?_, fun n a => ?_, fun n b => ?_, fun n a => ?_⟩
  · rw [e, e, gh, gh]; exact ray _ _ (cX _) (cX _) (D.powX_comm _ _)
  · rw [e, e, gv, gv]; exact ray _ _ (cY _) (cY _) (D.powY_comm _ _)
  · rw [e, e, gd, gd]; exact ray _ _ (cZ _) (cZ _) (D.twist.powY_comm _ _)
  · refine Subtype.ext ?_
    change S * gen r v vi c T U x w a 1 * S * (S * gen r v vi c T U x w (n + 1) 0 * S) =
      S * gen r v vi c T U x w (n + 1) 0 * S * (S * gen r v vi c T U x w a 1 * S) +
        S * gen r v vi c T U x w (a + (n + 1)) 1 * S
    have h0 : Commute (x 0 ^ a) (pow x r (n + 1)) := Commute.sum_right _ _ _ fun j hj =>
      (D.xx 0 (by omega) j (by simpa [Nat.lt_succ_iff] using hj)).pow_pow _ _
    have h1 : x 0 ^ a * w * pow x r (n + 1) = pow x r (n + 1) * (x 0 ^ a * w) +
        (q ^ (n + 1) - 1) • (x 0 ^ (a + (n + 1)) * w) := by
      rw [mul_assoc, D.w_powX, mul_add, ← mul_assoc, h0.eq, mul_smul_comm, pow_add (x 0) a]
      simp only [mul_assoc]
    rw [gen_right D hS hv, gen_right D hS hv, gh, pull, smul_mul_assoc, mul_smul_comm,
      smul_mul_assoc, mul_smul_comm, (corner_mul hS.idem (cX _)).1, (corner_mul hS.idem (cX _)).2,
      h1, mul_add, add_mul, pull, split, smul_comm (c n)]
  · refine Subtype.ext ?_
    change S * gen r v vi c T U x w 0 (n + 1) * S * (S * gen r v vi c T U x w 1 b * S) =
      S * gen r v vi c T U x w 1 b * S * (S * gen r v vi c T U x w 0 (n + 1) * S) +
        S * gen r v vi c T U x w 1 (b + (n + 1)) * S
    rw [gen_left D hS hv, gen_left D hS hv, gv]
    refine next n (cY _) ?_ _
    have h0 : Commute (Data.Y r T U w r ^ b) (pow (Data.Y r T U w) r (n + 1)) :=
      Commute.sum_right _ _ _ fun j hj =>
        (D.Y_comm le_rfl (by simpa [Nat.lt_succ_iff] using hj)).pow_pow _ _
    rw [← mul_assoc, D.powY_P, add_mul, mul_assoc, ← h0.eq, smul_mul_assoc, mul_assoc (Data.P r T x) (_ ^ _),
      ← pow_add, add_comm (n + 1) b]
    simp only [mul_assoc]
  · refine Subtype.ext ?_
    change S * gen r v vi c T U x w (n + 1) (n + 1) * S * (S * gen r v vi c T U x w (a + 1) a * S) =
      S * gen r v vi c T U x w (a + 1) a * S * (S * gen r v vi c T U x w (n + 1) (n + 1) * S) +
        S * gen r v vi c T U x w (a + (n + 1) + 1) (a + (n + 1)) * S
    rw [gen_next D hS hv, gen_next D hS hv, gd]
    refine next n (cZ _) ?_ _
    have h0 : Commute (Data.Y r T U (x 0 * w) r ^ a) (pow (Data.Y r T U (x 0 * w)) r (n + 1)) :=
      Commute.sum_right _ _ _ fun j hj =>
        (D.twist.Y_comm le_rfl (by simpa [Nat.lt_succ_iff] using hj)).pow_pow _ _
    rw [← mul_assoc, D.twist.powY_P, add_mul, mul_assoc, ← h0.eq, smul_mul_assoc,
      mul_assoc (Data.P r T x) (_ ^ _), ← pow_add, add_comm (n + 1) a]
    simp only [mul_assoc]

/-- A grading by the degree in `w`. -/
structure Grading (r : ℕ) (T U x : ℕ → H) (w S : H) (V : ℕ → AddSubgroup H) : Prop where
  one : 1 ∈ V 0
  smul : ∀ b (m : k), ∀ z ∈ V b, m • z ∈ V b
  mul : ∀ {a b y z}, y ∈ V a → z ∈ V b → y * z ∈ V (a + b)
  T : ∀ i < r, T i ∈ V 0
  U : ∀ i < r, U i ∈ V 0
  x : ∀ i ≤ r, x i ∈ V 0
  S : S ∈ V 0
  w : w ∈ V 1

namespace Grading

variable {V : ℕ → AddSubgroup H} (G : Grading (k := k) r T U x w S V)
include G

lemma pow_mem {a : H} {d : ℕ} (ha : a ∈ V d) (m : ℕ) : a ^ m ∈ V (m * d) := by
  induction m with
  | zero => simpa using G.one
  | succ m ih => rw [pow_succ, add_mul, one_mul]; exact G.mul ih ha

lemma desc_mem {j : ℕ} (hj : j ≤ r) : desc T j ∈ V 0 := by
  induction j with
  | zero => exact G.one
  | succ j ih => exact G.mul (G.T j (by omega)) (ih (by omega))

lemma asc_mem {j : ℕ} (hj : j ≤ r) : asc T j ∈ V 0 := by
  induction j with
  | zero => exact G.one
  | succ j ih => exact G.mul (ih (by omega)) (G.T j (by omega))

lemma Y_mem {j : ℕ} (hj : j ≤ r) : Data.Y r T U w j ∈ V 1 := by
  induction j with
  | zero => exact G.mul G.w (G.desc_mem le_rfl)
  | succ j ih =>
    have h := G.mul (G.mul (G.U j (by omega)) (ih (by omega))) (G.U j (by omega))
    rwa [zero_add, add_zero] at h

lemma P_mem : Data.P r T x ∈ V 0 := G.mul (G.x 0 (by omega)) (G.asc_mem le_rfl)

lemma powsum_mem {a : ℕ → H} {d : ℕ} (ha : ∀ i ≤ r, a i ∈ V d) (m : ℕ) : pow a r m ∈ V (m * d) :=
  AddSubgroup.sum_mem _ fun i hi =>
    G.pow_mem (ha i (by simpa [Nat.lt_succ_iff] using hi)) m

lemma twist : Grading (k := k) r T U x (x 0 * w) S V :=
  { G with w := by simpa using G.mul (G.x 0 (by omega)) G.w }

lemma gen_mem (v vi : k) (c : ℕ → k) (a b : ℕ) : gen r v vi c T U x w a b ∈ V b := by
  unfold gen
  split_ifs with h1 h2 h3 h4 h5 h6
  · subst h1; exact G.smul _ _ _ (by simpa using G.powsum_mem G.x a)
  · exact G.smul _ _ _ (by simpa using G.powsum_mem (fun i hi => G.Y_mem hi) b)
  · subst h3; exact G.smul _ _ _ (by simpa using G.twist.powsum_mem (fun i hi => G.twist.Y_mem hi) a)
  · subst h4
    exact G.smul _ _ _ (by simpa using G.mul (G.pow_mem (G.x 0 (by omega)) a) G.w)
  · exact G.smul _ _ _ (by simpa using G.mul G.P_mem (G.pow_mem (G.Y_mem le_rfl) b))
  · exact G.smul _ _ _ (by simpa using G.mul G.P_mem (G.pow_mem (G.twist.Y_mem le_rfl) b))
  · exact zero_mem _

end Grading

include D hS in
/-- **The pentagon in the spherical double affine Hecke algebra of `GL_{r+1}`**, if in positive degree
in `w` only `0` commutes with `∑ x_i`. -/
theorem pentagon [Algebra ℚ k] [Algebra ℚ H] [IsScalarTower ℚ k H] (hv : v * vi = 1)
    (hC : Central r T S) {c : ℕ → k} (hc : ∀ n, c n * (q ^ (n + 1) - 1) = 1)
    {V : ℕ → AddSubgroup H} (G : Grading (k := k) r T U x w S V)
    (hinj : ∀ b, ∀ z ∈ V (b + 1), z * pow x r 1 = pow x r 1 * z → z = 0) :
    expV (fun n => e hS.idem r v vi c T U x w 0 (n + 1)) *
        expU (fun n => e hS.idem r v vi c T U x w (n + 1) 0) =
      expU (fun n => e hS.idem r v vi c T U x w (n + 1) 0) *
        expUV (fun n => e hS.idem r v vi c T U x w (n + 1) (n + 1)) *
        expV (fun n => e hS.idem r v vi c T U x w 0 (n + 1)) := by
  let W : ℕ → AddSubgroup hS.idem.Corner := fun b =>
    { carrier := {z | z.1 ∈ V b}
      add_mem' := fun h1 h2 => (V b).add_mem h1 h2
      zero_mem' := (V b).zero_mem
      neg_mem' := fun {y} h1 => (V b).neg_mem h1 }
  refine EllipticHallPentagon.pentagon (relations D hS hv hC hc) W G.S (fun b m z hz => ?_)
    (fun h1 h2 => G.mul h1 h2) (fun a b => ?_) fun b z hz h => ?_
  · change m • z.1 ∈ V b
    rw [← algebraMap_smul k m z.1]
    exact G.smul _ _ _ hz
  · change S * _ * S ∈ V b
    simpa using G.mul (G.mul G.S (G.gen_mem v vi c a b)) G.S
  · refine Subtype.ext (hinj b z.1 hz ?_)
    have h1 : z.1 * (S * gen r v vi c T U x w 1 0 * S) =
      S * gen r v vi c T U x w 1 0 * S * z.1 := congrArg Subtype.val h
    have g1 : gen r v vi c T U x w 1 0 = c 0 • pow x r 1 := by simp [gen]
    have hz2 := (Subsemigroup.mem_corner_iff hS.idem).mp z.2
    have cX : Commute S (pow x r 1) := hC _ fun i hi => D.powX_T hi 1
    have e1 : z.1 * (S * pow x r 1 * S) = z.1 * pow x r 1 := by
      rw [mul_assoc, ← cX.eq, ← mul_assoc S, hS.idem.eq, ← mul_assoc, hz2.2]
    have e2 : S * pow x r 1 * S * z.1 = pow x r 1 * z.1 := by
      rw [cX.eq, mul_assoc, mul_assoc, hz2.1, hz2.1]
    rw [g1, pull, mul_smul_comm, smul_mul_assoc, e1, e2] at h1
    have h2 := congrArg (fun y => (q ^ (0 + 1) - 1) • y) h1
    simpa only [smul_smul, mul_comm _ (c 0), hc, one_smul] using h2

end Relations

end QOU.BraidsAndKnots.DoubleAffinePentagon
