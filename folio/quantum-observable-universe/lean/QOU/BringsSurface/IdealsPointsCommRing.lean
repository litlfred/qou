/-!
# Left ideals of M_2(R) as projective points over a generic commutative ring R (core-only)

Same statements as `IdealsPointsCartan.lean`, over an arbitrary commutative ring R (core class
`Lean.Grind.CommRing`, since Mathlib is not available in this environment), with NO field, domain or
division assumption.  Points of the projective line over R are unimodular vectors (a v1 + b v2 = 1) up to units.
Proved: left ideal; not a right ideal for unimodular v; L_v subset L_w when v, w unimodular and cross(v,w)=0
(w = lambda v with lambda = a w1 + b w2, no cancellation); the converse; one-sided shadow = character
kernel; common-eigenvector matrices commute when cross(v,w) is a unit.
Divided powers: none of these statements involve a factorial or a division, so nothing here needs them.
-/
namespace QOU.BringsSurface.IdealsPointsR
variable {R : Type} [Lean.Grind.CommRing R]

abbrev M2 (R : Type) := R × R × R × R
def mm (A B : M2 R) : M2 R :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)
def act (A : M2 R) (v : R × R) : R × R :=
  (A.1 * v.1 + A.2.1 * v.2, A.2.2.1 * v.1 + A.2.2.2 * v.2)
def cross (v w : R × R) : R := v.1 * w.2 - v.2 * w.1
def Unimod (v : R × R) : Prop := ∃ a b : R, a * v.1 + b * v.2 = 1
def Lv (v : R × R) (A : M2 R) : Prop := act A v = (0, 0)

theorem act_mm (B A : M2 R) (v : R × R) : act (mm B A) v = act B (act A v) := by
  simp [act, mm]; grind

theorem Lv_left_ideal (v : R × R) (B A : M2 R) (h : Lv v A) : Lv v (mm B A) := by
  simp only [Lv] at *; rw [act_mm, h]; simp [act]
  grind

theorem Lv_not_right_ideal (h01 : (1 : R) ≠ 0) (v : R × R) (hv : Unimod v) :
    ∃ A B : M2 R, Lv v A ∧ ¬ Lv v (mm A B) := by
  obtain ⟨a, b, hab⟩ := hv
  refine ⟨(v.2, -v.1, 0, 0), (b * a, b * b, -(a * a), -(a * b)), ?_, ?_⟩
  · simp [Lv, act]; grind
  · intro h
    simp only [Lv, act, mm] at h
    have h1 := congrArg Prod.fst h
    simp at h1
    -- first coordinate of A B v equals (a v1 + b v2) = 1, so 1 = 0 in R
    exact h01 (by grind)


/-- unimodular proportional points: w = lambda v, no cancellation needed -/
theorem Lv_sub_of_cross (v w : R × R) (hv : Unimod v) (h : cross v w = 0) (A : M2 R) :
    Lv v A → Lv w A := by
  obtain ⟨a, b, hab⟩ := hv
  intro hA
  simp only [Lv, act, cross] at *
  have h1 := congrArg Prod.fst hA; have h2 := congrArg Prod.snd hA
  simp at h1 h2
  have w1 : w.1 = (a * w.1 + b * w.2) * v.1 := by grind
  have w2 : w.2 = (a * w.1 + b * w.2) * v.2 := by grind
  simp only [Prod.ext_iff]
  constructor <;> grind

theorem cross_of_Lv_imp (v w : R × R) (h : ∀ A, Lv v A → Lv w A) : cross v w = 0 := by
  have := h (v.2, -v.1, 0, 0) (by simp [Lv, act]; grind)
  simp only [Lv, act] at this
  have h1 := congrArg Prod.fst this
  simp at h1; simp [cross]; grind

def Eig (A : M2 R) (v : R × R) (l : R) : Prop := act A v = (l * v.1, l * v.2)

/-- shadow: for unimodular v, A in L_v iff the character l vanishes. No domain needed. -/
theorem Lv_iff_char_zero (v : R × R) (hv : Unimod v) (A : M2 R) (l : R) (h : Eig A v l) :
    Lv v A ↔ l = 0 := by
  obtain ⟨a, b, hab⟩ := hv
  simp only [Lv, Eig, Prod.ext_iff] at *
  obtain ⟨h1, h2⟩ := h
  constructor
  · intro ⟨x, y⟩
    have : l * v.1 = 0 := by grind
    have : l * v.2 = 0 := by grind
    grind
  · intro hl; subst hl; constructor <;> grind

/-- common eigenvectors with cross(v,w) a unit: the two matrices commute -/
theorem commute_of_common_eigs (v w : R × R) (u : R) (hu : u * cross v w = 1) (A B : M2 R)
    (la ma lb mb : R) (hA1 : Eig A v la) (hA2 : Eig A w ma) (hB1 : Eig B v lb) (hB2 : Eig B w mb) :
    mm A B = mm B A := by
  simp only [Eig, act, Prod.ext_iff] at *
  obtain ⟨a1, a2⟩ := hA1; obtain ⟨c1, c2⟩ := hA2; obtain ⟨b1, b2⟩ := hB1; obtain ⟨d1, d2⟩ := hB2
  simp only [cross] at hu
  have e : ∀ x : R, x * (v.1 * w.2 - v.2 * w.1) = 0 → x = 0 := fun x hx => by grind
  simp only [mm]
  refine ⟨?_, ?_, ?_, ?_⟩ <;> (apply (by grind : ∀ x y : R, x - y = 0 → x = y); apply e; grind)

end QOU.BringsSurface.IdealsPointsR
