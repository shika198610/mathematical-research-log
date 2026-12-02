import OMAReductions.R_oeis_a399998_R1

namespace A399998Progress

open OMA.R_oeis_a399998_R1.NestedSquare

theorem prefixDepth {a : ℕ → ℕ}
    (step : ∀ n, a (n+1) = a (n-a (a n)^2)+1)
    {N B : ℕ} (bound : ∀ j < N, a (a j) ≤ B) :
    ∀ i ≤ N, i ≤ (B^2+1)*a i := by
  intro i
  induction i using Nat.strong_induction_on with
  | h i ih =>
    intro hi
    cases i with
    | zero => omega
    | succ j =>
      have back := Nat.sub_le j (a (a j)^2)
      have old := ih (j-a (a j)^2) (by omega) (by omega)
      have sq := Nat.pow_le_pow_left (bound j (by omega)) 2
      rw [step, Nat.mul_add, Nat.mul_one]
      omega

/-- Two local delay caps constrain the product of consecutive record times. -/
theorem recordProduct {a T : ℕ → ℕ} (az : a 0 = 0)
    (step : ∀ n, a (n+1) = a (n-a (a n)^2)+1)
    (hit : ∀ v, a (T v) = v) (first : ∀ v n, v ≤ a n → T v ≤ n)
    {s k B C : ℕ} (hk : 0 < k) (hs : k+1 ≤ s)
    (outer : ∀ j < T s, a (a j) ≤ B) (inner : ∀ j < s, a (a j) ≤ C) :
    T k*T (k+1) ≤ ((B^2+1)*(C^2+1))^2 * (T (k+1)-T k-1) := by
  let t := T (k+1)-1
  obtain ⟨gap, two⟩ := first_passage_gap az step hit first hk
  have ts : T (k+1) ≤ T s := first _ _ (by rw [hit]; exact hs)
  have lt : t < T s := by dsimp [t]; omega
  have small : a t < s := by
    by_contra! high
    exact (Nat.not_le_of_gt lt) (first s t high)
  have p := prefixDepth step outer t lt.le
  have q := prefixDepth step inner (a t) small.le
  let D := (B^2+1)*(C^2+1)
  have td : t ≤ D*a (a t) := by
    dsimp [D]
    rw [Nat.mul_assoc]
    exact p.trans (Nat.mul_le_mul_left _ q)
  have cost : a (a t)^2 ≤ T (k+1)-T k-1 := by dsimp [t]; omega
  have adj : T k*T (k+1) ≤ t^2 := by
    have ht : T (k+1) = t+1 := by dsimp [t]; omega
    have hkt : T k+1 ≤ t := by omega
    nlinarith [Nat.mul_le_mul_right (t+1) hkt]
  calc
    T k*T (k+1) ≤ t^2 := adj
    _ ≤ (D*a (a t))^2 := Nat.pow_le_pow_left td 2
    _ = D^2*a (a t)^2 := mul_pow _ _ _
    _ ≤ _ := Nat.mul_le_mul_left _ cost

#print axioms prefixDepth
#print axioms recordProduct

end A399998Progress
