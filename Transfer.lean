import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Linarith

/-!
Algebraic sublemmas for the simultaneous Euler trajectory proof.
The contour analysis and Euler evolution are outside this file.
-/
namespace EveryTrajectory

section
variable {K : Type*} [Field K]

theorem affine_chord (a b x y : K) (hx : x ≠ 0) (hy : y ≠ 0) :
    (a*x+b/x)-(a*y+b/y)=(x-y)*(a-b/(x*y)) := by
  field_simp
  ring

theorem inner_integrand (a b c d x y : K) (hx : x ≠ 0) (hy : y ≠ 0)
    (hne : x-y ≠ 0) (h : d-c*x*y ≠ 0) :
    ((a*y+b/y)-(a*x+b/x))/((c*x+d/x)-(c*y+d/y)) =
      (a*x*y-b)/(d-c*x*y) := by
  rw [affine_chord a b y x hy hx, affine_chord c d x y hx hy]
  have hh : c-d/(x*y) ≠ 0 := by
    intro z
    apply h
    field_simp at z
    rw [mul_zero] at z
    exact sub_eq_zero.mpr (sub_eq_zero.mp z).symm
  apply (div_eq_div_iff (mul_ne_zero hne hh) h).2
  field_simp
  ring

theorem inner_linear_coefficient (a b c d x y : K) (hd : d ≠ 0)
    (h : d-c*x*y ≠ 0) :
    (a*x*y-b)/(d-c*x*y) + b/d =
        (a*d-b*c)*x*y/(d*(d-c*x*y)) := by
  rw [div_add_div _ _ h hd]
  apply (div_eq_div_iff (mul_ne_zero h hd) (mul_ne_zero hd h)).2
  ring

theorem cancel_direct (a b v w : K) (h : a-b ≠ 0) :
    1/(a-b)+1/(b-a)=0 ∧
    -(v-w)/(a-b)^2-(w-v)/(b-a)^2=0 := by
  have g : b-a ≠ 0 := by
    rw [← neg_sub]
    exact neg_ne_zero.mpr h
  constructor <;> field_simp <;> ring

theorem diagonal (a b x : K) (ha : x-a ≠ 0) (hb : x-b ≠ 0) :
    1/(x-a)^2-1/(x-b)^2=
      (a-b)*(2*x-a-b)/((x-a)^2*(x-b)^2) := by
  field_simp
  ring

theorem total_moment (a b m n v w : K) :
    m*(n*(a-b))+n*(m*(b-a))=0 ∧
    m*(n*(v-w))+n*(m*(w-v))=0 := by
  constructor <;> ring

theorem geometric_log_coefficient (k : K) (hk : k ≠ 0) (h : k-1 ≠ 0) :
    -(1/(k-1))+1/k= -(1/(k*(k-1))) := by
  field_simp
  ring

theorem two_orders (a b u v : K) :
    (a*u+b*v)-v*(a+b)=a*(u-v) := by ring

theorem two_orders_rigid (a b u v : K) (huv : u ≠ v)
    (h₀ : a+b=0) (h₁ : a*u+b*v=0) : a=0 := by
  have q := two_orders a b u v
  rw [h₁,h₀,mul_zero,sub_zero] at q
  exact (mul_eq_zero.mp q.symm).resolve_right (sub_ne_zero.mpr huv)
end

theorem moment_scales (r R m : ℝ) (hR : R ≠ 0) (hm : m ≠ 0) :
    R^3/m*(r^4/R^3)=r^4/m ∧
    R^2*(r^4/R^3)=r^4/R ∧
    r*(r^3)=r^4 := by
  refine ⟨?_,?_,?_⟩ <;> field_simp

theorem error_budget (a b c : ℝ) (ha : 0 < a) (hb : b < a/4) (hc : c < a/4) :
    17*a-b-c > 16*a+a/2 ∧ 18*a-b-c > 16*a+a := by
  constructor <;> linarith

#print axioms affine_chord
#print axioms inner_integrand
#print axioms inner_linear_coefficient
#print axioms cancel_direct
#print axioms diagonal
#print axioms total_moment
#print axioms geometric_log_coefficient
#print axioms two_orders
#print axioms two_orders_rigid
#print axioms moment_scales
#print axioms error_budget

end EveryTrajectory
