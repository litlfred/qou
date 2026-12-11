/-!
# Chiral projectors of the Hecke generator, one-sided ideals, and the two involutions (core-only, generic comm. ring)

M_2(R) with quadruples [[a,b],[c,d]].  e = diag(1,0) (P+), f = 1 - e = diag(0,1) (P-).
sigma(q,qi) = q e - qi f with q*qi = 1.
Proved:
* e, f are orthogonal idempotents, e + f = 1; A = A e + A f for every A (column split), A = e A + f A (row split).
* M e = {second column 0} is a left ideal, e M = {second row 0} is a right ideal; they are different sets.
* sigma satisfies the Hecke relation sigma^2 = (q-qi) sigma + 1, and sigma(q,qi)*sigma(qi,q) = 1:
  the bar involution q <-> qi is the MIRROR sigma -> sigma^-1; it leaves e, f fixed and swaps which projector
  carries which eigenvalue's inverse.
* The involution q -> -qi (with qi -> -q) exchanges the roles of e and f:  sigma(-qi,-q) with e = sigma(q,qi) with f in e's place.
  So the chirality-swap of the projectors is NOT the bar involution; it is q -> -1/q.
Conditional (not proved): which projector is the physical 'left' line is the owner ruling by modulus |eigenvalue| > 1 (order needed).
-/
namespace QOU.BringsSurface.Chiral
variable {R : Type} [Lean.Grind.CommRing R]
abbrev M2 (R : Type) := R × R × R × R
def mm (A B : M2 R) : M2 R :=
  (A.1 * B.1 + A.2.1 * B.2.2.1, A.1 * B.2.1 + A.2.1 * B.2.2.2,
   A.2.2.1 * B.1 + A.2.2.2 * B.2.2.1, A.2.2.1 * B.2.1 + A.2.2.2 * B.2.2.2)
def add (A B : M2 R) : M2 R := (A.1+B.1, A.2.1+B.2.1, A.2.2.1+B.2.2.1, A.2.2.2+B.2.2.2)
def smul (r : R) (A : M2 R) : M2 R := (r*A.1, r*A.2.1, r*A.2.2.1, r*A.2.2.2)
def one : M2 R := (1,0,0,1)
def e : M2 R := (1,0,0,0)
def f : M2 R := (0,0,0,1)
def sig (q qi : R) : M2 R := add (smul q e) (smul (-qi) f)

theorem ee : mm (e : M2 R) e = e := by simp [mm, e] <;> grind
theorem ff : mm (f : M2 R) f = f := by simp [mm, f] <;> grind
theorem ef : mm (e : M2 R) f = (0,0,0,0) := by simp [mm, e, f] <;> grind
theorem fe : mm (f : M2 R) e = (0,0,0,0) := by simp [mm, e, f] <;> grind
theorem e_add_f : add (e : M2 R) f = one := by simp [add, e, f, one] <;> grind

theorem col_split (A : M2 R) : add (mm A e) (mm A f) = A := by
  obtain ⟨a,b,c,d⟩ := A; simp [add, mm, e, f] <;> grind
theorem row_split (A : M2 R) : add (mm e A) (mm f A) = A := by
  obtain ⟨a,b,c,d⟩ := A; simp [add, mm, e, f] <;> grind

/-- left ideal M e : second column zero -/
theorem Me_second_col (B A : M2 R) : (mm B (mm A e)).2.1 = 0 ∧ (mm B (mm A e)).2.2.2 = 0 := by
  obtain ⟨a,b,c,d⟩ := A; obtain ⟨a',b',c',d'⟩ := B; simp [mm, e] <;> grind
/-- right ideal e M : second row zero -/
theorem eM_second_row (A B : M2 R) : (mm (mm e A) B).2.2.1 = 0 ∧ (mm (mm e A) B).2.2.2 = 0 := by
  obtain ⟨a,b,c,d⟩ := A; obtain ⟨a',b',c',d'⟩ := B; simp [mm, e] <;> grind
/-- they differ: e itself is in both, but the matrix [[0,1],[0,0]] = e*N lies in e M and not in M e -/
theorem left_right_differ (h01 : (1:R) ≠ 0) :
    ∃ X : M2 R, (X.2.2.1 = 0 ∧ X.2.2.2 = 0) ∧ ¬ (X.2.1 = 0 ∧ X.2.2.2 = 0) :=
  ⟨(0,1,0,0), by simp, fun h => h01 (by simpa using h.1)⟩

theorem hecke (q qi : R) (h : q * qi = 1) :
    mm (sig q qi) (sig q qi) = add (smul (q - qi) (sig q qi)) one := by
  simp [mm, add, smul, sig, e, f, one]; grind

/-- bar involution = mirror: sigma(q,qi) * sigma(qi,q) = 1 -/
theorem bar_is_mirror (q qi : R) (h : q * qi = 1) :
    mm (sig q qi) (sig qi q) = one := by
  simp [mm, add, smul, sig, e, f, one]; grind

/-- bar fixes the projectors: sigma(qi,q) e = qi e, sigma(q,qi) e = q e (same e) -/
theorem sig_e (q qi : R) : mm (sig q qi) e = smul q e := by simp [mm, add, smul, sig, e, f] <;> grind
theorem sig_f (q qi : R) : mm (sig q qi) f = smul (-qi) f := by simp [mm, add, smul, sig, e, f] <;> grind

/-- the projector-exchanging involution is q -> -qi, qi -> -q -/
theorem swap_projectors (q qi : R) :
    sig (-qi) (-q) = add (smul q f) (smul (-qi) e) := by
  simp [add, smul, sig, e, f] <;> grind
end QOU.BringsSurface.Chiral
