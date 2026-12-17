import Mathlib

/-- Count labelled arrays whose rows and columns both have distinct entries. -/
noncomputable def GodsilMcKay.latinRectangleCount (k n : ℕ) : ℕ :=
  Nat.card { A : Fin k → Fin n → Fin n //
    (∀ i, Function.Injective (A i)) ∧ (∀ j, Function.Injective (fun i => A i j)) }

/-- The normalizing factor in Conjecture C, positive for `0 < n` and `k ≤ n`. -/
noncomputable def GodsilMcKay.rectangleBase (k n : ℕ) : ℝ :=
  (n.factorial : ℝ) ^ k * ((n.descFactorial k : ℝ) / (n : ℝ) ^ k) ^ n

/-- Godsil and McKay, Conjecture C on printed page 43. -/
def wishpool_target_prop : Prop :=
  ∃ c₁ c₂ : ℝ, 0 ≤ c₁ ∧ c₁ ≤ c₂ ∧
    ∀ n k : ℕ, 0 < n → k ≤ n →
      let scale : ℝ := (k : ℝ) ^ 2 / (n : ℝ)
      let ratio : ℝ := (GodsilMcKay.latinRectangleCount k n : ℝ) /
        GodsilMcKay.rectangleBase k n
      Real.exp (c₁ * scale) ≤ ratio ∧ ratio ≤ Real.exp (c₂ * scale)
