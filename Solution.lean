module

public import LangWaldschmidt.Asymptotic
import Mathlib.Tactic

public noncomputable section

open Filter Topology

namespace LangWaldschmidt

/-- The eight-pair family is eventually admissible, and the ratio of the normalized
expression to `k * n^(-2 + 15 * ε)` tends to 1 for a positive `k` depending only on `ε`. -/
theorem main_result :
    (∀ᶠ n : ℕ in atTop, Admissible n) ∧
      ∀ ε : ℝ, 0 < ε → ∃ k : ℝ, 0 < k ∧
        Tendsto (fun n : ℕ ↦ normalized ε n / (k * (n : ℝ)^(-2 + 15*ε))) atTop (𝓝 1) := by
  refine ⟨eventually_admissible, fun ε _ ↦ ⟨asymptoticConstant ε, asymptoticConstant_pos ε, ?_⟩⟩
  have hk := (asymptoticConstant_pos ε).ne'
  have h := (normalized_limit ε).div_const (asymptoticConstant ε)
  simpa only [div_self hk, div_div, mul_comm (asymptoticConstant ε)] using h

end LangWaldschmidt
