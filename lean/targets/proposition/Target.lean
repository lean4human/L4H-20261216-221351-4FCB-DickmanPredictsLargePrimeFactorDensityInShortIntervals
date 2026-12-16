import Mathlib

open Filter
open scoped Topology

/-- Count the offsets in a block for which the corresponding integer has a prime divisor greater
than the block length. A prime divisor of the positive integer n + i is at most n + i. -/
def erdos1184LargePrimeCount (n k : ℕ) : ℕ :=
  ((Finset.Icc 1 k).filter fun i =>
    0 < ((Finset.Ioc k (n + i)).filter fun p => Nat.Prime p ∧ p ∣ (n + i)).card).card

/-- Characterize the Dickman function on the nonnegative reals. -/
def erdos1184IsDickman (ρ : ℝ → ℝ) : Prop :=
  ContinuousOn ρ (Set.Ici 0) ∧ (∀ u ∈ Set.Icc (0 : ℝ) 1, ρ u = 1) ∧
    ∀ u : ℝ, 1 ≤ u → u * ρ u = ∫ t in (u - 1)..u, ρ t

/-- Erdős's predicted proportion along every sequence with a fixed limiting exponent above one. -/
def wishpool_target_prop : Prop :=
  ∀ ρ : ℝ → ℝ, erdos1184IsDickman ρ →
    ∀ α : ℝ, 1 < α → ∀ n : ℕ → ℕ,
      Tendsto (fun k : ℕ => Real.log (n k : ℝ) / Real.log (k : ℝ)) atTop (𝓝 α) →
        Tendsto (fun k : ℕ => (erdos1184LargePrimeCount (n k) k : ℝ) / (k : ℝ))
          atTop (𝓝 (1 - ρ α))
