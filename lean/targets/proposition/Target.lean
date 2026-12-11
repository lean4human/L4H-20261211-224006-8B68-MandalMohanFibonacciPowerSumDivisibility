import Mathlib

def wishpool_target_prop : Prop :=
  ∀ k : ℕ, 1 ≤ k →
    let hasDivisibility (n : ℕ) : Prop :=
      1 ≤ n ∧
        (Finset.sum (Finset.Icc 1 n) (fun i => i ^ (k - 1))) ∣
          (Finset.sum (Finset.Icc 1 n) (fun i => (Nat.fib i) ^ k))
    Set.Infinite {n : ℕ | hasDivisibility n ∧ Even n} ∧
      Set.Infinite {n : ℕ | hasDivisibility n ∧ Odd n}
