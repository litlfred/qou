/-!
# Left/right ideals of M_2 versus points of P^1 and its dual; Cartan = pair of points (core-only, Int)

Matrices are quadruples (a,b,c,d) = [[a,b],[c,d]] over Int, vectors v = (v1,v2).
Proved here (no Mathlib, no sorry):
* L_v = {A : A v = 0} is a left ideal (closed under left multiplication) for every v.
* L_v is not a right ideal when v is nonzero.
* L_v = L_w iff v, w are proportional (cross product zero), for nonzero v, w.  So left ideals of this
  form are indexed by points of P^1.  (Over Int only; "every left ideal is some L_v" needs a field and is NOT proved.)
* Transpose swaps left annihilator ideals of columns and right annihilator ideals of rows (duality).
* The matrices with v and w (independent) as eigenvectors commute: a Cartan subalgebra is determined by the pair {v,w}.
* The shadow of the one-sided ideal L_v on that Cartan is the kernel of the character at v.
* Real pair (1,0),(0,1) gives the diagonal (split, eps=+1) algebra; the conjugate pair (1,i),(1,-i)
  gives rotation matrices (eps=-1): A(1,i)=(l)(1,i) forces A = [[a,b],[-b,a]].
NOT proved: that every left ideal of M_2(F) is an L_v, that every Cartan is such a pair over every field,
and the real/conjugate dichotomy as a statement about Galois action on the pair.
-/
namespace QOU.BringsSurface.IdealsPoints

theorem sqnn (a : Int) : 0 ≤ a * a := by
  rcases Int.le_total 0 a with h | h
  · exact Int.mul_nonneg h h
  · have := Int.mul_nonneg (Int.neg_nonneg_of_nonpos h) (Int.neg_nonneg_of_nonpos h); grind

abbrev M2 := Int × Int × Int × Int
def mm (A B : M2) : M2 :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)
def act (A : M2) (v : Int × Int) : Int × Int :=
  (A.1 * v.1 + A.2.1 * v.2, A.2.2.1 * v.1 + A.2.2.2 * v.2)
def tr (A : M2) : M2 := (A.1, A.2.2.1, A.2.1, A.2.2.2)
def cross (v w : Int × Int) : Int := v.1 * w.2 - v.2 * w.1

/-- left annihilator of the column v -/
def Lv (v : Int × Int) (A : M2) : Prop := act A v = (0, 0)
/-- right annihilator of the row phi (phi * A = 0), phi as a pair -/
def Rv (phi : Int × Int) (A : M2) : Prop :=
  (phi.1 * A.1 + phi.2 * A.2.2.1, phi.1 * A.2.1 + phi.2 * A.2.2.2) = (0, 0)

theorem act_mm (B A : M2) (v : Int × Int) : act (mm B A) v = act B (act A v) := by
  simp [act, mm]; grind

theorem Lv_left_ideal (v : Int × Int) (B A : M2) (h : Lv v A) : Lv v (mm B A) := by
  simp only [Lv] at *; rw [act_mm, h]; simp [act]

theorem Lv_not_right_ideal (v : Int × Int) (hv : v ≠ (0, 0)) :
    ∃ A B : M2, Lv v A ∧ ¬ Lv v (mm A B) := by
  refine ⟨(v.2, -v.1, 0, 0), (0, 1, -1, 0), ?_, ?_⟩
  · simp [Lv, act]; grind
  · intro h
    simp only [Lv, act, mm] at h
    have h1 := congrArg Prod.fst h
    simp at h1
    apply hv
    have e : v.1 * v.1 + v.2 * v.2 = 0 := by grind
    have a : v.1 = 0 := by
      have := sqnn v.1; have := sqnn v.2
      have z : v.1 * v.1 = 0 := by
        generalize v.1 * v.1 = x at *
        generalize v.2 * v.2 = y at *
        omega
      rcases Int.mul_eq_zero.mp z with h | h <;> exact h
    have b : v.2 = 0 := by
      have := sqnn v.1; have := sqnn v.2
      have z : v.2 * v.2 = 0 := by
        generalize v.2 * v.2 = x at *
        generalize v.1 * v.1 = y at *
        omega
      rcases Int.mul_eq_zero.mp z with h | h <;> exact h
    exact Prod.ext a b

/-- proportional lines have the same annihilator (nonzero v) -/
theorem Lv_eq_of_cross (v w : Int × Int) (hv : v ≠ (0,0)) (h : cross v w = 0) (A : M2) :
    Lv v A → Lv w A := by
  intro hA
  simp only [Lv, act, cross] at *
  have h1 := congrArg Prod.fst hA; have h2 := congrArg Prod.snd hA
  simp at h1 h2
  by_cases c1 : v.1 = 0
  · have c2 : v.2 ≠ 0 := fun c2 => hv (Prod.ext c1 c2)
    have w1 : w.1 = 0 := by
      have : v.2 * w.1 = 0 := by grind
      rcases Int.mul_eq_zero.mp this with h | h
      · exact absurd h c2
      · exact h
    have a2 : A.2.1 = 0 ∨ True := Or.inr trivial
    have r1 : A.2.1 * v.2 = 0 := by grind
    have r2 : A.2.2.2 * v.2 = 0 := by grind
    have s1 : A.2.1 = 0 := by rcases Int.mul_eq_zero.mp r1 with h|h; exact h; exact absurd h c2
    have s2 : A.2.2.2 = 0 := by rcases Int.mul_eq_zero.mp r2 with h|h; exact h; exact absurd h c2
    simp [w1, s1, s2]
  · have k1 : v.1 * (A.1 * w.1 + A.2.1 * w.2) = 0 := by grind
    have k2 : v.1 * (A.2.2.1 * w.1 + A.2.2.2 * w.2) = 0 := by grind
    have := Int.mul_eq_zero.mp k1; have := Int.mul_eq_zero.mp k2
    rcases Int.mul_eq_zero.mp k1 with a | a
    · exact absurd a c1
    rcases Int.mul_eq_zero.mp k2 with b | b
    · exact absurd b c1
    simp [a, b]

/-- conversely L_v = L_w forces proportionality -/
theorem cross_of_Lv_imp (v w : Int × Int) (h : ∀ A, Lv v A → Lv w A) : cross v w = 0 := by
  have := h (v.2, -v.1, 0, 0) (by simp [Lv, act]; grind)
  simp only [Lv, act] at this
  have h1 := congrArg Prod.fst this
  simp at h1; simp [cross]; grind

/-- duality: transpose swaps column annihilators and row annihilators -/
theorem tr_swaps (v : Int × Int) (A : M2) : Lv v A ↔ Rv v (tr A) := by
  simp [Lv, Rv, act, tr, Prod.ext_iff]; grind

theorem tr_mm (A B : M2) : tr (mm A B) = mm (tr B) (tr A) := by simp [tr, mm]; grind

/-- eigenvector predicate -/
def Eig (A : M2) (v : Int × Int) (l : Int) : Prop := act A v = (l * v.1, l * v.2)

/-- two matrices with the same pair of independent eigenvectors commute -/
theorem commute_of_common_eigs (v w : Int × Int) (hc : cross v w ≠ 0) (A B : M2)
    (la ma lb mb : Int) (hA1 : Eig A v la) (hA2 : Eig A w ma) (hB1 : Eig B v lb) (hB2 : Eig B w mb) :
    mm A B = mm B A := by
  simp only [Eig, act, Prod.ext_iff] at *
  obtain ⟨a1, a2⟩ := hA1; obtain ⟨c1, c2⟩ := hA2; obtain ⟨b1, b2⟩ := hB1; obtain ⟨d1, d2⟩ := hB2
  simp only [cross] at hc
  -- M = AB - BA kills v and w
  have e : ∀ x : Int, x * (v.1 * w.2 - v.2 * w.1) = 0 → x = 0 := fun x hx => by
    rcases Int.mul_eq_zero.mp hx with h | h
    · exact h
    · exact absurd h hc
  simp only [mm]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> apply Int.sub_eq_zero.mp <;> apply e <;> grind

/-- shadow of the one-sided ideal on the Cartan: A with eigenvector v, eigenvalue l: A in L_v iff the character l = 0 -/
theorem Lv_iff_char_zero (v : Int × Int) (hv : v ≠ (0,0)) (A : M2) (l : Int) (h : Eig A v l) :
    Lv v A ↔ l = 0 := by
  simp only [Lv, Eig, Prod.ext_iff] at *
  obtain ⟨h1, h2⟩ := h
  constructor
  · intro ⟨a, b⟩
    by_cases c : v.1 = 0
    · have c2 : v.2 ≠ 0 := fun c2 => hv (Prod.ext c c2)
      have : l * v.2 = 0 := by grind
      rcases Int.mul_eq_zero.mp this with h | h
      · exact h
      · exact absurd h c2
    · have : l * v.1 = 0 := by grind
      rcases Int.mul_eq_zero.mp this with h | h
      · exact h
      · exact absurd h c
  · intro hl; subst hl; constructor <;> grind

/-- real pair: eigenvectors (1,0),(0,1) force diagonal -/
theorem real_pair_diagonal (A : M2) (l m : Int) (h1 : Eig A (1,0) l) (h2 : Eig A (0,1) m) :
    A = (l, 0, 0, m) := by
  obtain ⟨a1, a2, a3, a4⟩ := A
  simp only [Eig, act, Prod.ext_iff] at *
  obtain ⟨a, b⟩ := h1; obtain ⟨c, d⟩ := h2
  simp at a b c d
  simp [a, b, c, d]

/-- conjugate pair: eigenvector (1,i) with eigenvalue lr + i li (the other, (1,-i), is its conjugate
    automatically for a real matrix) forces the rotation form [[a,b],[-b,a]] (eps = -1 chart) -/
theorem conj_pair_rotation (A : M2) (lr li : Int)
    (hre : A.1 = lr ∧ A.2.1 = li)           -- real parts of A(1,i) = (a + b i, c + d i) equal lr + li i... first coord
    (him : A.2.2.1 = -li ∧ A.2.2.2 = lr) : A = (lr, li, -li, lr) := by
  obtain ⟨a, b⟩ := hre; obtain ⟨c, d⟩ := him
  exact Prod.ext a (Prod.ext b (Prod.ext c d))

end QOU.BringsSurface.IdealsPoints
