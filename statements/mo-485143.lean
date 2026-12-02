import Mathlib

/-!
# Positive integer solutions of a cyclic rational equation

Source: https://mathoverflow.net/questions/485143 (Tomita, CC BY-SA)
Formalization: @LoudCiccio
-/

namespace OMA.S_mo_485143

/-- The equation in the question, with all three variables strictly positive. -/
def HasPositiveSolution (n : ℕ) : Prop :=
  ∃ a b c : ℕ, 0 < a ∧ 0 < b ∧ 0 < c ∧
    (a : ℚ) / (2 * b + 3 * c) + (b : ℚ) / (2 * c + 3 * a) +
      (c : ℚ) / (2 * a + 3 * b) = (n : ℚ)

/-- Completing the square in the displayed Weierstrass equation gives
`(2y + (70-12n)x + 29400-5040n)^2 = completedCubic n x`. -/
def completedCubic (n : ℕ) (x : ℝ) : ℝ :=
  ((70 - 12 * (n : ℝ)) * x + (29400 - 5040 * (n : ℝ))) ^ 2 +
    4 * (x ^ 3 + (420 * (n : ℝ) - 144) * x ^ 2 +
      ((1200 * (n : ℝ) - 176400) * (n : ℝ) + 360000) * x +
      ((-16934400 : ℝ) * (n : ℝ) ^ 2 + 25401600 * (n : ℝ) - 49392000))

/-- The bounded oval is the part over the interval between the two smallest
real roots. The identity belongs to the unbounded component. Since projection
to the component group is a group homomorphism, the rational curve meets the
oval exactly when some member of a generating set for the rational point
group lies on it. The group here includes torsion. -/
def HasRationalPointOnOval (n : ℕ) : Prop :=
  ∃ r₁ r₂ r₃ : ℝ, r₁ < r₂ ∧ r₂ < r₃ ∧
    completedCubic n r₁ = 0 ∧ completedCubic n r₂ = 0 ∧ completedCubic n r₃ = 0 ∧
    ∃ x y : ℚ, r₁ ≤ (x : ℝ) ∧ (x : ℝ) ≤ r₂ ∧
      (2 * (y : ℝ) + (70 - 12 * (n : ℝ)) * (x : ℝ) +
        (29400 - 5040 * (n : ℝ))) ^ 2 = completedCubic n (x : ℝ)

/-- The two directions asked about in the post. -/
theorem main : ∀ n : ℕ, 0 < n → (HasRationalPointOnOval n ↔ HasPositiveSolution n) := by
  sorry

end OMA.S_mo_485143
