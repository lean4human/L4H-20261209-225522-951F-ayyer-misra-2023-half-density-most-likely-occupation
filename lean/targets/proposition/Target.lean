import Mathlib

open Finset

noncomputable def AyyerMisraModeTarget.qnum (t : ℝ) (k : ℕ) : ℝ :=
  ∑ j ∈ range k, t ^ j

noncomputable def AyyerMisraModeTarget.qfact (t : ℝ) (k : ℕ) : ℝ :=
  ∏ j ∈ range k, AyyerMisraModeTarget.qnum t (j + 1)

noncomputable def AyyerMisraModeTarget.qbinom (t : ℝ) (k i : ℕ) : ℝ :=
  if i ≤ k then
    AyyerMisraModeTarget.qfact t k /
      (AyyerMisraModeTarget.qfact t (k - i) * AyyerMisraModeTarget.qfact t i)
  else 0

noncomputable def AyyerMisraModeTarget.wt (K L : ℕ) (t : ℝ)
    (η : Fin L → Fin (K + 1)) : ℝ :=
  ∏ i, t ^ (((η i : ℕ) * (η i : ℕ) + 2 - 3 * (η i : ℕ)) / 2) *
    AyyerMisraModeTarget.qbinom t K (η i)

def AyyerMisraModeTarget.configs (K L n : ℕ) : Finset (Fin L → Fin (K + 1)) :=
  univ.filter fun η => ∑ i, (η i : ℕ) = n

noncomputable def AyyerMisraModeTarget.occProb (K L n : ℕ) (t : ℝ)
    (s : Fin L) (a : ℕ) : ℝ :=
  (∑ η ∈ (AyyerMisraModeTarget.configs K L n).filter (fun η => (η s : ℕ) = a),
    AyyerMisraModeTarget.wt K L t η) /
    ∑ η ∈ AyyerMisraModeTarget.configs K L n, AyyerMisraModeTarget.wt K L t η

/-- The one-site mode classification in the two extreme regimes of the parameter. -/
def wishpool_target_prop : Prop :=
  ∀ r K k : ℕ, ∀ hr : 2 ≤ r, 1 ≤ K → k < K →
    let π := AyyerMisraModeTarget.occProb K (2 * r) ((2 * k + 1) * r)
    let s : Fin (2 * r) := ⟨0, by omega⟩
    ∃ ε > 0, ∀ t : ℝ, 0 < t → (t < ε ∨ 1 / ε < t) →
      (2 * k + 1 < K → ∀ b ≤ K, b ≠ k → π t s b < π t s k) ∧
      (K < 2 * k + 1 → ∀ b ≤ K, b ≠ k + 1 → π t s b < π t s (k + 1)) ∧
      (2 * k + 1 = K → π t s k = π t s (k + 1) ∧
        ∀ b ≤ K, b ≠ k → b ≠ k + 1 → π t s b < π t s k)
