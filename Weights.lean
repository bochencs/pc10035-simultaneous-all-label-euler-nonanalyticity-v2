import Mathlib.Basic.Real.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

/-!
Finite weight and scale lemmas for MODULUS.md.
No analytic continuation or Euler theorem is claimed here.
-/
namespace DiniBlocks

noncomputable def stage (K a x : ℝ) := x + min a (x/K)

theorem stage_strict (K a : ℝ) (hK : 0 < K) :
    StrictMono (stage K a) := by
  intro x y h
  unfold stage
  exact add_lt_add_of_lt_of_le h (min_le_min le_rfl (div_le_div_of_nonneg_right h.le hK.le))

noncomputable def earlierBlock (K : ℝ) (a : ℕ → ℝ) : ℕ → ℝ → ℝ
  | 0 => id
  | i+1 => fun x => earlierBlock K a i (stage K (a i) x)

theorem earlierBlock_strict (K : ℝ) (a : ℕ → ℝ) (hK : 0 < K) (i : ℕ) :
    StrictMono (earlierBlock K a i) := by
  induction i with
  | zero => exact strictMono_id
  | succ i ih => exact ih.comp (stage_strict K (a i) hK)

theorem record_pulls_back (K : ℝ) (a : ℕ → ℝ) (hK : 0 < K) (i : ℕ) (x : ℝ)
    (h : earlierBlock K a i (K*a i) ≤ earlierBlock K a i x) :
    K*a i ≤ x := by
  by_contra hn
  exact (not_lt.mpr h) ((earlierBlock_strict K a hK i) (lt_of_not_ge hn))

theorem preceding_weight (K a b T : ℝ) (hK : 0 < K)
    (hab : b ≤ a) (hT : K*b ≤ T) : b ≤ min a (T/K) := by
  exact le_min hab ((le_div_iff₀ hK).mpr (by rwa [mul_comm]))

noncomputable def total (a : ℕ → ℝ) : ℕ → ℝ
  | 0 => 0
  | i+1 => total a i + a i

theorem telescope (a U : ℕ → ℝ) (h : ∀ i, U (i+1) + a i ≤ U i) (n : ℕ) :
    total a n + U n ≤ U 0 := by
  induction n with
  | zero => simp [total]
  | succ n ih =>
    rw [total]
    linarith [h n]

theorem no_bound (a U : ℕ → ℝ) (h : ∀ i, U (i+1) + a i ≤ U i)
    (pos : ∀ i, 0 ≤ U i)
    (unbounded : ∀ C : ℝ, ∃ n, C < total a n) : False := by
  obtain ⟨n,hn⟩ := unbounded (U 0)
  linarith [telescope a U h n, pos n]

theorem gap_budget (K K₀ B ν b z T : ℝ)
    (hK : 0 < K) (hB : 0 ≤ B) (hz : 0 ≤ z) (hT : 0 ≤ T)
    (h₁ : B ≤ K₀) (h₂ : B ≤ ν*K) (hb : b ≤ z+T/K) :
    B*b ≤ K₀*z + ν*T := by
  have q : B/K ≤ ν := (div_le_iff₀ hK).mpr h₂
  calc
    B*b ≤ B*(z+T/K) := mul_le_mul_of_nonneg_left hb hB
    _ = B*z + (B/K)*T := by ring
    _ ≤ _ := add_le_add (mul_le_mul_of_nonneg_right h₁ hz)
      (mul_le_mul_of_nonneg_right q hT)

theorem threshold_drop (A ν d e F : ℝ) (hF : F ≠ 0) (he : F+e ≠ 0) :
    (A+ν*d)/F - A/(F+e) = ν*d/F + A/(F+e)*e/F := by
  field_simp
  ring

theorem outer_sum_factor (u v a b : ℝ) (hv : v ≠ 0) (hb : b ≠ 0) :
    b*(u*a)/(v*b) = u/v*a := by
  field_simp

theorem preceding_radius (R r q : ℝ) (hR : 0 < R) (hr : 0 ≤ r)
    (hrR : r ≤ R) :
    (q^4/R^3)*r^2 ≤ q^4/R := by
  have h : r^2 ≤ R^2 := by nlinarith
  calc
    (q^4/R^3)*r^2 ≤ (q^4/R^3)*R^2 :=
      mul_le_mul_of_nonneg_left h (div_nonneg (by nlinarith [sq_nonneg (q^2)]) (pow_nonneg hR.le 3))
    _ = _ := by field_simp

#print axioms stage_strict
#print axioms earlierBlock_strict
#print axioms record_pulls_back
#print axioms preceding_weight
#print axioms telescope
#print axioms no_bound
#print axioms gap_budget
#print axioms threshold_drop
#print axioms outer_sum_factor
#print axioms preceding_radius

end DiniBlocks
