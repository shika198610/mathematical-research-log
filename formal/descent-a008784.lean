import Mathlib

/-!
# Descent in the square-adjacency graph (A008784)

Two positive integers `b` and `k` are *square-adjacent* when `b * k = r ^ 2 + 1`
for some `r`.  `A008784` is the set of `k` for which such an `r` exists at all,
i.e. `∃ r, k ∣ r ^ 2 + 1`.

`descent` shows that every `k > 1` in `A008784` has a square-adjacent neighbour `b`
that is again in `A008784` and satisfies `2 * b ≤ k`.  Iterating gives a strictly
decreasing path to `1`.
-/

namespace A008784Descent

/-- `A008784`: `k` divides some `r ^ 2 + 1`. -/
def InA008784 (k : ℕ) : Prop := ∃ r : ℕ, k ∣ r ^ 2 + 1

lemma two_mul_sq_add_one_le_sq {k r : ℕ} (hr1 : 1 ≤ r) (hr : 2 * r ≤ k) :
    2 * (r ^ 2 + 1) ≤ k ^ 2 := by
  have h4 : 4 * r ^ 2 ≤ k ^ 2 := by nlinarith
  have h2 : 2 * (r ^ 2 + 1) ≤ 4 * r ^ 2 := by nlinarith
  omega

/-- Reduction of the modular condition to an explicit `r` with `2 * r ≤ k`. -/
lemma exists_small_root {k : ℕ} (hk1 : 1 < k) {r : ℕ} (hr : k ∣ r ^ 2 + 1) :
    ∃ s : ℕ, 1 ≤ s ∧ 2 * s ≤ k ∧ k ∣ s ^ 2 + 1 := by
  have hk0 : 0 < k := by omega
  set a := r % k with ha
  have halt : a < k := Nat.mod_lt _ hk0
  have hcast : ((a : ℕ) : ZMod k) = ((r : ℕ) : ZMod k) := by
    rw [ha, ZMod.natCast_mod]
  have hz : ((r : ZMod k)) ^ 2 + 1 = 0 := by
    have h : (((r ^ 2 + 1 : ℕ)) : ZMod k) = 0 :=
      (ZMod.natCast_eq_zero_iff (r ^ 2 + 1) k).mpr hr
    simpa using h
  have hmod : ((a : ZMod k)) ^ 2 + 1 = 0 := by
    rw [hcast]
    exact hz
  have hdvd : k ∣ a ^ 2 + 1 := by
    apply (ZMod.natCast_eq_zero_iff (a ^ 2 + 1) k).mp
    simpa using hmod
  have ha_ne : a ≠ 0 := by
    intro h0
    rw [h0] at hdvd
    simp at hdvd
    omega
  have ha1 : 1 ≤ a := Nat.one_le_iff_ne_zero.mpr ha_ne
  by_cases hle : 2 * a ≤ k
  · exact ⟨a, ha1, hle, hdvd⟩
  · push Not at hle
    refine ⟨k - a, by omega, by omega, ?_⟩
    have hneg : (((k - a : ℕ)) : ZMod k) = -(((a : ℕ) : ZMod k)) := by
      rw [Nat.cast_sub (by omega), ZMod.natCast_self, zero_sub]
    have hsq : ((((k - a : ℕ)) : ZMod k)) ^ 2 + 1 = 0 := by
      rw [hneg]
      linear_combination hmod
    apply (ZMod.natCast_eq_zero_iff ((k - a) ^ 2 + 1) k).mp
    simpa using hsq

/-- **Descent lemma.**  Every `k > 1` in `A008784` has a square-adjacent neighbour
`b` that is itself in `A008784` and satisfies `2 * b ≤ k`. -/
theorem descent {k : ℕ} (hk : InA008784 k) (hk1 : 1 < k) :
    ∃ b r : ℕ, 0 < b ∧ 2 * b ≤ k ∧ InA008784 b ∧ b * k = r ^ 2 + 1 := by
  obtain ⟨r₀, hr₀⟩ := hk
  obtain ⟨s, hs1, hs2, hs⟩ := exists_small_root hk1 hr₀
  have hk0 : 0 < k := by omega
  have hb : (s ^ 2 + 1) / k * k = s ^ 2 + 1 := Nat.div_mul_cancel hs
  have hble : k ≤ s ^ 2 + 1 := Nat.le_of_dvd (by positivity) hs
  refine ⟨(s ^ 2 + 1) / k, s, Nat.div_pos hble hk0, ?_, ⟨s, ⟨k, hb.symm⟩⟩, hb⟩
  have hineq : 2 * (s ^ 2 + 1) ≤ k ^ 2 := two_mul_sq_add_one_le_sq hs1 hs2
  have hkey : 2 * ((s ^ 2 + 1) / k) * k ≤ k * k := by
    calc 2 * ((s ^ 2 + 1) / k) * k = 2 * ((s ^ 2 + 1) / k * k) := by ring
      _ = 2 * (s ^ 2 + 1) := by rw [hb]
      _ ≤ k ^ 2 := hineq
      _ = k * k := by ring
  exact Nat.le_of_mul_le_mul_right (by simpa [mul_comm] using hkey) hk0

end A008784Descent

#print axioms A008784Descent.descent
